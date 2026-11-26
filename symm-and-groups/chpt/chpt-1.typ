#import "../../temp.typ": *
#show: chpt-note.with()


= Aspects of Groups
== Basic definitions
#definition("Group")[
  A group is some set $G$ with a binary operation $dot : G times G -> G$ satisfying:

  1. For all $g_1, g_2, g_3 in G$ we have $ (g_1 dot g_2) dot g_3 = g_1 dot (g_2 dot g_3). $

  2. There is an identity element $e in G$ with $ e dot g = g = g dot e, $ for all $g in G$.

  3. For all $g in G$ there is an inverse $g^(-1) in G$ with $ g dot g^(-1) = g^(-1) dot g = e. $
]

Here, some would include a _zeroth closure axiom_ which is stupid since closure is implied by the existence of a binary operation.

#example[
  1. $QQ^+$ is a group under multiplication.

  2. $RR$ is a group under addition.

  3. $"GL"_n (RR) = {A in M_(n times n) (RR) : det A eq.not 0}$ is a group under matrix multiplication.

  4. $C_2 = {e, c}$ with $c^2 = e$ is a cyclic group. This group has the same structure as $ZZ_2$. We say these groups are _isomorphic_ $C_2 tilde.equiv ZZ_2$.

  5. $C_3 = {e, c, c^2}$ with $c^3 = e$ corresponds to rotations of a triangle which preserve $->$ and shape.

  6. $C_n = {e, c, dots, c^(n-1)}$ with $c^n = e$ corresponds to rotations of an $n$-gon which preserve $->$ and shape. Here, we'd call $c$ a _generator_ of the cyclic group $C_n$.

  7. $R^2$ is the rotation group parameterised by $theta$. This is a continuous group.
]


#definition("Abelian group")[
  An Abelian group $G$ satisfies:#footnote[We'll never write $dot$ again.]

  4. For all $a_1, a_2 in G$ we have $ a_1 a_2 = a_2 a_1. $
]

The groups $RR$ with addition and $R^2$ are examples of Abelian groups.

#definition("Order of a group")[
  The order of a group $abs(G)$ is the number of elements in $G$.
]

Whenever $abs(G) < oo$ we say $G$ is finite.

With the axioms we can begin proving some "trivial" things.

#proposition[
  For all $a, b, c in G$ we have:

  1. $a b = a c$ implies $b = c$.

  2. $b a = c a$ implies $b = c$.
]

#proof[ Suppose $a b = a c$. By existence of inverses we'll have some $a^(-1) in G$ and
  $
    a^(-1) (a b) = a^(-1) (a c).
  $
  By associativity
  $
    (a^(-1) a) b = (a^(-1) a) c.
  $
  By existence of an identity $e in G$
  $
    e b = e c,
  $
  implying $b = c$ by definition of $e$. Likewise for $b a = c a$.
]

#proposition[
  For all $a, b in G$ we have $(a b)^(-1) = b^(-1) a^(-1)$.
]

#proof[
  By definition of inverses we'll have
  $
    (a b)^(-1) a b = e,
  $
  or
  $
    (a b)^(-1) a = b^(-1),
  $
  or
  $
    (a b)^(-1) = b^(-1) a^(-1).
  $
]

#theorem[ For all $b in G$. Then both
  $
    b G = {b g : g in G},
  $
  and
  $
    G b = {g b : g in G},
  $
  contain all elements of $G$ once and only once.

  These are merely _rearrangements_ of $G$.
]

#proof[
  We'll proceed in two steps.

  To see $b G$ has all elements pick any $a in G$. Hence, by closure there'll be some $g = b^(-1) a in G$ implying
  $
    underbracket(b b^(-1), e) a in b G,
  $
  or $a in b G$.

  Now, suppose some $a$ is in $b G$ twice. Hence, there'll be $g_1, g_2 in G$ with $g_1 eq.not g_2$ and
  $
    b g_1 = b g_2 = a.
  $
  This implies $g_1 = g_2$ and we immediately find a contradiction. So we're done.
]

#definition("Subgroup")[
  A subgroup $H$ of the group $G$ is a subset $H subset.eq G$ which is itself a group with the binary operation inherited from $G$. We'll write $H < G$.
]

#proposition[
  We have $e in H < G$ with $e$ being the identity of $G$.
]

#proof[
  Taking $h_2 = h_1^(-1) in H$ we have by closure $h_1 h_2 = h_1 h_1^(-1) = e in H.$
]

By definition we immediately see ${e}$ and $G$ are subgroups. These are the _trivial_ subgroups. We'll call any other subgroup _proper_.

== The dihedral group $D_3$
The dihedral group $ D_3 = {e, c, c^2, b_1, b_2, b_3}, $ will be our main example in these notes.

#let D3 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((1, 0), $C$, radius: 0.1em),
  node((0, 1.5), $A$, radius: 0.1em),
  node((2, 1.5), $B$, radius: 0.1em),

  edge((1, 0), (0, 1.5)),
  edge((1, 0), (2, 1.5)),
  edge((0, 1.5), (2, 1.5)),

  edge((1, 0), (1, 1.5), $Z$, "--", label-pos: 110%, label-sep: -0.5em),
  edge((0, 1.5), (1.5, .75), $X$, "--", label-pos: 115%, label-sep: -0.5em),
  edge((2, 1.5), (.5, .75), $Y$, "--", label-pos: 115%, label-sep: -0.5em),
)

#figure(
  D3,
  caption: [The symmetries described by $D_3$.],
)

This group describes rotations of a triangle which preserve shape. Hence, we have $C_3 < D_3$ along with three additional reflections $b_i$. These also have corresponding subgroups ${e, b_i} < D_3$.

One can show some relations (conjugation)
$
  b_2 & = c b_1 c^(-1) \
  b_3 & = c^(-1) b_1 c,
$
and
$
  b_2 & = b_1 c \
  b_3 & = b_1 c^2.
$
Hence, picking $b_1 = b$ we'll write $D_3$ as
$
  D_3 = {e, c, c^2, b, b c, b c^2},
$
with $e = b^2 = c^3$. This  group is clearly non-Abelian. However, all elements are of the form $b^m c^n$.

Consider the symmetric group $S_n$ defined as
$
  S_n tilde "all permutations of" n "elements".
$
We'll write elements of $P in S_n$ as
$
  P = mat(1, 2, dots.c, n; p_1, p_2, dots.c, p_n),
$
which takes $i -> p_i$ in the obvious way. We'll have
$
       e & = mat(1, 2, dots.c, n; 1, 2, dots.c, n) \
  P^(-1) & = mat(p_1, p_2, dots.c, p_n; 1, 2, dots.c, n),
$
and $abs(S_n)=n!$. We care for $S_n$ since
$
  D_3 tilde.equiv S_3,
$
where $S_3$ permutes the corners of our triangle. This is related to Cayley's theorem.

#theorem("Cayley's")[
  Any finite group of order $n$ is isomorphic to a subgroup of $S_n$.
]

Here, $S_3 < S_6$.



== Lagrange's theorem
#definition("Cosets")[
  Consider a subgroup $H < G$ which we'll write as
  $
    H = {h_1, dots, h_r}.
  $
  The _left coset_ for some $g in G$ is the set
  $
    g H = {g h_1, dots, g h_r}.
  $
  Likewise, the _right coset_ is $H g$.
]

#proposition[
  1. For $g in H$ we have $g H = H$ which is a subgroup.

  2. For $g in.not H$ we have $g H eq.not H$ and $g H$ isn't a subgroup.

  3. For $overline(g) in g H$ we have $overline(g) H = g H$.
]

#proof[
  1. By rearrangement this is immediate.

  2. We'll assume $g in.not H$ and $g H < G$. Hence, $e in g H$. This implies there'll be some $h in H$ with $e = g h$ or $h = g^(-1)$. Then $g in H$ and we find a contradiction.

  3. We'll assume $overline(g) in g H$ and we know $overline(g) in overline(g) H$. Hence, $overline(g)$ is in both $g H$ and $overline(g) H$. This implies $overline(g) h_1 = g h_2$ for some $h_1, h_2 in H$. This implies $overline(g)^(-1) g in H$ or $(overline(g)^(-1) g) H = H$ by (i). Hence, $g H = overline(g) H$.
]

#proposition[
  The cosets of $H$ partition $G$.
]

#proof[
  We need to show all $g in G$ are in one and only one coset.

  We immediately have $g in g H$ for all $g in G$  as $e in H$ and we've already shown the cosets are disjoint in (iii) above. So we're done.
]

#lemma[
  All cosets are the same size as $H$.
]

#proof[
  Pick $g in G$ and define a map $f : H -> g H$ by $h |-> g h$. We need to show this is a bijection. For injectivity we have $f(h_1) = f(h_2)$ or $g h_1 = g h_2$ which implies $h_1 = h_2$. For surjectivity take any $overline(h) in a H$. Then by definition we'll have some $h in H$ with
  $
    overline(h) = g h = f(h).
  $
  Hence, $f$ is a bijection and we're done.
]

#theorem("Lagrange's")[
  The order of a subgroup $H < G$ divides the order of $G$
  $
    abs(G) = abs(G : H)abs(H),
  $
  where $abs(G : H) = \#"cosets"$ is the _index_ of $H$ in $G$.
]

#proof[
  This is immediate by cosets partitioning $G$ and all having the same size.
]

#corollary[
  Groups of prime order have no proper subgroups.
]

#proof[
  This is immediate by definition of a prime.
]

#corollary[
  Groups of prime order are cyclic.
]

#proof[
  We'll assume $p = abs(G)$ is prime. Consider $e eq.not g in G$. The cyclic subgroup $expval(g)$ generated by $g$ will have multiple elements $n = abs(expval(g)) >= 2$. Hence, by Lagrange's
  $
    p = "index" times n.
  $
  This immediately implies $p = n$ since the index is an integer. Hence, $expval(g) tilde.equiv G$ and we're done.
]

#example[
  For $D_3$ we have three $C_2$ subgroups
  $
    {e, b}",  " {e, b c}",  " {e, b c^2},
  $
  and one $C_3$ subgroup
  $
    {e, c, c^2}.
  $
  Consider $H = {e,b}$. We'll find three cosets by Lagrange's. These are
  $
      e H & = H \
      c H & = {c, b c^2} \
    c^2 H & = {c^2, b c}.
  $
]

== Conjugacy
#definition("Conjugacy")[
  We say $a, b in G$ are _conjugate_ if there is some $g in G$ such that
  $
    a = g b g^(-1).
  $
]

We'll write $a tilde b$ as conjugacy is an equivalence relation.

#proposition[Conjugacy is an equivalence relation:

  1. $a tilde a$.

  2. $a tilde b$ implies $b tilde a$.

  3. $a tilde b$ and $b tilde c$ implies $a tilde c$.
]

#proof[
  Trivial by definition.
]

#definition("Class")[
  A _class_ of $G$ is a set of mutually conjugate elements of $G$.
]

Pick $a in G$. Then
$
  (a) = {b : b = g a g^(-1) "for all" g in G},
$
is the class of $a$.

#proposition[
  The classes of $G$ form a partition.
]

#proof[
  Pick $a in G$ and form $(a)$. Then pick some $b in G$ with $b in.not (a)$ and form $(b)$. This will partition $G$ by construction.

  Concretely, all $g in G$ are in some class $g in (g)$ and no $g in G$ is in multiple classes. This can be seen by assuming $g in (a)$ and $g in (b)$ which implies $a tilde b$. Hence, $(a)$ and $(b)$ are the same class. Thus all $g in G$ are in one and only one class.

  The identity forms a class by itself $(e) = {e}$ which implies no other classes are subgroups.
]

#example[
  For $D_3$ we have
  $
      b c & = c b c^(-1) \
    b c^2 & = c^(-1) b c,
  $
  implying $b tilde b c tilde b c^2$ and explicitly we'll have three classes
  $
    (e) & = {e} \
    (c) & = {c, c^2} \
    (b) & = {b, b c, b c^2}.
  $
  This shows only $(e) < D_3$ and the partitioning nature.

  We'll have equivalent classes for $S_3 tilde.equiv D_3$ which'll always be the case for isomorphic groups.
]

== Normal subgroups
#definition("Normal subgroup")[
  A normal subgroup is a subgroup $H < G$ satisfying $g H g^(-1) = H$ for all $g in G$. We'll write $H lt.tri G$.
]

This can equivalently be written as $g H = H g$ or $g h g^(-1) in H$ for $h in H$ and for all $g in G$.

We say a group is _simple_ if it has no proper normal subgroups, and _semisimple_ if it has no Abelian proper normal subgroups. We'll come back to these when discussing Lie groups.

#proposition[
  A subgroup $H < G$ is normal if and only if $H$ is a union of classes of $G$.
]

#proof[
  We'll state this without proof.
]

#example[
  1. We'll always have ${e} = (e)$ and $G = union.big_(g in G) (g)$ which are our trivial subgroups. These are normal by the above which is also trivially seen by definition.

  2. For $D_3$ we have classes $ (e) = {e}",  " (b) = {b, b c, b c^2}",  " (c) = {c, c^2}, $ and subgroups $ C_2 & = {e, b} \
    C_3 & = {e, c, c^2}. $ Clearly, $C_3 = (e) union (c)$ implying $C_3$ is normal by the above.
]

== Direct products of groups
#definition("Direct product")[
  The _direct product_ of two groups $A$ and $B$ is
  $
    G = A times B = {(a, b): a in A "and" b in B}.
  $
]

#proposition[
  The direct product $G = A times B$ forms a group under $dot : G times G -> G$ defined by
  $
    g_1 dot g_2 = (a_1 a_2, b_1 b_2),
  $
  where $g_1 = (a_1, b_1)$ and $g_2 = (a_2, b_2)$.
]

#proof[
  The identity is $e_G = (e_A, e_B)$ and the inverse is $g^(-1) = (a^(-1), b^(-1))$ while associativity is inherited.
]

#proposition[
  The groups $A$ and $B$ are normal subgroups of $G$.
]

#proof[
  We'll consider $A$. Here, we'll say elements of the form $overline(a) = (overline(a), e_B)$ are elements of $A$. Pick any $g = (a, b) in G$. Then
  $
    g overline(a) g^(-1) = (a overline(a) a^(-1), b e_B b^(-1)) = (a overline(a) a^(-1), e_B) in A.
  $
  Hence, $A$ defined in this way is normal. So we're done.
]

We see $A$ and $B$ _commute_ inside $G$ since
$
  (a, e_B) dot (e_A, b) = (e_A, b) dot (a, e_B).
$
Likewise, any $g in G$ can be written as
$
  g = underbracket((a, e_B), in A) dot underbracket((e_A, b), in B) tilde a b
$
We also see $A inter B = (e_A, e_B)$.

The notion of a direct product is especially useful in physics when describing systems where multiple symmetries commute. This is exemplified by the Standard Model where all interactions are described by the _gauge group_
$
  underbracket("SU"(3), "QCD") times underbracket("SU"(2) times "U"(1), "electroweak").
$

== Quotient groups
#definition("Quotient group")[
  For a normal subgroup $H lt.tri G$ the set of cosets $G\/H$ forms a group under $dot : G\/H times G\/H -> G\/H$ defined by
  $
    (g_1 H) dot (g_2 H) = (g_1 g_2) H.
  $
  This is the quotient group.
]

#proposition[
  $G\/H$ with the operation above forms a group.
]

#proof[
  We'll show the group operation is well-defined. Consider $g'_1 in g_1 H$ and $g'_2 in g_2 H$ implying $g'_1 = g_1 h_1$ and $g'_2 = g_2 h_2$. Then
  $
    (g'_1 g'_2) H & = (g_1 h_1 g_2 h_2) H \
                  & = (g_1 h_1 g_2) H \
                  & =^"normal" g_1 h_1 H g_2 \
                  & = g_1 H g_2 \
                  & =^"normal" (g_1 g_2) H,
  $
  and our operation is well-defined. This only works when $H$ is a normal subgroup!

  The identity is $e H$ and the inverse is $g^(-1) H$. All the axioms are now trivial.
]

#example[
  For $D_3$ we know $C_3$ is a normal subgroup. By Lagrange's there'll be two cosets. These are
  $
      H & = {e, c, c^2} \
    b H & = {b, b c, b c^2}.
  $
  Hence, the corresponding quotient group is
  $
    D_3\/C_3 = {H, b H} tilde.equiv^"only two elements" C_2.
  $
]

== The isomorphism theorem
Consider a map between groups $f: G -> H$ which assigns some $g in G$ to some $h in H$. Here, we'd call $H$ the _codomain_ of $f$ and all $f(g)$ form the _image_ of $f$.

#definition("Surjective map")[We call $f$ _surjective_ when $im f = H$.
]

#definition("Injective map")[
  We call $f$ _injective_ when $f(g_1) = f(g_2)$ implies $g_1 = g_2$.
]

#definition("Bijective map")[
  We call $f$ _bijective_ when it is both surjective and injective.
]

We're only interested in a specific type of map between groups.

#definition("Homomorphism")[
  A _homomorphism_ is a map between groups $f : G -> H$ with
  $
    f(g_1 dot g_2) = f(g_1) * f(g_2),
  $
  for all $g_1, g_2 in G$. Here, $dot$ is the operation associated with $G$ and $*$ is the operation associated with $H$.
]

#proposition[
  1. The inverse becomes the inverse $f(g^(-1)) = f(g)^(-1)$.

  2. The identity becomes the identity $f(e_A) = e_B$.
]

#proof[

  1. Consider $ f(e_A) = f(g g^(-1)) = f(g) f(g^(-1)) =^! e_B $ implying $f(g^(-1)) = f(g)^(-1)$.

  2. Consider $ f(g) = f(e_A g) = overbracket(f(e_A), e_B) f(g). $ Hence, $f(e_A) = e_B$.
]

#definition("Isomorphism")[
  An _isomorphism_ is a bijective homomorphism.
]

When there exists an isomorphism $f : G -> H$ we say $G$ and $H$ are isomorphic $G tilde.equiv H$. We've already mentioned treating isomorphic groups as "the same". This follows from isomorphisms respecting group structure.

#definition("Kernel")[
  For a homomorphism $f : A -> B$ we defined the kernel of $f$ as
  $
    ker f = {a in A : f(a) = e_B}.
  $
  This is simply all $a in A$ which become the identity under $f$.
]

#proposition[
  $ker f$ is a normal subgroup of $A$.
]

#proof[
  We'll show $ker f$ is a subgroup. Consider $k_1, k_2 in ker f$. Then
  $
    f(k_1 k_2) = f(k_1) f(k_2) = e_B^2 = e_B,
  $
  so $k_1 k_2 in ker f$. We also know $f(e_A) = e_B$ so $e_A in ker f$ and $f(k^(-1)) = f(k)^(-1) = e_B$ so $k^(-1) in ker f$. Lastly, associativity is inherited. So $ker f$ is a subgroup of $A$.

  To see this is a normal subgroup take $a in A$ then
  $
    f(a k a^(-1)) = f(a) f(k) f(a)^(-1) = f(a) e_B f(a)^(-1) = f(a) f(a)^(-1) = e_B,
  $
  so $a k a^(-1) in ker f$ and $ker f lt.tri A$.
]

#theorem("The isomorphism theorem")[
  Consider any homomorphism $f : G -> H$. Then
  $
    G/(ker f) tilde.equiv im f.
  $
]

#proof[
  We'll consider the map $ phi : im f & -> G/(ker f) \
        f(g) & |-> g ker f. $
  We should show this is well-defined. Consider $g_1, g_2 in G$ with $f(g_1) = f(g_2)$. Then
  $
    f(g_1^(-1) g_2) = e,
  $
  or $g_1^(-1) g_2 in ker f$ implying $g_1^(-1) g_2 ker f = ker f$ or $g_1 ker f = g_2 ker f$. Likewise, this holds backwards so $phi$ is well-defined.

  We'll now show this is a homomorphism. Here,
  $
    f(g_1) f(g_2) & = f(g_1 g_2) = (g_1 g_2) ker f = (g_1 ker f) (g_2 ker f).
  $
  Hence, $phi$ is a homomorphism. Clearly, $phi$ is also bijective. So we're done!
]

This'll be our _big theorem_.

#corollary[
  A homomorphism $f: G -> H$ is injective if and only if $ker f = {e_G}$.
]

#proof[
  $(=>)$: Suppose $f$ is injective and $g in ker f$. Then
  $ f(g) = e_H =^! f(e_G). $ Hence, $g = e_G$ by injectivity of $f$ so $ker f = {e_G}$.

  $(arrow.double.l)$: We'll have
  $
    G/(ker f) tilde.equiv G.
  $
  Hence, by the isomorphism theorem
  $
    G tilde.equiv im f < H,
  $
  implying there is some isomorphism $overline(f) : G -> im f$ defined by $g |-> f(g)$. This is called the _canonical map_ and is simply $f$ restricted to $im f subset.eq H$. By definition $overline(f)$ is bijective. This tells us $f$ is injective since their map is equivalent. However, this doesn't imply $f$ is surjective as their codomains are different!
]

#corollary[ When $f : G -> H$ is surjective then
  $
    G/(ker f) tilde.equiv H.
  $
]

#proof[
  This is immediate by the isomorphism theorem when $im f = H$.
]

#corollary[
  We have
  $
    abs(G) = abs(im f)abs(ker f),
  $
  when $G$ is finite.
]

#proof[
  We'll have
  $
    abs(G/(ker f)) = abs(G)/abs(ker f),
  $
  by Lagrange's. Hence, by the isomorphism theorem the proof is immediate.
]

#corollary[
  Consider two homomorphisms $f_1 : G -> H$ and $f_2 : G -> H$ which have identical kernels $ker f_1 = ker f_2$. Then
  $
    im f_1 tilde.equiv im f_2.
  $
]

#proof[
  By the isomorphism theorem we'll have
  $
    im f_1 tilde.equiv G/(ker f_1) tilde.equiv G/(ker f_2) tilde.equiv im f_2,
  $
  and we're done.
]

#example[
  For $D_3$ we had one proper normal subgroup $C_3 lt.tri D_3$. We've seen $ker f lt.tri D_3$ so we have three options

  1. $ker f = {e}$ implying $f$ is injective.

  2. $ker f = D_3$ implying $f$ is the _trivial map_ where everything is mapped to a single element.

  3. $ker f = C_3$ implying by the isomorphism theorem $ im f tilde.equiv D_3/C_3 tilde.equiv C_2. $ This'll always be the case when $abs(G : H) = 2$ as $G\/H$ only has two elements implying $G\/H tilde.equiv C_2$.
]
