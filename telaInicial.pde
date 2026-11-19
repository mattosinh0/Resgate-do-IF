void telaInicial() {
  // Define o fundo com a sua imagem
  if (cenarioinicial != null) {
    image(cenarioinicial, 0, 0, width, height); // Desenha a imagem cobrindo toda a tela
  } else {
    // Fundo de segurança caso a imagem não carregue
    background(20, 20, 30); 
  }
}
