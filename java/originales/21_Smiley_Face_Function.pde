void drawSmileyFace(float x, float y, float size) {
  pushMatrix();
  translate(x, y);
  
  // Ojos
  fill(0);
  ellipse(-15, -10, 10, 10);  // Ojo izquierdo
  ellipse(15, -10, 10, 10);   // Ojo derecho
  
  // Sonrisa
  noFill();
  stroke(0);
  strokeWeight(3);
  beginShape();
  vertex(-20, 10);
  bezierVertex(-10, 20, 10, 20, 20, 10);
  endShape();
  
  // Restaurar el peso de línea
  strokeWeight(1);
  popMatrix();
}
