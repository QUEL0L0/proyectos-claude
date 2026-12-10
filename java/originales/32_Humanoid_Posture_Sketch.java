float angle;
boolean posture1Visible = false; // Controls visibility of posture 1
boolean posture2Visible = false; // Controls visibility of posture 2

void setup() {
  size(600, 600);
  background(#F2E19A);
}

void draw() {
  // Calculate rotation angle based on mouse position
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Clear background
  background(#F2E19A);

  // Outer square
  noFill();
  stroke(0);
  rect(width/2 - 00, height/2 - -40, 400, 420); 

  // Outer circle
  ellipse(width / 2, height / 2, 500, 500);

  // Transformations to rotate entire character
  pushMatrix();
  translate(width / 2, height / 2);
  rotate(angle);

  // Draw posture 1 if visible
  if (posture1Visible) {
    drawPosture1();
  }
  
  // Draw posture 2 if visible
  if (posture2Visible) {
    drawPosture2();
  }

  popMatrix(); // Return to original coordinate system
}

// Posture 1: Standing man with closed legs and extended arms
void drawPosture1() {
  pushMatrix();
  fill(#CEB3B3, 70);
  
  // Torso - more vertical and narrow
  rect(0, -25, 50, 160);
  
  // Head - slightly more proportional
  ellipse(0, -137, 70, 65);
  
  // Legs - closed and tight
  rect(-15, 105, 20, 150); // Left leg
  rect(15, 105, 20, 150); // Right leg
  
  // Lower legs - aligned and close
  rect(-15, 245, 20, 80); // Left lower leg
  rect(15, 245, 20, 80); // Right lower leg
  
  // Feet - aligned and compact
  quad(-25, 320, -10, 330, 10, 330, 25, 320);
  
  // Shoulders - wider stance
  rect(35, -105, 60, 26); // Right shoulder
  rect(-35, -105, -60, 26); // Left shoulder
  
  // Arms - fully extended outward
  pushMatrix();
  translate(95, -79);
  rotate(radians(90)); // Extended horizontally
  rect(0, 0, 80, 25); // Right arm
  popMatrix();
  
  pushMatrix();
  translate(-95, -79);
  rotate(radians(-90)); // Extended horizontally
  rect(0, 0, 80, 25); // Left arm
  popMatrix();
  
  // Hands - flat and extended
  quad(175, -90, 200, -80, 210, -60, 185, -70); // Right hand
  quad(-175, -90, -200, -80, -210, -60, -185, -70); // Left hand
  
  popMatrix();
}

// Posture 2 remains the same as in your original code
void drawPosture2() {
  pushMatrix();
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Head
  ellipse(0, -137, 70, 65);
  
  // Transformations for tilted left leg
  pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(30));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(10, 100, 35, 100); // Left leg tilted
  popMatrix();
  
  // [Rest of the original Posture 2 code remains the same]
  // ... (previous implementation)
  
  popMatrix();
}

// Detect key presses to toggle between postures
void keyPressed() {
  if (key == '1') {
    posture1Visible = !posture1Visible;
    posture2Visible = false; // Turn off other posture when activating this
  } else if (key == '2') {
    posture2Visible = !posture2Visible;
    posture1Visible = false; // Turn off other posture when activating this
  } else if (key == '3') {
    posture1Visible = !posture1Visible;
    posture2Visible = !posture2Visible;
  }
}
