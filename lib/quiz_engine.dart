import 'dart:io';

import 'data/perguntas.dart';
import 'models/pergunta.dart';

const List<String> alternativasValidas = ['A', 'B', 'C', 'D'];

/// Verifica se a entrada digitada representa uma alternativa válida (A, B, C ou D).
bool alternativaValida(String? entrada) {
  if (entrada == null) {
    return false;
  }
  final normalizada = entrada.trim().toUpperCase();
  return alternativasValidas.contains(normalizada);
}

/// Normaliza a resposta do jogador para letra maiúscula sem espaços extras.
String normalizarAlternativa(String entrada) {
  return entrada.trim().toUpperCase();
}

/// Retorna uma mensagem personalizada conforme o desempenho do jogador.
String mensagemDesempenho(String nomeJogador, int acertos, int total) {
  if (total == 0) {
    return 'Nenhuma pergunta foi respondida, $nomeJogador.';
  }

  final percentual = (acertos / total) * 100;

  if (percentual == 100) {
    return 'PERFEITO, $nomeJogador! Você gabaritou o Quiz Tech! Nível sênior desbloqueado!';
  } else if (percentual >= 80) {
    return 'Excelente trabalho, $nomeJogador! Você mandou muito bem em Tecnologia e Mobile!';
  } else if (percentual >= 60) {
    return 'Bom resultado, $nomeJogador! Você já domina boa parte dos conceitos, continue evoluindo!';
  } else if (percentual >= 40) {
    return 'Nada mal, $nomeJogador! Vale revisar alguns conceitos de Dart e desenvolvimento mobile.';
  } else {
    return 'Não desanime, $nomeJogador! Todo grande dev começa errando. Tente novamente para melhorar sua pontuação!';
  }
}

void exibirBoasVindas() {
  print('======================================================');
  print('        QUIZ TECH — TECNOLOGIA, DART & MOBILE         ');
  print('======================================================');
  print('Bem-vindo(a)! Teste seus conhecimentos em programação,');
  print('Dart, desenvolvimento mobile e tecnologia em geral.');
  print('Responda digitando a letra da alternativa (A, B, C ou D).');
  print('======================================================\n');
}

String lerNomeJogador() {
  while (true) {
    stdout.write('Digite seu nome para começar: ');
    final entrada = stdin.readLineSync();

    if (entrada != null && entrada.trim().isNotEmpty) {
      return entrada.trim();
    }

    print('Por favor, digite um nome válido antes de continuar.\n');
  }
}

Dificuldade? escolherDificuldade(String nomeJogador) {
  print('\nOlá, $nomeJogador! Escolha o nível de dificuldade:');
  print('  1) Fácil   (5 perguntas)');
  print('  2) Médio   (5 perguntas)');
  print('  3) Difícil (5 perguntas)');
  print('  4) Todos os níveis (15 perguntas)');

  while (true) {
    stdout.write('\nDigite a opção desejada (1 a 4): ');
    final entrada = stdin.readLineSync()?.trim();

    if (entrada == '1') {
      return Dificuldade.facil;
    } else if (entrada == '2') {
      return Dificuldade.medio;
    } else if (entrada == '3') {
      return Dificuldade.dificil;
    } else if (entrada == '4') {
      return null;
    } else {
      print('Opção inválida! Escolha um número entre 1 e 4.');
    }
  }
}

String lerResposta() {
  while (true) {
    stdout.write('Sua resposta (A, B, C ou D): ');
    final entrada = stdin.readLineSync();

    if (alternativaValida(entrada)) {
      return normalizarAlternativa(entrada!);
    }

    print('Resposta inválida! Digite apenas A, B, C ou D (não deixe em branco).\n');
  }
}

void iniciarQuiz() {
  exibirBoasVindas();

  final nomeJogador = lerNomeJogador();
  final dificuldadeEscolhida = escolherDificuldade(nomeJogador);
  final perguntas = obterPerguntasPorDificuldade(dificuldadeEscolhida);

  final rotuloModo = dificuldadeEscolhida?.rotulo ?? 'Todos os níveis';
  print('\n------------------------------------------------------');
  print('Jogador: $nomeJogador | Modo: $rotuloModo');
  print('Total de perguntas: ${perguntas.length}');
  print('------------------------------------------------------\n');

  var acertos = 0;

  for (var i = 0; i < perguntas.length; i++) {
    final pergunta = perguntas[i];
    final numero = i + 1;

    print(
      'Pergunta $numero de ${perguntas.length} [${pergunta.dificuldade.rotulo}]',
    );
    print(pergunta.enunciado);
    print('');

    for (final letra in alternativasValidas) {
      print('  $letra) ${pergunta.alternativas[letra]}');
    }
    print('');

    final respostaJogador = lerResposta();

    if (respostaJogador == pergunta.respostaCorreta) {
      acertos++;
      print('\n[CORRETO!] Mandou bem, $nomeJogador!');
    } else {
      print('\n[INCORRETO!] Que pena, $nomeJogador.');
      print('A alternativa correta era: ${pergunta.textoRespostaCorreta}');
    }

    print('Dica: ${pergunta.explicacao}');
    print('------------------------------------------------------\n');
  }

  final percentual = ((acertos / perguntas.length) * 100).toStringAsFixed(0);

  print('======================================================');
  print('                  RESULTADO FINAL                     ');
  print('======================================================');
  print('Jogador: $nomeJogador');
  print('Nível: $rotuloModo');
  print(
    'Pontuação: $acertos de ${perguntas.length} perguntas corretas ($percentual%)',
  );
  print('');
  print(mensagemDesempenho(nomeJogador, acertos, perguntas.length));
  print('======================================================');
}

