void drawSmileyFace(float x, float y, float size) {
  pushMatrix();
  translate(x, y);
  
  // Color base de la cara
  fill(#FFE4B5);  // Tono de piel melocotón claro
  
  // Sombras suaves
  noStroke();
  
  // Sombra lateral izquierda
  fill(#FFC78E, 50);
  ellipse(0, 0, size, size);
  
  // Sombra de profundidad
  fill(#FFA07A, 30);
  ellipse(-5, 5, size-10, size-10);
  
  // Contorno de la cara
  stroke(#8B4513);
  strokeWeight(2);
  noFill();
  ellipse(0, 0, size, size);
  
  // Ojos con sombreado
  // Blanco del ojo
  fill(255);
  ellipse(-15, -10, 20, 20);
  ellipse(15, -10, 20, 20);
  
  // Iris
  fill(#4A2C2A);
  ellipse(-15, -10, 10, 10);
  ellipse(15, -10, 10, 10);
  
  // Brillo en los ojos
  fill(255, 150);
  ellipse(-12, -13, 5, 5);
  ellipse(18, -13, 5, 5);
  
  // Sonrisa con sombreado
  noFill();
  stroke(#8B4513);
  strokeWeight(3);
  beginShape();
  vertex(-20, 10);
  bezierVertex(-10, 20, 10, 20, 20, 10);
  endShape();
  
  // Ligero sombreado en la sonrisa
  stroke(#8B4513, 100);
  strokeWeight(1);
  beginShape();
  vertex(-19, 11);
  bezierVertex(-10, 19, 9, 19, 19, 11);
  endShape();
  
  popMatrix();
}
