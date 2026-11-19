class BolaDeFogo 
{
  float x, y; //posição
  int r; //raio 
  PVector vel;
  public BolaDeFogo(float x, float y, float alvoX, float alvoY)
  {
    this.x=x;
    this.y=y;
    r=15;
    vel = new PVector(alvoX,alvoY);
    vel.sub(x,y);
    vel.setMag(5);
  }
  
  void movimenta()
  {
    x=x+vel.x;
    y=y+vel.y;
  }
  
  void desenha()
  {
      fill(255,255,0);
      ellipse(x-cameraX,y-cameraY,r*2,r*2);
      fill(255,0,0);
      ellipse(x-cameraX,y-cameraY,r*2-4,r*2-4);
  }
}
