enum Dificuldade {
  facil,
  medio,
  dificil;

  String get rotulo {
    switch (this) {
      case Dificuldade.facil:
        return 'Fácil';
      case Dificuldade.medio:
        return 'Médio';
      case Dificuldade.dificil:
        return 'Difícil';
    }
  }
}

class Pergunta {
  final String enunciado;
  final Map<String, String> alternativas;
  final String respostaCorreta;
  final Dificuldade dificuldade;
  final String explicacao;

  const Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.respostaCorreta,
    required this.dificuldade,
    required this.explicacao,
  });

  String get textoRespostaCorreta =>
      '$respostaCorreta) ${alternativas[respostaCorreta]}';
}

