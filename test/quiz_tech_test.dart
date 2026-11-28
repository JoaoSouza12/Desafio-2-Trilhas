import 'package:quiz_tech/data/perguntas.dart';
import 'package:quiz_tech/models/pergunta.dart';
import 'package:quiz_tech/quiz_engine.dart';
import 'package:test/test.dart';

void main() {
  group('Validação das perguntas', () {
    test('cada nível de dificuldade possui pelo menos 5 perguntas', () {
      expect(
        obterPerguntasPorDificuldade(Dificuldade.facil).length,
        greaterThanOrEqualTo(5),
      );
      expect(
        obterPerguntasPorDificuldade(Dificuldade.medio).length,
        greaterThanOrEqualTo(5),
      );
      expect(
        obterPerguntasPorDificuldade(Dificuldade.dificil).length,
        greaterThanOrEqualTo(5),
      );
    });

    test('todas as perguntas têm 4 alternativas (A, B, C, D) e resposta válida', () {
      for (final pergunta in todasAsPerguntas) {
        expect(pergunta.alternativas.keys.toList(), equals(['A', 'B', 'C', 'D']));
        expect(
          alternativasValidas.contains(pergunta.respostaCorreta),
          isTrue,
        );
      }
    });
  });

  group('Validação de entrada do jogador', () {
    test('aceita letras maiúsculas e minúsculas com ou sem espaços', () {
      expect(alternativaValida('A'), isTrue);
      expect(alternativaValida('a'), isTrue);
      expect(alternativaValida(' b '), isTrue);
      expect(alternativaValida('C'), isTrue);
      expect(alternativaValida('d'), isTrue);
    });

    test('rejeita entradas vazias, nulas ou inválidas', () {
      expect(alternativaValida(null), isFalse);
      expect(alternativaValida(''), isFalse);
      expect(alternativaValida('   '), isFalse);
      expect(alternativaValida('E'), isFalse);
      expect(alternativaValida('1'), isFalse);
      expect(alternativaValida('AB'), isFalse);
    });

    test('normaliza resposta para maiúscula', () {
      expect(normalizarAlternativa(' a '), equals('A'));
      expect(normalizarAlternativa('d'), equals('D'));
    });
  });

  group('Mensagem de desempenho', () {
    test('inclui o nome do jogador e varia conforme acertos', () {
      final perfeito = mensagemDesempenho('Ana', 5, 5);
      final baixo = mensagemDesempenho('Ana', 1, 5);

      expect(perfeito, contains('Ana'));
      expect(baixo, contains('Ana'));
      expect(perfeito, isNot(equals(baixo)));
    });
  });
}

