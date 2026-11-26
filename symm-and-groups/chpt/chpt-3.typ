#import "../../temp.typ": *
#show: chpt-note.with()


= Representations in Quantum Mechanics
== What is a representation?
All physical systems in QM are described by states $ket(u)$ living in a Hilbert space $scr(H)$ and some corresponding Hamiltonian $hat(H)$. We'll assume $scr(H)$ is spanned by an orthonormal basis
$
  cal(B) = {ket(i)}_(i=1)^abs(scr(H)).
$
Hence, we can write the identity operator $hat(bb(1))$ as
$
  hat(bb(1)) = sum_(i=1)^(abs(scr(H))) ketbra(i),
$
which is invariant under a change of basis
$
  ket(i) -> ket(i') = hat(V) ket(i),
$
with $hat(V)$ is unitary. This is immediate
$
  sum_(i' =1)^(abs(scr(H))) ketbra(i') &= sum_(i=1)^(abs(scr(H))) hat(V) ketbra(i) hat(V)^dagger \
  &= hat(V) [sum_(i=1)^(abs(scr(H))) ketbra(i)] hat(V)^dagger \
  &= underbracket(hat(V) hat(V)^dagger, hat(bb(1))).
$

#definition("Symmetry operator")[
  All invertible operators $hat(g) : scr(H) -> scr(H)$ which commute with $hat(H)$
  $
    [hat(g), hat(H)] = 0,
  $
  are _symmetry operators_.
]

#proposition[
  The set of symmetry operators ${hat(g)}$ forms a group under composition.
]

#proof[
  Consider $hat(g)_i, hat(g)_j in {hat(g)}$. We'll have
  $
    [hat(H), hat(g)_i hat(g)_j] &= hat(g)_i [hat(H), hat(g)_j] + [hat(H), hat(g)_i] hat(g)_j \
    &= 0.
  $
  Hence, closure is satisfied. By definition $hat(g)^(-1)$ exists and the identity is clearly $hat(bb(1))$.
]

#definition("Operator representation")[
  An _operator representation_ is a homomorphism
  $
    T: G & -> {hat(g)} \
       g & |-> hat(g).
  $
  Here, both $T$ and ${hat(g)_i}$ are referred to as the representation.
]


Consider picking a basis $cal(B) = {ket(i)}_(i=1)^(abs(scr(H)))$. Then each operator $hat(g)$ can be represented by its matrix elements
$
  D_(i j) (g) = braket(i, hat(g), j),
$
with the corresponding matrices $D(g)$ being a _matrix representation_ of $G$, since
$
  D_(i j) (g_1 g_2) &= braket(i, hat(g)_1 hat(g)_2, j) \
  &= sum_(k=1)^(abs(scr(H))) braket(i, hat(g)_1, k) braket(k, hat(g)_2, j) \
  &= sum_(k=1)^(abs(scr(H))) D_(i k) (g_1) D_(k j) (g_2),
$
or
$
  D(g_1 g_2) = D(g_1) D(g_2),
$
Hence, we obtain a homomorphism of the form
$
  D: G -> "GL"_n (CC).
$

#definition("Matrix representation")[
  A _matrix representation_ is a homomorphism
  $
    D : G & -> "GL"_n (CC) \
        g & |-> D(g).
  $
]

#definition("Character")[
  The _character_ of $g in G$ is
  $
    chi(g) = tr hat(g) = sum_(i=1)^(abs(scr(H))) D_(i i) (g),
  $
  which is clearly independent of $cal(B)$.
]

== Symmetric subspaces
#definition("Symmetric subspace")[
  Consider a subspace $scr(H)^n subset.eq scr(H)$. We say $scr(H)^n$ is _symmetric_ if for all $ket(u) in scr(H)^n$ and all $g in G$ we have $ hat(g) ket(u) = ket(u') in scr(H)^n. $ Hence, $scr(H)^n$ is "closed" under $G$.
]

#proposition[
  When $scr(H)^n subset.eq scr(H)$ is symmetric we have $scr(H) \\ scr(H)^n$ symmetric.
]

#proof[
  For all $ket(u) in scr(H)^n$ and all $ket(v) in scr(H)\\scr(H)^n$ we need
  $
    braket(u, hat(g), v) =^! 0 tilde "no overlap",
  $
  for all $g in G$. This is immediate
  $
    braket(u, hat(g), v) &= (hat(g)^dagger ket(u))^dagger ket(v) \
    &= [overbracket(hat(g)^(-1) ket(u), scr(H)^n)]^dagger underbracket(ket(v), in scr(H)\\scr(H)^n) \
    &= 0.
  $
]

#definition("Irreducible subspace")[
  The symmetric subspace $scr(H)^n$ is _irreducible_ if $scr(H)^m subset.eq scr(H)^n$ implies $scr(H)^m = {0}$ or $scr(H)^m = scr(H)^n$. Hence, there are no "smaller" symmetric subspaces in $scr(H)^n$.
]

#proposition[
  $scr(H)^n$ is irreducible if and only if for all $ket(v) in scr(H)^n$
  $
    scr(H)^n = "span"[{hat(g) ket(v)}_(g in G)].
  $
]

This says any $ket(v) in scr(H)^n$ can reach the entire subspace under $G$ when $scr(H)^n$ is irreducible.

#proof[
  $(=>)$: Consider $ket(v) in scr(H)^n$. We'll show $"span"[{hat(g) ket(v)}_(g in G)]$ is a symmetric subspace of $scr(H)^n$. For all $ket(u) in "span"[{hat(g) ket(v)}_(g in G)]$ we have $ ket(u) = sum_g a_g hat(g) ket(v), $ and for all $g' in G$ $ hat(g)' ket(u) &= sum_g a_g underbracket(hat(g)' hat(g), in G) ket(v) \
  &= sum_g a_g hat(g)'' ket(v) in "span"[{hat(g) ket(v)}_(g in G)]. $ Hence, $"span"[{hat(g) ket(v)}_(g in G)]$ is a symmetric subspace of $scr(H)^n$. By irreducibility of $scr(H)^n$ we have $ "span"[{g ket(v)}_(g in G)] = scr(H)^n. $

  $(arrow.double.l)$: We'll show the contrapositive. Suppose $scr(H)^n$ is reducible. Then there'll be some symmetric subspace $scr(H)^m$ with $ {0} subset scr(H)^m subset scr(H)^n. $ Consider $ket(v) in scr(H)^m$. With $scr(H)^m$ symmetric we have $ hat(g) ket(v) in scr(H)^m, $ for all $g in G$. Hence, $ "span"[{hat(g) ket(v)}_(g in G)] subset.eq scr(H)^m subset scr(H)^n, $ implying $ "span"[{hat(g) ket(v)}_(g in G)] eq.not scr(H)^n. $

]

When $G$ is finite#footnote[or _compact_.] we can write
$
  scr(H) = plus.o.big_n scr(H)^n,
$
with $scr(H)^n$ irreducible. This is immediate since $scr(H)\\scr(H)^n$ can clearly be decomposed further. Hence, all states $ket(v) in scr(H)$ can be written as
$
  ket(v) = sum_n sum_(j=1)^(abs(scr(H)^n)) a_(n j) ket(n j),
$
with $ cal(B)_n = {ket(n j)}_(j=1)^(abs(scr(H)^n)), $ being a basis of $scr(H)^n$.

== The projection operator
Consider
$
  hat(cal(P))^n = sum_(j=1)^(abs(scr(H)^n)) ketbra(n j),
$
where ${ket(n j)}_(j=1)^(abs(scr(H)^n))$ is a basis for $scr(H)^n$. This is the _projection operator_. We'll also define
$
  chi^n (g) = tr hat(cal(P))^n hat(g) = sum_(j=1)^(abs(scr(H)^n)) braket(n j, hat(g), n j).
$

#proposition[
  1. For all $ket(v) in scr(H)^n$ we have $hat(cal(P))^n ket(v) = ket(v)$ and for all $ket(u) in scr(H)\\scr(H)^n$ we have $hat(cal(P))^n ket(u) = 0$.

  2. We have $ hat(cal(P))^n hat(cal(P))^n = hat(cal(P))^n. $

  3. $hat(cal(P))^n$ is invariant under $ ket(n j) -> ket(n j') = hat(V) ket(n j) in scr(H)^n, $ where $hat(V)$ is unitary in $scr(H)^n$.

  4. We have $ [hat(g), hat(cal(P))^n] = 0. $

  5. We have $ hat(bb(1)) = sum_n hat(cal(P))^n. $
]

#proof[
  1. For all $ket(v) in scr(H)^n$ we can write $ ket(v) = sum_(j=1)^(abs(scr(H)^n)) a_j ket(n j). $ Hence, $ hat(cal(P))^n ket(v) &= sum_(j=1)^(abs(scr(H)^n)) a_j hat(cal(P))^n ket(n j) \
    &= sum_(j=1)^(abs(scr(H)^n)) sum_(k=1)^(abs(scr(H)^n)) a_j ket(n k) underbracket(braket(n k, n j), delta_(k j)) \ &= sum_(j=1)^(abs(scr(H)^n)) a_j ket(n j) = ket(v). $ For all $ket(u) in scr(H)\\scr(H)^n$ everything dies since $ braket(n j, u) = 0. $

  2. We have $ hat(cal(P))^n hat(cal(P))^n &= sum_(j=1)^(abs(scr(H))^n) sum_(k=1)^(abs(scr(H)^n)) ket(n j) underbracket(braket(n j, n k), delta_(j k)) bra(n k) \ &= sum_(j=1)^(abs(scr(H)^n)) ketbra(n j) = hat(cal(P))^n. $

  3. For all $ket(w) in scr(H)$ we can write $ ket(w) = ket(u) + ket(v), $ with $ket(u) in scr(H)^n$ and $ket(v) in scr(H)\\scr(H)^n$. We'll also have $ hat(V) ket(u) & = ket(u') in scr(H)^n \
    hat(V) ket(v) & = ket(v') in scr(H)\\scr(H)^n. $ Hence, $ hat(cal(P))^n hat(V) ket(w) & = hat(cal(P))^n (ket(u') + ket(v')) \
                                & =^("by (i)") hat(cal(P))^n ket(u') \
                                & =^("by (i)") ket(u') \
                                & = hat(V) ket(u) \
                                & =^("by (i)") hat(V) hat(cal(P))^n ket(u), $ implying $ [hat(cal(P))^i, hat(V)] = 0, $ since $ket(w) in scr(H)$ is arbitrary.
    Hence,
    $
      sum_(j=1)^(abs(scr(H)^n)) ketbra(n j') &= sum_(j=1)^(abs(scr(H)^n)) hat(V) ketbra(n j) hat(V)^dagger \
      &= hat(V) hat(cal(P))^n hat(V)^dagger \
      &= hat(cal(P))^n.
    $

  4. $[hat(cal(P))^i, hat(V)] = 0$ with $hat(V) = hat(g)$.

  5. For all $ket(w) in scr(H)$ we can write $ ket(w) = sum_n sum_(j=1)^(abs(scr(H)^n)) a_(n j) ket(n j). $ Hence, $ sum_m hat(cal(P))^m ket(w) &= sum_n sum_(j=1)^(abs(scr(H)^n)) a_(n j) sum_m underbracket(hat(cal(P))^m ket(n j), delta_(m n) ket(n j)) \
    &= sum_m sum_(j=1)^(abs(scr(H)^m)) a_(m j) ket(m j) = ket(w), $ implying $ sum_m hat(cal(P))^m = hat(bb(1)). $
]

== The transition operator
Consider
$
  hat(S) underbracket(ket(n k), in scr(H)^n) = hat(V) ket(m k) in scr(H)^m,
$
where $hat(V)$ is unitary in $scr(H)^m$. Here, $hat(S)$ is the _transition operator_#footnote[We'll always take $n -> m$ with $hat(S)$ unless specified.]
$
  hat(S)_(n -> m) = sum_k hat(V) ketbra(m k, n k).
$

#proposition[
  1. We have $ hat(S)^dagger hat(S) = hat(cal(P))^n. $

  2. We have $ hat(S) hat(S)^dagger = hat(cal(P))^m. $

  3. For $ket(u) in scr(H)^n$ and $ket(v) in scr(H)^m$ we have $ hat(S) ket(u) = ket(v), $ implies if $abs(scr(H)^n) = abs(scr(H)^m)$ $ ket(u) = hat(S)^dagger ket(v). $

  4. We have $        hat(S) hat(cal(P))^n & = hat(cal(P))^m hat(S) = hat(S) \
    hat(S)^dagger hat(cal(P))^m & = hat(cal(P))^n hat(S)^dagger = hat(S)^dagger. $

  5. We have $        hat(S) hat(S)^dagger hat(S) & = hat(S) \
    hat(S)^dagger hat(S) hat(S)^dagger & = hat(S)^dagger. $
]

#proof[
  1. We compute $ hat(S)^dagger hat(S) &= sum_l sum_k ketbra(n l, m l) underbracket(hat(V)^dagger hat(V), hat(bb(1))_m) ketbra(m k, n k) \
    &= sum_l sum_k ket(n l) underbracket(braket(m l, m k), delta_(l k)) bra(n k) \
    &= sum_k ketbra(n k) = hat(cal(P))^n. $

  2. We compute $ hat(S) hat(S)^dagger &= sum_l sum_k hat(V) ketbra(m k, n k) ketbra(n l, m l) hat(V)^dagger \
    &= hat(V) [sum_k ketbra(m k)] hat(V)^dagger \
    &= hat(V) hat(cal(P))^m hat(V)^dagger = hat(cal(P))^m. $

  3. Consider $ hat(S) ket(u) = ket(v), $ implying $ underbracket(hat(S)^dagger hat(S), hat(cal(P))^n) ket(u) = hat(S)^dagger ket(v). $ Hence, $ ket(u) = hat(S)^dagger ket(v), $ since $ket(u) in scr(H)^n$.

  4. Consider $ hat(S) hat(cal(P))^n & =^("by (i)") hat(S) hat(S)^dagger hat(S) \
                         & =^("by (ii)") hat(cal(P))^m hat(S) \
                         & =^"trivially" hat(S), $ since all states will live in $scr(H)^m$ after $hat(S)$. The second line is obtained by taking the Hermitian adjoint.

  5. Trivially from (iv).
]

#definition("Symmetry equivalence")[
  Two irreducible subspaces $scr(H)^n$ and $scr(H)^m$ are _symmetrically equivalent_ $scr(H)^n tilde scr(H)^m$ if there is an operator $hat(S)$ with#footnote[This doesn't need to be the transition operator in principle!]
  $
    hat(S)^dagger hat(S) & = hat(cal(P))^n \
    hat(S) hat(S)^dagger & = hat(cal(P))^m,
  $
  and for all $g in G$
  $
    [hat(S), hat(g)] = 0.
  $
]

All states $ket(u) in scr(H)^n$ and $ket(v) = S ket(u) in scr(H)^m$ will behave exactly the same under $G$ when $scr(H)^n tilde scr(H)^m$. This can be illustrated as in @figcomm.

#let comm1 = diagram(
  spacing: 6em,
  $
    ket(u) edge(hat(S), ->) edge("d", hat(g), ->) & ket(v) edge("d", hat(g), ->) \
                         ket(u') edge(hat(S), ->) & ket(v')
  $,
)

#figure(
  comm1,
  caption: [Here, $ket(u), ket(u') in scr(H)^n$ and $ket(v), ket(v') in scr(H)^m$.],
)<figcomm>

We'll introduce new indices $mu, nu$ to our irreducible subspace as
$
  scr(H)^n |-> scr(H)_i^((mu)),
$
where $mu$ denotes the equivalence class and $i$ is simply an index within the class. Hence,
$
  scr(H)_i^((mu)) tilde scr(H)_j^((nu)),
$
if and only if $mu = nu$. Likewise,
$
  hat(cal(P))^n |-> hat(cal(P))_i^((mu)) = sum_(j=1)^(abs(scr(H)_i^((mu)))) ketbra(j),
$
where ${ket(j)}_j$ is a basis of $scr(H)_i^((mu))$.

#proposition[For all $g in G$ we have $ chi^((mu))_i (g) = chi^((nu))_j (g), $ if and only if $mu = nu$.]

#proof[
  $(arrow.double.l)$: Suppose $mu = nu$. We have
  $ chi_i^((mu)) (g) & = tr hat(cal(P))_i^((mu)) hat(g) \
  & = tr hat(S)^dagger hat(S) hat(g) \
  & =^"commute" tr hat(S)^dagger hat(g) hat(S) \
  & =^"cyclicity" tr hat(S) hat(S)^dagger hat(g) \
  & = tr hat(cal(P))_j^((mu)) hat(g) = chi^((mu))_j (g) =^(mu = nu) chi^((nu))_j (g). $ Hence, $ chi_i^((mu)) (g) = chi_j^((nu)) (g) = chi^((mu)) (g), $ with the label $i, j$ being useless.

  $(=>)$: Omitted.
]

We can take a basis of $scr(H)_i^((mu))$ into a basis of $scr(H)_j^((mu))$ using $hat(S)$. Consider
$
  {ket(i^((mu kappa)))}_(kappa=1)^(abs(scr(H)_i^((mu)))),
$
which is a _symmetrised basis_ of $scr(H)_i^((mu))$ where $kappa$ is called the _column index_. Then
$
  {ket(j^((mu kappa)))}_(kappa = 1)^(abs(scr(H)_j^((mu)))),
$
is a basis of $scr(H)_j^((mu))$ with
$
  ket(j^((mu kappa))) = hat(S) ket(i^((mu kappa))).
$
Here, for all $g in G$ we'll have
$
  braket(i^((mu kappa')), hat(g), i^((mu kappa))) = braket(j^((mu kappa')), hat(g), j^((mu kappa))).
$
Consider
$
  hat(g) ket(i^((mu kappa'))) &=^"by symmetric subspace" sum_kappa c_(kappa kappa') (g) ket(i^((mu kappa))) \
  &= sum_kappa braket(i^((mu kappa)), hat(g), i^((mu kappa'))) ket(i^((mu kappa))) \
  &= sum_kappa D_(kappa kappa')^((mu)) (g) ket(i^((mu kappa))).
$

#definition("Irreducible matrix representations")[
  The _irreducible matrix representations_ of $G$ in the symmetrised basis are $ {D^((mu)) (g)}_(g in G). $ Here, we'll have a homomorphism
  $
    g |-> D^((mu)) (g).
  $
]

#definition("Irreducible operator representations")[
  The _irreducible operator representations_ of $G$ in the symmetrised basis are $ {hat(cal(P))_i^((mu)) hat(g) hat(cal(P))_i^((mu))}_(g in G). $ Here, we'll have a homomorphism
  $ g |-> hat(cal(P))_i^((mu)) hat(g) hat(cal(P))_i^((mu)), $ where the RHS is an operator restricted to $scr(H)_i^((mu))$.
]

#remark[
  The above representations are related by

  $
    hat(cal(P))_i^((mu)) hat(g) hat(cal(P))_i^((mu)) = sum_kappa sum_(kappa') ket(i^((mu kappa))) D_(kappa kappa')^((mu)) (g) bra(i^((mu kappa'))).
  $
]

== Schur's lemmas
Consider some operators $hat(A)$ and $hat(B)$ related by
$
  hat(B) = hat(cal(P))_i^((mu)) hat(A) hat(cal(P))_j^((nu)),
$
with $hat(B)$ satisfying
$
  [hat(B), hat(g)] = 0,
$
for all $g in G$. With these we can form Hermitian operators
$
  hat(C) &= hat(B) hat(B)^dagger = hat(cal(P))_i^((mu)) hat(A) hat(cal(P))_j^((nu)) hat(A)^dagger hat(cal(P))_i^((mu)) \
  hat(C)' &= hat(B)^dagger hat(B) = hat(cal(P))_j^((nu)) hat(A)^dagger hat(cal(P))_i^((mu)) hat(A) hat(cal(P))_j^((nu)).
$
Here $hat(C)$ acts on states in $scr(H)_i^((mu))$ and $hat(C)'$ acts on states in $scr(H)_j^((nu))$. These also satisfy
$
  [hat(C), hat(g)] = 0",  " [hat(C)', hat(g)] = 0,
$
for all $g in G$ by construction.

#lemma("Schur's first lemma")[
  All states in $scr(H)_i^((mu))$ are eigenstates of $hat(C)$ with eigenvalue $lambda$
  $
    hat(C) = lambda hat(cal(P))_i^((mu)).
  $
  Likewise, all states in $scr(H)_j^((nu))$ are eigenstates of $hat(C)'$ with eigenvalue $lambda'$
  $
    hat(C)' = lambda' hat(cal(P))_j^((nu)).
  $
]

#proof[
  For all $hat(C)$ there is some $ket(c) in scr(H)_i^((mu))$ with
  $
    hat(C) ket(c) = lambda ket(c),
  $
  and we know
  $
    [hat(C),hat(g)] = 0.
  $
  Thus,
  $
    hat(C) (hat(g) ket(c)) = hat(g) hat(C) ket(c) = lambda (hat(g) ket(c)).
  $
  This implies all $ket(v) in "span"[{hat(g) ket(c)}_(g in G)]$ are eigenstates of $hat(C)$ with eigenvalue $lambda$. Since $scr(H)_i^((mu))$ is irreducible we know
  $
    "span"[{hat(g) ket(c)}_(g in G)] = scr(H)_i^((mu)),
  $
  so all states in $scr(H)_i^((mu))$ are eigenstates of $hat(C)$ with eigenvalue $lambda$.

  The same proof holds analogously for states in $scr(H)_j^((nu))$. Hence, all states in $scr(H)_j^((nu))$ are eigenstates of $hat(C)'$ with eigenvalue $lambda'$.
]

#remark[
  The eigenvalues $lambda$ and $lambda'$ are the same. This is simple to see
  $
    lambda hat(B) & = lambda hat(cal(P))_i^((mu)) hat(B) = hat(B) hat(B)^dagger hat(B) = hat(B) hat(cal(P))_j^((nu)) lambda' = lambda' hat(B).
  $

  This also illustrates the possible values of $lambda$.

  1. $lambda = 0$ if and only if $hat(C) = hat(C)' = 0$ or $hat(B) = 0$.

  2. When $lambda eq.not 0$ we define $ hat(S) = 1/sqrt(lambda) hat(B), $ which is well-defined since $lambda$ is positive. This recovers the transition operators $ hat(S) hat(S)^dagger & = hat(cal(P))_i^((mu))",  "
                           hat(S)^dagger hat(S) = hat(cal(P))_j^((nu)), $ satisfying $ [hat(S),hat(g)] = 0. $ Thus implying $scr(H)_i^((mu)) tilde scr(H)_j^((nu))$ or $ chi^((mu)) (g) = chi^((nu)) (g), $ for all $g in G$.
]

#lemma("Schur's second lemma")[
  Suppose some $g in G$ has $chi^((mu)) (g) eq.not chi^((nu)) (g)$. Then $hat(B) =0$.
]

#proof[
  This is the negation of (ii) above.
]

#remark[
  Schur's second lemma tells us if
  $
    chi^((mu)) (g) eq.not chi^((nu)) (g),
  $
  for #underline[any] $g in G$ then the only operator of the form $ hat(B) = hat(cal(P))_i^((mu)) hat(A) hat(cal(P))_j^((nu)), $ which satisfies $ [hat(B),hat(g)] = 0, $ for all $g in G$ is trivial.
  Likewise, if $hat(B)$ is non-vanishing then it is an isomorphism between subspaces!
]

#remark[The operator $hat(A)$ we used above is defined such that
  $
    [hat(cal(P))_i^((mu)) hat(A) hat(cal(P))_j^((nu)), hat(g)] = 0.
  $
  This can be guaranteed through a symmetrisation
  $
    hat(A) = 1/abs(G) sum_(g in G) hat(g) hat(Y) hat(g)^(-1),
  $
  where $hat(Y)$ is some arbitrary operator. Here,
  $
    hat(A) hat(g)' &= 1/abs(G) sum_(g in G) hat(g) hat(Y) hat(g)^(-1) hat(g)' \ &= 1/abs(G) sum_(g in G) hat(g)' (hat(g)'^(-1) hat(g)) hat(Y) (hat(g)'^(-1) hat(g))^(-1) \ &= hat(g)' underbracket(1/abs(G) sum_(g'' in G) hat(g)'' hat(Y) hat(g)''^(-1), hat(A)),
  $
  and
  $
    [hat(cal(P))_i^((mu)), hat(g)] & = 0",  " [hat(cal(P))_j^((nu)), hat(g)] & = 0.
  $
  Thus all operators $hat(B)$ of the form
  $
    hat(B) = 1/abs(G) sum_(g in G) hat(cal(P))_i^((mu)) hat(g) hat(Y) hat(g)^(-1) hat(cal(P))_j^((nu)),
  $
  satisfy
  $
    [hat(B), hat(g)] = 0,
  $
  and can be used in Schur's lemmas.
]

== The fundamental orthogonality theorem
#remark[
  When proving Schur's first lemma we considered $hat(C) = hat(B) hat(B)^dagger$. However, we could instead have used
  $
    hat(C) = hat(cal(P))_i^((mu)) [1/abs(G) sum_(g in G) hat(g) hat(Y) hat(g)^(-1)] hat(cal(P))_i^((mu)),
  $
  where $hat(Y)$ is arbitrary.#footnote[This is the case since all we require is some $hat(C)$ acting on states in $scr(H)_i^((mu))$ and which satisfies $ [hat(C),hat(g)] = 0. $ This is clearly the case here.] Thus, by Schur's first lemma
  $
    1/abs(G) sum_(g in G) hat(cal(P))_i^((mu)) hat(g) hat(Y) hat(g)^(-1) hat(cal(P))_i^((mu)) = lambda hat(cal(P))_i^((mu)),
  $
  with $lambda$ depending on $hat(Y)$.
]
#lemma[
  With
  $
    hat(Y) = ketbra(i^((mu kappa)), i^((mu kappa'))),
  $
  we have eigenvalues
  $
    lambda_(kappa kappa')^((mu)) = 1/(chi^((mu)) (1)) delta_(kappa kappa')
  $
]

#proof[Consider
  $
    1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa)), i^((mu kappa'))) hat(g)^(-1) = lambda_(kappa kappa')^((mu)) hat(cal(P))_i^((mu)),
  $
  where we have applied the projection operators.
  Taking the trace of both sides we obtain
  $
    tr "RHS" = lambda_(kappa kappa')^((mu)) tr hat(cal(P))_i^((mu)) = lambda_(kappa kappa')^((mu)) chi^((mu)) (1),
  $
  where $1 in G$ is the identity, and
  $
    tr "LHS" &= 1/abs(G) sum_(g in G) tr [hat(g) ketbra(i^((mu kappa)), i^((mu kappa'))) hat(g)^(-1)] \
    &= 1/abs(G) sum_(g in G) tr [ketbra(i^((mu kappa)), i^((mu kappa')))] = delta_(kappa kappa').
  $
  Thus,
  $
    lambda_(kappa kappa')^((mu)) = 1/(chi^((mu)) (1)) delta_(kappa kappa'),
  $
  with $chi^((mu)) (1)$ being the dimension of $scr(H)_i^((mu))$.
]



#theorem("Fundamental orthogonality theorem")[
  For subspaces $scr(H)_i^((mu))$ and $scr(H)_j^((nu))$ we have
  $
    1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa)), j^((nu kappa'))) hat(g)^(-1) = (delta_(kappa kappa') delta_(mu nu))/(chi^((mu)) (1)) sum_gamma ketbra(i^((mu gamma)), j^((mu gamma))),
  $
  where $1 in G$ is the identity.
]

#proof[
  Consider the transition operator to the subspace $scr(H)_j^((mu)) tilde scr(H)_i^((mu))$
  $
    hat(S) = sum_gamma ketbra(i^((mu gamma)), j^((mu gamma))),
  $
  satisfying
  $
    hat(cal(P))_i^((mu)) hat(S) = hat(S)",  " [hat(S), hat(g)] = 0,
  $
  as usual. We apply this operator to the eigenvalue equation from the right and obtain
  $
    1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa)), i^((mu kappa'))) hat(g)^(-1) hat(S) = lambda_(kappa kappa')^((mu)) hat(cal(P))_i^((mu)) hat(S),
  $
  or equivalently
  $
    1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa)), j^((mu kappa'))) hat(g)^(-1) = delta_(kappa kappa')/(chi^((mu)) (1)) sum_gamma ketbra(i^((mu gamma)), j^((mu gamma))).
  $
  This proves the theorem for $mu = nu$.

  Suppose $mu eq.not nu$ and consider the operator
  $
    hat(B) &= 1/abs(G) sum_(g in G) hat(cal(P))_i^((mu))hat(g) hat(Y) hat(g)^(-1) hat(cal(P))_j^((nu)).
  $
  which is the symmetrisation of $hat(Y)$. We pick
  $
    hat(Y) = ketbra(i^((mu kappa)), j^((nu kappa'))),
  $
  and obtain
  $
    hat(B) &= 1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa)), j^((nu kappa'))) hat(g)^(-1).
  $
  Since we are assuming $mu eq.not nu$ then $chi^((mu)) (g) eq.not chi^((nu)) (g)$. Hence, by Schur's second lemma $hat(B) =^! 0$ or
  $
    1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa)), j^((nu kappa'))) hat(g)^(-1) &=^(mu eq.not nu) 0,
  $
  and we're done!
]

#remark[
  Taking
  $
    bra(i^((mu gamma)))"FOT"ket(j^((nu gamma'))),
  $
  implies
  $
    1/abs(G) sum_(g in G) D_(gamma kappa)^((mu)) (g) D_(gamma' kappa')^((nu) *) (g) = 1/(chi^((mu)) (1)) delta_(mu nu) delta_(gamma gamma') delta_(kappa kappa'),
  $
  which is the matrix representation of FOT.
]

== The first character orthogonality relation

#corollary("The first character orthogonality relation")[
  We have
  $
    1/abs(G) sum_(g in G) chi^((mu)) (g) chi^((nu) *) (g) = delta_(mu nu).
  $
]

#proof[
  Taking
  $
    sum_(kappa kappa') braket(i^((mu kappa)), "FOT", j^((nu kappa'))),
  $
  implies
  $
    1/abs(G) sum_(g in G) tr[hat(cal(P))_i^((mu)) hat(g)] tr[hat(cal(P))_j^((nu)) hat(g)^(-1)] &= delta_(mu nu)/(chi^((mu))(1)) underbracket(sum_(kappa gamma) braket(i^((mu kappa)), i^((mu gamma))) braket(j^((nu gamma)), j^((nu kappa))), chi^((mu)) (1)),
  $
  or
  $
    1/abs(G) sum_(g in G) chi^((mu)) (g) chi^((nu) *) (g) = delta_(mu nu).
  $
]

#remark[
  By cyclicity
  $
    tr hat(g) = tr [hat(h) hat(g) hat(h)^(-1)],
  $
  implying
  $
    chi^((mu)) (g) = chi^((mu)) (h g h^(-1)).
  $
  This means we can sum over all classes $ k = {C_i = (g_(k_i))}_(i=1)^(abs(k)), $ instead of the group $G$. Here, $g_(k_i)$ is simply some representative element from each class $k_i$
  $
    C_i = {g in G : "if" h in G "with" g = h g_(k_i) h^(-1)}.
  $
  Likewise, we can label characters as
  $
    chi_i = chi(g_(k_i)) = chi(g),
  $
  for all $g in C_i$. Hence,
  $
    1/abs(G) sum_(i=1)^(abs(k)) abs(C_i) chi_i^((mu)) chi_i^((nu) *) = delta_(mu nu).
  $
]

Recall,
$
  [hat(cal(P))_i^((mu)), hat(g)] = 0",  " hat(bb(1)) = sum_(mu i) hat(cal(P))_i^((mu)).
$
This implies all symmetry operators can be decomposed in the following way
$
  hat(g) = hat(bb(1)) hat(g) = sum_(mu i) hat(cal(P))_i^((mu)) hat(g).
$
Taking the trace we then obtain
$
  chi(g) = tr hat(g) = sum_(mu i) tr hat(cal(P))_i^((mu)) hat(g) =^("character indep. of" i) sum_(mu i) chi^((mu)) (g) = sum_mu a_mu chi^((mu)) (g),
$
where $a_mu$ is the number of equivalent subspaces $scr(H)_i^((mu))$ in $scr(H)$.#footnote[This means $ scr(H) = plus.o.big_mu plus.o_(i=1)^(a_mu) scr(H)_i^((mu)). $]

#corollary("Decomposition of reducible representations")[
  We have
  $
    a_nu = 1/abs(G) sum_(g in G) chi^((nu)*) (g) chi(g) = 1/abs(G) sum_(i=1)^(abs(k)) abs(C_i)chi_i^((nu) *) chi_i.
  $
]
#proof[
  Consider
  $
    sum_(g in G) chi^((nu)*) (g) chi(g) &= sum_mu a_mu sum_(g in G) chi^((nu) *)(g) chi^((mu))(g).
  $
  By the first character orthogonality relation
  $
    sum_(g in G) chi^((nu)*) (g) chi^((mu)) (g) = abs(G)delta_(mu nu),
  $
  implying
  $
    1/abs(G) sum_(g in G) chi^((nu)*) (g) chi(g) = sum_mu a_mu delta_(mu nu) = a_nu.
  $
  The second equality in the corollary is immediate by previous remark.
]

== The dimensionality theorem
For any finite group $G$ we can define a fictitious system with the Hilbert space $scr(H)_G$ where $ abs(scr(H)_G) = abs(G), $ and basis states labelled by the elements of $G$. Hence, for all $g_j in G$ we have states $ket(g_j) in scr(H)_G$.

#definition("The regular representation")[
  The operator representation ${hat(g)_i}_(i=1)^(abs(G))$ is the _regular representation_ if it acts on the basis states in accordance with the group
  $
    hat(g)_i ket(g_j) = ket(g_i g_j) = ket(g_k),
  $
  where $g_i g_j = g_k$.
]

#proposition[
  The regular representation is faithful.
]

#proof[
  Suppose $hat(g)_i hat(g)_j = hat(g)_k$. Then for all $g_l in G$, we have
  $
    hat(g)_i hat(g)_j ket(g_l) = hat(g)_k ket(g_l),
  $
  implying
  $
    ket(g_i g_j g_l) = ket(g_k g_l),
  $
  implying
  $
    g_i g_j g_l = g_k g_l,
  $
  or
  $
    g_i g_j = g_k.
  $
]

#remark[
  The regular matrix representation is
  $
    D_(i j) (g_l) = braket(g_i, g_l, g_j) = braket(g_i, g_l g_j) = delta_(g_l, g_j g_i^(-1)).
  $
]

#theorem("Dimensionality theorem")[
  The irreducible representations of the regular representation satisfy
  $
    abs(G) = sum_mu (chi_1^((mu)))^2,
  $
  where
  $
    chi_1^((mu)) = chi^((mu)) (1),
  $
  is the dimension of $scr(H)_i^((mu))$.
]

#proof[
  With the regular representation we have
  $
    chi(g) = sum_(i=1)^(abs(G)) braket(g_i, hat(g), g_i) = sum_(i=1)^(abs(G)) braket(g_i, g g_i) = delta_(g 1)abs(G).
  $
  Thus, by the decomposition of reducible representations we have
  $
    a_mu = 1/abs(G) sum_(g in G) chi^((mu)*) (g) delta_(g 1)abs(G) = chi^((mu) *) (1).
  $
  This means the regular representation contains all irreducible representations $chi_1^((mu))$ many times. Then by
  $
    chi(g) = sum_mu a_mu chi^((mu)) (g),
  $
  with $g = 1$ we obtain
  $
    chi(1) = sum_mu chi_1^((mu)) chi_1^((mu)),
  $
  since $abs(G) = chi(1)$ we're done.
]

#corollary[
  The characters of the irreducible representations of a group $G$ satisfy
  $
    1/abs(G) sum_mu chi_1^((mu)) chi^((mu)) (g) = delta_(g 1).
  $
]

#proof[
  Suppose $g eq.not 1$. Then in the regular representation
  $
    chi(g) = sum_mu chi_1^((mu)) chi^((mu)) (g) = 0.
  $
  Hence, we immediately have
  $
    1/abs(G) sum_mu chi_1^((mu)) chi^((mu)) (g) = delta_(g 1).
  $
]

#remark[
  The characters of the irreducible representations of a group $G$ are _universal_. This implies the above holds for all representations, even though we used the regular representation in our derivations.
]

== The second orthogonality relation
Consider the operator formed by summing over all symmetry operators in a class
$
  hat(K)_i = sum_(g in C_i) hat(g).
$


#lemma[
  The operator
  $
    hat(K)_i = sum_(g in C_i) hat(g),
  $
  commutes with all $hat(g)'$.
]

#proof[
  We compute
  $
    hat(K)_i hat(g)' = sum_(g in C_i) hat(g) hat(g)' = sum_(g in C_i) hat(g)' hat(g)'^(-1) hat(g) hat(g)' = sum_(hat(g)'' in C_i) hat(g)' hat(g)'' = hat(g)' hat(K)_i.
  $
]

#lemma[
  We can write
  $
    hat(K)_i = sum_(mu j) (abs(C_i) chi_i^((mu)))/chi_1^((mu)) hat(cal(P))_j^((mu)).
  $
]

#proof[
  With $hat(K)_i$ we can form
  $
    hat(C) = hat(cal(P))_j^((mu)) hat(K)_i hat(cal(P))_j^((mu)),
  $
  which will satisfy
  $
    [hat(C), hat(g)] = 0.
  $
  Thus, by Schur's first lemma,
  $
    hat(cal(P))_j^((mu)) hat(K)_i hat(cal(P))_j^((mu)) = lambda_i^((mu)) hat(cal(P))_j^((mu)).
  $
  Taking the trace we find
  $
    tr "RHS" = lambda_i^((mu)) chi_1^((mu)),
  $
  and
  $
    tr "LHS" = tr hat(K)_i hat(cal(P))_j^((mu)) = sum_(g in C_i) tr hat(g) hat(cal(P))_j^((mu)) = abs(C_i)chi_i^((mu)),
  $
  implying
  $
    lambda_i^((mu)) = (abs(C_i)chi_i^((mu)))/(chi_1^((mu))).
  $
  Here, we defined $hat(C)$ as the projection of $hat(K)_i$ onto the $mu$ subspace. Then
  $
    [hat(K)_i, hat(cal(P))_j^((mu))] = 0,
  $
  implies we can write
  $
    hat(K)_i = hat(bb(1)) hat(K)_i = sum_(mu j) hat(cal(P))_j^((mu)) hat(K)_i = sum_(mu j) hat(cal(P))_j^((mu)) hat(K)_i hat(cal(P))_j^((mu)) = sum_(mu j) (abs(C_i)chi_i^((mu)))/chi_1^((mu)) hat(cal(P))_j^((mu)).
  $
]

#lemma[
  We can write
  $
    hat(K)_m hat(K)_n^dagger = sum_l c_(m l)^n hat(K)_l,
  $
  with
  $
    c_(m l)^n = sum_(p' in C_m) sum_(q' in C_n) delta_(p' q'^(-1), g_k_l).
  $
]

#proof[
  By definition, we have
  $
    hat(K)_m hat(K)_n^dagger = sum_(p in C_m) sum_(q in C_n) hat(p) hat(q)^(-1).
  $
  This can be rewritten by collecting terms yielding the same operator $hat(t) = hat(p) hat(q)^(-1)$
  $
    hat(K)_m hat(K)_n^dagger = overbracket(sum_l sum_(t in C_l), "all elements") underbracket([sum_(p in C_m) sum_(q in C_n) delta_(p q^(-1), t)], "number of times" hat(p) hat(q)^(-1) =hat(t)) hat(t).
  $
  There'll be some $h in G$ with $t = h^(-1) g_(k_l) h$ so the $[dots]$ can be written as $ sum_(p in C_m) sum_(q in C_n) delta_(p q^(-1), t) &= sum_(p in C_m) sum_(q in C_m) delta_(p q^(-1), h^(-1) g_k_l h) \
  &= sum_(p in C_m) sum_(q in C_n) delta_(h p h^(-1) h q^(-1) h^(-1), g_k_l) \
  &= sum_(p' in C_m) sum_(q' in C_n) delta_(p' q'^(-1), g_k_l) \
  &= c_(m l)^n. $
  This removes the dependence on $t$ so we are free to move the sum giving  $ hat(K)_m hat(K)_n^dagger = sum_l c_(m l)^n sum_(t in C_l) hat(t) = sum_l c_(m l)^n hat(K)_l. $
]

#theorem("The second character orthogonality relation")[
  We have
  $
    1/abs(G) sum_nu chi_m^((nu)) chi_n^((nu)*) = 1/abs(C_m) delta_(m n).
  $
]

#proof[
  Consider
  $
    hat(K)_m hat(K)_n^dagger = sum_l c_(m l)^n hat(K)_l.
  $
  Using the expression for $hat(K)_i$ and projecting onto the $nu$ subspace we obtain  $ (abs(C_m) chi_m^((nu)))/(chi_1^((nu))) (abs(C_n) chi_n^((nu)*))/chi_1^((nu)) hat(cal(P))_j^((nu)) = sum_l c_(m l)^n (abs(C_l) chi_l^((nu)))/chi_1^((nu)) hat(cal(P))_j^((nu)). $
  Taking the trace this becomes
  $
    abs(C_m)chi_m^((nu))abs(C_n)chi_n^((nu)*) = sum_l c_(m l)^n abs(C_l)chi_l^((nu)) chi_1^((nu)),
  $
  and summing over $nu$ we find#footnote[Recall,
    $ 1/abs(G) sum_mu chi_1^((mu)) chi^((mu)) (g) = delta_(g 1). $ Choosing $g = g_k_l$ we find $ 1/abs(G) sum_mu chi_1^((mu)) chi_l^((mu)) = delta_(g_k_l 1) = delta_(l 1), $ since $g_k_l = 1$ when $l = 1$.
  ]
  $
    abs(C_m)abs(C_n)sum_nu chi_m^((nu)) chi_n^((nu)*) = sum_l c^n_(m l)abs(C_l) underbracket(
      sum_nu chi_l^((nu)) chi_1^((nu)), delta_(l 1) abs(G) #linebreak() "(see footnote)"
    ) = c^n_(m 1)abs(G),
  $
  where we have used $abs((1)) = 1$. By definition, we have
  $
    c_(m 1)^n = sum_(p' in C_m) sum_(q' in C_n) delta_(p' q'^(-1), 1) =^(p' = q') delta_(m n)abs(C_m),
  $
  implying
  $
    1/abs(G) sum_nu chi_m^((nu)) chi_n^((nu)*) = 1/abs(C_m) delta_(m n).
  $
]

#remark("Burnside's algorithm")[
  The above equation can be viewed as an eigenvalue equation
  $
    c^n v^((nu))_m = epsilon_n^((nu)) v^((nu))_m,
  $
  where
  $
    v_m^((nu)) = (abs(C_m) chi_m^((nu) ))/chi_1^((nu)).
  $
  This can be used to determine the characters, since one can compute the numbers $c_(m l)^n$ by knowing the classes.
]

== The character table
Consider forming the matrix
$
  U_(i mu) = sqrt(abs(C_i)/abs(G)) chi_i^((mu)).
$

#lemma[
  The matrix $U$ satisfies
  $
    U^dagger U & = bb(1)_(r times r) \
    U U^dagger & = bb(1)_(abs(k) times abs(k)),
  $
  with $r$ being the number of irreducible representations and $abs(k)$ being the number of classes. Hence,
  $
    r = abs(k).
  $
]

#proof[
  This is immediate by the first and second character orthogonality relations, respectively.
]


This tells us we can write the characters in a square table. This is the _character table_, an example is shown in @char-table.

#let N = 8

#let char-table = table(
  columns: N + 1,
  align: center,
  inset: 8pt,
  stroke: 0.5pt,

  // Header row
  [],
  ..range(1, N + 1).map(i => [$C_#i$]),

  // Character rows
  ..range(1, N + 1)
    .map(mu => (
      [$Gamma_mu$],
      ..range(1, N + 1).map(i => [$chi_#i^((Gamma_mu))$]),
    ))
    .flatten()
)

#figure(
  char-table,
  caption: [Example of a character table.],
)<char-table>

The irreducible representations are sometimes referred to by letters as
$
  A "or" B & tilde "one-dimensional" \
         E & tilde "two-dimensional" \
         T & tilde "three-dimensional",
$
where $chi^((Gamma)) (1) = dim Gamma$. Hence, if $chi^((Gamma_1)) (1) = 1$ some write $Gamma_1 = A$.

== Direct product representations
Consider the operator
$
  hat(cal(P))_(gamma gamma')^((nu)) = sum_i ketbra(i^((nu gamma)), i^((nu gamma'))),
$
which takes $gamma' -> gamma$ while respecting the irreducible representation $nu$. Thus,
$
  hat(cal(P))_(gamma gamma')^((mu)) ket(j^((nu kappa))) = delta_(mu nu) delta_(gamma' kappa) ket(j^((nu gamma))).
$

#proposition[
  We can write
  $
    hat(cal(P))_(gamma gamma')^((nu)) = chi_1^((nu))/abs(G) sum_(g in G) D_(gamma gamma')^((nu) *) (g) hat(g).
  $
]

#proof[
  By the FOT we can write
  $
    1/abs(G) sum_(g in G) hat(g) ketbra(i^((mu kappa')), i^((nu gamma'))) hat(g)^(-1) = (delta_(mu nu) delta_(kappa' gamma'))/chi_1^((mu)) hat(cal(P))_i^((mu)),
  $
  where we have taken $i = j$. Taking
  $
    "FOT"ketbra(i^((nu gamma)), i^((mu kappa'))),
  $
  we obtain
  $
    1/abs(G) sum_(g in G) hat(g) ket(i^((mu kappa'))) underbracket(braket(i^((nu gamma')), hat(g)^(-1), i^((nu gamma))), D_(gamma' gamma)^((nu) *) (g)) bra(i^((mu kappa'))) = (delta_(mu nu) delta_(kappa' gamma'))/chi_1^((mu)) ketbra(i^((nu gamma)), i^((mu kappa'))).
  $
  Then summing over $i, mu, kappa'$ gives
  $
    1/abs(G) sum_(g in G) D_(gamma gamma')^((nu)*) (g) hat(g) underbracket(sum_(i mu kappa') ketbra(i^((mu kappa'))), hat(bb(1))) = 1/chi_1^((nu)) sum_i ketbra(i^((nu gamma)), i^((nu gamma'))),
  $
  and we're done.
]

#remark[
  This operator is related to the usual projection operator by
  $
    sum_gamma hat(cal(P))_(gamma gamma)^((nu)) = sum_i hat(cal(P))_i^((nu)).
  $
]

#definition("Direct product")[
  A group $G$ is a direct product if we can write $ G = G_A times G_B, $ where both $G_A, G_B lt.eq G$ and for all $g in G$ there is some $g_a in G_A$ and $g_b in G_B$ with $ g = g_a g_b = g_b g_a. $
]

#remark[
  We have in the operator representation
  $
    hat(g) = T_G (g) = T_G (g_a g_b) = T_G (g_a) T_G (g_b) = hat(g)_a hat(g)_b,
  $
  and $hat(g) = hat(g)_b hat(g)_a$.
]
Consider the projection operator
$
  hat(cal(P))_(A, gamma gamma)^((nu)) = chi_(1,A)^((nu))/abs(G_A) sum_(g_a in G_A) D_(gamma gamma)^((nu)*) (g_a) hat(g)_a.
$
This projects onto everything transforming under the $nu, gamma$ representation of $G_A$. Likewise,
$
  hat(cal(P))_(B, kappa kappa)^((mu)) = chi_(1,B)^((mu))/abs(G_B) sum_(g_b in G_B) D_(kappa kappa)^((mu)*) (g_b) hat(g)_b,
$
projects onto everything transforming under the $mu, kappa$ representation of $G_B$. These operators commute, implying we can find a common eigenbasis
$
  {ket(i^((mu nu kappa gamma)))}_i.
$
which transforms as
$
  hat(g)_a hat(g)_b ket(i^((mu nu kappa gamma))) = sum_(kappa' gamma') ket(i^((mu nu kappa' gamma'))) underbracket(D_(kappa' kappa)^((mu)) (g_b) D_(gamma' gamma)^((nu)) (g_a), "direct product form").
$
This only changes the column indices $kappa$ and $gamma$. Hence, all eigenstates with fixed $i, mu, nu$ will span the symmetric subspace#footnote[which is irreducible. This is immediate since $scr(H)_i^((mu times nu)) = "span".$]
$
  scr(H)_i^((mu times nu)) = "span"[{ket(i^((mu nu kappa gamma)))}_(kappa, gamma)],
$
and we will define the projection operator onto this subspace as usual
$
  hat(cal(P))^((mu times nu))_i = sum_(kappa =1)^(chi_(A,1)^((mu))) sum_(gamma =1)^(chi_(B,1)^((nu))) ketbra(i^((mu nu kappa gamma))).
$

#proposition[
  The $scr(H)_i^((mu times nu))$ is the only type of irreducible subspace for direct products.
]
#proof[Consider
  $
    chi_1^((mu times nu)) = tr[hat(cal(P))_i^((mu times nu)) hat(bb(1))] = sum_(kappa =1)^(chi_(A,1)^((mu))) sum_(gamma=1)^(chi_(B,1)^((nu))) tr[ketbra(i^((mu nu kappa gamma)))] = chi_(A,1)^((mu)) chi_(B,1)^((nu)).
  $
  Thus,
  $
    sum_(mu nu) (chi_1^((mu times nu)))^2 = sum_mu (chi_(A,1)^((mu)))^2 sum_nu (chi_(B,1)^((nu)))^2 =^"dim theorem" abs(G_A)abs(G_B) = abs(G).
  $
  Hence, there are no more irreducible representations.]
