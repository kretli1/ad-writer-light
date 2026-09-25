# review-ad

Revisão sob demanda de 1 anúncio, no estilo de uma mentoria de copy: separa psicologia e comunicação, diagnostica saturação, avalia New Idea, ganchos e conectores, e entrega uma versão reescrita aplicando o próprio feedback.

```yaml
task:
  id: review-ad
  name: "Ad Mentor Review (on-demand)"
  squad: ad-writer-light
  agent: ad-mentor
  command: "*review [{niche}]"
  execution_mode: on_demand
  elicit: ad_only
  zero_questions: true

  scope_rule: |
    Esta task NÃO faz parte de nenhum pipeline (*solo-* ou *-batch).
    Ela só roda quando o usuário chama *review e cola um anúncio.
    É a única exceção à regra "no isolated revisions" do squad, porque revisa
    anúncios trazidos pelo usuário, não a saída de uma camada.

  inputs:
    ad:
      required: true
      source: "Colado pelo usuário na mesma mensagem do *review ou na mensagem seguinte"
      accepted: "PT-BR ou EN-US; Format A, Format B ou texto corrido"
      if_missing: "Pedir para colar o anúncio (única pergunta permitida)"
    niche:
      required: false
      usage: |
        Se informado e existir input/{niche}/reference-ads.md: usar as referências como
        termômetro de saturação (fórmulas, frases de aterrissagem, palavras de poder e nomes
        chiclete que se repetem em muitas referências = risco alto de saturação) e como
        fonte de vocabulário para nomes de mecanismo na reescrita.
        Se existir data/{niche}/pattern-analysis.yaml, usá-lo como apoio.
        Sem nicho: revisar só com o framework do ad-mentor; nomes de mecanismo na reescrita
        vêm exclusivamente do próprio anúncio enviado.

  output:
    path_with_niche: "output/{niche}/review-{YYYYMMDD-HHmm}/review.md"
    path_without_niche: "output/_reviews/review-{YYYYMMDD-HHmm}/review.md"
    chat: "Mostrar o review completo no chat e informar o caminho do arquivo"
    timestamp: "Obter via shell (date +%Y%m%d-%H%M), nunca inventar"
```

## Execução

### Passo 0: Preparação
- Registrar o anúncio original exatamente como foi enviado.
- Contar as palavras do anúncio original (base da paridade de tamanho da reescrita).
- Se o anúncio estiver em PT-BR, entender o conteúdo em PT-BR; a reescrita sairá em inglês.
- Se houver nicho, ler `input/{niche}/reference-ads.md` inteiro antes de revisar.

### Passo 1: O que está funcionando
Liste de 2 a 5 pontos concretos que já estão bons (citando o trecho) e que devem ser preservados. Nada de elogio genérico.

### Passo 2: Raio-X da psicologia
Identifique e avalie:
- **Promessa:** qual é, e se é crua ou embalada
- **Avatar:** quem fala e com quem fala; se é o público certo (quem de fato compra)
- **Formato implícito:** que tipo de conteúdo orgânico esse anúncio imita (se imitar algum)
- **Superestrutura:** quem usa o segredo e qual resultado obtém
- **Ângulo e nome chiclete:** existem? são fortes?
- **Estrutura invisível:** desmonte as primeiras frases peça por peça (palavra de poder, frase de poder, abertura de loop, promessa, superestrutura etc.), indicando a FUNÇÃO de cada peça.
- **Anúncio modelado?** Se o anúncio parece uma cópia quase idêntica de um validado (troca de poucas palavras), diga isso claramente e explique por que é um problema.

### Passo 3: Check de saturação ("dois caras numa moto")
Tabela com cada elemento em risco:

| Elemento | Trecho | Risco (alto/médio/baixo) | Por quê |
|---|---|---|---|

Verifique obrigatoriamente: palavra de poder do gancho, frase de poder, frase de aterrissagem (primeira frase do corpo), analogias, promessa, nome chiclete, formato/avatar. Com nicho, cite quantas referências repetem o padrão.

### Passo 4: New Idea
- Existe New Idea? Aplique o teste: o lead conseguiria contar esse anúncio para alguém no fim do dia?
- Verifique os três elementos: personagem/ponto de vista diferente, cena específica, tensão (estranho, proibido, urgente ou curioso).
- Se faltar, proponha de 2 a 3 New Ideas. Cada uma com: descrição em uma frase, quem conta, a cena, a tensão e o raciocínio lógico de por que deve funcionar.

### Passo 5: Ganchos
Avalie cada gancho do anúncio (se for Format B, os 4):
- O nicho fica claro nos primeiros segundos?
- Tem isca (curiosidade, especificidade, nome chiclete, emoção)?
- A informação mais curiosa está no início ou escondida no fim?
- É informação óbvia que todo mundo já sabe?
- Fala com o público que compra?
- Passa no teste do sofá às três da manhã?
- A palavra de poder está saturada?

Para cada gancho fraco, mostre uma versão melhorada (em inglês) e explique a mudança.

### Passo 6: Comunicação
- Liste conectores e muletas narrativas (citando o trecho exato) e mostre a versão cortada.
- Aponte frases que introduzem a informação em vez de dizê-la.
- Aponte prolixidade e trechos com ritmo brasileiro demais para o mercado americano.

### Passo 7: Veredito
- Um parágrafo direto resumindo o diagnóstico (ex.: "comunicação está limpa, mas é uma copy genérica sem New Idea").
- Notas de 0 a 10 por eixo: **Psicologia**, **Comunicação**, **New Idea**, **Ganchos**.
- Os 3 ajustes de maior impacto, em ordem.

### Passo 8: Versão reescrita
Reescreva o anúncio em inglês (US), Format B:

```
**Primary Hook (Revised):**
...

**Alternative Hook A:**
...

**Alternative Hook B:**
...

**Alternative Hook C:**
...

**Body:**
...

**CTA:**
...
```

Regras da reescrita:
- Mantenha a psicologia validada que funciona; troque a comunicação dos elementos saturados.
- Aplique a New Idea escolhida (diga qual antes da copy).
- Preserve o que o Passo 1 marcou como forte.
- Corte conectores; informação mais curiosa primeiro nos ganchos.
- Os 3 ganchos alternativos exploram ângulos diferentes entre si.
- Paridade de tamanho: 80% a 120% das palavras do original.
- Regras universais do squad: números por extenso (siglas médicas mantêm dígitos), zero travessões, voiceover (hear/listening), botão "Learn More" sem cor/animação/forma/tamanho, nenhum nome de mecanismo, lugar, autoridade ou marca inventado, zero anotações dentro da copy.

### Passo 9: Porquê de cada decisão
Tabela curta:

| Decisão na reescrita | Motivo |
|---|---|

## Validação final (antes de salvar)
Checar na reescrita, reaproveitando os critérios de `checklists/ad-quality-gate.md`:
- [ ] Zero dígitos soltos (exceto siglas médicas)
- [ ] Zero travessões
- [ ] Nenhuma ocorrência de "read" / "reading" referindo-se ao anúncio
- [ ] Botão "Learn More" (ou o rótulo que o anúncio original já usava), sem cor/animação/forma/tamanho
- [ ] Copy 100% em inglês; feedback 100% em PT-BR
- [ ] Nomes de mecanismo presentes no anúncio original ou nas referências do nicho
- [ ] Contagem de palavras dentro de 80% a 120% do original
Se algum item falhar, corrija antes de salvar.

## Formato do arquivo salvo

```markdown
# Review: {niche ou "sem nicho"} ({YYYY-MM-DD HH:mm})

## Anúncio original
{anúncio como foi enviado}

## 1. O que está funcionando
## 2. Raio-X da psicologia
## 3. Saturação
## 4. New Idea
## 5. Ganchos
## 6. Comunicação
## 7. Veredito
## 8. Versão reescrita
## 9. Porquê de cada decisão

---
Palavras: original {N} · reescrita {M} ({pct}%)
```
