# OpenAI Prompt Engineering Guide

> Bron: https://platform.openai.com/docs/guides/prompt-engineering

## Kernstrategieën

### 1. Schrijf duidelijke instructies

- **Wees specifiek:** Hoe meer detail, hoe relevanter het antwoord
- **Gebruik delimiters:** Scheid secties met `"""`, `###`, of XML-tags
- **Specificeer stappen:** Breek complexe taken op in genummerde stappen
- **Geef voorbeelden:** Few-shot prompting met input/output paren
- **Specificeer output-lengte:** Geef aan hoeveel woorden/paragrafen/bullets je verwacht

### 2. Geef referentietekst

- **Verwijs naar documenten:** "Gebruik het volgende artikel om de vraag te beantwoorden"
- **Citeer bronnen:** "Citeer relevante passages uit de context"
- Voorkomt hallucinations bij feitelijke vragen

### 3. Splits complexe taken op

- **Subtaak decompositie:** Breek workflows op in stappen
- **Intent classificatie:** Classificeer queries eerst, routeer dan naar juiste handler
- **Samenvattingsketens:** Voor lange documenten: vat secties samen, combineer samenvattingen

### 4. Geef het model tijd om na te denken

- **Chain-of-thought:** "Denk stap voor stap na"
- **Inner monologue:** Laat het model eerst redeneren, geef dan pas het antwoord
- **Zelfcontrole:** "Heb je iets gemist in je vorige antwoord?"

### 5. Gebruik externe tools

- **Embeddings voor kennisophaal:** RAG (Retrieval-Augmented Generation)
- **Code execution:** Laat het model code schrijven en uitvoeren
- **Function calling:** Definieer functies die het model kan aanroepen

### 6. Test systematisch

- **Evals:** Definieer evaluatiecriteria en meet prestaties
- **A/B testing:** Vergelijk verschillende prompt-varianten
- **Gold standard:** Gebruik referentie-antwoorden voor automatische beoordeling

## Relevantie voor .daan Architectuur

| Strategie | .daan Implementatie |
|---|---|
| Duidelijke instructies | `system_intent` in prompt contracts |
| Referentietekst | MCP-interface haalt live context op |
| Subtaak decompositie | DAG-builder skill |
| Chain-of-thought | `reasoning_depth: deep` in contracts |
| Externe tools | MCP servers, tool endpoints |
| Systematisch testen | Preflight checks, verifier agent |
