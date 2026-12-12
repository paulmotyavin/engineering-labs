#include <Arduino.h>
#include <Servo.h>
#include <Stepper.h>

Servo servo;
int potValue = 0;
int servoValue = 0;
#define STEPS 32
Stepper stepper(STEPS, 8,9,10,11);
void setup() {
  servo.attach(3);
  Serial.begin(9600); 
}

void loop() {
  potValue = map(analogRead(A0), 0, 1023, 0, 180);
  Serial.println(potValue);
  servo.write(potValue);
  stepper.setSpeed(servo.read() + 200);
  stepper.step(50);
  delay(5);
  }
