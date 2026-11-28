# Quiz Tech — Tecnologia, Programação & Mobile

Projeto desenvolvido para o **Desafio 2 — Fazendo meu Quiz com Dart** da plataforma **+Robotic**.

- **Trilha:** Desenvolvimento Mobile
- **Modalidade:** Individual
- **Integrante:** João José Penha Sousa

---

## Sobre o Quiz

O **Quiz Tech** é um jogo interativo de perguntas e respostas executado diretamente no terminal, desenvolvido em **Dart**.

- **Tema escolhido:** Tecnologia, Programação & Mobile (Dart, Flutter, Git/GitHub, Web e conceitos fundamentais de desenvolvimento).
- **Funcionalidade extra implementada:** **Níveis de dificuldade** — o jogador pode escolher entre **Fácil** (5 perguntas), **Médio** (5 perguntas), **Difícil** (5 perguntas) ou **Todos os níveis** (15 perguntas).

### Recursos implementados
- Mensagem de boas-vindas e identificação personalizada do jogador pelo nome.
- Perguntas armazenadas em uma `List<Pergunta>` e exibidas dinamicamente com laço `for`.
- Leitura de respostas via `stdin.readLineSync()`, aceitando letras maiúsculas e minúsculas (`A` ou `a`).
- Validação de entradas vazias ou inválidas, solicitando nova digitação até receber uma alternativa válida.
- Feedback imediato após cada resposta, exibindo a alternativa correta e uma explicação em caso de erro.
- Pontuação final (ex.: `4 de 5 perguntas corretas`) e mensagem personalizada conforme o desempenho.

---

## Exemplo de Pergunta

```text
Pergunta 1 de 5 [Fácil]
Qual linguagem de programação é utilizada pelo framework Flutter para criar aplicativos mobile?

  A) Python
  B) Dart
  C) PHP
  D) Ruby

Sua resposta (A, B, C ou D): b

[CORRETO!] Mandou bem, João!
Dica: O Flutter foi criado pelo Google e usa a linguagem Dart para desenvolver apps multiplataforma.
```

---

## Estrutura do Projeto

```text
.
├── bin/
│   └── quiz_tech.dart         # Ponto de entrada do programa (dart run)
├── lib/
│   ├── models/
│   │   └── pergunta.dart      # Modelo Pergunta e enum Dificuldade
│   ├── data/
│   │   └── perguntas.dart     # Lista de perguntas por nível de dificuldade
│   └── quiz_engine.dart       # Fluxo do jogo, validação e pontuação
├── test/
│   └── quiz_tech_test.dart    # Testes unitários das regras do quiz
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

---

## Como Executar

Pré-requisito: ter o [Dart SDK](https://dart.dev/get-dart) (3.0 ou superior) instalado.

1. Instale as dependências do projeto:
   ```bash
   dart pub get
   ```

2. Execute o quiz no terminal:
   ```bash
   dart run
   ```

3. (Opcional) Execute os testes unitários:
   ```bash
   dart test
   ```

