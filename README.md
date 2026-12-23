# Estructuras Discretas

Repositorio de ejercicios y programas de **Estructuras Discretas** desarrollados en **Prolog** y **C++** para la Escuela Profesional de Ingeniería de Sistemas (EPIS) — Universidad Nacional del Altiplano, Puno.

- **Autor:** [@FreddyChrome](https://github.com/Freddychrome)
- **Lenguajes:** SWI-Prolog y C++17

## Resumen e Índice

| # | Módulo | Lenguaje | Archivo |
| :-: | :--- | :---: | :--- |
| 1 | [Relaciones Familiares y Paradojas Genealógicas](#1-relaciones-familiares-y-paradojas-en-prolog) | Prolog | [`Relaciones.pl`](RELACIONES%20FAMILIARES%20EN%20PROLOG/Relaciones.pl) |
| 2 | [Número Cromático de un Grafo (Prolog)](#2-numero-cromatico-en-prolog) | Prolog | [`numero_cromatico_grafo.pl`](NUMERO%20CROMATICO%20EN%20PROLOG/numero_cromatico_grafo.pl) |
| 3 | [Número Cromático de un Grafo (C++)](#3-numero-cromatico-en-c) | C++ | [`numeroCromatico.cpp`](NUMERO%20CROMATICO%20EN%20C%2B%2B/numeroCromatico.cpp) |

## 1. Relaciones Familiares y Paradojas en Prolog

Base de conocimiento en SWI-Prolog con 5 generaciones, parentesco por consanguinidad, afinidad, adopción y compadrazgo, grados de parentesco hasta tercer grado y paradojas genealógicas (*abuelo de sí mismo*, *bisabuelo de sí mismo*, *padre y yerno*, *hijo y tío*, *hermano y nieto* y *primos dobles*).

### [Relaciones.pl](RELACIONES%20FAMILIARES%20EN%20PROLOG/Relaciones.pl)

![Ejecución de Relaciones.pl](https://github.com/Freddychrome/estructuras-discretas/blob/capturas/CAPTURAS%20ESTRUCTURAS/Relaciones_Prolog.png?raw=true)

## 2. Numero Cromatico en Prolog

Cálculo declarativo del número cromático mínimo $K$ y una coloración válida para un grafo no dirigido de 6 vértices en SWI-Prolog.

### [numero_cromatico_grafo.pl](NUMERO%20CROMATICO%20EN%20PROLOG/numero_cromatico_grafo.pl)

![Ejecución de numero_cromatico_grafo.pl](https://github.com/Freddychrome/estructuras-discretas/blob/capturas/CAPTURAS%20ESTRUCTURAS/Numero_Cromatico_Prolog.png?raw=true)

## 3. Numero Cromatico en C++

Implementación iterativa por retroceso (*backtracking*) en C++ orientada a objetos para calcular el número cromático mínimo y mostrar una coloración válida para grafos ingresados por consola.

### [numeroCromatico.cpp](NUMERO%20CROMATICO%20EN%20C%2B%2B/numeroCromatico.cpp)

![Ejecución de numeroCromatico.cpp](https://github.com/Freddychrome/estructuras-discretas/blob/capturas/CAPTURAS%20ESTRUCTURAS/Numero_Cromatico_CPP.png?raw=true)
