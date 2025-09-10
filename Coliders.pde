// *** COLLIDER CIRCULAR ***
// Devuelve true si la distancia entre centros <= suma de radios
boolean checkCollision(Ball a, Ball b) {
  float distCenters = dist(a.x, a.y, b.x, b.y);
  return distCenters <= (a.r + b.r);
}
/*
- Colisionador circular basado en la distanciantre centros (dist) y la suma de radios.
- El momento de la colisión se detecta una sola vez y dispara la creación de partículas.
*/

// *** COLLIDER RECTANGULAR (AABB) ***
// Devuelve true si las proyecciones en X e Y se solapan
boolean checkCollisionRect(Ball a, Ball b) {
  return (abs(a.x - b.x) * 2 < (a.r*2 + b.r*2)) &&
         (abs(a.y - b.y) * 2 < (a.r*2 + b.r*2));
}
// *** COLIDER PUNTO EN CIRCULO ***
// El colisionador punto-en-círculo (pointInCircle) devuelve un valor booleano (true o false) 
//que indica si un punto dado está dentro o fuera de un círculo.

boolean pointInCircle(float px, float py, Ball b) {
  return dist(px, py, b.x, b.y) <= b.r;
}
