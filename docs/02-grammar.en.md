# Glitch — Grammar

Compiler course project, milestone 2. English version of [02-grammaire.pdf](02-grammaire.pdf). Keywords are French because they are part of the language.

| Notation | Meaning |
|---|---|
| `->` | derives into |
| `[X]` | X is optional (0 or 1 time) |
| `(X)*` | X repeated 0 or more times |
| `(X)+` | X repeated 1 or more times |
| `e` | epsilon (empty) |
| `"x"` | terminal |
| `\|` | alternative |

## 1. Program structure
```
Programme     -> "ALGO" ID [ZoneGlobale] (FonctDef | ProcDef)* DefGlitch
ZoneGlobale   -> "VARGLOB" "DEBUT" Declaration (Declaration)* "VARGLOB" "FIN"
FonctDef      -> "FONCTION" ID "ENTR" [Parametres] "SORTIE" Type
                 "DEBUT" Corps "RETOURNER" Expression "FIN"
ProcDef       -> "PROCEDURE" ID "ENTR" [Parametres] "DEBUT" Corps "FIN"
DefGlitch     -> "GLITCH" "DEBUT" Corps "FIN"
Parametres    -> Type ID ("," Type ID)*
```

## 2. Function body
```
Corps         -> ("VAR" Declaration)* (Instruction)*
Declaration   -> Type ID ("," ID)* ";"
Type          -> "Entier" | "Reel" | "Booleen" | "Chaine"
```

## 3. Instructions
```
Instruction     -> Affectation | AppelProcedure | Lecture | Affichage
                 | Si | TantQue | Pour
Affectation     -> ID ":" Expression ";"
AppelProcedure  -> ID "(" [Arguments] ")" ";"
Lecture         -> ("LIRE_ENTIER" | "LIRE_REEL" | "LIRE_BOOLEEN" | "LIRE_CHAINE")
                   "(" ID ")" ";"
Affichage       -> "AFFICHE_ENTIER"  "(" ExprArith ")" ";"
                 | "AFFICHE_REEL"    "(" ExprArith ")" ";"
                 | "AFFICHE_BOOLEEN" "(" ExprBool ")" ";"
                 | "AFFICHE_CHAINE"  "(" Chaine ")" ";"
Si              -> "SI" ExprBool "ALORS" (Instruction)+
                   ["SINON" (Instruction)+] "FIN"
TantQue         -> "TANTQUE" ExprBool "FAIRE" (Instruction)+ "FIN"
Pour            -> "POUR" ID "DE" ExprArith "A" ExprArith "FAIRE" (Instruction)+ "FIN"
```

## 4. Expressions
```
Expression  -> ExprArith | ExprBool
ExprArith   -> ExprArith ("+" | "-" | "*" | "/" | "div" | "mod") ExprArith
             | "-" ExprArith
             | "(" Expression ")"
             | Entier | Reel | Chaine | ID | Appel
ExprBool    -> ExprBool ("OU" | "ET") ExprBool
             | "NON" ExprBool
             | "(" Expression ")"
             | "vrai" | "faux" | Compar | ID | Appel
Compar      -> ExprArith OperB ExprArith
OperB       -> "==" | "<>" | "<=" | ">=" | "<" | ">"
Appel       -> ID "(" [Arguments] ")"
Arguments   -> Expression ("," Expression)*
```

## 5. Lexicon
```
ID                -> [a-zA-Z][a-zA-Z0-9_]*
Entier            -> [0-9]+
Reel              -> [0-9]+ "." [0-9]+
Texte             -> any printable character except '"' and line break
Chaine            -> '"' Texte '"'
CommentaireLigne  -> "//" (Texte)*
CommentaireBloc   -> "/*" (anything)* "*/"
Blancs            -> space | tab | line break
```

## 6. Reserved words
```
FONCTION PROCEDURE ALGO VARGLOB ENTR SORTIE DEBUT FIN VAR GLITCH RETOURNER
SI ALORS SINON TANTQUE POUR DE A FAIRE
LIRE_ENTIER LIRE_REEL LIRE_BOOLEEN LIRE_CHAINE
AFFICHE_ENTIER AFFICHE_REEL AFFICHE_BOOLEEN AFFICHE_CHAINE
Entier Reel Booleen Chaine
ET OU NON div mod
vrai faux
```

> The arithmetic and boolean expression rules are ambiguous as written; the parser resolves this with operator precedence (see [specification](01-specification.en.md), section 6.1).
