class Personagem
{
  float x, y; //posição
  float vx, vy; //velocidade
  int lar, alt; //largura e altura
  boolean esq, dir;
  int pulos;
  PImage imagem;
  PImage[][] sprites;
  int quadro;
  int c; //solução temporaria
  int direcaoimagem;
  int mx, my; //margem x e y
  boolean atacando;
  int direcao; //0 direita, 1 esquerda
  float alcancex; // hitbox da espada do personagem (ixi la ele)
  int intensidadePulo;


  public Personagem(float xini, float yini, int lar, int alt, int margemx, int margemy, String arquivo)
  {
    this.lar=lar;
    this.alt=alt;
    mx=margemx;
    my=margemy;
    x=xini;
    y=yini;
    vx=6;
    vy=0;
    pulos=0;
    imagem = loadImage(arquivo);
    sprites = new PImage[7][4];
    quadro=0;
    c=0;
    //imagem.resize();
    for(int i=0;i<7;i++)
    {
      for(int j=0;j<4;j++)
      {
        sprites[i][j] = imagem.get(j*128,i*128,128,128);
      }
    }
    direcao=1;
    intensidadePulo=-20;
  }

boolean colidiuCenario(Camada colisao){
    int xi,xf,yi,yf;
    
    xi= int(x)/colisao.tLar;
    xf= int(x+lar-1)/colisao.tLar;
    yi= int(y)/colisao.tAlt;
    yf= int(y+alt-1)/colisao.tAlt;
    
    if(xi<0)xi=0;
    if(xi>colisao.lar-1) xi=colisao.lar-1;
    if(xf<0)xf=0;
    if(xf>colisao.lar-1) xf=colisao.lar-1;
    
    if(yi<0)yi=0;
    if(yi>colisao.alt-1) yi=colisao.alt-1;
    if(yf<0)yf=0;
    if(yf>colisao.alt-1) yf=colisao.alt-1;
    
    for(int i=xi; i<=xf;i++){
      for(int j=yi; j<=yf; j++){
        if(colisao.get(j,i)!=-1) return true;
      }
    }
    return false;
  }


  void movimenta()
  {
    //tratamento em y (MRUV)
    vy=vy+g;
    y=y+vy;
    if(colidiuCenario(colisao))
    {
      boolean baixo=false;
    if(vy>0)baixo=true;
      while(colidiuCenario(colisao))
      {      
        if(baixo){
          y=(y-(floor(y+alt)%(colisao.tAlt)));
          
          //println(y);
          pulos=0;
        }
        else y=y+(colisao.tAlt-y%colisao.tAlt);
        vy=0;
      }
    }
    
    /*
    for(Bloco b: blocos)
    {
      if(colidiu(b))
      {
        if(vy>0)
        {
          y=b.y-alt;
          vy=0;
          pulos=0;  
        }
        else
        {
          vy=0;
          y=b.y+b.alt;
        }
        
      }
    }*/
    // MEXER CAMERA
    //cameraX=x-width/2+lar/2;
    //cameraY=y-height/2+alt/2;
    
    if(x-cameraX>width-margemde-lar){
       cameraX=x-(width-margemde-lar);
    }
    else if(x-cameraX<margemde)
    {
      cameraX=x-margemde;
    }
    if(y-cameraY>height-margemcb-alt){
      cameraY=y-(height-margemcb-alt);
    }
    else if(y-cameraY<margemcb)
    {
      cameraY=y-margemcb;
    }
    
    //tratamento em x (MRU)
    if (dir)
    {
      x += vx;
      direcao=0;
    }
    if (esq)
    {
      x -= vx;
      direcao=1;
    }
     if(colidiuCenario(colisao))
    { 
      if(dir) x=x-(x+lar)%colisao.tLar;
      else if(esq) x = (int(x)/colisao.tLar +1) *colisao.tLar; //x + colisao.tLar - (x+lar)%colisao.tLar;
    }
    /*
    for(Bloco b: blocos)
    {
      if(colidiu(b))
      {
        if(dir)
        {
            x=b.x-lar;
        }
        else
        {
          x=b.x+b.lar;
        }
        
      }
    }*/
  }
  
 void desenha() 
 { 
   noStroke();
   c++;
  
    if(c % 5 == 0)
    {
      quadro = quadro + 1;
      if(quadro > 3) quadro = 0;
    }
    
    // CHECAGEM DE ATAQUE !!!!!!!!
    if(timer > 0)
    {
      // ATAQUE 
      if(direcao == 0 || dir)
      {
        image(sprites[5][quadro], x - cameraX - mx, y - cameraY - my);
      }
      else
      {
        image(sprites[6][quadro], x - cameraX - mx, y - cameraY - my);
      }
      
      timer--;
    }
    
    // movimentaçao normal
    else 
    {
      if(!esq && !dir)
      {
        // parado
        image(sprites[4][3], x - cameraX - mx, y - cameraY - my);
      }
      
      // Direitinha andando e pulando
      else if(dir)
      {
        direcao = 0;
        if(pulos > 0) // Se estiver no ar (pulando ou caindo)
        {
          if(vy < 0)
          {
            image(sprites[2][quadro], x - cameraX - mx, y - cameraY - my); // Subindo
          }
          else
          {
            image(sprites[2][2], x - cameraX - mx, y - cameraY - my); // Caindo
          }
        }
        else 
        {
          image(sprites[0][quadro], x - cameraX - mx, y - cameraY - my); // Andando (com os pés no chão)
        }
      }
      
      // Esquerdinha andando e pulando
      else if(esq)
      {
        direcao = 1;
        if(pulos > 0) // Se estiver no ar (pulando ou caindo)
        {
          if(vy < 0)
          {
            image(sprites[3][quadro], x - cameraX - mx, y - cameraY - my); // Subindo
          }
          else
          {
            image(sprites[3][2], x - cameraX - mx, y - cameraY - my); // Caindo
          }
        }
        else 
        {
          image(sprites[1][quadro], x - cameraX - mx, y - cameraY - my); // Andando (com os pés no chão)
        }
      }
    }
    }

  void ataque()
  {
    tocarSom(somAtaque);
    atacando=true;
    timer=20;
    
    alcancex=lar*1.9; //hitbox do ataque em x
    
    ArrayList<Inimigo> removerInimigos = new ArrayList<Inimigo>();
    for(Inimigo i: inimigos)
    {
      if(direcao==0){
        //fill(255,255,0);
        if(i.atingido(x+lar,y,alcancex,alt))
        {
          removerInimigos.add(i);
           moedas.add(new Moeda(i.x + i.lar/4, i.y + i.alt/2));
        }
        rect(x-cameraX+lar,y-cameraY,lar,alt);
      }
      else
      {
        //fill(255,255,0);
        if(i.atingido(x-alcancex,y,alcancex,alt))
        {
          removerInimigos.add(i);
          moedas.add(new Moeda(i.x + i.lar/4, i.y + i.alt/2));
         
        }
        //rect(x-cameraX-lar,y-cameraY,lar,alt);
      }
    } 
    inimigos.removeAll(removerInimigos);
    /*
    if (inimigos.isEmpty()) 
    {
      estado = 5; // Muda para a tela de vitória
    }
    */
  }

  void pular()
  {
    if (pulos<1)
    {
      tocarSom(somPulo);
      vy=intensidadePulo;
      pulos++;
    }
  }
  boolean colidiu(Bloco b)
  {
    // A < D e C < B
    float ax,bx,cx,dx;
    float ay,by,cy,dy;
    
    ax=x;
    bx=x+lar;
    cx=b.x;
    dx=b.x+b.lar;
    
    ay=y;
    by=y+alt;
    cy=b.y;
    dy=b.y+b.alt;
    
    return ax<dx&&cx<bx&&ay<dy&&cy<by;
  }
  


  boolean colidiu(Moeda m)
  {
    float xp, yp; //coordenadas do ponto do personagem mais proximo da moeda
    if(m.x>x+lar)xp=x+lar;
    else if(m.x<x)xp=x;
    else xp=m.x;
    if(m.y>y+alt)yp=y+alt;
    else if(m.y<y)yp=y;
    else yp=m.y;
    return (dist(xp, yp, m.x, m.y)< m.r);
  }
}
