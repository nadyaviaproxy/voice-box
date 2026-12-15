#include <Wire.h>
#include <Adafruit_TSC2007.h>

// Nano wiring: each SoftPot has a 100 kΩ pull-down. The TSC2007 uses A4/A5.
const uint8_t blendPin = A0;
const uint8_t radiusPin = A1;
const unsigned long debounceMs = 25;
const unsigned long frameIntervalMs = 25;

const uint16_t adcMax = 4095;
const uint16_t minZ1 = 8;
const int maxSampleDifference = 200;

Adafruit_TSC2007 screen;
bool screenFound = false;
unsigned long lastFrameAt = 0;

struct PanelSwitch {
  const uint8_t pin;
  uint8_t lastReading;
  uint8_t stableReading;
  unsigned long changedAt;
};

PanelSwitch monitorSwitch = {2, HIGH, HIGH, 0};
PanelSwitch samplesSwitch = {3, HIGH, HIGH, 0};

void setupSwitch(PanelSwitch &button) {
  pinMode(button.pin, INPUT_PULLUP);
  button.lastReading = digitalRead(button.pin);
  button.stableReading = button.lastReading;
  button.changedAt = millis();
}

void setup() {
  Serial.begin(115200);
  setupSwitch(monitorSwitch);
  setupSwitch(samplesSwitch);
  Wire.begin();
  screenFound = screen.begin();
}

void pollSwitch(PanelSwitch &button, unsigned long now) {
  const uint8_t reading = digitalRead(button.pin);
  if (reading != button.lastReading) {
    button.lastReading = reading;
    button.changedAt = now;
  }

  if (reading == button.stableReading || now - button.changedAt < debounceMs) return;

  button.stableReading = reading;
  if (reading == LOW) {
    // Max toggles the control on each press. Releasing the key sends nothing.
    Serial.print(F("B "));
    Serial.print(button.pin);
    Serial.write('\n');
  }
}

int readSoftPot(uint8_t pin) {
  // Let the ADC settle after switching between the two strips.
  analogRead(pin);
  delayMicroseconds(100);
  return analogRead(pin) >> 2;
}

bool validPair(uint16_t first, uint16_t second) {
  return first > 0 && first < adcMax &&
         second > 0 && second < adcMax &&
         abs(int(first) - int(second)) <= maxSampleDifference;
}

bool readPanelTouch(uint16_t &x, uint16_t &y, uint16_t &z1, uint16_t &z2) {
  z1 = screen.command(MEASURE_Z1, ADON_IRQOFF, ADC_12BIT);
  z2 = screen.command(MEASURE_Z2, ADON_IRQOFF, ADC_12BIT);
  const uint16_t x1 = screen.command(MEASURE_X, ADON_IRQOFF, ADC_12BIT);
  const uint16_t y1 = screen.command(MEASURE_Y, ADON_IRQOFF, ADC_12BIT);
  const uint16_t x2 = screen.command(MEASURE_X, ADON_IRQOFF, ADC_12BIT);
  const uint16_t y2 = screen.command(MEASURE_Y, ADON_IRQOFF, ADC_12BIT);
  screen.command(MEASURE_TEMP0, POWERDOWN_IRQON, ADC_12BIT);

  // Light drags can vary more between readings than read_touch() allows.
  if (z1 < minZ1 || z2 < z1 || z2 >= adcMax) return false;
  if (!validPair(x1, x2) || !validPair(y1, y2)) return false;

  x = (x1 + x2) / 2;
  y = (y1 + y2) / 2;
  return true;
}

void sendField(int value) {
  Serial.print(' ');
  Serial.print(value);
}

void sendSensorFrame() {
  const int blend = readSoftPot(blendPin);
  const int radius = readSoftPot(radiusPin);
  uint16_t x = 0, y = 0, z1 = 0, z2 = 0;
  const bool touched = screenFound && readPanelTouch(x, y, z1, z2);

  // Max unpacks S frames as blend, radius, panel present, touch, X, Y, Z1, Z2.
  Serial.print('S');
  sendField(blend);
  sendField(radius);
  sendField(screenFound);
  sendField(touched);
  sendField(touched ? int(x) : -1);
  sendField(touched ? int(y) : -1);
  sendField(z1);
  sendField(z2);
  Serial.write('\n');
}

void loop() {
  const unsigned long now = millis();
  pollSwitch(monitorSwitch, now);
  pollSwitch(samplesSwitch, now);

  if (now - lastFrameAt >= frameIntervalMs) {
    lastFrameAt = now;
    sendSensorFrame();
  }
}
