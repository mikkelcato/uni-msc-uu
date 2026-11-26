#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Lie groups and algebras
== Lie groups
Recall, a group $G$ is some set with an operation $dot : G times G -> G$ satisfying the usual group axioms.#footnote[See any notes on groups.] We're interested in _Lie groups_ which are also smooth manifolds. Their precise definition isn't entirely relevant for our purposes.
We'll consider matrix Lie groups.

#example[
  1. $"GL"_n (RR)$ and $"GL"_n (CC)$. These are the _general linear groups_ whose elements are matrices $A in "Mat"_(n times n) (RR "or" CC)$ with $det A eq.not 0$.

  2. $"SL"_n (RR)$ and $"SL"_n (CC)$. These are the _special linear groups_ whose elements are matrices $A in "Mat"_(n times n) (RR "or" CC)$ with $det A = +1$.

  3. $"O"_n$ is the _orthogonal group_ whose elements are matrices $A in "Mat"_(n times n) (RR)$ with $A^TT A = bb(1)$.

  4. $"SO"_n$ is the _special orthogonal group_ which is all of $"O"_n$ with $det A = + 1$. Hence, we'll have $"SO"_n < "O"_n$.

  5. $"U"_n$ is the _unitary group_ whose elements are matrices $A in "Mat"_(n times n) (CC)$ with $A^dagger A = bb(1)$. Here, $"U"_1 = {a in CC : overline(a) a = 1 "or" a = e^(i phi)}$ describes the usual gauge symmetry of QED. Clearly, this is simply a circle which is a smooth manifold.

  6. $"SU"_n$ is the _special unitary group_ which is all of $"U"_n$ with $det A = + 1$. Hence, we'll have $"SU"_n < "U"_n$. Here, $"SU"_2$ and $"SU"_3$ are extremely important since the Standard Model has the symmetry $"SU"_3 times "SU"_2 times "U"_1$.
]

== Lie algebras
#definition(name: "Lie algebra")[
  A Lie algebra is a vector space $frak(V)$ over $RR$ or $CC$ with a binary operation $[dot,dot]: frak(V) times frak(V) &-> frak(V)$ called the Lie bracket satisfying

  1. For $alpha in RR$ $ [alpha a, b] & = alpha [a, b] \
      [a + c, b] & = [a, b] + [c, b], $ with $a, b, c in frak(V)$.

  2. For all $a, b in frak(V)$ $ [a, b] = - [b, a]. $

  3. For all $a, b, c in frak(V)$ $ [a,[b,c]] + [b,[c,a]] + [c,[a,b]] = 0. $ This is the Jacobi identity.
]

#example[
  1. $frak("gl")_n (RR) = {a in "Mat"_(n times n) (RR)}$ with $ [a, b] = overbracket(a b, "matrix multiplication") - b a, $ is the _general linear Lie algebra_.

  2. $frak("sl")_n (RR) = {a in "Mat"_(n times n) (RR) : tr a = 0}$ with $ [a, b] = a b - b a, $ is the _special linear Lie algebra_. Here, we also need $tr ([a,b]) = 0$ since closure is required.

  3. $frak("o")_n = {a in "Mat"_(n times n) (RR) : a^TT = - a}$ with $ [a,b] = a b - b a, $ is the _orthogonal Lie algebra_. Here, $frak("so")_n =^! frak(o)_n$ as all $a^TT=-a$ have $tr a = 0$.

  4. $frak("u")_n = {a in "Mat"_(n times n) (CC) : a^dagger = - a}$ is the _unitary Lie algebra_.

  5. $frak("su")_n = {a in "Mat"_(n times n) (CC): a^dagger =-a "and" tr a = 0}$ is the _special unitary Lie algebra_.
]

All $frak(V)$ mentioned above are finite. This implies we can defined a basis ${T_i}$ where the $T_i$ are called _generators_ of our Lie algebra. We'll write
$
  [T_a, T_b] = tensor(f, -a b, c) T_c,
$
where $tensor(f, -a b, c) in^"usually" RR$ are called _structure constants_.#footnote[
  Consider $frak("su")_n$ where we require $a^dagger = - a$. This implies $a$ is anti-Hermitian. We like Hermitian things in physics so some define $a = i b$ and require $b^dagger = b$ instead. This'll introduce factors of $i$ in some places. Likewise, some define $T_a = i tilde(T)_a$ implying $[tilde(T)_a, tilde(T)_b] = -i tensor(f, -a b, c) tilde(T)_c$.
] Clearly, these are anti-symmetric.

Lie algebras are related to Lie groups by _the exponential map_
$
  underbracket(A, "in" G) = e^overbracket(a, "in" frak(g)),
$
where $A$ is in a Lie group $G$ and $a$ is in the corresponding Lie algebra $frak(g)$. This holds near the identity.

#definition(name: "Adjoint action")[
  The _adjoint action_ of a Lie group $G$ on a Lie algebra $frak(g)$ is
  $
    "Ad"_g : frak(g) & -> frak(g) \
                   a & |-> g^(-1) a g,
  $
  where $g in G$ and $a in frak(g)$.
]

#example[
  We'll consider $"SU"_n$ and $frak("su")_n$. Here,
  $
    a |-> A^(-1) a A = overbracket(A^dagger a A, overline(a)).
  $
  This $overline(a)$ should be in $frak("su"_n)$ which requires $overline(a)^dagger = - overline(a)$. Here,
  $
    (A^dagger a A)^dagger = A^dagger a^dagger A = - A^dagger a A.
  $
  We also need
  $
    tr A^dagger a A = tr A A^dagger a = tr a = 0.
  $
  Hence, the map $"Ad"_A$ works in this case.
]

Consider applying $"Ad"_g$ on $[a,b]$. We'll have
$
  [g^(-1) a g, g^(-1) b g] = g^(-1) a g g^(-1) b g - g^(-1) b g g^(-1) a g = g^(-1) [a, b] g.
$
This tells us the Lie bracket is respected under $"Ad"_g$.

We currently have $frak(V)$ and $[dot,dot]$. We're able to introduce more structure by defining an inner product $innerproduct(a, b)$ satisfying the usual properties alongside _compatibility_#footnote[Here, we require _Ad-invariance_.]
$
  innerproduct([a,b], c) = - innerproduct(b, [a,c]),
$
where $a, b, c in frak(V)$. We'll define a metric $eta_(a b)$ by
$
  innerproduct(T_a, T_b) = eta_(a b).
$
This implies#footnote[Here, we assume $eta^(-1)$ exists. This'll always be the case in _semisimple_ Lie algebras such as $frak("su")_n$.]
$
  innerproduct(T_a, [T_b,T_c]) & = innerproduct(T_a, tensor(f, -b c, l) T_l) \
                               & = tensor(f, -b c, l) innerproduct(T_a, T_l) \
                               & = eta_(a l) tensor(f, -b c, l) \
                               & = f_(b c a).
$
We'll mostly work with $frak("su")_n$ where one can define
$
  innerproduct(a, b) = tr a b.
$
This is sometimes called a _Killing form_. Hence,
$
  innerproduct(T_a, T_b) = eta_(a b) = plus.minus tr T_a T_b,
$
where some people include a "$-$" to ensure positive definiteness.
