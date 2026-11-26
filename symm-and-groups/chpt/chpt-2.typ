#import "../../temp.typ": *
#show: chpt-note.with()


= Vectors and Tensors
== Vectors and dual vectors
#definition("Vector space")[
  A vector space over some field $F$ is a non-empty set $cal(V)$ with a binary operation $+ : cal(V) times cal(V) -> cal(V)$ satisfying

  1. For all $bold(u), bold(v), bold(w) in cal(V)$ we have $bold(u) + (bold(v) + bold(w)) = (bold(u) + bold(v)) + bold(w)$.

  2. For all $bold(u), bold(v) in cal(V)$ we have $bold(u) + bold(v) = bold(v) + bold(u)$.

  3. There is some $bold(0) in cal(V)$ with $bold(v) + bold(0) = bold(v)$.

  4. For all $bold(v) in cal(V)$ there is some $- bold(v) in cal(V)$ with $bold(v) + (- bold(v)) = bold(0)$.

  Hence, $cal(V)$ with $+$ is an Abelian group. Our vector space also has a binary function $dot : F times cal(V) -> cal(V)$ satisfying

  1. For all $a, b in F$ and $bold(v) in cal(V)$ we have $a (b bold(v)) = (a b) bold(v)$.

  2. For all $bold(v) in cal(V)$ we have $1 bold(v) = bold(v)$ where $1$ is the identity in $F$.

  3. For all $a in F$ and $bold(u), bold(v) in cal(V)$ we have $a(bold(u)+bold(v)) = a bold(u) + a bold(v)$.

  4. For all $a, b in F$ and $bold(v) in cal(V)$ we have $(a + b) bold(v) = a bold(v) + b bold(v)$.

  We'll call all $bold(v) in cal(V)$ vectors and all $a in F$ scalars.
]

All vectors $bold(v) in cal(V)$ can be written as
$
  bold(v) = v^i hat(bold(e))_i,
$
where the collection ${hat(bold(e))_i}$ forms a basis of $cal(V)$.#footnote[The ${hat(bold(e))_i}$ are linearly independent and span $cal(V)$.] Consider making a change of basis. We'll write
$
  hat(bold(e))_(i') = hat(bold(e))_k tensor(A, k, -i'),
$
and
$
  v^(i') = tensor(A, i', -j) v^j,
$
One can easily show
$
  tensor(A, k, -i') tensor(A, i', -j) =^! delta_j^k.
$
We call $A$ the _transformation matrix_ and evidently the basis transforms using $A^(-1)$ while the components transform using $A$.

#definition("Dual vector space")[
  The collection of all linear maps $f:cal(V) -> RR$ is the dual vector space $cal(V)^*$.
]
All dual vectors $tilde(bold(f)) in cal(V)^*$ can be written as
$
  tilde(bold(f)) = f_i hat(bold(e))^i,
$
where the basis ${hat(bold(e))^i}$ for $cal(V)^*$ is defined by
$
  hat(bold(e))^j (hat(bold(e))_i) = delta_i^j,
$
with ${hat(bold(e))_i}$ being a basis for $cal(V)$. This implies
$
         hat(bold(e))^i (bold(v)) & = v^i \
  tilde(bold(f)) (hat(bold(e))_i) & = f_i,
$
and
$
  tilde(bold(f)) (bold(v)) & = f_i v^i.
$
Here, we could also think of $bold(v)$ being maps of $tilde(bold(f))$ and define
$
  hat(bold(v)) (tilde(bold(f))) = tilde(bold(f)) (bold(v)) = f_i v^i,
$
where $hat(bold(v)) in cal(V)^(**)$. This implies $cal(V)^(**) tilde.equiv cal(V)$.#footnote[$cal(V)^(**)$ is the collection of linear maps $hat(bold(v)) : V^* -> RR$ and we can define the map $phi: cal(V) -> cal(V)^(**)$ by $bold(v) |-> hat(bold(v))$ with $hat(bold(v)) (tilde(bold(f))) = bold(tilde(f)) (bold(v))$.
  The map $phi$ is injective since $hat(bold(v)) = hat(bold(w))$ implies $bold(v) = bold(w)$ and surjectivity follows from $dim V = dim V^* = dim V^(**) = "finite"$. Hence, $phi$ is bijective and $cal(V) tilde.equiv cal(V)^(**)$.
]

Consider making a change of basis. Here, we'll have
$
  hat(bold(e))^(i') & = tensor(A, i', -k) hat(bold(e))^k \
             f_(i') & = tensor(A, j, -i') f_j,
$
which is opposite to how vectors transform.

== Tensors as maps
#definition("Tensor")[
  A tensor of rank $(k,l)$ on a vector space $cal(V)$ is a multilinear map
  $
    T : underbracket(cal(V)^* times dots.c times cal(V)^*, k "times") times underbracket(cal(V) times dots.c times cal(V), l "times") -> RR.
  $
]

#example[
  1. A rank $(0,1)$ tensor is a dual vector $T : cal(V) -> RR$.

  2. A rank $(1,0)$ tensor is a vector $T : cal(V)^* -> RR$.

  3. A rank $(0,0)$ tensor is a scalar by definition.

  4. A rank $(1,1)$ tensor is a map $T : cal(V)^* times cal(V) -> RR$. This is a linear transformation.#footnote[Pick a $bold(v) in cal(V)$ and define $T_bold(v) : cal(V)^* -> RR$ by $ T_bold(v) (tilde(bold(f))) = T(tilde(bold(f)),bold(v)). $ We can associate a unique $bold(w) in cal(V)$ with each $bold(v)$ by $ T_bold(v) (tilde(bold(f))) = tilde(bold(f)) (bold(w)), $ which defines a linear map $A : cal(V) -> cal(V)$ as $bold(v) |-> bold(w)$ or $ T_bold(v) (tilde(bold(f))) = tilde(bold(f)) (A(bold(v))). $ This is a correspondence between $T_bold(v)$ and $A(bold(v))$.
    ]
]

Consider a rank $(0,2)$ tensor $T: cal(V) times cal(V) -> RR$ and two vectors $bold(v), bold(w) in cal(V)$. Then
$
  T(bold(v),bold(w)) & = T(v^i hat(bold(e))_i, w^j hat(bold(e))_j) \
  & = v^i w^i underbracket(T(hat(bold(e))_i, hat(bold(e))_j), T_(i j)),
$
where we've defined the components $T_(i j)$ by
$
  T_(i j) = T(hat(bold(e))_i, hat(bold(e))_j).
$
This generalises for a rank $(k,l)$ tensor as
$
  T(tilde(bold(f))_1, dots, tilde(bold(f))_k, bold(v)_1, dots, bold(v)_l) &= f_(1_i_1) dots f_(k_i_k) v_1^(j_1) dots v_l^(j_l) tensor(T, i_1 dots i_k, -j_1 dots j_l),
$
where
$
  tensor(T, i_1 dots i_k, -j_1 dots j_l) = T(hat(bold(e))^(i_1), dots, hat(bold(e))^(i_k), hat(bold(e))_(j_1), dots, hat(bold(e))_(j_l)).
$

#example[
  1. A rank $(0,1)$ tensor is a dual vector and acts on vectors $ T_i v^i = "real number". $

  2. A rank $(1,0)$ tensor is a vector and acts on dual vectors $ T^i f_i = "real number". $

  3. A rank $(1,1)$ tensor is a linear operator $ tensor(T, i, -j) v^j & = "vector" \
    tensor(T, i, -j) f_i & = "dual vector". $
]

Consider a change of basis for a rank $(1,1)$ tensor
$
  tensor(T, i', -j') &= T(hat(bold(e))^i',hat(bold(e))_(j')) \
  &= tensor(A, i', -k) tensor(A, l, -j') T(hat(bold(e))^k, hat(bold(e))_l) \
  &= tensor(A, i', -k) tensor(A, l, -j') tensor(T, k, -l).
$
Likewise, for a rank $(k,l)$ tensor
$
  tensor(T, i'_1 dots i'_k, -j'_1 dots j'_l) = tensor(A, i'_1, -m_1) dots tensor(A, i'_k, - m_k) tensor(A, n_1, -j'_1) dots tensor(A, n_l, -j'_l) tensor(T, m_1 dots m_k, -n_1 dots n_l).
$

#definition("Tensor product")[
  The tensor product of a rank $(k,l)$ tensor $S$ and a rank $(m,n)$ tensor $T$ is
  $
    S times.o T (tilde(bold(f))_1, dots, tilde(bold(f))_(k+m), bold(v)_1, dots, bold(v)_(l+n)) &= S(tilde(bold(f))_1,dots,tilde(bold(f))_k, bold(v)_1,dots,bold(v)_l) \ &#h(2em) times T(tilde(bold(f))_(k+1),dots,tilde(bold(f))_(k+m), bold(v)_(l+1), dots,bold(v)_(l+n)).
  $
]

Consider two vectors $bold(v)$ and $bold(w)$ both being rank $(1,0)$ tensors. Then
$
  bold(v) times.o bold(w) (tilde(bold(f)),tilde(bold(g))) &= bold(v) (tilde(bold(f))) bold(w) (tilde(bold(g))) \
  &= v^i f_i w^j g_j \
  &= v^i w^j f_i g_j,
$
and the components are
$
  (bold(v) times.o bold(w))^(i j) &= bold(v) times.o bold(w) (hat(bold(e))^i, hat(bold(e))^j) \
  &= bold(v) (hat(bold(e))^i) bold(w) (hat(bold(e))^j) \
  &= v^i w^j.
$
Hence,
$
  bold(v) times.o bold(w)
  &= (v^i hat(bold(e))_i) times.o (w^j hat(bold(e))_j) \
  &=^"or" v^i w^j underbracket(hat(bold(e))_i times.o hat(bold(e))_j, "basis")
$
This'll give the same as before
$
  bold(v) times.o bold(w) (tilde(bold(f)),tilde(bold(g))) &= v^i w^j hat(bold(e))_i times.o hat(bold(e))_j (tilde(bold(f)), tilde(bold(g))) \
  &= v^i w^j hat(bold(e))_i (tilde(bold(f))) hat(bold(e))_j (tilde(bold(g))) \
  &= v^i w^j f_i g_j.
$

Hence, we're able to write
$
  T = tensor(T, i_1 dots i_k, -j_1 dots j_l) underbracket(hat(bold(e))_i_1 times.o dots.c times.o hat(bold(e))_i_k times.o hat(bold(e))^(j_1) times.o dots.c times.o hat(bold(e))^(j_l), "basis for the vector space" cal(T) "of all rank" (k,l) "tensors").
$
We'll think of rank $(k,l)$ tensors as being elements of
$
  cal(T) = underbracket(cal(V) times.o dots.c times.o cal(V), k "times") times.o underbracket(cal(V)^* times.o dots.c times.o cal(V)^*, l "times"),
$
with the basis above.

#example[
  Consider a linear operator $A$ which is a rank $(1,1)$ tensor. This is an elements of $cal(V) times.o cal(V)^*$ and can be written as
  $
    A = tensor(A, i, -j) hat(bold(e))_i times.o hat(bold(e))^j.
  $
  Hence,
  $ A(bold(v)) &= tensor(A, i, -j) hat(bold(e))_i times.o hat(bold(e))^j (v^k hat(bold(e))_k) \
  &= tensor(A, i, -j) v^k delta_k^j hat(bold(e))_i \
  &= tensor(A, i, -j) v^j hat(bold(e))_i, $ which is a vector in $cal(V)$.
]

#example[
  Consider two vector spaces $cal(V)$ and $cal(W)$ with $bold(v) in cal(V)$ and $bold(w) in cal(W)$ along with two linear operators $A$ and $B$. Then
  $
    underbracket((A times.o B), "outer product") (bold(v) times.o bold(w)) = A bold(v) times.o B bold(w),
  $
  meaning they act independently on _their_ corresponding vector space. This implies
  $
    (A times.o B) (C times.o D) & = A C times.o B D \
             (A times.o B)^(-1) & = A^(-1) times.o B^(-1) \
           (A times.o B)^dagger & = A^dagger times.o B^dagger,
  $
  and
  $
    tensor((A times.o B), n m, -i j) = tensor(A, n, -i) tensor(B, m, -j).
  $
]

#example[
  Consider the usual inner product $innerproduct(dot, dot) : cal(V) times cal(V) -> RR$. This is a rank $(0,2)$ tensor. We'll write
  $
    innerproduct(bold(u), bold(v)) &= underbracket(innerproduct(hat(bold(e))_i, hat(bold(e))_j), g_(i j)) u^i v^j \
    &= g_(i j) u^i v^j \
    &= g(bold(u),bold(v)),
  $
  where $g$ is the metric tensor.

  The metric is useful because since we can lower or raise indices as
  $
    v_i & = g_(i j) v^j \
    v^i & = g^(i j) v_j,
  $
  where we define $g^(-1)$ by $g_(i j) g^(j k) = delta_i^k$. This works since  $ g = g_(i j) hat(bold(e))^i times.o hat(bold(e))^j, $
  implies $g(bold(v)) = g_(i j) v^j hat(bold(e))^i = v_i hat(bold(e))^i = tilde(bold(v))$. Likewise, $g(tilde(bold(v))) = bold(v)$. This generalises for rank $(k,l)$ tensors in the obvious way.
]

Consider a rank $(2,1)$ tensor
$
  T = tensor(T, i j, -k) hat(bold(e))_i times.o hat(bold(e))_j times.o hat(bold(e))^k.
$
Here, we're able to _contract_ indices as
$
  C_(i k)(T) &= tensor(T, i j, -k) hat(bold(e))_j underbracket(hat(bold(e))^k (hat(bold(e))_i), delta_i^k) \
  &= tensor(T, i j, -i) hat(bold(e))_j tilde "vector".
$
This operation always reduces the rank as $(k, l) -> (k-1, l-1)$. We'll always need a lower and an upper index to perform contractions of this form. Hence, the metric $g$ allows us to perform additional contractions.
