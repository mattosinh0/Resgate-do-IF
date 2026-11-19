import ddf.minim.AudioPlayer;
import ddf.minim.Minim;
import processing.core.PApplet;

// Carrega os sons pela biblioteca Minim do Processing.
public class AudioJogo {
  private final Minim minim;

  public AudioJogo(PApplet jogo) {
    minim = new Minim(jogo);
  }

  public AudioPlayer carregarSom(String caminho) {
    AudioPlayer som = minim.loadFile(caminho, 1024);
    if (som == null) {
      System.err.println("Nao foi possivel carregar o som: " + caminho);
    }
    return som;
  }
}