# write-micro-lead

Transforma 1 anúncio validado em uma micro lead: o primeiro bloco da VSL, plugado no mesmo vídeo antes da lead (micro lead → lead → VSL). O anúncio é expandido com mais provas, cenas visuais, psicologia e loops, e termina num CTA de continuação que mantém a pessoa assistindo. Objetivo único: retenção.

```yaml
task:
  id: write-micro-lead
  name: "Micro Lead Writer (on-demand)"
  squad: ad-writer-light
  agent: micro-lead-writer
  command: "*micro-lead [{niche}] [{ref_index} | {path}]"
  execution_mode: on_demand
  elicit: source_ad_only
  zero_questions: true

  scope_rule: |
    Esta task NÃO faz parte de nenhum pipeline (*solo-* ou *-batch).
    Só roda quando o usuário chama *micro-lead (ou ativa @micro-lead-writer).
    É uma exceção sob demanda, como o *review: transforma um anúncio indicado
    pelo usuário, não revisa a saída de uma camada.

  inputs:
    source_ad:
      required: true
      resolution: |
        Resolver nesta ordem:
        1. Argumento inteiro → referência #N de input/{niche}/reference-ads.md
           (bloco "## Ad NN"). Exige nicho. Fora do intervalo [1, ref_count] → avisar e pedir outro número.
        2. Argumento que é um caminho de arquivo existente (ex.: output/{niche}/.../ad-copy.md
           ou ad-NN-*.md) → usar o anúncio desse arquivo. Se estiver em Format B, usar
           Primary Hook + Body + CTA como origem e guardar os Alternative Hooks como
           matéria-prima para os ganchos alternativos. Ignorar scorecards e cabeçalhos.
        3. Texto colado na mesma mensagem ou na seguinte → usar como origem.
        Se nada disso existir, pedir o anúncio (única pergunta permitida).
      accepted: "PT-BR ou EN-US; Format A, Format B ou texto corrido"
    niche:
      required: false
      usage: |
        Se informado e existir input/{niche}/reference-ads.md: fonte de provas e de vocabulário
        (nomes de mecanismo, lugares, autoridades). Se existirem, usar também
        data/{niche}/pattern-analysis.yaml e data/{niche}/sub-personas.yaml como apoio.
        Se o nicho não existir em input/, seguir sem nicho.
    vsl_lead:
      required: false
      source: "Texto colado depois do marcador LEAD:"
      usage: "Define a ponte exata do Bridge CTA. Sem ela, a ponte é genérica (continuação do vídeo)."
    extra_proof:
      required: false
      source: "Texto colado depois do marcador PROVAS:"
      usage: "Provas adicionais autorizadas pelo usuário (depoimentos, números, fontes reais)."

  output:
    path_with_niche: "output/{niche}/micro-lead-{YYYYMMDD-HHmm}/micro-lead.md"
    path_without_niche: "output/_micro-leads/micro-lead-{YYYYMMDD-HHmm}/micro-lead.md"
    chat: "Mostrar a micro lead completa no chat (copy + Loop Ledger + scorecard) e informar o caminho do arquivo"
    timestamp: "Obter via shell (date +%Y%m%d-%H%M), nunca inventar"

  length_rule:
    base: "Contagem de palavras do anúncio de origem (hook + body + cta; em Format B, só o Primary Hook conta como hook)"
    band: "[1.5 × base, 2.5 × base]"
    measured_on: "Primary Hook (Micro Lead) + Body + Bridge CTA (ganchos alternativos não contam)"
```

## Execução

### Passo 0: Preparação
- Resolver o anúncio de origem (ver `inputs.source_ad.resolution`) e registrá-lo exatamente como veio.
- Contar as palavras via shell e fixar a faixa de tamanho `[1,5x; 2,5x]`.
- Se houver nicho, ler `input/{niche}/reference-ads.md` inteiro. Se existirem, ler também `data/{niche}/pattern-analysis.yaml` e `data/{niche}/sub-personas.yaml`.
- Se a origem estiver em PT-BR, entender o conteúdo em PT-BR. A micro lead sai em inglês.
- Se houver `LEAD:`, ler a lead inteira e anotar: a primeira frase, as promessas que ela faz e os loops que ela fecha.

### Passo 1: Raio-X do anúncio (o que é intocável)
Decompor a estrutura invisível peça por peça, indicando a FUNÇÃO de cada uma:
- palavra de poder / frase de poder da abertura
- promessa (crua ou embalada)
- avatar (quem fala, com quem fala)
- superestrutura (quem usa o segredo e qual resultado obtém)
- nome do mecanismo / nome chiclete
- emoção de cada linha do corpo
- CTA original (vai ser SUBSTITUÍDO pelo Bridge CTA; extrair só a urgência ou promessa que ele carregava)

Marcar as peças fortes como **intocáveis**. Elas entram na micro lead com a mesma formulação ou com o mínimo de ajuste.

### Passo 2: Mapa de retenção + Loop Ledger (planejamento)
- Estimar a duração da narração (~150 palavras por minuto) e dividir a micro lead em blocos de ~15 a 20 segundos.
- Em cada fronteira de bloco, apontar o risco de abandono e o gatilho que vai segurar a pessoa.
- Planejar o Loop Ledger antes de escrever:
  - **Loop-mestre:** o COMO (mecanismo, segredo, passo a passo). Pode ser nomeado, nunca explicado. Sempre entregue à lead/VSL.
  - **Micro-loops:** de 2 a 4 curiosidades menores que abrem e fecham dentro da micro lead (recompensa que prova que vale ficar).
  - **Loops de passagem:** de 1 a 3 loops abertos no final que a lead/VSL vai responder.
- Regra de empilhamento: antes de fechar um loop, o próximo já precisa estar aberto.
- Com `LEAD:`: cada loop de passagem precisa ser respondido pela lead ou pela VSL que ela anuncia. Sem lead: loops de passagem genéricos o bastante para qualquer VSL do nicho cumprir (o mecanismo, o resultado completo, o que fazer a partir de hoje).

### Passo 3: Psicologia
Aplicar os conceitos de `tasks/upgrade-ads.md` (sub-persona, Ethos/Pathos, W-W-C) para aprofundar:
- **Dor:** o custo concreto de continuar como está, em cena, não em abstração.
- **Desejo:** como a vida fica depois, do ponto de vista do avatar.
- **Identidade:** quem essa pessoa é e o que o problema diz sobre ela.
- **Crença:** qual crença antiga impede a pessoa de acreditar na promessa, e uma fresta aberta nela (sem explicar o mecanismo).
Nunca trocar o avatar nem a promessa do original.

### Passo 4: Provas
Inserir provas **somente** destas fontes, registrando cada uma na tabela "Provas usadas":
- o próprio anúncio de origem
- `input/{niche}/reference-ads.md` (citar o número da referência)
- material colado depois de `PROVAS:`
- prova lógica (causa e efeito que o espectador reconhece)
- prova demonstrativa (algo que a pessoa sente ou verifica agora)
- cena de resultado do personagem do próprio anúncio
Proibido: depoimento com nome inventado, número, estudo, universidade, pesquisador, prêmio, lugar ou marca que não esteja nessas fontes.

### Passo 5: Cenas visuais
Aplicar a técnica de `tasks/multiply-pictures.md`: transformar afirmações abstratas em cenas de filme (quem, onde, o que a pessoa vê, ouve, sente). Priorizar cenas nas fronteiras de bloco do Passo 2, porque cena inacabada também é loop.

### Passo 6: Loops e ritmo
- Aplicar `tasks/inject-loops.md`: variação de ritmo (frases curtas e longas), trios de momentum, inflexões conversacionais.
- Aplicar o empilhamento de loops da seção Open Loop 1/2/3 de `tasks/revise-hook.md`, IGNORANDO a regra "todo loop fecha no corpo": na micro lead, o loop-mestre e os loops de passagem ficam abertos de propósito.
- Cortar conectores e muletas narrativas (lente do @ad-mentor): ritmo americano, direto.

### Passo 7: Bridge CTA (continuação)
Adaptar "Type 6: Continuation CTA" e "TECHNIQUE 4: CTA OPEN LOOP" de `tasks/revise-cta.md`:
- Manda a pessoa **continuar assistindo** (keep watching, stay with me, in the next few minutes you'll hear...), nunca clicar.
- Proibido: Learn More, click, tap, button, link, "below", "swipe".
- Promete com especificidade o que vem a seguir no vídeo e cria custo de sair agora (o que ela perde se fechar).
- Termina com loop aberto.
- Com `LEAD:`: a última frase entrega exatamente para a primeira frase da lead, sem repetir as palavras dela, sem contradizer e sem prometer algo que ela não cumpre.
- Evitar fórmulas saturadas de continuação ("pay close attention because in the next few seconds..."). Variar.

### Passo 8: Ganchos
- **Primary Hook (Micro Lead):** a abertura do anúncio original, preservada (ajuste mínimo só se o Passo 1 apontou fraqueza).
- **Alternative Hook A/B/C:** três aberturas alternativas para teste do início do vídeo, com ângulos diferentes entre si, nicho claro nos primeiros segundos e informação mais curiosa no começo. Todas precisam encaixar na mesma primeira frase do Body.

### Passo 9: Scorecard e validação
**Retention Scorecard (/50)**, com 0 a 10 em cada eixo e uma frase de justificativa:
- **Hook Grip:** o primeiro segundo segura?
- **Loop Density:** existe loop aberto em toda fronteira de bloco?
- **Proof:** as provas sustentam a promessa sem invenção?
- **Visual Scenes:** as afirmações viraram cenas?
- **Bridge Strength:** o CTA torna impossível parar de assistir e encaixa na lead?
Qualquer eixo abaixo de 7 → reforçar esse eixo e reavaliar (no máximo 2 rodadas).

## Validação final (antes de salvar)
Checar via shell sempre que possível:
- [ ] Palavras (Primary Hook + Body + Bridge CTA) entre 1,5x e 2,5x a origem
- [ ] Zero dígitos soltos na copy (exceto siglas médicas)
- [ ] Zero travessões
- [ ] Nenhum "Learn More", "click", "tap", "button", "link", "below", "swipe"
- [ ] Nenhum "read" / "reading" referindo-se ao conteúdo
- [ ] Copy 100% em inglês
- [ ] Nomes de mecanismo, lugares e autoridades presentes na origem ou nas referências
- [ ] Toda prova listada com fonte permitida
- [ ] Loop-mestre aberto (mecanismo nomeado, não explicado)
- [ ] Pelo menos 1 loop marcado como "entregue à lead/VSL" no Ledger
- [ ] A última frase do Bridge CTA termina com loop aberto (e encaixa na primeira frase da lead, se houver)
- [ ] Zero anotações internas dentro da copy
Se algum item falhar, corrigir antes de salvar.

## Formato do arquivo salvo

```markdown
# Micro Lead: {niche ou "sem nicho"} ({YYYY-MM-DD HH:mm})
- Fonte: {colado | ref #N | caminho}
- Lead da VSL: {fornecida | não fornecida}
- Palavras: origem {N} · micro lead {M} ({ratio}x) · narração estimada {S}s

## Anúncio de origem
{anúncio como foi recebido}

## Micro Lead

**Primary Hook (Micro Lead):**
...

**Alternative Hook A:**
...

**Alternative Hook B:**
...

**Alternative Hook C:**
...

**Body:**
...

**Bridge CTA:**
...

## Loop Ledger
| # | Loop | Tipo (mestre / micro / passagem) | Onde abre | Onde fecha |
|---|---|---|---|---|

## Provas usadas
| Prova | Fonte |
|---|---|

## Retention Scorecard
| Eixo | Nota | Por quê |
|---|---|---|
| Hook Grip | /10 | |
| Loop Density | /10 | |
| Proof | /10 | |
| Visual Scenes | /10 | |
| Bridge Strength | /10 | |
| **Total** | **/50** | |

## O que foi preservado do original
- {peça intocável} → {onde aparece na micro lead}

## Ponte para a lead
{Com lead: a última frase da micro lead + a primeira frase da lead, lado a lado. Sem lead: o que a VSL precisa responder logo no início para cumprir os loops de passagem.}
```
