class ZumbiRonaldo extends Inimigo {
  
  private float direcaoX = -1;
  private float ultimoX;
  private int contadorPreso = 0;

  public ZumbiRonaldo(float xini, float yini, int lar, int alt, int margemx, int margemy, String arq) {
    super(xini, yini, lar, alt, margemx, margemy, arq);    
    intensidadePulo = -1;
    ultimoX = xini;
  }
  
  void movimenta(Personagem alvo) {
    
    // 1. Tratamento vertical (Gravidade)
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
          estaNoChao = true; // Confirmamos que ele está tocando o chão
        } else {
          y = y + (colisao.tAlt - y % colisao.tAlt);
        }
        vy = 0;
      }
    }

    // 2. Movimento horizontal
    float movX = 2 * speed * direcaoX;
    x += movX;
    
    if (direcaoX > 0) {
      direcaoimagem = 1; // direita
      direcao = 0;
    } else {
      direcaoimagem = -1; // esquerda
      direcao = 1;
    }

    // 3. Colisão horizontal com o cenário
    boolean colidiuHorizontal = false;
    if (colidiuCenario(colisao)) {
      colidiuHorizontal = true;
      
      print(direcaoX);
      //if(colidiuHorizontal)direcaoX *= -1; // Inverte a direção se ficar preso por muito tempo
      // Corrige a posição de acordo com a direção que ele está andando
     
      if (direcaoX > 0) {
        x = x - (x + lar) % colisao.tLar;
      } else {
        x = (int(x) / colisao.tLar + 1) * colisao.tLar;
      }
      direcaoX*=-1;
    }

    // 4. Se colidiu horizontalmente e estiver no chão, ele pula o obstáculo
    if (colidiuHorizontal && estaNoChao) {
      vy = intensidadePulo;
    }

    // 5. Detecção de zumbi preso (se travou em alguma quina)
    /*
    if (Math.abs(x - ultimoX) < 0.1f && estaNoChao) {
      contadorPreso++;

      if (contadorPreso > 100) { 
        direcaoX *= -1; // Inverte a direção se ficar preso por muito tempo
        contadorPreso = 0;
      }
    } else {
      contadorPreso = 0;
    }*/
    
    ultimoX = x;
    
    
  }
  
}
