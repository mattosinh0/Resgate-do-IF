class Inimigo {
  float x, y; // posição
  float vx, vy; // velocidade
  int lar, alt; // largura e altura
  float speed = 3; // velocidade horizontal do inimigo
  PImage imagem;
  PImage[][] sprites;
  int quadro;
  int c; // solução temporaria
  int direcaoimagem;
  int mx, my; // margem x e y
  boolean atacando;
  int direcao; // 0 direita, 1 esquerda
  int intensidadePulo;
  Timer timerPulo;

  public Inimigo(float xini, float yini, int lar, int alt, int margemx, int margemy, String arq) {
    this.lar = lar;
    this.alt = alt;
    timerPulo = new Timer(2000);
    mx = margemx;
    my = margemy;
    x = xini;
    y = yini;
    vx = speed;
    vy = 0;
    imagem = loadImage(arq);
    sprites = new PImage[3][4];
    quadro = 0;
    c = 0;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 4; j++) {
        sprites[i][j] = imagem.get(j * 128, i * 128, 128, 128);
      }
    }
    direcao = 1;
    intensidadePulo = -20;
  }

  // Método de colisão com o cenário igual ao do Personagem
  boolean colidiuCenario(Camada colisao) {
    int xi, xf, yi, yf;
    
    xi = int(x) / colisao.tLar;
    xf = int(x + lar - 1) / colisao.tLar;
    yi = int(y) / colisao.tAlt;
    yf = int(y + alt - 1) / colisao.tAlt;
    
    if (xi < 0) xi = 0;
    if (xi > colisao.lar - 1) xi = colisao.lar - 1;
    if (xf < 0) xf = 0;
    if (xf > colisao.lar - 1) xf = colisao.lar - 1;
    
    if (yi < 0) yi = 0;
    if (yi > colisao.alt - 1) yi = colisao.alt - 1;
    if (yf < 0) yf = 0;
    if (yf > colisao.alt - 1) yf = colisao.alt - 1;
    
    for (int i = xi; i <= xf; i++) {
      for (int j = yi; j <= yf; j++) {
        if (colisao.get(j, i) != -1) return true;
      }
    }
    return false;
  }

  void movimenta(Personagem alvo) { // alvo é o jogador
    // Tratamento em y (MRUV - Gravidade)
    vy += g;
    y += vy;
    
    boolean estaNoChao = false;

    // Colisão vertical com o cenário
    if (colidiuCenario(colisao)) {
      boolean baixo = false;
      if (vy > 0) baixo = true;
      
      while (colidiuCenario(colisao)) {      
        if (baixo) {
          y = (y - (floor(y + alt) % (colisao.tAlt)));
          estaNoChao = true;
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

    // Tentar subir se jogador estiver acima e o timer permitir
    if (alvo.y + alvo.alt < y && timerPulo.disparou()) {
      // Pular apenas se estiver no chão
      if (estaNoChao || vy == 0) {
        vy = intensidadePulo; // Usa mesma força do jogador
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
    
    // rect(x - cameraX, y - cameraY, lar, alt);
  }
  
  boolean atingido(float gx, float gy, float glar, float galt) {
    float ax = x;
    float bx = x + lar;
    float cx = gx;
    float dx = gx + glar;

    float ay = y;
    float by = y + alt;
    float cy = gy;
    float dy = gy + galt;

    return ax < dx && cx < bx && ay < dy && cy < by;
  }

  boolean colidiu(Personagem p) {
    float ax = x;
    float bx = x + lar;
    float cx = p.x;
    float dx = p.x + p.lar;

    float ay = y;
    float by = y + alt;
    float cy = p.y;
    float dy = p.y + p.alt;

    return ax < dx && cx < bx && ay < dy && cy < by;
  }
}
