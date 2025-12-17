# Chapitre 1 : Arithmétique (étude des entiers)

## I. Rappel sur les nombres

### Définitions des ensembles

- **ℕ** : ensemble des entiers naturels (positif ≥ 0)
  - ℕ = {0, 1, 2, 3, ...}

- **ℤ** : ensemble des entiers relatifs (signé + ou -, inclus)
  - ℤ = {..., -2, -1, 0, +1, +2, ...}
  - **ℕ ⊂ ℤ**

- **𝔻** : ensemble des nombres décimaux (à virgule avec un nombre fini de chiffres après la virgule)
  - 1/3 = 0.333... ≠ 𝔻 (après la virgule) : -7,359 ∈ 𝔻

- **ℚ** : ensemble des rationnels (fraction p/q, avec p et q entiers)
  - -2/7 ∈ ℚ
  - π ∉ ℚ, √2 ∉ ℚ
  - -7,359 = -7359/1000 ∈ ℚ

- **ℝ** : ensemble des nombres réels

### Hiérarchie des ensembles

```
ℕ ⊂ ℤ ⊂ 𝔻 ⊂ ℚ ⊂ ℝ
```

---

### Remarque importante

**√2 n'est pas un rationnel** (irréductible)

**Supposons que** √2 ∈ ℚ → √2 = a/b avec a et b entiers

(√2)² = (a/b)² ⇒ 2 = a²/b² (puisque √x² = 2x pour tout x positif)

donc a² = 2b²

donc a² est pair → a est pair

donc (2k)² = 2b² donc 4k² = 2b²

donc 2k² = b²

donc b² est pair donc b = 2k'

donc √2 = 2k/2k' = k/k' (On a réduit a/b à k/k')

**Mais maintenant b/a est irréductible**

donc √2 ∉ ℚ

---

## II. Les bases 2 et 16 : binaire et hexadécimal

### 1) Compter en base 10

0 1 2 ... 9 on revient en arrière avec 2 case : 1|1|0|, 1|1|...

... 19, 20, ... 39, 1|1|0|0|

### 2) Compter en base 2 (binaire)

Il n'y a que 0 et 1

| Décimal | Binaire |
|---------|---------|
| 0 | 0 |
| 1 | 1 |
| 2 | 1|1|0 |
| 3 | 11 |
| 4 | 1|1|0|0 |
| 5 | 101 |
| 6 | 110 |
| 7 | 111 |
| 8 | 1|0|0|0 |
| etc. | etc. |

### 3) Compter en base 3

Il y a 3 chiffres : 0, 1 et 2

| Décimal | Base 3 |
|---------|--------|
| 0 | 0 |
| 1 | 1 |
| 2 | 2 |
| 3 | 10 |
| 4 | 11 |
| 5 | 12 |
| 6 | 20 |
| 7 | 21 |
| 8 | 22 |
| 9 | 1|0|0 |
| 10 | 101 |
| 11 | 102 |

### 4) Compter en hexadécimal

Il y a 16 chiffres : 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F

| Décimal | Hexadécimal |
|---------|-------------|
| 10 | A |
| 11 | B |
| 12 | C |
| 13 | D |
| ... | ... |
| 15 | F |
| 16 | 10 |
| 17 | 11 |
| 18 | 12 |
| 19 | 13 |
| 1A | ... |
| 1B | ... |
| 1F | 20 |
| ... | 2F |
| 30 | ... |
| FF | 1|0|0 |

### 5) Décomposition d'un nombre

#### a) Base 10 → décimal

(3 3 9 4)₁₀ = 3×1000 + 3×100 + 9×10 + 4×1

rang (puissance) = 3×10³ + 3×10² + 9×10¹ + 4×10⁰

#### b) Base 2

(1 1 0 1 1 1 0 1)₂ = 1×2⁷ + 1×2⁶ + 0×2⁵ + 1×2⁴ + 1×2³ + 1×2² + 0×2¹ + 1×2⁰
                    = 128 + 64 + 16 + 8 + 4 + 1
                    = (221)₁₀

(2235)₁₀ = 2048 + 128 + 32 + 16 + 8 + 2 + 1
         = 2¹¹ + 2⁷ + 2⁵ + 2⁴ + 2³ + 2¹ + 2⁰
         = (1 0 0 0 1 0 1 1 0 1 1)₂

---

### Autre méthode

| Division | Quotient | Reste |
|----------|----------|-------|
| 512÷256 | 2 | 0 |
| 256÷128 | 2 | 0 |
| 128÷64 | 2 | 0 |
| 64÷32 | 2 | 0 |
| 32÷16 | 2 | 0 |
| 16÷8 | 2 | 0 |

2235 = 2×1117 + 1
1117 = 2×558 + 1
558 = 2×279 + 0
279 = 2×139 + 1
139 = 2×69 + 1
69 = 2×34 + 1
34 = 2×17 + 0
17 = 2×8 + 1
8 = 2×4 + 0
4 = 2×2 + 0
2 = 2×1 + 0
1 = 2×0 + 1

**On lit à l'envers** → (1 0 0 0 1 0 1 1 0 1 1)₂

---

### Ex: Écrire en base 10

(1 0 1 1 1 0 1 0 0 1 1 1)₂ = 2¹² + 2¹⁰ + 2⁹ + 2⁸ + 2⁷ + 2⁶ + 2⁵ + 2⁴ + 2³ + 2² + 2¹ + 2⁰
                             = 4096 + 1024 + 512 + 256 + 64 + 8 + 4 + 1
                             = (5865)₁₀

### c) Base 16

(4 C 3)₁₆ = 4×16² + C×16¹ + 3×16⁰
          = 4×256 + 12×16 + 3
          = (1219)₁₀

---

### 6) Passer d'une base à l'autre

#### a) Base 10 à base 2

(5 1 8)₁₀ = 512 + 6
          = 512 + 4 + 2
          = 2⁹ + 2² + 2¹
          = (1 0 0 0 0 0 0 1 1 0)₂

(2 2 3 5)₁₀ = 2048 + 128 + 32 + 16 + 8 + 2 + 1
            = 2¹¹ + 2⁷ + 2⁵ + 2⁴ + 2³ + 2¹ + 2⁰
            = (1 0 0 0 1 0 1 1 0 1 1)₂

#### b) Base 10 à 16

(5 3 4 9)₁₀ = 1×4096 + 4×256 + 14×16 + 5
            = 1×16³ + 4×16² + E×16¹ + 5×16⁰
            = (1 4 E 5)₁₆

**Autre méthode : on divise par 16**

5349÷16 = 334 reste 5
334÷16 = 20 reste 14 (E)
20÷16 = 1 reste 4
1÷16 = 0 reste 1

→ (1 4 E 5)₁₆

---

## III. Opérations en base 2 et 16

### 1) Addition

#### a) En décimal

```
  8 7 9 9
+ 2 3 5 4
---------
 11 0 8 3
```

#### b) En binaire

```
  1 1 0 1 1
+   1 1 1 0
-----------
 10 1 0 1 0 0 1
```

1 + 1 = (2)₁₀ → (1 0)₂

```
    1 0 1 0 1 1
+   1 1 1 1 1 0
---------------
  1 1 0 1 0 0 1
```

#### c) Hexadécimal

```
  8 7 B
+ 9 C 3
-------
 1 2 3 E
```

B + 3 = (11)₁₀ + (3)₁₀ = (14)₁₀ = (E)₁₆

7 + C = 7 + 12 = (19)₁₀ = (13)₁₆

---

### 2) Soustraction

#### a) Décimal

355 donc on ajoute 10 au 3 donc on passe 13-5:

```
  8 9 4 3
- 3 9 4 8 5
----------
  4 7 7 8
```

#### b) Binaire

```
  1 0 1 1 0 0
-   1 1 0 0 1
-------------
    0 1 0 0 1
```

---

### 3) Multiplication

#### a) Décimal
```
    8 2
×   2 4
-------
  + 6 4
  8 0 0
-------
  8 6 4
```

#### b) Binaire
```
    1 0 1 1
×     1 0 1
-----------
    1 0 1 1
+ 1 0 1 1 . .
-------------
  1 1 0 1 1 1
```

#### c) Hexa

```
   D 4
×  1 B
------
   7 5 8
+ D 4 .
-------
  1 4 6 9
```

D×B = 13×11 = (143)₁₀ = (8F)₁₆ = 8×16 + F = (7F)₁₆

---

## IV. Division euclidienne

### 1) Exemple
dividende a|b diviseur

```
  3 5 4 | 8
- 3 2   | q quotient
-----   | 4 4
  3 4   
- 3 2   
-----   
    2 → reste
```

On écrit **354 = 8×44 + 2**

### 2) Définition

Soient **a** et **b** 2 entiers naturels tels que **a > b**.

La division euclidienne de **a** par **b** se note :

**a = bq + r**, q: quotient, r: reste

avec **0 ≤ r < b**

On écrit **(a - bq) + r** avec **{0 ≤ r < b}**

---

### 3) Exemple

#### a) Base 10

```
  2 5 3 8 | 1 3
- 1 3     | 1 9 5
------    
  1 2 3   
- 1 1 7   
------    
    6 9   
  - 6 5   
------    
      4
```

**2538 = 13×195 + 4**

#### b) Binaire

```
  1 1 0 1 1 1 | 1 0 1
- 1 0 1       | 1 0 1
-----------   | 1 0 1 1
    1 1 1     
  - 1 0 1     
-----------   
      1 0 1   
    - 1 0 1   
-----------   
          0
```

**1101111 = 101×1011 + 0**

**110111 = 101×1011**

#### c) Hexa

Voir partie exercice

---

## V. Nombres premiers

### 1) Divisibilité des entiers

#### a) Exemple

**38** est divisible par **2** car 38 = 2×19

1 car 38 = 1×38

38 car 38 = 38×1

19 car 38 = 19×2

#### b) Définition

Soient **a** et **b** 2 entiers naturels, **a** est divisible par **b** (b|a) ou **b** divise **a** (b|a), ou **b** est un diviseur de **a**, ou **a** est un multiple de **b**, ou il existe un entier **q** tel que **a = bq**

---

#### c) Propriétés

- **Si a est divisible par b** alors tout multiple de a est divisible par b

  Ex: 38 est divisible par 2 donc multiple de a
      76 est divisible par 2 car plus grand que a

- **Si a est divisible par b et b est divisible par c**, alors a est divisible par c

  Ex: 36 est divisible par 6 et divisible par 3
      donc 36 est divisible par 3

- **Si a et b sont divisible par c**, alors **a+b** est aussi divisible par c, **a-b** aussi et **a×b** aussi

  Ex: 18 et 6 sont divisible par 3
      donc 18+6 = 24 aussi 24 = 3×8
           18-6 = 12 aussi 12 = 3×4
           18×6 = 108 aussi 108 = 3×36

**Voir aussi Exo Ex 1.20**

---

### 2) Nombres premiers

#### a) Définitions

Un entier est premier s'il a exactement 2 diviseurs différents, 1 et lui-même.

#### b) Liste des nombres premiers

2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, ...

#### c) Théorème

Soit un entier **m ≥ 2**.

Si **m** n'est pas premier alors il a forcément un diviseur premier **≤ √m**

Ex: 24 n'est pas premier donc il a un diviseur premier plus petit que √24 = 4,58, ou 2² = 3×?

**≤ √24¹**

#### d) Critère pour savoir si un entier est premier

Pour savoir si un entier **m** est premier, on regarde si l'un des nombres premiers **< √m** le divise:

- **Si oui**, il n'est pas premier
- **Si non**, il est premier

**Ex: 113 est-il premier?**

√113 = 10,63

On regarde si les nombres premiers < 10,63 divisent 113:

2, 3, 5, 7

- 2 ne divise pas 113 car 113 est impair
- 3 non plus car 1+1+3 = 5 n'est pas divisible par 3
- 5 non plus car 113 ne finit pas par 0 ou 5
- 7 non plus car 113 ÷ 7 = 16+(1) car il y a un reste

---

### 3) Décomposition d'un entier en produit de facteurs premiers

#### a) Définitions

Tout entier est décomposable en produit de facteurs premiers.

#### b) Exemple

**68** = 2×34
     = 2×17
     
**68** = 2²×17

- 113 = 1×113 car 113 est premier

#### c) Méthode

On commence par diviser par 2 jusqu'à ne plus pouvoir, puis par 3 puis tous les entiers premiers.

---

### 4) Ensemble des diviseurs d'un entier

#### a) Nombre de diviseurs d'un entier

Pour trouver le nombre de diviseurs d'un entier, on fait sa décomposition en produit de facteurs premiers et on multiplie chacun des exposants des diviseurs augmentés de 1.

#### b) Exemple

**68** = 2²×17

nb de diviseurs = (2+1)(1+1) = 6

L'ensemble des diviseurs de 68 de note **D(68)** = {1, 2, 4, 17, 34, 68}

---

## VI. PGCD - Plus grand diviseur commun

### 1) Définition

Parmi les diviseurs de 2 entiers **a** et **b**, il en existe un qui est commun et le plus grand possible. Il s'appelle le **pgcd de a et b**, noté **pgcd(a,b)**.

### 2) Exemple

**pgcd(30,40)**

**1ère méthode:**

30 = (2)×3×(5)

40 = (2)×2×2×(5)

On a deux diviseurs communs: **2** et **5** donc **pgcd(30,40)** = 5×2 = **10**

---

**2ème méthode :**

**D(30)** = {1, 2, 3, 5, 6, (10), 15, 30}

**D(40)** = {1, 2, 4, 5, 8, (10), 20, 40}

---

**3ème méthode : Algorithme d'Euclide**

**Théorème :**

Soit la division euclidienne de **a** par **b** :

**a = bq + r** avec **0 ≤ r < b**

**pgcd(a,b)** = **pgcd(b,r)**

**Algo d'Euclide:**

```
pgcd(40, 30) = pgcd(30, 10)
              a    b    q    r
   40 = 30×1 + 10   a pour le plus grand (ici 40)
   30 = 10×3 + 0    et b pour le petit (ici 30)
```

---

## VII. PPCM - Plus petit multiple commun

### 1) Exemple

**ppcm(8,12)**

8 = 2³

12 = (2²)×3

**pgcd(12,8)** = 2² = 4

**ab** = **pgcd(a,b)** × **ppcm(a,b)**

**ppcm(a,b)** = **ab/pgcd(a,b)**

---

## VIII. Congruence

### 1) Rappel sur les angles

Un angle de 30° est aussi un angle de 30°+360° = 390°

Un angle de 30° est aussi un angle de 330° et aussi un angle de 330°+360° = 750°

On dit que **750° ≡ 30° [360°]**

Se lit: 750 congru à 30 modulo 360°

### 2) Exemple sur les entiers

Un circuit automobile de 10 km.

**Départ 0 km**

0 = 10 = 20 = 30 [10]  car

24 = 10×2 + 4

24 = (0×2+1)

---

### 3) Définition

Soit **m** un entier, 2 entiers **a** et **b** sont congruents modulo **m** s'ils ont le même reste dans la division euclidienne par **m**.

On note **a ≡ b[m]**

**a** congru à **b** modulo **m**

**Dans la pratique on met le plus petit nb, c'est à dire le reste**

**Le modulo c'est le reste**

---

### Exemple

7 ≡ 1[6] ≡ 19[6] ≡ (13)₁₀

11 ≡ 1[5] ≡ 6[5]₁₀

24 ≡ 3[7] ≡

5 ≡ 5[6] → 5/6 = 0

---

### 4) Propriétés

#### 1ère propriété:

**a ≡ b[m]** si et seulement si **a-b** est un multiple de **m**

#### 5) Propriétés

Si **a ≡ b[m]** et **c ≡ d[m]**

Alors:

- **a+c ≡ (b+d)[m]**
- **a-c ≡ (b-d)[m]**
- **ac ≡ bd[m]**

**p ∈ ℕ**, **pa ≡ pb[m]**

**op ≡ bp[m]**

---

### Exemple

238 ≡ 4[5]₁₀

148 ≡ 8[10]₁₀

1 ≡ 1[2]₁₀ ≡ 3[2]

2 ≡ 0[4]₁₀ (et tous les entiers)

4 ≡ 0[4]₁₀

---

