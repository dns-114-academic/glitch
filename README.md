# Glitch

*[Read in English](README.en.md)*

Un petit langage impératif qui reprend le pseudo-code français d’algorithmique, et son analyseur écrit avec **JavaCC et JJTree**. Projet de compilation réalisé à trois.

```
ALGO exemple

FONCTION carre ENTR Entier x SORTIE Entier
DEBUT
  RETOURNER x * x
FIN

GLITCH DEBUT
  VAR Entier i;
  POUR i DE 1 A 5 FAIRE
    AFFICHE_ENTIER(carre(i));
  FIN
FIN
```

## Ce que fait le projet
- Analyse lexicale et syntaxique, avec messages d’erreur situés (ligne et colonne).
- Construction et affichage de l’arbre syntaxique.
- **Pas d’analyse sémantique** : types, déclarations et portées ne sont pas vérifiés, et le programme n’est pas exécuté.

## Étapes
| Étape | Contenu |
|---|---|
| 1. [Spécification](docs/01-specification.pdf) | première description informelle du langage |
| 2. [Grammaire](docs/02-grammaire.pdf) | grammaire formelle |
| 3. [Analyseur](src/Glitch.jjt) | implémentation et tests |

Le langage a évolué entre la spécification et l’analyseur (`FONCTION` et `PROCEDURE` au lieu de `ALGO`, `Reel` au lieu de `Flottant`, lectures et affichages typés). **En cas d’écart, l’analyseur fait foi.**

## Lancer
Prérequis : JDK 17 ou plus, et [JavaCC 7.0.13](https://javacc.github.io/javacc/) à placer dans `lib/javacc.jar`.

```sh
sh tests.sh                                             # construit et teste
java -cp build Glitch tests/valides/1_valide.glitch     # affiche l’arbre
```

Sous Windows, après construction : `tests_invalides.ps1`.

## Tests
Quatre programmes invalides sont rejetés, deux programmes sont acceptés. `4_semantique_invalide.glitch` est accepté volontairement : sa syntaxe est correcte, ses erreurs sont sémantiques.
