class Mover {
  PVector position;
  PVector velocity;
  
  float r;
  color c;
  
  Mover() {
    position = new PVector( random(width), random(height) );
    velocity = PVector.random2D();
    r = random(5,15);
  }
  
  void update() {
    position.add(velocity);
    keepInBounds();
  }
  
  void draw() {
    circle(position.x, position.y, r);
  }
  
  void keepInBounds() {
    if( position.x - r <= 0 || position.x + r >= width ) {
      velocity.x *= -1;
    } 
    if( position.y - r <= 0 || position.y + r >= height ) {
      velocity.y *= -1;
    } 
  }
  
  void bounceOff( Mover other ) {
    PVector temp = velocity;
    velocity = other.velocity;
    other.velocity = temp;
    //velocity.x *= -1;
    //velocity.y *= -1;
    //other.velocity.x *= -1;
    //other.velocity.y *= -1;    
  }
  
  boolean collidedWith( Mover other ) {
    return position.dist( other.position ) < r + other.r;
  }
}
