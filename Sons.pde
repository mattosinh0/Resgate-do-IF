import ddf.minim.*;

AudioJogo audioJogo;
AudioPlayer somInicio, somAtaque, somMorte, somVitoria, somPulo;
AudioPlayer musicaFundo, somMoeda;
int estadoDoSom = -1;

void carregarSons() {
  audioJogo = new AudioJogo(this);
  somInicio = carregarSom("inicio.wav");
  somAtaque = carregarSom("ataque.wav");
  somMorte = carregarSom("morte.wav");
  somVitoria = carregarSom("vitoria.wav");
  somPulo = carregarSom("pulo.wav");
  musicaFundo = carregarSom("musica_fundo.wav");
  somMoeda = carregarSom("moeda.wav");
  // A musica ja tem volume suave no arquivo; reduz mais um pouco.
  if (musicaFundo != null) musicaFundo.setGain(-6);
}

AudioPlayer carregarSom(String nome) {
  return audioJogo.carregarSom(dataPath(nome));
}

void tocarSom(AudioPlayer som) {
  if (som == null) return;
  som.pause();
  som.rewind();
  som.play();
}

void pararSons() {
  AudioPlayer[] sons = {somInicio, somAtaque, somMorte, somVitoria, somPulo, musicaFundo, somMoeda};
  for (AudioPlayer som : sons) {
    if (som != null) som.pause();
  }
}

// Toca uma vez ao entrar em cada tela, sem alterar os estados do jogo.
void atualizarSons() {
  if (estado == estadoDoSom) return;
  estadoDoSom = estado;
  pararSons();
  if (estado == 1) tocarSom(somInicio);
  if (estado == 4 && musicaFundo != null) {
    musicaFundo.rewind();
    musicaFundo.loop();
  }
  if (estado == 5) tocarSom(somMorte);
  if (estado == 6) tocarSom(somVitoria);
}