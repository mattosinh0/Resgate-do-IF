class Bossricardo extends Inimigo
{
  final int PARADO = 1;
  final int ATACANDO = 2;
  final int PULANDO = 3;
  int acao;
  Timer timerAcao;
  ArrayList<BolaDeFogo> tiros;

  public Bossricardo(float xini, float yini, int lar, int alt, int margemx, int margemy, String arq)
  {
     super(xini, yini, lar, alt, margemx, margemy, arq);
     acao = PARADO;
     timerAcao = new Timer(3000);
     tiros = new ArrayList<BolaDeFogo>();
  }
  
  void movimentaY()
  {
    vy += g;
    y += vy;

    // Colisão vertical com o cenário (igual ao Inimigo)
    if (colidiuCenario(colisao)) {
      boolean baixo = false;
      if (vy > 0) baixo = true;
      
      while (colidiuCenario(colisao)) {      
        if (baixo) {
          y = (y - (floor(y + alt) % (colisao.tAlt)));
        } else {
          y = y + (colisao.tAlt - y % colisao.tAlt);
        }
        vy = 0;
      }
    }
  }
  
  void atira()
  {
    tiros.add(new BolaDeFogo(x,y,p.x,p.y));
  }
  
  void movimenta(Personagem alvo)
  {
    switch(acao)
    {
      case PARADO:
        movimentaY();
        if(dist(x, y, alvo.x, alvo.y) < 300)
        {
          acao = ATACANDO;
          timerAcao = new Timer(3000);
        }
      break;
      
      case ATACANDO:
        atira();
        if(dist(x, y, alvo.x, alvo.y) >= 300)
          acao = PARADO;
        if(timerAcao.disparou())
        {
          acao = PULANDO;
          timerAcao = new Timer(2000);
        }
      break;
      
      case PULANDO:
        movimentaY();
        decidePulo();
        if(timerAcao.disparou())
        {
          acao = PARADO;
        }
      break;
    }
    for(BolaDeFogo b: tiros)
    {
      b.movimenta();
    }
  }
  
  void decidePulo()
  {
    // Pula igual um maluco
    if (vy == 0) {
      vy = intensidadePulo; // Usa mesma força do jogador
    }
  }
  
  void persegue(Personagem alvo) {
    // Gravidade e movimento vertical
    vy += g;
    y += vy;

    if (colidiuCenario(colisao)) {
      boolean baixo = false;
      if (vy > 0) baixo = true;
      
      while (colidiuCenario(colisao)) {      
        if (baixo) {
          y = (y - (floor(y + alt) % (colisao.tAlt)));
        } else {
          y = y + (colisao.tAlt - y % colisao.tAlt);
        }
        vy = 0;
      }
    }

    // Perseguir jogador no eixo X
    boolean movendoDir = false;
    boolean movendoEsq = false;

    if (alvo.x + alvo.lar / 2 > x + lar / 2) {
      x += speed;
      direcao = 0;
      movendoDir = true;
    } else if (alvo.x + alvo.lar / 2 < x + lar / 2) {
      x -= speed;
      direcao = 1;
      movendoEsq = true;
    }

    // Colisão horizontal com o cenário
    if (colidiuCenario(colisao)) {
      if (movendoDir) {
        x = x - (x + lar) % colisao.tLar;
      } else if (movendoEsq) {
        x = (int(x) / colisao.tLar + 1) * colisao.tLar;
      }
    }

    // Tentar subir se jogador estiver acima e houver espaço
    if (alvo.y + alvo.alt < y && timerPulo.disparou()) {
      if (vy == 0) {
        vy = intensidadePulo;
        timerPulo = new Timer(2000);
      }
    }
  }
  
    void desenha() {
    c++;
    if (c % 8 == 0) {
      quadro = quadro + 1;
      if (quadro > 3) quadro = 0;
    }
    
    if (direcao == 0) {
      image(sprites[1][quadro], x - cameraX, y - cameraY);
    } else {
      image(sprites[2][quadro], x - cameraX, y - cameraY);
    }
    
    for(BolaDeFogo b: tiros)
    {
      b.desenha();
    }
    // rect(x - cameraX, y - cameraY, lar, alt);
  }
}
