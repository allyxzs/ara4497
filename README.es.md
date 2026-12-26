# 🕯️ ARA 4497 · Cronista · Recuerdos de lectura

[![CI](https://github.com/allyxzs/ara4497/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4497/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4497/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4497/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4497/)

## Acerca de
Agente local-first y trilingüe para **Recuerdos de lectura** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🕯️ Primer favorito
- 🕯️ Libros regalados
- 🕯️ Notas al margen
- 🕯️ Año en libros

## Captura
![ARA 4497 screenshot](docs/screenshot.png)

## Demostración
![ARA 4497 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no reproduce textos protegidos más allá de citas breves que tú mismo añadas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4497.cr` with specs in `spec/ara4497_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
