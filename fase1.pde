void Fase1_Setup() 
{
  cameraX=0;
  cameraY=0;
  p = new Personagem(9800,700,39,98,40,18,arquivo);
  b = new Bloco(400,400,100,50);
  
  moedas = new ArrayList<Moeda>();
 // for(int i=0; i<50; i++)
 //{
 // moedas.add(new Moeda(random(15,width-15),random(15,500)));
 //}
 // mapa
  tiles = loadImage("fase1.png");
  fundo = new Camada(325, 32, "fundo", 32, 32, tiles, 168);
  colisao = new Camada(325, 32, "colisao", 32, 32, tiles, 168);
  frente = new Camada(325, 32, "frente", 32, 32, tiles, 168);
  
  g=0.8;  
  
  blocos = new ArrayList<Bloco>();
  //blocos.add(new Bloco(-1000,height-95,4100,200));
  //blocos.add(new Bloco(60,576,165,40));
  //blocos.add(new Bloco(320,545,130,35));
  //blocos.add(new Bloco(570,576,110,40));
  //blocos.add(new Bloco(770,545,130,35));
  //blocos.add(new borda(3050,0,300,1000)); //barreira final
  //blocos.add(new borda(-100,0,100,1000)); //barreira do começo
  
  inimigos = new ArrayList<Inimigo>();
  //inimigos.add(new Inimigo(800, 350, 31, 117, 40, 20));
  inimigos.add(new ZumbiRonaldo(2000, 350, 31, 117, 40, 20,"zumbironaldomaior.png")); 
  inimigos.add(new Inimigo(2300, 150, 31, 117, 40, 20,"zumbi1maior.png"));
  inimigos.add(new Inimigo(2500, 150, 31, 117, 40, 20,"zumbimulher.png"));
  inimigos.add(new ZumbiRonaldo(6500, 350, 31, 117, 40, 20,"zumbironaldomaior.png"));
  inimigos.add(new ZumbiRonaldo(5000, 350, 31, 117, 40, 20,"zumbironaldomaior.png"));
  inimigos.add(new Inimigo(1900, 150, 31, 117, 40, 20,"zumbi1maior.png"));
  inimigos.add(new Inimigo(3000, 150, 31, 117, 40, 20,"zumbi1maior.png"));
  inimigos.add(new Inimigo(4000, 150, 31, 117, 40, 20,"zumbi1maior.png"));
  inimigos.add(new Inimigo(7000, 150, 31, 117, 40, 20,"zumbimulher.png"));
  inimigos.add(new Inimigo(7800, 150, 31, 117, 40, 20,"zumbimulher.png"));
  inimigos.add(new Inimigo(6000, 150, 31, 117, 40, 20,"zumbimulher.png"));
  inimigos.add(new Inimigo(5500, 150, 31, 117, 40, 20,"zumbimulher.png"));
  
  //inimigos.add(new Bossricardo(1900, 150, 31, 117, 40, 20,"zumbi1maior.png"));
} // Fecha a configuração aqui


// Esta função roda VÁRIAS VEZES (60 vezes por segundo) para atualizar a tela
void Fase1_Jogo() 
{
  // movimenta o jogador
  p.movimenta();
  //println("dir=" + p.dir + " esq=" + p.esq);
  
  // fundo e desenho do jogador
  background(58, 134, 255); // azul de segurança caso a imagem falhe
  //if (cenarioinicial != null) {
  //for (int i = 0; i < repeticoes; i++) {
  //  image(cenarioinicial, (i * cenarioinicial.width) - cameraX, 0 - cameraY);
  //}
  //}
  fundo.exibir(1);
  colisao.exibir(1);
    
  p.desenha();
  
  // moedas
  ArrayList<Moeda> remover = new ArrayList<Moeda>();
  for (Moeda m : moedas)
  {
    if (p.colidiu(m))
    {
      tocarSom(somMoeda);
      remover.add(m);
    }
    m.desenha();
  }
  moedas.removeAll(remover);

  // blocos
  for (Bloco b: blocos)
  {
    b.desenha();
  }

  // borda da câmera
  noFill();
  rect(margemde,margemcb,width-2*margemde,height-2*margemcb);
  
  if(p.x >=9880)
  {
    tutorialsetup();
    estado = 1; 
  }
  
  // inimigos
  for (Inimigo i : inimigos) 
  {
    i.movimenta(p);
    i.desenha();

    // encostou apanhou
    if (i.colidiu(p)) 
    {
      p.x = 300;
      p.y = 300;
      estado = 5;
    }
  }
  
  frente.exibir(1);
}
