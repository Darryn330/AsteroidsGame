Star[] stars;
Spaceship diglet = new Spaceship();
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();
ArrayList<Bullet> bullets = new ArrayList<Bullet>();
boolean wPressed = false;
boolean aPressed = false;
boolean dPressed = false;
boolean sPressed = false;

public void setup()
{
  size(1000, 1000);

  stars = new Star[100];

  for (int i = 0; i < stars.length; i++)
    stars[i] = new Star();

  for (int i = 0; i < 10; i++) {
    asteroids.add(new Asteroid());
  }
}
public void draw()
{
  background(0, 0, 0);
  while (asteroids.size() < 10) {
    asteroids.add(new Asteroid());
  }
  
  for (int i = 0; i < bullets.size(); i++) {
    bullets.get(i).move();
    bullets.get(i).show();
  }
  
  diglet.show();
  if (wPressed)
  diglet.accelerate(1);

  if (sPressed)
    diglet.accelerate(-1);

  if (aPressed)
    diglet.turn(-3);
  
  if (dPressed)
    diglet.turn(3);
  diglet.move();

  for (int i = 0; i < stars.length; i++)
    stars[i].show();

  for (int i = 0; i < asteroids.size(); i++) {
    asteroids.get(i).move();
    asteroids.get(i).show();
  }

  for (int i = asteroids.size() - 1; i >= 0; i--) {
    Asteroid a = asteroids.get(i);

    double distance = dist(
      (float)diglet.getCenterX(),(float)diglet.getCenterY(),(float)a.getCenterX(),(float)a.getCenterY());

    if (distance < 25) {
      asteroids.remove(i);
    }
  }
  
  for (int i = bullets.size() - 1; i >= 0; i--) {
    for (int j = asteroids.size() - 1; j >= 0; j--) {
  
      Bullet b = bullets.get(i);
      Asteroid a = asteroids.get(j);
  
      double distance = dist(
        (float)b.getCenterX(),
        (float)b.getCenterY(),
        (float)a.getCenterX(),
        (float)a.getCenterY()
      );
  
      if (distance < 20) {
        bullets.remove(i);
        asteroids.remove(j);
        break;
      }
    }
   }
}

public void keyPressed() {
  if (key == 'w')
    wPressed = true;

  if (key == 's')
    sPressed = true;

  if (key == 'a')
    aPressed = true;

  if (key == 'd')
    dPressed = true;

  if (key == 'b') {
    diglet.accelerate(50);
    diglet.showRocket();
  }

  if (key == 'h'){
    diglet.hyperspace();
  }
  
  if (key == 'f')
    bullets.add(new Bullet(diglet));
  }

public void keyReleased() {
  if (key == 'w')
    wPressed = false;

  if (key == 's')
    sPressed = false;

  if (key == 'a')
    aPressed = false;

  if (key == 'd')
    dPressed = false;
}
