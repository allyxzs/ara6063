# Cronista de Águas e Enchentes Urbanas · ARA 6063

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6063/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6063/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cronista de Águas e Enchentes Urbanas logo">

**Diário de chuvas fortes e transtornos.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Diário de chuvas fortes e transtornos. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Data, duração, ruas afetadas e o que ajudou: um diário de chuva simples transforma memórias soltas em padrão que vizinhos e prefeitura podem usar.
- Escreva de um lugar seguro depois da chuva; o diário nunca substitui alertas oficiais e, em emergência, ligue para os serviços de emergência.
- Progresso é informação, não pressão: uma semana de cidade mais lenta é dado para o plano, e a vida real dita o ritmo antes de qualquer prazo.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seus vizinhos, sua casa ou você é enviado a lugar nenhum.

![Print da tela](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60630> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Dias de chuva forte a registrar no ano** = `120.0`
- **Registros já escritos** = `45.0`
- **Registros escritos por semana** = `5.0`
- **Semanas de diário** = `12.0`

Saídas:

- **Registros que faltam escrever**: `75.0`
- **Necessário por semana**: `6.25`
- **Projeção de registros**: `105.0`
- **Progresso do diário (%)**: `37.5`

```console
$ ./bin/ara6063 demo
Urban Water & Floods Chronicler
{"agent": "ara6063", "name": "Urban Water & Floods Chronicler", "inputs": [120.0, 45.0, 5.0, 12.0], "result": [75.0, 6.25, 105.0, 37.5]}
$ ./bin/ara6063 calculate 120.0 45.0 5.0 12.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6063","port":60630}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. Não substitui a Defesa Civil nem os serviços de emergência: em enchente, siga as orientações oficiais e nunca atravesse ruas alagadas. Escreva de um lugar seguro depois da chuva; o diário nunca substitui alertas oficiais e, em emergência, ligue para os serviços de emergência.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, um diff do gráfico e um build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (60xx · Bairro, Cidade & Vida Urbana).
