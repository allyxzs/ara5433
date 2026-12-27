# 🍎 ARA 5433 · Guía · Meriendas Saludables Infantiles

[![CI](https://github.com/allyxzs/ara5433/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5433/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5433/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5433/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5433/)

## Acerca de
Agente local-first y trilingüe para **Meriendas Saludables Infantiles** en el rol de **Guía**. Registra momentos y arma la retrospectiva.

- 🍎 Metas de meriendas saludables infantiles
- 🍎 Kit de meriendas saludables infantiles
- 🍎 Calendario de meriendas saludables infantiles
- 🍎 Favoritos de meriendas saludables infantiles

## Captura
![ARA 5433 screenshot](docs/screenshot.png)

## Demostración
![ARA 5433 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5433.cr` with specs in `spec/ara5433_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
