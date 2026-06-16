# Ad Writer LIGHT

Squad de copy para anúncios de Meta Ads. Você cola seus anúncios campeões, escolhe um modo, e recebe anúncios prontos pra rodar — cada um passado pelas 7 camadas de refinamento.

São **8 modos** no total: 4 single (1 anúncio por execução) e 4 batch (de 1 a 30 anúncios por execução, cada um com qualidade vertical completa, em pasta dedicada com `SUMMARY.md`).

Saída sempre em **inglês americano (US)**, formato de **voiceover** (narração falada), pronto pra alimentar gerador de vídeo ou colar no Ads Manager.

---

## Instalação

Pré-requisito: ter o **Claude Code** instalado. ([guia oficial](https://claude.com/claude-code))

```bash
# 1. Clona o repo num diretório temporário
git clone https://github.com/kretli1/ad-writer-light.git /tmp/ad-writer-light

# 2. Roda o instalador apontando pro seu projeto Claude Code
bash /tmp/ad-writer-light/install.sh /caminho/do/seu/projeto-claude-code
```

O instalador copia o squad pra **dois lugares** dentro do projeto destino:
- `squads/ad-writer-light/` — fonte de verdade (onde você cola anúncios e recebe outputs)
- `.claude/commands/ad-writer-light/` — cache de skill do Claude Code

Depois disso, abra o Claude Code no projeto destino e digite:

```
/ad-writer-light:agents:ad-writer-light-chief
```

O orquestrador aparece e mostra os 8 modos (4 single + 4 batch).

> Se preferir instalar manualmente, basta copiar o conteúdo deste repo para `squads/ad-writer-light/` E também para `.claude/commands/ad-writer-light/` no seu projeto Claude Code.

---

## Os modos

São 8 modos: 4 single (1 anúncio) e 4 batch (N anúncios, 1 a 30). Os 4 single fazem 1 anúncio do início ao fim, em modo automático, sem perguntas no meio. Os 4 batch rodam N execuções verticais independentes — mesmo motor, mesma qualidade por anúncio, em uma pasta dedicada com `SUMMARY.md` agregando notas e top 3.

## Modos single (1 anúncio)

### `*solo-generate {nicho}` — *o caminho seguro*

Leio seus anúncios campeões, descubro a fórmula vencedora deles, e crio 1 anúncio novinho seguindo essa mesma fórmula.

- **Usa quando:** você já tem anúncios que convertem e quer mais um do mesmo time.
- **Pense como:** clonar o vencedor com uma roupa nova.

---

### `*solo-transmute {nicho} [{número_da_referência}]` — *o caminho criativo*

Sorteio 1 dos seus anúncios vencedores (aleatório, ou passa um número específico se preferir) e reescrevo do zero — personagens, cenas e palavras totalmente diferentes. Só a emoção que fez ele converter sobrevive.

- **Usa quando:** o público já viu o anúncio campeão tantas vezes que cansou. Você quer o mesmo soco emocional vindo de outro ângulo.
- **Pense como:** mesmo estilo musical, música diferente.

---

### `*solo-sexy {nicho}` — *o caminho sem freios*

Crio 1 anúncio agressivo de verdade: promessas de cura, vilão pra atacar (Big Pharma, FDA, médicos que mentem), urgência forte, ataque à identidade. Sem filtro de compliance.

- **Usa quando:** você roda em allowlist, advertorial, ou plataforma que aceita esse tom. Maior CTR, maior risco de ban.
- **Pense como:** arma nuclear — devasta no alvo certo, queima tudo no alvo errado.

---

### `*solo-aware {nicho} [{estágio}]` — *o caminho do funil*

Crio 1 anúncio calibrado pra um estágio de consciência do público (os 5 do Eugene Schwartz: inconsciente, consciente do problema, consciente da solução, consciente do produto, e o mais consciente). O mesmo offer, mas escrito pra quem está frio (topo de funil) ou pra quem já te conhece (fundo de funil). O estágio reconfigura só a fase de aquisição (tipo de lead, quando o mecanismo entra, carga de prova, força da CTA, comprimento); as 7 camadas são idênticas às do generate.

- **Usa quando:** quer o MESMO offer na temperatura certa pra cada posição do funil. Anúncio de descoberta pra tráfego frio é radicalmente diferente do de fechamento pra retargeting.
- **Pense como:** a mesma oferta, na temperatura certa pro público.
- **Estágio:** opcional. Passa um número de 1 a 5 ou o nome (`unaware`/`problem`/`solution`/`product`/`most`); se você não passar, assumo `problem` (consciente do problema, o cavalo-de-batalha do tráfego frio) e registro qual foi usado.

---

## Modos batch (N anúncios, 1-30)

Cada modo single tem versão **`-batch {N}`**. Mesmo motor, mesma qualidade vertical por anúncio — só que em N execuções independentes em uma pasta dedicada, com um `SUMMARY.md` agregando scores e top 3 ao final.

**Por que existe:** quando você quer 10 anúncios prontos pra subir de uma vez, sem ter que rodar o single 10 vezes manualmente. Cada iteração ainda é uma execução vertical completa — não é "10 anúncios com qualidade diluída", é "10 anúncios cada um com qualidade de single".

**Aviso de budget:** batches com N > 15 disparam soft-warning (cada anúncio é uma execução vertical completa, então 20 anúncios = 20× o custo de um single). Sexy-batch com N > 20 dispara hard-warning porque o espaço de Power Combos satura (o nicho tem 14 triggers totais).

### `*solo-generate-batch {nicho} {N}` — *N caminhos seguros*

N anúncios frescos, cada um com um cérebro copywriter diferente (rotação entre Halbert, Schwartz, Bencivenga, etc). Aberturas de hook distintas entre as iterações.

- **Usa quando:** quer um arsenal inicial de anúncios pra um nicho novo.
- **Pense como:** clonar o vencedor com 10 roupas diferentes, todas no mesmo padrão de excelência.

### `*solo-transmute-batch {nicho} {N}` — *N caminhos criativos*

N anúncios transmutados, ciclando pelo pool de referências (iteração K usa referência `#((K-1) mod ref_count) + 1`). Garante cobertura ampla das suas referências campeãs.

- **Usa quando:** já tem um set de campeões maduro e quer 10 transmutações cobrindo ângulos diferentes.
- **Pense como:** 10 covers da mesma playlist, cada cover puxando uma música diferente.
- **Aviso:** se N não for múltiplo do número de referências, algumas referências serão transmutadas mais que outras (soft-warn, não bloqueia).

### `*solo-sexy-batch {nicho} {N}` — *N caminhos sem freios*

N anúncios sexy, cada um com 1 Power Combo único (drawn dos winning combos do nicho primeiro, depois absent_combos, depois novel combos). Cobertura dos 14 triggers do Sexy Canvas quando `N >= 7`. Decode roda **1 vez só** para o batch todo (não N vezes).

- **Usa quando:** quer um arsenal sexy diverso (Rebel + Seducer + Magician + ...) numa tacada só.
- **Pense como:** 10 armas nucleares, cada uma calibrada pra uma frequência emocional diferente.

### `*solo-aware-batch {nicho} {N}` — *N caminhos do funil*

N anúncios ciclando os 5 estágios de consciência (iteração K usa o estágio `[unaware, problem, solution, product, most][((K-1) mod 5)]`). Com **`N = 5` você recebe a escada completa do funil**: um anúncio por estágio, do frio ao quente, em ordem. A rotação de estágio é o eixo principal de diversidade; o cérebro copywriter rotaciona dentro de um estágio que se repete (`N > 5`).

- **Usa quando:** quer montar o funil inteiro de uma vez — anúncio de descoberta, de problema, de mecanismo, de oferta e de fechamento, todos prontos.
- **Pense como:** a mesma oferta gravada em 5 temperaturas, uma pra cada degrau do funil.
- **Aviso:** se N não for múltiplo de 5, alguns estágios saem uma vez a mais (anotado no `SUMMARY.md`).

### Saídas dos batches

Cada batch cria uma pasta dedicada com N arquivos + 1 `SUMMARY.md`:

```
squads/ad-writer-light/output/{nicho}/solo-generate-batch-{timestamp}/
├── ad-01-gen.md
├── ad-02-gen.md
├── ...
├── ad-NN-gen.md
└── SUMMARY.md   ← aggregate scores, top 3, lista de cérebros usados

squads/ad-writer-light/output/{nicho}/solo-transmute-batch-{timestamp}/
├── ad-01-tmt01.md   ← iteração 1, referência #1
├── ad-02-tmt02.md   ← iteração 2, referência #2
├── ...
└── SUMMARY.md

squads/ad-writer-light/output/{nicho}/solo-sexy-batch-{timestamp}/
├── ad-01-sexy.md   ← combo #1 (ex: The Rebel)
├── ad-02-sexy.md   ← combo #2 (ex: The Seducer)
├── ...
└── SUMMARY.md   ← cobertura de triggers, archetypes, top 3 por Combo Coherence

squads/ad-writer-light/output/{nicho}/solo-aware-batch-{timestamp}/
├── ad-01-aware-unaware.md    ← iteração 1, estágio inconsciente
├── ad-02-aware-problem.md    ← iteração 2, consciente do problema
├── ad-03-aware-solution.md   ← iteração 3, consciente da solução
├── ad-04-aware-product.md    ← iteração 4, consciente do produto
├── ad-05-aware-most.md       ← iteração 5, o mais consciente
└── SUMMARY.md   ← escada do funil (frio → quente), scores incl. Awareness Fit, top 3
```

---

## As 7 etapas de refinamento (por dentro de cada modo)

Independente do modo, cada anúncio passa por 7 etapas até ficar redondo:

1. **Gancho (hook)** — primeira frase que prende a atenção
2. **Corpo (body)** — narrativa que constrói a crença
3. **Chamada de ação (CTA)** — empurra pro clique
4. **Psicologia (upgrade)** — ajusta linguagem pra sub-persona certa
5. **Cenas visuais (pictures)** — troca descrição genérica por cena que dá pra filmar
6. **Ritmo (loops)** — varia tamanho de frase, injeta tripletos e laços abertos
7. **Palavras de impacto (triggers)** — troca vocabulário genérico por palavras-gatilho

Você não precisa decorar isso. O squad orquestra sozinho. Mas é bom saber pra entender o que recebeu.

---

## Como começar (3 passos)

### 1. Cole seus anúncios campeões

Dentro do projeto destino, crie a subpasta `squads/ad-writer-light/input/{nicho}/` e coloque dentro um arquivo `reference-ads.md` com **10 anúncios ou mais** que já converteram bem na sua conta.

Aceito anúncios em **português OU inglês** — o squad traduz internamente. Mas precisam ter pelo menos **50 palavras cada**.

Exemplo:
```
squads/ad-writer-light/input/diabetes/reference-ads.md
squads/ad-writer-light/input/prostata/reference-ads.md
squads/ad-writer-light/input/emagrecimento/reference-ads.md
```

Formato dentro do arquivo:
```markdown
## Ad 01
[texto do anúncio 1 em parágrafo contínuo, sem quebras de linha internas]

---

## Ad 02
[texto do anúncio 2]

---

(e assim por diante até pelo menos Ad 10)
```

### 2. Rode o comando

No Claude Code, digite:
```
/ad-writer-light:agents:ad-writer-light-chief
```

Ou simplesmente:
```
@ad-writer-light-chief
```

Quando ele aparecer, escolha um dos 8 modos (4 single + 4 batch). Exemplo single:
```
*solo-generate diabetes
```

Ou um batch de 10 ads:
```
*solo-generate-batch diabetes 10
```

### 3. Pegue o anúncio pronto

Depois de uns 5-10 minutos, o anúncio final aparece em:
```
squads/ad-writer-light/output/{nicho}/solo-generate-{data-hora}/ad-copy.md
```

Cada execução cria uma pasta nova com timestamp. Você nunca sobrescreve um anúncio antigo.

---

## Estrutura de pastas (após instalação)

```
seu-projeto-claude-code/
├── .claude/
│   └── commands/
│       └── ad-writer-light/    ← Skill cache (Claude Code carrega daqui)
└── squads/
    └── ad-writer-light/         ← Fonte de verdade (você mexe aqui)
        ├── input/                ← VOCÊ MEXE: cola seus anúncios campeões aqui
        │   └── {nicho}/reference-ads.md
        ├── output/               ← O SQUAD CRIA: anúncios prontos saem aqui
        │   ├── {nicho}/solo-{modo}-{timestamp}/ad-copy.md        ← single (1 ad)
        │   └── {nicho}/solo-{modo}-batch-{timestamp}/            ← batch (N ads + SUMMARY.md)
        │       ├── ad-NN-{tag}.md
        │       └── SUMMARY.md
        ├── data/                 ← O SQUAD CRIA: análises automáticas dos seus anúncios
        │   └── {nicho}/...
        ├── agents/               ← Não mexer (cérebros do squad)
        ├── tasks/                ← Não mexer (instruções de execução)
        ├── frameworks/           ← Não mexer (frameworks de copy)
        ├── checklists/           ← Não mexer (gates de qualidade)
        ├── templates/            ← Não mexer (modelos de entrada/saída)
        ├── CLAUDE.md             ← Manual técnico (pro Claude ler, não pra você)
        └── README.md             ← Este arquivo
```

**Resumindo:** você só mexe em `squads/ad-writer-light/input/`. Tudo o mais é automático.

---

## Regras que o squad nunca quebra

Essas regras estão dentro do squad para garantir consistência. Boa saber que existem:

1. **Saída sempre em inglês americano (US).** Mercado direct-response americano. Sem PT-BR no copy final.
2. **Voiceover, não texto pra ler.** Os anúncios usam "you hear", "listening" — nunca "read", "reading". É pra ser falado.
3. **Sem números soltos.** "Two hundred thirty" em vez de "230". Exceção: acrônimos médicos como GLP-1, A1C, type 2 diabetes mantêm os dígitos.
4. **Sem em-dashes (—).** Usa ponto, vírgula ou quebra de linha.
5. **Nome do mecanismo SÓ das suas referências.** Se o anúncio campeão fala em "truque caseiro", o squad usa "homemade trick". Nunca inventa "Forgotten Shelf Method" ou coisas assim.
6. **Botão CTA sempre "Learn More".** Sem cor, sem animação, sem forma. "Tap the button below" — não "Tap the yellow flashing button".

---

## Comandos extras

- `*niches` — lista os nichos que você já cadastrou (pastas dentro de `input/`)
- `*help` — re-exibe o menu principal

---

## Notas de uso

- **Modo YOLO:** depois que você confirma o nicho, o squad roda sozinho até o fim. Sem perguntas, sem pausas.
- **Cada run cria pasta própria:** você pode rodar 10 vezes o mesmo comando no mesmo nicho. Cada execução vai pra uma pasta com timestamp diferente. Nada é sobrescrito.
- **Anúncios com menos de 10 referências:** o squad bloqueia. Cola pelo menos 10 antes de rodar.
- **Re-rodar `*solo-transmute` no mesmo nicho:** o squad escolhe uma referência aleatória diferente a cada execução. Se quiser fixar uma referência específica, passa o número: `*solo-transmute diabetes 7` (usa a referência #7 sempre).

---

## Não recomendado

- ❌ Tentar usar como "rebuilder" pra anúncios fracos — esse squad só CRIA, não conserta.
- ❌ Editar os arquivos dentro de `agents/`, `tasks/`, `data/{nicho}/` no meio de uma execução — você pode corromper o estado.
- ❌ Rodar batches gigantes "porque parece barato" — cada iteração é uma execução vertical completa. `*solo-generate-batch nicho 30` custa o equivalente a 30× um single. O soft-warning em N > 15 existe por isso. Comece com N pequeno (5-10) e escala conforme valida.

---

## Suporte

Se um comando parar no meio ou o anúncio sair estranho, abre o arquivo `output/{nicho}/solo-{modo}-{timestamp}/ad-copy.md` e vê o **scorecard** no final. Cada uma das 7 etapas deixa um rastro com nota /100 e diagnóstico do que mudou. Isso te diz onde a qualidade caiu.
