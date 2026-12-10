float angle;
boolean posture1Visible = false;
boolean posture2Visible = false;

void setup() {
  size(800, 800);
  smooth(8);
  background(#F2E19A);
  strokeWeight(1.5);
}

void draw() {
  // Realistic angle calculation
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Background with subtle texture
  background(#F2E19A);
  noStroke();
  for (int i = 0; i < width; i += 10) {
    for (int j = 0; j < height; j += 10) {
      fill(#F2E19A, random(10, 30));
      rect(i, j, 5, 5);
    }
  }

  // Realistic boundary indicators
  noFill();
  stroke(100, 50);
  ellipse(width / 2, height / 2, 550, 550);
  rect(width/2 - 200, height/2 - 200, 400, 420);

  // Figure transformations
  pushMatrix();
  translate(width / 2, height / 2);
  rotate(angle);

  // Conditional posture rendering
  if (posture1Visible) {
    drawRealisticPosture1();
  }
  
  if (posture2Visible) {
    drawRealisticPosture2();
  }

  popMatrix();
}

void drawRealisticPosture1() {
  pushMatrix();
  // Realistic skin tone with shading
  fill(#D2B48C, 230);
  
  // More nuanced body proportions
  strokeWeight(1);
  
  // Torso with subtle curvature
  beginShape();
  vertex(-35, -25);
  bezierVertex(-35, -50, 35, -50, 35, -25);
  vertex(35, 135);
  vertex(-35, 135);
  endShape(CLOSE);
  
  // Head with more natural shape
  noStroke();
  ellipse(0, -137, 70, 65);
  
  // Leg rendering with anatomical details
  // Upper legs
  pushMatrix();
  rotate(radians(2));
  rect(-25, 135, 25, 100);
  rect(0, 135, 25, 100);
  popMatrix();
  
  // Lower legs with knee angle
  pushMatrix();
  translate(-15, 235);
  rotate(radians(5));
  rect(0, 0, 25, 80);
  popMatrix();
  
  pushMatrix();
  translate(15, 235);
  rotate(radians(-5));
  rect(0, 0, 25, 80);
  popMatrix();
  
  // Feet with arch and heel
  fill(#8B4513);
  quad(-29, 310, -10, 320, 10, 320, 29, 310);
  
  // Shoulder and arm rendering
  fill(#D2B48C, 230);
  rect(-55, -105, 25, 40);  // Left shoulder
  rect(30, -105, 25, 40);   // Right shoulder
  
  // Arm segments
  rect(-80, -65, 60, 20);   // Left upper arm
  rect(20, -65, 60, 20);    // Right upper arm
  
  // Forearms
  rect(-110, -45, 50, 20);  // Left forearm
  rect(60, -45, 50, 20);    // Right forearm
  
  // Hands with basic shaping
  fill(#8B4513);
  quad(-130, -25, -110, -10, -90, 0, -110, -25);
  quad(80, -25, 100, -10, 120, 0, 100, -25);
  
  popMatrix();
}

void drawRealisticPosture2() {
  pushMatrix();
  // Realistic skin tone
  fill(#D2B48C, 230);
  
  // Torso with dynamic pose
  beginShape();
  vertex(-35, -25);
  bezierVertex(-50, -50, 50, -50, 35, -25);
  vertex(35, 135);
  vertex(-35, 135);
  endShape(CLOSE);
  
  // Head rotation
  pushMatrix();
  translate(0, -137);
  rotate(radians(10));
  ellipse(0, 0, 70, 65);
  popMatrix();
  
  // Dynamic leg positioning
  pushMatrix();
  translate(-15, 235);
  rotate(radians(30));
  rect(0, 0, 25, 100);
  popMatrix();
  
  pushMatrix();
  translate(15, 235);
  rotate(radians(-30));
  rect(0, 0, 25, 100);
  popMatrix();
  
  // Lower leg segments
  pushMatrix();
  translate(-15, 335);
  rotate(radians(20));
  rect(0, 0, 25, 80);
  popMatrix();
  
  pushMatrix();
  translate(15, 335);
  rotate(radians(-20));
  rect(0, 0, 25, 80);
  popMatrix();
  
  // Feet in dynamic pose
  fill(#8B4513);
  pushMatrix();
  translate(-15, 415);
  rotate(radians(20));
  quad(-29, 0, -10, 10, 10, 10, 29, 0);
  popMatrix();
  
  pushMatrix();
  translate(15, 415);
  rotate(radians(-20));
  quad(-29, 0, -10, 10, 10, 10, 29, 0);
  popMatrix();
  
  // Arms in raised position
  fill(#D2B48C, 230);
  pushMatrix();
  translate(-55, -65);
  rotate(radians(70));
  rect(0, 0, 25, 100);
  popMatrix();
  
  pushMatrix();
  translate(55, -65);
  rotate(radians(-70));
  rect(0, 0, 25, 100);
  popMatrix();
  
  // Forearms
  pushMatrix();
  translate(-105, 35);
  rotate(radians(60));
  rect(0, 0, 20, 80);
  popMatrix();
  
  pushMatrix();
  translate(105, 35);
  rotate(radians(-60));
  rect(0, 0, 20, 80);
  popMatrix();
  
  // Hands
  fill(#8B4513);
  pushMatrix();
  translate(-145, 95);
  rotate(radians(60));
  quad(-20, 0, 0, 20, 20, 0, 0, -20);
  popMatrix();
  
  pushMatrix();
  translate(145, 95);
  rotate(radians(-60));
  quad(-20, 0, 0, 20, 20, 0, 0, -20);
  popMatrix();
  
  popMatrix();
}

void keyPressed() {
  if (key == '1') {
    posture1Visible = !posture1Visible;
    posture2Visible = false;
  } else if (key == '2') {
    posture2Visible = !posture2Visible;
    posture1Visible = false;
  } else if (key == '3') {
    posture1Visible = !posture1Visible;
    posture2Visible = !posture2Visible;
  }
}
