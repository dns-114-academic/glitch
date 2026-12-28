# Glitch

*[Lire en français](README.md)*

A small imperative language based on French algorithmic pseudo-code, with its parser written in **JavaCC and JJTree**. Compiler course project, team of three.

```
ALGO example

FONCTION square ENTR Entier x SORTIE Entier
DEBUT
  RETOURNER x * x
FIN

GLITCH DEBUT
  VAR Entier i;
  POUR i DE 1 A 5 FAIRE
    AFFICHE_ENTIER(square(i));
  FIN
FIN
```

## What it does
- Lexical and syntax analysis, with located error messages (line and column).
- Builds and prints the syntax tree.
- **No semantic analysis**: types, declarations and scopes are not checked, and programs are not executed.

## Language at a glance
| Glitch | Meaning |
|---|---|
| `GLITCH DEBUT … FIN` | entry point |
| `VARGLOB DEBUT … VARGLOB FIN` | global variables |
| `FONCTION … ENTR … SORTIE …` / `PROCEDURE … ENTR …` | function / procedure |
| `Entier`, `Reel`, `Booleen`, `Chaine` | integer, real, boolean, string |
| `x : x + 1;` | assignment (`==` is equality) |
| `SI … ALORS … SINON … FIN` | if / else |
| `TANTQUE … FAIRE … FIN` / `POUR i DE a A b FAIRE … FIN` | while / for loop |
| `LIRE_ENTIER(x);` / `AFFICHE_ENTIER(x);` | read / print (one per type) |
| `ET`, `OU`, `NON`, `div`, `mod` | and, or, not, integer division, remainder |

## Milestones
| Step | Content |
|---|---|
| 1. [Specification](docs/01-specification.en.md) ([French original](docs/01-specification.pdf)) | first informal description |
| 2. [Grammar](docs/02-grammar.en.md) ([French original](docs/02-grammaire.pdf)) | formal grammar |
| 3. [Parser](src/Glitch.jjt) | implementation and tests |

The language changed between the specification and the parser. **Where they differ, the parser is authoritative.** Error messages are in French.

## Run
Requirements: JDK 17 or later, and [JavaCC 7.0.13](https://javacc.github.io/javacc/) saved as `lib/javacc.jar`.

```sh
sh tests.sh                                             # build and test
java -cp build Glitch tests/valides/1_valide.glitch     # print the tree
```

## Tests
Four invalid programs are rejected and two programs are accepted. `4_semantique_invalide.glitch` is accepted on purpose: its syntax is correct, its errors are semantic.
