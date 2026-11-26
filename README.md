# TCloud Mobile

Aplicativo Android em Flutter que acessa os arquivos do TCloud diretamente pelo Telegram/TDLib.

## Desenvolvimento

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Como os arquivos são encontrados

- Fóruns do TCloud e todos os seus tópicos são descobertos por paginação.
- Pastas lógicas podem reunir mais de uma origem Telegram.
- Cada origem mantém seu próprio cursor, evitando repetição ou perda de páginas antigas.
- O primeiro carregamento válido é armazenado em cache; falhas transitórias não apagam arquivos já descobertos.

Versão atual: **1.1.49+130**.

A galeria oferece agrupamento facial local por álbum ou biblioteca. A análise
inclui fotos e amostras de vídeos (um quadro a cada cerca de 10 segundos, até 12
por vídeo), com confirmação da quantidade e do tráfego estimado antes de baixar
mídia remota. Grupos podem ser revisados, renomeados, combinados e corrigidos
sem apagar os originais. A análise pode ser pausada e retomada; dados faciais e
grupos também podem ser removidos do aparelho. A navegação e a exibição das
pastas foram simplificadas para destacar os destinos e ações mais usados.
Na tela de pastas, a busca funciona igualmente nos modos Lista e Galeria,
ações secundárias ficam agrupadas em um menu e a seleção em lote mantém visíveis
as operações mais comuns.

A navegação principal separa **Fotos**, organizadas por data, de **Arquivos**,
com pastas, filtros e opções de visualização. Pessoas, transferências e ajustes
continuam disponíveis na barra inferior; arquivos offline e pastas do telefone
ou computador ficam acessíveis pelas opções de Arquivos.
Fotos carrega todas as páginas do histórico do Telegram em todas as pastas,
incluindo vídeos, e informa quando alguma pasta não pôde ser atualizada.
O reconhecimento facial pode analisar automaticamente a biblioteca existente e
novas mídias, no aparelho e somente enquanto ele estiver carregando. A opção
fica em Ajustes; downloads temporários podem usar dados móveis. Itens concluídos
são registrados para evitar reanálises, inclusive quando não há rostos.
Fotos também mostra o estado resumido do backup, oferece um guia rápido de
navegação e permite filtrar a galeria por pessoa.

Para gerar um APK que atualize tanto as instalacoes debug antigas quanto as
releases oficiais, execute primeiro `flutter build apk --release` e depois
`powershell -ExecutionPolicy Bypass -File scripts/sign-mobile-rotation.ps1`.
O APK compativel sera criado como `app-release-compatible.apk`.

## Desempenho

- A busca da tela inicial e das pastas é agrupada por 250 ms antes de refiltrar
a biblioteca, em vez de refiltrar a cada tecla digitada.
- Miniaturas são decodificadas no tamanho exibido na tela (multiplicado pela
densidade), e não no tamanho original da foto; grades grandes deixam de
reservar dezenas de MB por rolagem.
- A lista visível da pasta é memoizada: a seleção por arraste deixou de refiltrar
e reordenar a pasta inteira a cada movimento do dedo.
- O APK de release não empacota mais `x86_64` (só emulador), o que remove cerca
de 95 MB do download.

## Diagnóstico e acessibilidade

- `TCloudLogger` mantém um buffer circular em memória e instala capturadores
globais (`FlutterError.onError`, `PlatformDispatcher.onError`, `ErrorWidget`).
Antes, exceções não tratadas e 24 `catch` silenciosos não deixavam rastro.
- Cartões da galeria expõem rótulo, tipo, tamanho e estado de seleção para
leitores de tela, e o menu rápido do cartão ganhou tooltip.
- Barras de chips com altura fixa passam a crescer com a escala de fonte do
sistema (até 2x), evitando estouro de layout em fonte 200%.

## Idioma

- Seletor de idioma em Ajustes com as opções Sistema, Português, English e
Español, persistido em `tcloud:locale-code-v1`. A fila de sincronização já lê
todos os textos do catálogo de traduções.
- `scripts/check-mobile-coverage.mjs` falha o CI quando a cobertura de linhas cai
abaixo do piso acordado (17%).
