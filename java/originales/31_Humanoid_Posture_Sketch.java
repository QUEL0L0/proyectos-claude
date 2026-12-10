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

// Posture 1: Standing man with closed arms and legs
void drawPosture1() {
  pushMatrix();
  fill(#CEB3B3, 70);
  
  // Torso
  rect(0, -25, 70, 160);
  
  // Head
  ellipse(0, -137, 70, 65);
  
  // Legs
  rect(-15, 105, 35, 100); // Left
  rect(15, 105, 35, 100); // Right
  
  // Lower legs
  rect(-15, 195, 31, 80); // Left
  rect(15, 195, 31, 80); // Right
  
  // Feet
  quad(-29, 130, -31, 150, 4, 150, -14, 128);
  quad(9, 130, 12, 150, 62, 150, 44, 128);
  
  // Shoulders, arms, and hands
  rect(35, -105, 45, 26); // Right shoulder
  rect(-35, -105, -45, 26); // Left shoulder
  rect(80, -104, 80, 25); // Right arm
  rect(-80, -104, 80, 25); // Left arm
  quad(160, -103, 160, -78, 195, -82, 200, -105); // Right hand
  quad(-80, -103, -80, -78, -110, -82, -120, -105); // Left hand
  
  popMatrix();
}

// Posture 2: Man with raised arms and open legs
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
  
  // Transformations for tilted left lower leg
  pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-15, 190, 35, 80); // Left lower leg tilted
  popMatrix();
  
  // Transformations for tilted right leg
  pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(-30));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-10, 100, 35, 100); // Right leg tilted
  popMatrix();
  
  // Transformations for tilted right lower leg
  pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(-20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(15, 190, 35, 80); // Right lower leg tilted
  popMatrix();
  
   // Transformations for tilted right foot
  pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(-20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(19, 240, 50, 20); // Right foot tilted
  popMatrix();
  
   // Transformations for tilted left foot
  pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(20));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-19, 240, 50, 20); // Left foot tilted
  popMatrix();
  
  // Transformations for tilted right arm
   pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(70));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-85, -115, 20, 140); // Right arm tilted
  popMatrix();
  
  // Transformations for tilted left arm
   pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(-70));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(85, -115, 20, 140); // Left arm tilted
  popMatrix();
  
  // Transformations for tilted left hand
   pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(-60));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(50, -220, 20, 45); // Left hand tilted
  popMatrix();
  
  // Transformations for tilted right hand
   pushMatrix();
  translate(0, 0);  // Move origin to center
  rotate(radians(60));
  rectMode(CENTER);
  
  fill(#CEB3B3, 50);
  rect(-50, -220, 20, 45); // Right hand tilted
  popMatrix();
  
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
