float angle;
boolean posture1Visible = false;
boolean posture2Visible = false;

void setup() {
  size(800, 800);
  background(#F2E19A);
  smooth(8);
  textAlign(CENTER, CENTER);
  strokeWeight(1.5);
}

void draw() {
  // Calculate rotation angle based on mouse position
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Background with subtle texture
  background(#F2E19A);
  
  // Optional grid lines inspired by Leonardo's proportional studies
  stroke(0, 20);
  for (int x = 0; x < width; x += 50) {
    line(x, 0, x, height);
  }
  for (int y = 0; y < height; y += 50) {
    line(0, y, width, y);
  }

  // Outer geometric frame
  noFill();
  stroke(0, 100);
  ellipse(width / 2, height / 2, 600, 600);
  rect(width/2 - 250, height/2 - 250, 500, 500);

  // Character transformations
  pushMatrix();
  translate(width / 2, height / 2);
  rotate(angle);

  // Draw postures conditionally
  if (posture1Visible) {
    drawVitruvianPosture1();
  }
  
  if (posture2Visible) {
    drawVitruvianPosture2();
  }

  popMatrix();

  // Instructional text
  fill(0, 150);
  textSize(12);
  text("Press 1: First Posture", width/2, height - 50);
  text("Press 2: Second Posture", width/2, height - 30);
  text("Press 3: Toggle Both Postures", width/2, height - 10);
}

void drawVitruvianPosture1() {
  pushMatrix();
  // Proportional color palette
  color skinTone = color(210, 180, 140, 230);
  color lineColor = color(0, 100);
  
  // Set drawing style
  stroke(lineColor);
  strokeWeight(1.5);
  fill(skinTone);

  // Head - perfect circle
  ellipse(0, -250, 100, 100);

  // Torso - golden ratio proportions
  beginShape();
  vertex(-75, -150);
  vertex(-75, 50);
  vertex(75, 50);
  vertex(75, -150);
  endShape(CLOSE);

  // Arms - Leonardo's proportional spread
  pushMatrix();
  rotate(PI/4);
  rect(100, 0, 30, 150);
  popMatrix();

  pushMatrix();
  rotate(-PI/4);
  rect(-100, 0, 30, 150);
  popMatrix();

  // Legs - symmetrical stance
  rect(-50, 50, 40, 200);
  rect(10, 50, 40, 200);

  // Feet - subtle angle
  pushMatrix();
  translate(-35, 250);
  rotate(radians(10));
  rect(0, 0, 50, 20);
  popMatrix();

  pushMatrix();
  translate(35, 250);
  rotate(radians(-10));
  rect(0, 0, 50, 20);
  popMatrix();

  popMatrix();
}

void drawVitruvianPosture2() {
  pushMatrix();
  // Proportional color palette
  color skinTone = color(210, 180, 140, 230);
  color lineColor = color(0, 100);
  
  // Set drawing style
  stroke(lineColor);
  strokeWeight(1.5);
  fill(skinTone);

  // Head - tilted slightly
  pushMatrix();
  rotate(radians(15));
  ellipse(0, -250, 100, 100);
  popMatrix();

  // Torso - dynamic angle
  beginShape();
  vertex(-90, -150);
  vertex(-60, 50);
  vertex(60, 50);
  vertex(90, -150);
  endShape(CLOSE);

  // Arms - extended geometric position
  pushMatrix();
  rotate(PI/2);
  rect(100, 0, 30, 200);
  popMatrix();

  pushMatrix();
  rotate(-PI/2);
  rect(-100, 0, 30, 200);
  popMatrix();

  // Legs - wide stance
  pushMatrix();
  translate(-50, 50);
  rotate(radians(30));
  rect(0, 0, 40, 200);
  popMatrix();

  pushMatrix();
  translate(50, 50);
  rotate(radians(-30));
  rect(0, 0, 40, 200);
  popMatrix();

  // Feet - angled outward
  pushMatrix();
  translate(-35, 250);
  rotate(radians(45));
  rect(0, 0, 50, 20);
  popMatrix();

  pushMatrix();
  translate(35, 250);
  rotate(radians(-45));
  rect(0, 0, 50, 20);
  popMatrix();

  popMatrix();
}

void keyPressed() {
  // Toggle postures with keys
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
