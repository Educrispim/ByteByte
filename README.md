# ByteByte

Aplicativo Flutter de receitas culinárias que consome a API pública DummyJSON Recipes, desenvolvido para a disciplina de introdução a Flutter.

## Funcionalidades

- Listagem inicial automática e pesquisa remota por nome (com validação de campo vazio e botão para limpar).
- Tela de detalhes com imagem, tempos, porções, avaliação, ingredientes e modo de preparo, reaproveitando o objeto completo retornado pela listagem/pesquisa.
- Favoritos mantidos em memória durante a sessão, sem duplicatas por ID.
- Tela Explorar com filtro por tipo de refeição e ranking das receitas mais bem avaliadas.
- Tratamento de carregamento, falha de rede/API (com nova tentativa) e busca sem resultados.

## Dependências e SDK

- **SDK:** Flutter (canal stable) e Dart `^3.13.5`
- **Dependências:** `flutter`, `http: ^1.6.0`, `cupertino_icons: ^1.0.8` e `flutter_lints: ^6.0.0`

## Como executar

Com o Flutter instalado e um emulador ou dispositivo conectado, execute na pasta do projeto:

```bash
flutter pub get
flutter run
```
