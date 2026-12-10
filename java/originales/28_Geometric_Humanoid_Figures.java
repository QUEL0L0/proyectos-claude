float angle;
boolean posture1Visible = false;
boolean posture2Visible = false;

void setup() {
  size(800, 800);
  smooth();
  background(#F2E19A);
  strokeWeight(2);
}

void draw() {
  // Calculate rotation angle based on mouse position
  angle = atan2(mouseY - height / 2, mouseX - width / 2);

  // Clear background
  background(#F2E19A);

  // Outer geometric frame
  noFill();
  stroke(0, 100);
  
  // Geometric outer shapes
  rect(width/2 - 200, height/2 - 200, 400, 400);
  ellipse(width / 2, height / 2, 550, 550);

  // Character transformations
  pushMatrix();
  translate(width / 2, height / 2);
  rotate(angle);

  // Draw postures conditionally
  if (posture1Visible) {
    drawGeometricHumanoid1();
  }
  
  if (posture2Visible) {
    drawGeometricHumanoid2();
  }

  popMatrix();
}

void drawGeometricHumanoid1() {
  pushMatrix();
  noStroke();
  
  // Base color with transparency
  fill(#8E44AD, 150);
  
  // Geometric body components
  // Torso as a triangle
  beginShape();
  vertex(0, -100);
  vertex(-50, 50);
  vertex(50, 50);
  endShape(CLOSE);
  
  // Head as a diamond
  pushMatrix();
  translate(0, -150);
  rotate(PI/4);
  rectMode(CENTER);
  fill(#3498DB, 200);
  rect(0, 0, 60, 60);
  popMatrix();
  
  // Arms as angular lines
  fill(#E74C3C, 180);
  pushMatrix();
  rotate(PI/4);
  rect(70, 0, 100, 20);
  popMatrix();
  
  pushMatrix();
  rotate(-PI/4);
  rect(-70, 0, 100, 20);
  popMatrix();
  
  // Legs as parallelograms
  fill(#2ECC71, 180);
  pushMatrix();
  translate(-25, 120);
  rotate(PI/6);
  quad(-20, 0, 20, 0, 40, 100, -40, 100);
  popMatrix();
  
  pushMatrix();
  translate(25, 120);
  rotate(-PI/6);
  quad(-20, 0, 20, 0, 40, 100, -40, 100);
  popMatrix();
  
  popMatrix();
}

void drawGeometricHumanoid2() {
  pushMatrix();
  noStroke();
  
  // Torso as an irregular polygon
  fill(#8E44AD, 150);
  beginShape();
  vertex(0, -100);
  vertex(-60, -50);
  vertex(-40, 50);
  vertex(40, 50);
  vertex(60, -50);
  endShape(CLOSE);
  
  // Head as a hexagon
  pushMatrix();
  translate(0, -150);
  fill(#3498DB, 200);
  beginShape();
  for (int i = 0; i < 6; i++) {
    float angle = TWO_PI / 6 * i;
    vertex(cos(angle) * 40, sin(angle) * 40);
  }
  endShape(CLOSE);
  popMatrix();
  
  // Arms with dynamic angles
  fill(#E74C3C, 180);
  pushMatrix();
  rotate(PI/3);
  rect(70, 0, 120, 15);
  popMatrix();
  
  pushMatrix();
  rotate(-PI/3);
  rect(-70, 0, 120, 15);
  popMatrix();
  
  // Legs with complex geometry
  fill(#2ECC71, 180);
  pushMatrix();
  translate(-40, 120);
  rotate(PI/4);
  beginShape();
  vertex(-25, 0);
  vertex(25, 0);
  vertex(40, 120);
  vertex(-40, 120);
  endShape(CLOSE);
  popMatrix();
  
  pushMatrix();
  translate(40, 120);
  rotate(-PI/4);
  beginShape();
  vertex(-25, 0);
  vertex(25, 0);
  vertex(40, 120);
  vertex(-40, 120);
  endShape(CLOSE);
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
