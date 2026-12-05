class Bullet extends Floater {

  public Bullet(Spaceship Shipy) {
    corners = 0;

    myCenterX = Shipy.getCenterX();
    myCenterY = Shipy.getCenterY();

    myXspeed = Shipy.getXspeed();
    myYspeed = Shipy.getYspeed();

    myPointDirection = Shipy.getPointDirection();

    accelerate(6.0);

    myColor = color(255, 255, 255);
  }

  public void show() {
    fill(255);
    noStroke();
    ellipse((float)myCenterX, (float)myCenterY, 8, 8);
  }
  
  public double getCenterX() {
    return myCenterX;
  }
  
  public double getCenterY() {
    return myCenterY;
  }
}
