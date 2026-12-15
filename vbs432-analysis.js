// Coordinates vocal capture and FluCoMa analysis for each new timbre map.
// Outlets: capture and analysis, dataset, slice timings, map ready.
autowatch = 1;
inlets = 1;
outlets = 4;

var MIN_SLICE_MS = 40;
var MIN_ACTIVE_MS = 100;
var INPUT_FRESH_MS = 150;
var RELEASE_MARGIN_MS = 100;
var TAIL_MS = 150;

var sourceName = "vbs432-a";
var source = new Buffer(sourceName);
var indices = new Buffer("vbs432-onsets");
var shape = new Buffer("vbs432-shape");
var point = new Buffer("vbs432-point");

var enabled = false;
var audioOn = false;
var autoPlay = false;
var awaitingMap = false;
var waitingForInput = false;
var phase = "";

var sampleRateHz = 0;
var captureMs = 3000;
var currentCaptureMs = captureMs;
var holdMs = 4000;
var sustainMs = 600;

var inputThresholdDb = -45;
var inputActive = false;
var aboveThresholdCount = 0;
var lastInputReport = 0;
var capturedActiveMs = 0;
var lastAudibleMs = 0;

// A fragment can still be sounding after its map has been replaced.
var activeBank = "";
var targetBank = "a";
var bankFreeAt = {a: 0, b: 0};
var bankIds = {a: [], b: []};
var activeSince = 0;
var captureStartedAt = 0;
var takeNumber = 0;
var recordedMs = 0;
var sliceBoundsMs = [];
var slice = 0;

var endCaptureTask = new Task(endCapture, this);
var startCaptureTask = new Task(beginCapture, this);
var settleTask = new Task(analyseCaptured, this);
var publishTask = new Task(publishMap, this);
var nextSliceTask = new Task(analyseSlice, this);
var watchdog = new Task(analysisTimeout, this);

function send(port, name, value) {
  outlet(port, typeof value === "undefined" ? name : [name].concat(value));
}

function audio(value) {
  audioOn = !!Number(value);
  if (!audioOn) stopLive();
}

function samplerate(hz) {
  hz = Number(hz);
  if (isFinite(hz) && hz >= 8000 && hz <= 384000) sampleRateHz = hz;
}

function capturelength(seconds) {
  captureMs = Math.max(500, Math.min(8000, Number(seconds) * 1000));
}

function hold(seconds) {
  holdMs = Math.max(0, Math.min(20000, Number(seconds) * 1000));
}

function sustain(seconds) {
  sustainMs = Math.max(0, Math.min(15000, Number(seconds) * 1000));
}

function inputthreshold(db) {
  db = Number(db);
  if (!isFinite(db)) return;

  inputThresholdDb = Math.max(-80, Math.min(-12, db));
  inputActive = false;
  aboveThresholdCount = 0;
}

// Max reports RMS every 50 ms. Two readings open the gate, with 6 dB of hysteresis.
function inputlevel(db) {
  db = Number(db);
  if (!isFinite(db)) return;

  var now = new Date().getTime();
  var gap = now - lastInputReport;
  var elapsed = lastInputReport ? Math.max(0, Math.min(100, gap)) : 50;
  lastInputReport = now;

  if (gap > INPUT_FRESH_MS) {
    inputActive = false;
    aboveThresholdCount = 0;
  }

  if (db >= inputThresholdDb) {
    aboveThresholdCount++;
    if (aboveThresholdCount >= 2) inputActive = true;
  } else if (db < inputThresholdDb - 6) {
    inputActive = false;
    aboveThresholdCount = 0;
  } else if (!inputActive) {
    aboveThresholdCount = 0;
  }

  if (!enabled || !inputActive) return;

  if (phase === "capturing") {
    capturedActiveMs += elapsed;
    lastAudibleMs = now - captureStartedAt;
  }

  if (waitingForInput && !phase && !awaitingMap && now >= bankFreeAt[targetBank]) {
    beginCapture();
  }
}

function live(value) {
  if (!Number(value)) {
    stopLive();
    return;
  }
  if (!audioOn) {
    send(0, "liveui", 0);
    send(0, "status", "Turn on audio before Start live");
    return;
  }
  if (enabled) return;

  enabled = true;
  autoPlay = true;
  send(0, "liveui", 1);
  if (!phase && !awaitingMap) scheduleCapture();
}

function stopLive() {
  enabled = false;
  autoPlay = false;
  awaitingMap = false;
  waitingForInput = false;
  endCaptureTask.cancel();
  startCaptureTask.cancel();
  settleTask.cancel();
  publishTask.cancel();
  watchdog.cancel();
  send(0, "recorda", 0);
  send(0, "recordb", 0);
  send(0, "liveui", 0);
  send(0, "playrequest", 0);
  // FluCoMa may still be reading the buffer when recording stops.
  if (phase === "capturing" || phase === "settling") phase = "";
  send(0, "status", "Live stopped / Start live to capture again");
}

function notifydeleted() {
  stopLive();
  nextSliceTask.cancel();
}

function scheduleCapture() {
  if (!enabled) return;

  targetBank = activeBank === "a" ? "b" : "a";
  var wait = Math.max(0, bankFreeAt[targetBank] - new Date().getTime());
  waitingForInput = true;

  if (wait) {
    send(0, "status", "Playing / waiting for old slices to release");
  } else if (activeBank) {
    send(0, "status", "Listening / keeping the current phrase");
  } else {
    send(0, "status", "Listening / sing to capture your first phrase");
  }
  startCaptureTask.schedule(wait);
}

function prepareRecordingBuffer() {
  if (!sampleRateHz) return false;
  var ms = source.length();
  var bufferRate = ms > 0 ? source.framecount() * 1000 / ms : 0;
  // Only resize the bank selected for the next recording.
  if (Math.abs(bufferRate - sampleRateHz) > 0.5 || ms < captureMs) {
    source.send("sr", sampleRateHz);
    source.send("size", 10000);
  }
  return true;
}

function beginCapture() {
  if (!enabled || phase || awaitingMap) return;
  var now = new Date().getTime();
  if (!inputActive || now - lastInputReport > INPUT_FRESH_MS || now < bankFreeAt[targetBank]) return;

  sourceName = "vbs432-" + targetBank;
  source = new Buffer(sourceName);
  if (!prepareRecordingBuffer()) {
    send(0, "status", "Waiting for the audio device sample rate");
    return;
  }
  waitingForInput = false;
  capturedActiveMs = 0;
  lastAudibleMs = 0;

  // Retire the previous slices just before reusing their buffer.
  for (var i = 0; i < bankIds[targetBank].length; i++) {
    outlet(2, ["remove", bankIds[targetBank][i]]);
  }
  bankIds[targetBank] = [];
  source.send("clear");

  phase = "capturing";
  takeNumber++;
  send(0, "record" + targetBank, "reset");
  send(0, "record" + targetBank, 1);
  captureStartedAt = new Date().getTime();
  currentCaptureMs = captureMs;
  send(0, "status", "Capturing / sing into the microphone");
  endCaptureTask.schedule(currentCaptureMs);
}

function endCapture() {
  if (!enabled || phase !== "capturing") return;
  send(0, "record" + targetBank, 0);
  recordedMs = Math.min(currentCaptureMs, new Date().getTime() - captureStartedAt);
  phase = "settling";
  settleTask.schedule(60);
}

function analyseCaptured() {
  phase = "";
  if (!enabled) return;

  if (capturedActiveMs < MIN_ACTIVE_MS) {
    // Keep the current map if the new take was too quiet or short.
    scheduleCapture();
    return;
  }

  recordedMs = Math.max(MIN_SLICE_MS, Math.min(recordedMs, lastAudibleMs + TAIL_MS));
  send(0, "status", "Analysing next phrase / current map keeps playing");
  watchdog.schedule(15000);
  analyse(recordedMs);
}

// FluCoMa calls onsetsready once per take and shapeready once per slice.
function analyse(ms) {
  if (phase) return;
  recordedMs = Math.max(MIN_SLICE_MS, Math.min(source.length(), Number(ms)));
  outlet(1, "clear");

  phase = "onsets";
  indices.send("clear");
  send(0, "onsets", ["source", sourceName]);
  send(0, "shape", ["source", sourceName]);
  var frames = Math.floor(recordedMs * source.framecount() / source.length());
  send(0, "onsets", ["numframes", Math.max(1, frames)]);
  send(0, "onsets", "bang");
}

function channel(buffer, ch) {
  var count = buffer.framecount();
  if (!count) return [];
  var values = buffer.peek(ch, 0, count);
  return count === 1 ? [values] : values;
}

function onsetsready() {
  if (phase !== "onsets") return;

  var framesPerMs = source.framecount() / source.length();
  var onsets = channel(indices, 1);
  var times = [];
  var i, ms;
  for (i = 0; i < onsets.length; i++) {
    ms = Number(onsets[i]) / framesPerMs;
    if (isFinite(ms) && ms > 0 && ms < recordedMs) times.push(ms);
  }
  times.sort(function (a, b) { return a - b; });

  // Leave room for a full slice on both sides of each cut.
  sliceBoundsMs = [0];
  for (i = 0; i < times.length; i++) {
    ms = times[i];
    if (ms - sliceBoundsMs[sliceBoundsMs.length - 1] < MIN_SLICE_MS) continue;
    if (recordedMs - ms < MIN_SLICE_MS) break;
    sliceBoundsMs.push(ms);
  }
  sliceBoundsMs.push(recordedMs);

  slice = 0;
  analyseSlice();
}

function analyseSlice() {
  if (slice >= sliceBoundsMs.length - 1) {
    phase = "";
    finishAnalysis();
  } else {
    phase = "shape";
    analyseShape();
  }
}

function analyseShape() {
  var framesPerMs = source.framecount() / source.length();
  var start = Math.round(sliceBoundsMs[slice] * framesPerMs);
  var end = Math.round(sliceBoundsMs[slice + 1] * framesPerMs);
  send(0, "shape", ["startframe", start]);
  send(0, "shape", ["numframes", Math.max(1, end - start)]);
  send(0, "shape", "bang");
}

function mean(values) {
  var sum = 0, count = 0;
  for (var i = 0; i < values.length; i++) {
    if (!isFinite(values[i])) continue;
    sum += Number(values[i]);
    count++;
  }
  return count ? sum / count : 0;
}

function sliceId(index) {
  return "take" + takeNumber + "_slice" + index;
}

function shapeready() {
  if (phase !== "shape") return;
  var centroid = mean(channel(shape, 1));
  var flatness = mean(channel(shape, 2));
  point.poke(1, 0, [Math.log(1 + Math.max(0, centroid)), flatness]);
  var id = sliceId(slice);
  outlet(1, ["addpoint", id, "vbs432-point"]);
  outlet(2, ["store", id, sliceBoundsMs[slice], sliceBoundsMs[slice + 1], sourceName]);
  bankIds[targetBank].push(id);
  slice++;
  nextSliceTask.schedule(0);
}

function analysisTimeout() {
  send(0, "status", "Analysis stalled / stop live and check the Max Console");
}

function finishAnalysis() {
  watchdog.cancel();
  if (!enabled) {
    phase = "";
    return;
  }

  awaitingMap = true;
  var wait = 0;
  if (activeBank && !autoPlay) {
    var age = new Date().getTime() - activeSince;
    wait = Math.max(0, holdMs - age);
  }
  publishTask.schedule(wait);
}

function publishMap() {
  if (!enabled) {
    awaitingMap = false;
    return;
  }
  // Existing trees and metadata remain usable until the new map is completely built.
  outlet(3, ["done", sliceBoundsMs.length - 1]);
}

function mapready(value) {
  if (!Number(value) || !awaitingMap) return;
  awaitingMap = false;
  if (!enabled) return;
  var now = new Date().getTime();
  if (activeBank) {
    bankFreeAt[activeBank] = Math.max(bankFreeAt[activeBank], now + RELEASE_MARGIN_MS);
  }
  activeBank = targetBank;
  activeSince = now;

  if (autoPlay) {
    autoPlay = false;
    send(0, "playrequest", 1);
  }
  scheduleCapture();
}

// Reserve the bank using the hold time in effect when the fragment started.
function played(start, end, bufferName) {
  var bank = String(bufferName).slice(-1);
  if (bank !== "a" && bank !== "b") return;

  var duration = Math.max(Number(end) - Number(start), sustainMs, MIN_SLICE_MS);
  var releaseAt = new Date().getTime() + duration + RELEASE_MARGIN_MS;
  bankFreeAt[bank] = Math.max(bankFreeAt[bank], releaseAt);
}

// Keep a copy of the plotted points so touch updates can skip the Dict lookup.
var samplePoints = [];
var sampleX = 0.5;
var sampleY = 0.5;
var sampleRadius = 0.2025;
var sampleOccupied = -1;

function samplemap(kind, name) {
  samplePoints = [];
  try {
    var data = JSON.parse(new Dict(name || kind).stringify()).data || {};
    for (var id in data) {
      if (!data.hasOwnProperty(id)) continue;
      var p = data[id];
      if (p && p.length >= 2 && isFinite(p[0]) && isFinite(p[1])) {
        samplePoints.push([Number(p[0]), Number(p[1])]);
      }
    }
  } catch (e) {
    // A cleared map must also silence the sample layer.
    samplePoints = [];
  }
  updateSampleOccupancy();
}

function sampleposition(x, y) {
  if (!isFinite(Number(x)) || !isFinite(Number(y))) return;
  sampleX = Math.max(0, Math.min(1, Number(x)));
  sampleY = Math.max(0, Math.min(1, Number(y)));
  updateSampleOccupancy();
}

function sampleradius(value) {
  if (!isFinite(Number(value))) return;
  sampleRadius = Math.max(0, Number(value));
  updateSampleOccupancy();
}

function updateSampleOccupancy() {
  var occupied = 0;
  var squaredRadius = sampleRadius * sampleRadius;

  for (var i = 0; i < samplePoints.length; i++) {
    var dx = samplePoints[i][0] - sampleX;
    var dy = samplePoints[i][1] - sampleY;
    if (dx * dx + dy * dy <= squaredRadius + 1e-12) {
      occupied = 1;
      break;
    }
  }

  if (occupied === sampleOccupied) return;
  sampleOccupied = occupied;
  messnamed("vbs432-radius-has-fragment", occupied);
}

updateSampleOccupancy();
