Ball ball1, ball2;
ArrayList<Particle> particles;
boolean exploded = false;
int modoColision = 1; // 1 = circular, 2 = rectangular, 3 =  punto-en-círculo

void setup() {
  size(900, 600);
  iniciarBolasColisionCircular();
  particles = new ArrayList<Particle>();
}

void draw() {
  background(30);

  if (modoColision == 3) {
    // Modo punto-en-círculo: bolas estáticas
    ball1.display();
    ball2.display();
  } else {
    if (!exploded) {
      ball1.update();
      ball2.update();
      ball1.display();
      ball2.display();

      boolean colision = false;
      if (modoColision == 1) {
        colision = checkCollision(ball1, ball2); // circular
      } else if (modoColision == 2) {
        colision = checkCollisionRect(ball1, ball2); // rectangular
      }

      if (colision) {
        exploded = true;
        createParticles((ball1.x + ball2.x)/2, (ball1.y + ball2.y)/2, ball1.c);
        createParticles((ball1.x + ball2.x)/2, (ball1.y + ball2.y)/2, ball2.c);
      }
    } else {
      for (int i = particles.size()-1; i >= 0; i--) {
        Particle p = particles.get(i);
        p.update();
        p.display();
        if (p.isDead()) {
          particles.remove(i);
        }
      }
    }
  }
}

void createParticles(float x, float y, color c) {
  for (int i = 0; i < 30; i++) {
    particles.add(new Particle(x, y, c));
  }
}

void keyPressed() {
  if (key == '1') {
    modoColision = 1;
    println("Modo de colisión: CIRCULAR");
    iniciarBolasColisionCircular();
    resetSimulacion();
  } else if (key == '2') {
    modoColision = 2;
    println("Modo de colisión: RECTANGULAR");
    iniciarBolasColisionRectangular();
    resetSimulacion();
  } else if (key == '3') {
    modoColision = 3;
    println("Modo de colisión: PUNTO-EN-CÍRCULO (clic para probar)");
    iniciarBolasColisionCircular();
    resetSimulacion();
  }
}

void mousePressed() {
  if (modoColision == 3) {
    if (pointInCircle(mouseX, mouseY, ball1)) {
      println("Clic dentro de Ball 1");
    }
    if (pointInCircle(mouseX, mouseY, ball2)) {
      println("Clic dentro de Ball 2");
    }
  }
}

void resetSimulacion() {
  exploded = false;
  particles.clear();
}

void iniciarBolasColisionCircular() {
  ball1 = new Ball(200, height/2, 40, color(255, 255, 0), 3, 0); // amarillo
  ball2 = new Ball(width-200, height/2, 40, color(0, 0, 255), -3, 0); // azul
}

void iniciarBolasColisionRectangular() {
  ball1 = new Ball(200, height/2, 40, color(255, 0, 0), 3, 0); // rojo
  ball2 = new Ball(width-200, height/2, 40, color(0, 255, 0), -3, 0); // verde
}
