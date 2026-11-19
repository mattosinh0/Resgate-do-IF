class Bloco
{
  float x,y;
  int lar,alt;
  
  public Bloco(float x, float y, int lar, int alt)
  {
    this.x=x;
    this.y=y;
    this.lar=lar;
    this.alt=alt;
  }
  
  void desenha()
  {
    
    fill(100,100,255,100);
    rect(x-cameraX,y-cameraY,lar,alt);
  }
}

class borda extends Bloco
{
  public borda(float x, float y, int lar, int alt)
  {
    super(x, y, lar, alt);
  }
}
