# Glitch — Informal language specification

Compiler course project, milestone 1. English translation of [01-specification.pdf](01-specification.pdf).

> This document describes the **first version** of the language. The [grammar](02-grammar.en.md) and the parser changed some of it (`FONCTION` / `PROCEDURE`, `Reel`, one read and print instruction per type). Where they differ, the parser is authoritative. Keywords are French because they are part of the language.

## 1. Overview
Glitch is a procedural language: a program is split into reusable functions, and instructions run one after another. That order is controlled by conditions, loops and function calls. Data (variables) is kept separate from behaviour (instructions).

Glitch follows the French pseudo-code used to teach algorithms:

- `SI … ALORS … SINON … FIN` and `SI … ALORS … FIN` (if / else)
- `TANTQUE … FAIRE … FIN` (while)
- `POUR … DE … A … FAIRE … FIN` (for … from … to)
- assignment is written `:` and comments `//`

### 1.1 Design choices
- **French keywords in capitals** (`SI`, `TANTQUE`, `DEBUT`, `FIN`…), easy to tell apart from variable names.
- **Blocks delimited by words** (`DEBUT … FIN`, `ALORS … FIN`), as in pseudo-code.
- **Assignment written `:`**, so it cannot be confused with the equality test `==`.
- **Mandatory types**: every variable has a type, checked before execution. Text and numbers cannot be added.
- **A single automatic conversion**, from `Entier` to `Flottant`. All others are forbidden.
- **Two divisions**: `/` gives a decimal result, `div` the integer quotient.
- **A single named entry point**: the `GLITCH` function, where execution always starts.

## 2. Program structure
```
// 1. A comment saying what the program does (optional)

// 2. Global variables (optional)
VARGLOB DEBUT
   Entier score ;
VARGLOB FIN

// 3. Functions (as many as needed, possibly none)
ALGO moyenne
ENTR Flottant a, Flottant b
SORTIE Flottant
DEBUT
   RETOURNER (a + b) / 2 ;
FIN

// 4. The GLITCH function, mandatory entry point, always last
ALGO GLITCH
ENTR RIEN
SORTIE Entier
DEBUT
   AFFICHE(moyenne(12, 15)) ; // prints 13.5
   RETOURNER 0 ;
FIN
```

### 2.1 Global variables
The area starts with `VARGLOB DEBUT` and ends with `VARGLOB FIN`. Each line in between declares one or more variables as `Type name ;`. A global variable can be used in every function. A program without global variables omits the area.

```
VARGLOB DEBUT
  Entier score ;
  Chaine nomJoueur ;
  Flottant moyenne, total ;
VARGLOB FIN
```

### 2.2 Functions
| Part | Role | Example |
|---|---|---|
| `ALGO name` | header: names the function | `ALGO moyenne` |
| `ENTR` | parameters, separated by commas, or `RIEN` (nothing) | `ENTR Flottant a, Flottant b` |
| `SORTIE` | type of the returned value, or `RIEN` | `SORTIE Flottant` |
| `DEBUT … FIN` | body: local declarations, then instructions | see below |

- The `ALGO`, `ENTR` and `SORTIE` lines do not end with `;`.
- `ENTR` and `SORTIE` are always written, with `RIEN` when there is nothing.
- An `ALGO` returning a value is a function. An `ALGO` with `SORTIE RIEN` is a procedure.
- Two functions cannot share a name.
- Order does not matter: a function may call one written further down.

```
ALGO direBonjour
ENTR Chaine prenom
SORTIE RIEN
DEBUT
  AFFICHE("Hello ", prenom) ;
FIN
```

### 2.3 The GLITCH function
`GLITCH` is where the program starts. It calls the other functions and, at the end, reports whether everything went well by returning `0`.

- It exists exactly once and is written last.
- It is always written with `ENTR RIEN` and `SORTIE Entier`.
- It ends with `RETOURNER 0 ;` on success; another value signals a problem.
- No function may call `GLITCH`.

## 3. Lexical elements
### 3.1 Whitespace and comments
Spaces, tabs and line breaks only separate words; indentation has no effect. `//` comments to the end of the line and `/* … */` comments a block.

```
/* This program computes
   the average of two marks. */
moyenne : (note1 + note2) / 2 ; // compute the average
```

### 3.2 Case
The language is case-sensitive: `total`, `Total` and `TOTAL` are three different names. Reserved words are written exactly as below: `si` is not `SI`.

### 3.3 Reserved words
| Category | Words |
|---|---|
| Program structure | `VARGLOB ALGO ENTR SORTIE DEBUT FIN VAR GLITCH RIEN RETOURNER` |
| Conditions and loops | `SI ALORS SINON TANTQUE POUR DE A FAIRE` |
| Input and output | `LIRE AFFICHE` |
| Types | `Entier Flottant Booleen Chaine` |
| Operators | `ET OU NON div mod` |
| Values | `vrai faux` |

### 3.4 Names
A name starts with an unaccented letter (a–z, A–Z), followed by letters, digits or `_`: `x`, `note1`, `prix_total`, `nbEleves`. Accents are not allowed in comments either.

### 3.5 Literals
| Value | How to write it | Examples |
|---|---|---|
| Integer | digits, no useless leading zero | `0`, `7`, `2048` |
| Decimal number | a point with at least one digit on each side | `3.2`, `0.5`, `10.0` |
| Boolean | `vrai` or `faux`, in lower case | `vrai` |
| String | between double quotes, on one line, with no `"` inside | `"Bonjour"`, `"élève"` |

### 3.6 Symbols
Arithmetic and comparison symbols are covered in 6.2. The others: `:` assigns a value; `( )` groups a computation or surrounds arguments; `,` separates parameters, arguments or declared variables; `;` ends an instruction.

## 4. Types and values
A variable gets its type at declaration and never changes it. A newly declared variable already holds its default value.

| Type | Holds | Examples | Default |
|---|---|---|---|
| `Entier` | integers, positive or negative | `-3`, `0`, `6` | `0` |
| `Flottant` | decimal numbers | `3.2`, `-0.5`, `10.0` | `0.0` |
| `Booleen` | true or false | `vrai` | `faux` |
| `Chaine` | text of any length | `"Bonjour"`, `""` | `""` |

### 4.1 Conversions
The only automatic conversion goes from `Entier` to `Flottant`: wherever a `Flottant` is expected, an `Entier` may be given. With `VAR Flottant f`, the assignment `f : 3` stores `3.0`.

## 5. Declarations
Every variable is declared, with a type and a name, before use. It cannot be given a value at that point: it receives its default value and is assigned later.

### 5.1 Global variables
Declared at the top of the file, between `VARGLOB DEBUT` and `VARGLOB FIN`. All functions can read and modify them.

### 5.2 Local variables
Declared with `VAR Type name ;` at the start of the body, right after `DEBUT`. They only exist in that function. Several variables of one type can be declared together: `VAR Entier a, b, c ;`.

```
ALGO aireRectangle
ENTR Flottant longueur, Flottant largeur
SORTIE Flottant
DEBUT
  VAR Flottant aire ;
  aire : longueur * largeur ;
  RETOURNER aire ;
FIN
```

### 5.3 Scope and names
A global variable is usable everywhere; a local variable or parameter only inside its function. A name cannot be used twice: for two globals; for two variables of the same function; for a local (or parameter) and a global; for a variable and a function.

## 6. Expressions
An expression produces a value: `3 + 4`, `note >= 10`, `"Gli" + "tch"`, `carre(5)`.

### 6.1 Operator precedence
From highest to lowest; parentheses always override it.

| Level | Operators | Grouping |
|---|---|---|
| 1 | values, variables, calls, `( )` | — |
| 2 | unary `-` | prefix |
| 3 | `*` `/` `div` `mod` | left to right |
| 4 | `+` `-` | left to right |
| 5 | `==` `<>` `<` `<=` `>` `>=` | cannot be chained |
| 6 | `NON` | prefix |
| 7 | `ET` | left to right |
| 8 | `OU` | left to right |

### 6.2 Meaning and types
| Operator | Meaning | Accepts | Result |
|---|---|---|---|
| `+` `-` `*` | add, subtract, multiply | two numbers | `Entier` if both are, otherwise `Flottant` |
| `+` | concatenation | two `Chaine` | `"Gli" + "tch"` gives `"Glitch"` |
| `/` | decimal division | two numbers | `Flottant` |
| `div` `mod` | integer quotient and remainder | two `Entier` | `Entier` |
| unary `-` | change sign | a number | same type |
| `==` `<>` | equal, different | two values of one type | `Booleen` |
| `<` `<=` `>` `>=` | comparisons | two numbers | `Booleen` |
| `NON` | not | a `Booleen` | `Booleen` |
| `ET` `OU` | and, or | two `Booleen` | `Booleen` |

- An `Entier` mixed with a `Flottant` becomes a `Flottant`: `2 + 0.5` is `2.5`, and `2 == 2.0` is true.
- Two strings are equal if they have exactly the same characters: `"Glitch" == "glitch"` is false.

### 6.3 Division and remainder
`a / b` always gives a `Flottant`. `a div b` drops the decimals. `a mod b` is the remainder, such that `a = (a div b) * b + (a mod b)`.

| Computation | Result | Explanation |
|---|---|---|
| `7 / 2` | `3.5` | decimal division |
| `6 / 3` | `2.0` | always a `Flottant` |
| `7 div 2` | `3` | 3.5 without its decimals |
| `-7 div 2` | `-3` | -3.5 without its decimals |
| `7 mod 2` | `1` | 7 = 3 × 2 + 1 |
| `-7 mod 2` | `-1` | -7 = (-3) × 2 + (-1) |
| `10 mod 5` | `0` | 10 is divisible by 5 |

Division by zero, with `/`, `div` or `mod`, stops the program with an error.

### 6.4 Evaluation order
Left to right, following precedence and parentheses. `ET` and `OU` stop as soon as the result is known: in `a ET b`, `b` is evaluated only if `a` is true; in `a OU b`, only if `a` is false.

```
SI b <> 0 ET a div b > 1 ALORS
   AFFICHE("The quotient is greater than 1") ;
FIN
```
When `b` is 0, the first part is false, so the division never happens.

### 6.5 Function calls
`name(argument1, argument2, …)`, or `name()` without parameters.

- As many arguments as parameters in `ENTR`, same order, right types.
- Arguments are evaluated left to right, before the call.
- The function receives copies: changing a parameter does not change the caller's variable.
- Only a function (`SORTIE Type`) can be used in a computation. A procedure is called on its own.
- A function may call itself (recursion).

```
ALGO carre
ENTR Entier n
SORTIE Entier
DEBUT
  RETOURNER n * n ;
FIN

resultat : carre(3) + carre(4) ; // resultat is 25
```

## 7. Instructions
Instructions run in the order written. Simple instructions (declaration, assignment, call, `LIRE`, `AFFICHE`, `RETOURNER`) end with `;`. `SI`, `TANTQUE` and `POUR` blocks end with `FIN`, without `;`. Each `FIN` closes the nearest open block.

### 7.1 Assignment
`name : expression ;` — the expression is evaluated and stored; the previous value is lost. The value must have the variable's type.

```
age : 17 ;
age : age + 1 ;              // age is 18
message : "Bon" + "jour" ;   // message is "Bonjour"
```

### 7.2 Condition
The condition is a `Booleen`. `SINON` is optional. For several cases, nest a `SI` inside the `SINON`, each with its own `FIN`.

```
SI note >= 16 ALORS
   AFFICHE("Very good") ;
SINON
   SI note >= 10 ALORS
      AFFICHE("Passed") ;
   SINON
      AFFICHE("Failed") ;
   FIN
FIN
```

### 7.3 While loop
The condition is tested before each turn. If it is false from the start, the body never runs; if nothing makes it false, the loop never ends.

```
i : 1 ;
TANTQUE i <= 3 FAIRE
   AFFICHE(i) ;
   i : i + 1 ;
FIN
// prints 1, 2 and 3, one per line
```

### 7.4 For loop
- The counter is an already declared `Entier`. Start and end are integers, evaluated once before the first turn.
- The counter goes from start to end inclusive, by steps of 1. If start is greater than end, the loop does not run.
- The counter cannot be modified inside the loop.

```
POUR i DE 1 A 5 FAIRE
   AFFICHE(i, " x 7 = ", i * 7) ;
FIN
// prints the 7 times table, from 1 x 7 = 7 to 5 x 7 = 35
```

### 7.5 Return
`RETOURNER expression ;` in a function, `RETOURNER ;` in a procedure. It leaves the function immediately. In a function it gives the returned value, of the `SORTIE` type, and every execution path must reach one. In a procedure it is optional.

```
ALGO valeurAbsolue
ENTR Entier n
SORTIE Entier
DEBUT
  SI n < 0 ALORS
     RETOURNER -n ;
  FIN
  RETOURNER n ;
FIN
```

## 8. Input and output
A Glitch program only uses the keyboard (`LIRE`) and the screen (`AFFICHE`), no files.

### 8.1 LIRE
The user types a line and presses Enter. If it does not match the variable's type, the program stops with an error.

| Variable type | Accepted input | Accepted | Rejected |
|---|---|---|---|
| `Entier` | an integer, with `-` if negative | `42`, `-7` | `3.5`, `abc` |
| `Flottant` | an integer or decimal number, with a point | `3.5`, `-0.25`, `12` | `3,5`, `abc` |
| `Booleen` | exactly `vrai` or `faux` | `vrai` | `Vrai`, `oui` |
| `Chaine` | the whole line, as typed | `Jean Dupont` | — |

### 8.2 AFFICHE
| Type | Output | Examples |
|---|---|---|
| `Entier` | the number | `-12`, `8` |
| `Flottant` | with a point and at least one decimal | `3.5`, `2.0` |
| `Booleen` | the word `vrai` or `faux` | `vrai` |
| `Chaine` | the text without quotes | `Bonjour` |

At least one value is required. Values are printed with nothing between them (write the space inside a string), then a new line.

```
a : 3 ;
b : 4 ;
AFFICHE(a, b) ;                        // prints: 34
AFFICHE(a, " + ", b, " = ", a + b) ;   // prints: 3 + 4 = 7
AFFICHE(7 / 2) ;                       // prints: 3.5
AFFICHE(a < b) ;                       // prints: vrai
AFFICHE("") ;                          // prints an empty line
```

## 9. Examples
### 9.1 Hello
```
// Prints a welcome message.
ALGO GLITCH
ENTR RIEN
SORTIE Entier
DEBUT
  AFFICHE("Hello!") ;
  RETOURNER 0 ;
FIN
```

### 9.2 Full example
Reads a positive number, prints its factorial and whether it is even or odd, using a global variable, functions, a procedure, a condition and both loops.

```
VARGLOB DEBUT
  Entier nbCalculs ;
VARGLOB FIN

ALGO factorielle
ENTR Entier n
SORTIE Entier
DEBUT
  VAR Entier resultat, i ;
  nbCalculs : nbCalculs + 1 ;
  resultat : 1 ;
  POUR i DE 2 A n FAIRE
    resultat : resultat * i ;
  FIN
  RETOURNER resultat ;
FIN

ALGO estPair
ENTR Entier n
SORTIE Booleen
DEBUT
  RETOURNER n mod 2 == 0 ;
FIN

ALGO afficherParite
ENTR Entier n
SORTIE RIEN
DEBUT
  SI estPair(n) ALORS
     AFFICHE(n, " is even") ;
  SINON
     AFFICHE(n, " is odd") ;
  FIN
FIN

ALGO GLITCH
ENTR RIEN
SORTIE Entier
DEBUT
  VAR Entier x ;
  AFFICHE("Enter a positive number:") ;
  LIRE(x) ;
  TANTQUE x < 0 FAIRE
     AFFICHE("The number must be positive, try again:") ;
     LIRE(x) ;
  FIN
  AFFICHE(x, "! = ", factorielle(x)) ;
  afficherParite(x) ;
  RETOURNER 0 ;
FIN
```

If the user types `5`:
```
Enter a positive number:
5
5! = 120
5 is odd
```
