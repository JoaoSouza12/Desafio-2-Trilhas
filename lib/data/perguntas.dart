import '../models/pergunta.dart';

const List<Pergunta> todasAsPerguntas = [
  // ===================== NÍVEL FÁCIL =====================
  Pergunta(
    enunciado:
        'Qual linguagem de programação é utilizada pelo framework Flutter para criar aplicativos mobile?',
    alternativas: {
      'A': 'Python',
      'B': 'Dart',
      'C': 'PHP',
      'D': 'Ruby',
    },
    respostaCorreta: 'B',
    dificuldade: Dificuldade.facil,
    explicacao:
        'O Flutter foi criado pelo Google e usa a linguagem Dart para desenvolver apps multiplataforma.',
  ),
  Pergunta(
    enunciado: 'O que significa a sigla "HTML"?',
    alternativas: {
      'A': 'HyperText Markup Language',
      'B': 'High Tech Modern Language',
      'C': 'Hyperlink Tool Management Logic',
      'D': 'Home Terminal Mode Language',
    },
    respostaCorreta: 'A',
    dificuldade: Dificuldade.facil,
    explicacao:
        'HTML significa HyperText Markup Language, a linguagem de marcação usada para estruturar páginas web.',
  ),
  Pergunta(
    enunciado:
        'Qual sistema operacional mobile é desenvolvido principalmente pelo Google?',
    alternativas: {
      'A': 'iOS',
      'B': 'Windows Phone',
      'C': 'Android',
      'D': 'macOS',
    },
    respostaCorreta: 'C',
    dificuldade: Dificuldade.facil,
    explicacao:
        'O Android é o sistema operacional mobile mantido pelo Google.',
  ),
  Pergunta(
    enunciado:
        'Em Dart, qual função é o ponto de entrada principal de qualquer programa?',
    alternativas: {
      'A': 'start()',
      'B': 'run()',
      'C': 'init()',
      'D': 'main()',
    },
    respostaCorreta: 'D',
    dificuldade: Dificuldade.facil,
    explicacao: 'Todo programa em Dart começa sua execução pela função main().',
  ),
  Pergunta(
    enunciado:
        'Qual plataforma é amplamente utilizada para hospedar repositórios Git e colaborar em código?',
    alternativas: {
      'A': 'GitHub',
      'B': 'Figma',
      'C': 'Trello',
      'D': 'Canva',
    },
    respostaCorreta: 'A',
    dificuldade: Dificuldade.facil,
    explicacao:
        'O GitHub é uma plataforma baseada em Git voltada para versionamento e colaboração em projetos de software.',
  ),

  // ===================== NÍVEL MÉDIO =====================
  Pergunta(
    enunciado:
        'Em Dart, qual função da biblioteca "dart:io" permite ler uma linha digitada pelo usuário no terminal?',
    alternativas: {
      'A': 'console.read()',
      'B': 'stdin.readLineSync()',
      'C': 'input.getLine()',
      'D': 'terminal.scan()',
    },
    respostaCorreta: 'B',
    dificuldade: Dificuldade.medio,
    explicacao:
        'A função stdin.readLineSync() da biblioteca dart:io lê a entrada digitada pelo usuário no terminal.',
  ),
  Pergunta(
    enunciado:
        'Qual é a principal diferença entre "final" e "const" na linguagem Dart?',
    alternativas: {
      'A': '"final" só funciona com números e "const" só com textos',
      'B': '"const" pode mudar de valor depois e "final" não',
      'C':
          '"const" exige valor conhecido em tempo de compilação; "final" pode ser definido em tempo de execução uma única vez',
      'D': 'Não existe diferença entre eles',
    },
    respostaCorreta: 'C',
    dificuldade: Dificuldade.medio,
    explicacao:
        'Variáveis const precisam ter valor fixo em tempo de compilação, enquanto final pode receber seu valor em tempo de execução (uma única vez).',
  ),
  Pergunta(
    enunciado:
        'No desenvolvimento mobile com Flutter, como são chamados os blocos básicos que constroem toda a interface visual?',
    alternativas: {
      'A': 'Widgets',
      'B': 'Activities',
      'C': 'Divs',
      'D': 'Controllers',
    },
    respostaCorreta: 'A',
    dificuldade: Dificuldade.medio,
    explicacao:
        'No Flutter, quase tudo na interface gráfica (botões, textos, layouts) é um Widget.',
  ),
  Pergunta(
    enunciado:
        'Qual comando Git envia os commits locais da sua máquina para um repositório remoto no GitHub?',
    alternativas: {
      'A': 'git pull',
      'B': 'git clone',
      'C': 'git push',
      'D': 'git status',
    },
    respostaCorreta: 'C',
    dificuldade: Dificuldade.medio,
    explicacao:
        'O comando "git push" envia os commits locais para o repositório remoto.',
  ),
  Pergunta(
    enunciado:
        'Qual estrutura de dados em Dart armazena pares de chave e valor, como {"A": "Alternativa 1"}?',
    alternativas: {
      'A': 'List',
      'B': 'Set',
      'C': 'Queue',
      'D': 'Map',
    },
    respostaCorreta: 'D',
    dificuldade: Dificuldade.medio,
    explicacao:
        'O Map associa chaves únicas a valores, facilitando buscas rápidas por chave.',
  ),

  // ===================== NÍVEL DIFÍCIL =====================
  Pergunta(
    enunciado:
        'O que o recurso "Null Safety" do Dart garante ao escrever código?',
    alternativas: {
      'A': 'Que nenhuma variável pode ser usada dentro de funções',
      'B':
          'Que variáveis não aceitam valor null por padrão, a menos que o tipo seja declarado com "?"',
      'C': 'Que o programa nunca precisará de estruturas condicionais',
      'D': 'Que todos os números inteiros viram zero automaticamente',
    },
    respostaCorreta: 'B',
    dificuldade: Dificuldade.dificil,
    explicacao:
        'Com Sound Null Safety, tipos não aceitam null por padrão (ex: String), exigindo "?" (ex: String?) quando o valor pode ser nulo.',
  ),
  Pergunta(
    enunciado:
        'Em Dart, qual palavra-chave é usada junto com "async" para aguardar o resultado de um "Future"?',
    alternativas: {
      'A': 'wait',
      'B': 'yield',
      'C': 'await',
      'D': 'defer',
    },
    respostaCorreta: 'C',
    dificuldade: Dificuldade.dificil,
    explicacao:
        'Dentro de funções marcadas com async, a palavra-chave await pausa a execução até o Future ser concluído.',
  ),
  Pergunta(
    enunciado:
        'No padrão de arquitetura REST para APIs consumidas por apps mobile, qual código HTTP indica "Recurso não encontrado"?',
    alternativas: {
      'A': '200',
      'B': '301',
      'C': '404',
      'D': '500',
    },
    respostaCorreta: 'C',
    dificuldade: Dificuldade.dificil,
    explicacao:
        'O código HTTP 404 (Not Found) indica que o recurso solicitado não foi encontrado no servidor.',
  ),
  Pergunta(
    enunciado:
        'Em Flutter, qual é a diferença principal entre StatelessWidget e StatefulWidget?',
    alternativas: {
      'A':
          'StatelessWidget não guarda estado mutável interno; StatefulWidget pode atualizar seu estado e redesenhar a tela',
      'B': 'StatelessWidget só funciona no Android e StatefulWidget só no iOS',
      'C': 'StatefulWidget não pode exibir textos na tela',
      'D': 'StatelessWidget é usado apenas para acessar bancos de dados',
    },
    respostaCorreta: 'A',
    dificuldade: Dificuldade.dificil,
    explicacao:
        'StatefulWidget possui um objeto State associado que permite atualizar a UI via setState() quando dados mudam.',
  ),
  Pergunta(
    enunciado:
        'Em Dart, o que faz o operador "??" (if-null) na expressão: String nome = entrada ?? "Visitante";?',
    alternativas: {
      'A': 'Compara se entrada e "Visitante" são iguais',
      'B':
          'Usa o valor de entrada se ele não for null; caso seja null, usa "Visitante"',
      'C': 'Concatena entrada com "Visitante"',
      'D': 'Lança uma exceção se entrada for vazia',
    },
    respostaCorreta: 'B',
    dificuldade: Dificuldade.dificil,
    explicacao:
        'O operador ?? retorna o operando à esquerda se não for null; caso contrário, retorna o valor padrão à direita.',
  ),
];

List<Pergunta> obterPerguntasPorDificuldade(Dificuldade? dificuldade) {
  if (dificuldade == null) {
    return List<Pergunta>.from(todasAsPerguntas);
  }
  return todasAsPerguntas
      .where((pergunta) => pergunta.dificuldade == dificuldade)
      .toList();
}

