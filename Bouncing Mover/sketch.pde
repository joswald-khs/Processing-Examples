Mover[] movers;
int N = 30;

void setup() {
  size(800,800);
  movers = new Mover[N];
  for( int i = 0; i < N; i++ ) {
    movers[i] = new Mover();
  }
  ellipseMode(RADIUS);
}

void draw() {
  background(100);
  for( Mover m : movers ) {
    m.update();
    m.draw();
  }
  
  for( int i = 0; i < movers.length; i++ ) {
    Mover a = movers[i];
    for( int j = i + 1; j < movers.length; j++ ) {
      Mover b = movers[j];
      if( a.collidedWith(b) ) {
        a.bounceOff(b);
      }
    }
  }
}
