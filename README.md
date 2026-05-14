# Ad Writer LIGHT

Squad de copy para anúncios de Meta Ads. Você cola seus anúncios campeões, escolhe um modo, e recebe **1 anúncio novo pronto pra rodar** — passado por 7 camadas de refinamento.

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

O orquestrador aparece e mostra os 3 modos.

> Se preferir instalar manualmente, basta copiar o conteúdo deste repo para `squads/ad-writer-light/` E também para `.claude/commands/ad-writer-light/` no seu projeto Claude Code.

---

## Os 3 modos

Cada comando faz 1 anúncio do início ao fim, em modo automático. Sem perguntas no meio.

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

Quando ele aparecer, escolha um dos 3 modos. Exemplo:
```
*solo-generate diabetes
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
        │   └── {nicho}/solo-{modo}-{timestamp}/ad-copy.md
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
- ❌ Rodar em lote (10 anúncios de uma vez) — esse squad é vertical de propósito (1 anúncio, máxima qualidade). Pra batch, você roda o comando N vezes.
- ❌ Editar os arquivos dentro de `agents/`, `tasks/`, `data/{nicho}/` no meio de uma execução — você pode corromper o estado.

---

## Suporte

Se um comando parar no meio ou o anúncio sair estranho, abre o arquivo `output/{nicho}/solo-{modo}-{timestamp}/ad-copy.md` e vê o **scorecard** no final. Cada uma das 7 etapas deixa um rastro com nota /100 e diagnóstico do que mudou. Isso te diz onde a qualidade caiu.
