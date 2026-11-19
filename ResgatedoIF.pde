float g; //gravidade

float cameraX, cameraY;
int margemde=400;
int margemcb=150;
int estado;
int fase;
int repeticoes = 3;
String arquivo;
Personagem p;
Bloco b;
ArrayList<Inimigo> inimigos;
ArrayList<Moeda> moedas;
ArrayList<Bloco> blocos;
int timer;
PImage cenarioinicial;
PImage tiles;
PImage telaescolha;

Camada fundo;
Camada colisao;
Camada frente;

void setup()
{
  size(1024, 768);
  estado=1;
  cenarioinicial = loadImage("telainicial.png");
  telaescolha = loadImage("escolha.png");
  carregarSons();
}

void keyPressed() {
  // Troca da Tela Inicial (estado 1) para a Configuração do Jogo (estado 2) ao apertar ENTER
  if (estado == 1 && (key == ENTER || key == RETURN)) {   
    estado = 2;
  }
  if (estado == 2){
   if(key == 'x' || key == 'X'){
    arquivo = "Williammaior.png";
    estado = 3;
   }
   if(key == 'z' || key == 'Z'){
    arquivo = "gavioli.png";
    estado = 3;
   }
   if(key == 'c' || key == 'C'){
    arquivo = "mattoso.png";
    estado = 3;
   }
  }
  // Comandos durante o jogo (só aciona p.ataque e pulo se o personagem já foi instanciado)
  if(estado==5 || estado==7)
  {
    if (p != null) {
      if (key == ' ') p.ataque();
      if (key == CODED) {
        if (keyCode == LEFT)  p.esq = true;
        if (keyCode == RIGHT) p.dir = true;
        if (keyCode == UP)    p.pular();
      }
    }
  }

  // Reiniciar o jogo a partir das telas de vitória/derrota
  if ((estado == 5) && (key == 'r' || key == 'R')) {
    estado = 3; 
    Fase1_Setup();
  }
  
  if((estado == 6) && (key == 'r' || key == 'R')){
    estado = 1; 
  }
}

void keyReleased() {
  if (p != null && key == CODED) {
    if (keyCode == LEFT)  p.esq = false;
    if (keyCode == RIGHT) p.dir = false;
  }
}
  
void draw()
{
  atualizarSons();
  switch(estado)
  {
    case 1:
      telaInicial();
    break;
    
    case 2:
      telaEscolha();
    break;
    
    case 3:
      telaGameOver(); // Tela de derrota
     break;
      
    case 4:
      tutorialsetup();
    break;
    
    case 5:
      fase_tutorial();
    break;
    
    case 6:
      Fase1_Setup(); // Chama a função que CONFIGURA a fase 1 (roda 1 vez)
      estado = 7;    // Muda para o estado 2 para começar o jogo
      break;
      
    case 7:
       Fase1_Jogo();
      break;
      
  }
}
void telaEscolha(){
   if (telaescolha != null) {
    image(telaescolha, 0, 0, width, height); // Desenha a imagem cobrindo toda a tela
  } else {
    background(20, 20, 30); 
  } 
}

void telaVitoria() {
  background(100, 100, 100); // Fundo verde
  fill(255);
  textSize(50);
  textAlign(CENTER, CENTER);
  text("PRÓXIMA FASE EM CONSTRUÇÃO!", width/2, height/2 - 50);
  textSize(20);
  text("Você passou da primeira fase!", width/2, height/2 + 20);
  text("Pressione 'R' para jogar novamente", width/2, height/2 + 70);
}

void telaGameOver() {
  background(100, 0, 0); // Fundo vermelho
  fill(255);
  textSize(50);
  textAlign(CENTER, CENTER);
  text("GAME OVER", width/2, height/2 - 50);
  textSize(20);
  //text("Os zumbis te alcançaram...", width/2, height/2 + 20);
  text("Pressione 'R' para tentar de novo", width/2, height/2 + 70);
}

// CENARIO 1/2
// ADICIONAR PARTE DE ATAQUE 1/2
// SISTEMA DE DANO E VIDA
// ADICIONAR SOM
// NAO PERMITIR INIMIGOS OCUPANDO MESMO ESPAÇO
// PROGRAMAR BOSS RICARDO
