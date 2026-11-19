class Moeda{
  float x, y; //posição
  int r; //raio 
  boolean coletou;
  
  public Moeda(float mx, float y)
  {
    x=mx;
    this.y=y;
    r=15;
    coletou=false;
  }
  
  void coletar()
  {
    coletou=true;
  }
  
  void desenha()
  {
      fill(255,255,0);
      ellipse(x-cameraX,y-cameraY,r*2,r*2);
  }
}
