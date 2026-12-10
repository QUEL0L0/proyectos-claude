void drawSmileyFace(float x, float y, float size) {
  pushMatrix();
  translate(x, y);
  
  // Base de la cara con sombreado
  fill(#CEB3B3, 90);  // Mismo tono que el cuerpo, más opaco
  ellipse(0, 0, 70, 65);
  
  // Sombra de profundidad
  fill(#CEB3B3, 40);
  ellipse(3, 3, 65, 60);
  
  // Ojos con sombreado
  fill(0, 200);
  ellipse(-15, -10, 10, 10);  // Ojo izquierdo
  ellipse(15, -10, 10, 10);   // Ojo derecho
  
  // Sombra de los ojos
  fill(0, 100);
  ellipse(-14, -9, 8, 8);
  ellipse(16, -9, 8, 8);
  
  // Sonrisa con sombreado
  noFill();
  stroke(0);
  strokeWeight(3);
  
  // Línea principal de la sonrisa
  beginShape();
  vertex(-20, 10);
  bezierVertex(-10, 20, 10, 20, 20, 10);
  endShape();
  
  // Sombra de la sonrisa
  stroke(0, 100);
  strokeWeight(2);
  beginShape();
  vertex(-19, 11);
  bezierVertex(-9, 19, 11, 19, 21, 11);
  endShape();
  
  // Restaurar el peso de línea
  strokeWeight(1);
  popMatrix();
}
