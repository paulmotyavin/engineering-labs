#include <Arduino.h>

#define pinX    A1  // ось X джойстика

void setup() {
  Serial.begin(115200);
  
  pinMode(pinX, INPUT);
  
}
 
void loop() {
    int X = analogRead(pinX); 
    Serial.println(X);   
}
