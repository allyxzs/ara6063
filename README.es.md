# Cronista de Aguas e Inundaciones Urbanas · ARA 6063

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6063/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6063/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cronista de Aguas e Inundaciones Urbanas logo">

**Diario de lluvias intensas y trastornos.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Diario de lluvias intensas y trastornos. La demo es offline y determinística: misma entrada, misma salida, siempre.

- Fecha, duración, calles afectadas y qué ayudó: un diario de lluvia sencillo convierte recuerdos sueltos en un patrón que vecinos y ciudad pueden usar.
- Escribe desde un lugar seguro después de la lluvia; el diario nunca reemplaza alertas oficiales y, en una emergencia, llama a los servicios de emergencia.
- El progreso es información, no presión: una semana de ciudad más lenta es un dato para el plan, y la vida real marca el ritmo antes que cualquier plazo.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tus vecinos, tu casa o ti se envía a ningún lugar.

![Captura de pantalla](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60630> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinística)

Entradas (ver `exemplo/entrada.json`):

- **Días de lluvia intensa por registrar este año** = `120.0`
- **Registros ya escritos** = `45.0`
- **Registros escritos por semana** = `5.0`
- **Semanas de diario** = `12.0`

Salidas:

- **Registros que faltan escribir**: `75.0`
- **Necesario por semana**: `6.25`
- **Proyección de registros**: `105.0`
- **Progreso del diario (%)**: `37.5`

```console
$ ./bin/ara6063 demo
Urban Water & Floods Chronicler
{"agent": "ara6063", "name": "Urban Water & Floods Chronicler", "inputs": [120.0, 45.0, 5.0, 12.0], "result": [75.0, 6.25, 105.0, 37.5]}
$ ./bin/ara6063 calculate 120.0 45.0 5.0 12.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6063","port":60630}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. No reemplaza a la Defensa Civil ni a los servicios de emergencia: en una inundación, sigue las orientaciones oficiales y nunca cruces calles inundadas. Escribe desde un lugar seguro después de la lluvia; el diario nunca reemplaza alertas oficiales y, en una emergencia, llama a los servicios de emergencia.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinístico), la demo, un diff del gráfico y una compilación limpia.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (60xx · Barrio, Ciudad y Vida Urbana).
