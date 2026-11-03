#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= On relativity
== Galileian relativity
Before Einstein people believed the fundamental symmetries of nature were those of Gallileian invariance. All Galileian transformations between a frame $K$, and some other frame $K'$ moving with velocity $bold(v)$ relative to $K$ are of the form
$
  bold(x)' & = bold(x) - bold(v) t \
        t' & = t.
$
The usual Newtonian dynamics are unchanged under Galileian transformations. However, the wave equation isn't!

This was ascribed to waves propagating in a medium. The wave equation then describes propagation in some "distinguished" frame, which is simply the rest frame of the medium. Naturally, this led to the notion of an "aether" wherein electromagnetic waves propagate. This implies Maxwell's equations are only valid in one frame.

== Special relativity
Einstein proposed the assumption of Galileian invariance should be replaced by the two postulates of special relativity

1. The laws of nature are the same in all intertial frames.

2. The speed of light is universal and finite.

Here, the second postulate is "new" and leads to the following non-Galileian transformations between $K$ and $K'$#footnote[With relative motion along $x_1$.]
$
  x'_0 & = gamma (x_0 - beta x_1) \
  x'_1 & = gamma (x_1 - beta x_0) \
  x'_2 & = x_2 \
  x'_3 & = x_3,
$
with $x_0 = c t$ and
$
  beta = v/c",  " gamma = 1/sqrt(1-beta^2).
$
These are called Lorentz transformations.#footnote[The inverse Lorentz transformations are obtained by $beta -> - beta$.]

We'll now introduce four-vectors $a^mu = (A_0, bold(A))$ where $bold(A)$ is a "normal" three-vector. The coordinate four-vector is
$
  x^mu = (c t, bold(x)).
$
By definition any four-vector transforms under Lorentz transformations like $x^mu$. Hence,
$
           A'_0 & = gamma (A_0 - bold(beta) dot bold(A)) \
    A'_parallel & = gamma (A_parallel - beta A_0) \
  bold(A)'_perp & = bold(A)_perp,
$
with $bold(beta) = bold(v)\/c$.

Combining the two postulates of special relativity we find all laws of nature should be unchanged under Lorentz transformations. This leads us to look for Lorentz invariant quantities. The typical example is#footnote[The d'Alembertian is another example.]
$
  a_mu b^mu & = (A_0, bold(A)) dot (B_0, bold(B)) \
            & = A_0 B_0 - bold(A) dot bold(B),
$
with $-$ coming from the metric. We'll see this more cleanly later.

== Consequences
=== Causality
Consider a frame $K$ with coordinates $x^mu = (x_0, bold(x))$. Suppose a signal is emitted with $c$ from $bold(x) = 0$ and $t = 0$. This signal travels along#footnote[We use $ bold(x)^2 = c^2 t^2. $]

$
  s^2 = x_0^2 - bold(x)^2 = 0 tilde "lightcone".
$

Consider another signal traveling with speed $v < c$ also passing through $bold(x)=0$ and $t = 0$. This signal lies within the lightcone and satisfies
$
  s^2 > 0,
$
where $x^mu = (x_0, bold(x))$ describes the worldline. Hence, by invariance of $s^2$ we find:

1. $s^2 = 0$ in $K$ implies signals propagate with $c$ in all frames $K'$.

2. $s^2 > 0$ in $K$ implies signals propagate with some speed $< c$ in all frames $K'$.

We'll define three types of separations by:

1. $s^2 > 0 tilde "causal"$.
2. $s^2 = 0 tilde "null"$.
3. $s^2 < 0 tilde "tachyonic"$.

Here, events in spacetime which are causally separated can "communicate".

=== Time
Consider a particle with velocity
$
  bold(u) = dv(bold(x), t),
$
in a frame $K$. The change in $x^mu$ is then
$
  dd(x^mu) = (c dd(t), dd(bold(x))),
$
implying
$
  dd(s^2) & = c^2 dd(t^2) - dd(bold(x)^2) \
          & = (c^2 dd(t^2))/gamma^2.
$
We'll compare this with $dd(x'^mu)$ in the comoving frame $K'$. The time in $K'$ is called the proper time $t' = tau$. This frame has
$
  dd(x'^mu) = (c dd(tau), 0),
$
implying
$
  dd(s)^2 = c^2 dd(tau^2),
$
which is why $tau$ is special. Hence, $dd(s)$ is always a measure of time elapsed in the comoving frame $K'$.

Comparing our expressions for $dd(s)$ we find
$
  dd(tau) = dd(t)/gamma,
$
with $gamma >= 1$ this implies time dilation.

=== Waves
Consider some scalar wave with phase
$
  tilde e^(i phi.alt) = e^(i (omega t - bold(k) dot bold(x))) tilde "invariant".
$
This implies $k^mu = (omega\/c, bold(k))$ is a four-vector since $phi.alt & = x_mu k^mu$. Hence,
$
           k'_0 & = gamma (k_0 - bold(beta) dot bold(k)) \
    k'_parallel & = gamma (k_parallel - beta k_0) \
  bold(k)'_perp & = bold(k)_perp,
$
with $k_0 = omega\/c$.#footnote[Here,
  $ bold(k)_parallel = (bold(k) dot bold(v))/v^2 bold(v)",  " bold(k)_perp = bold(k)- bold(k)_parallel. $]

By the Helmholtz equation
$
  abs(bold(k)) = k_0",  " abs(bold(k)') = k'_0,
$
implying
$
  k_mu k^mu = 0.
$
Hence, electromagnetic waves travel with speed $c$.

The Lorentz transformations of electromagnetic waves then imply
$
      omega' & = omega gamma (1 - beta cos theta) \
  tan theta' & = (sin theta)/(gamma (cos theta - beta)),
$
where $theta$ is the angle between $bold(k)$ and $bold(v)$. These describe the Doppler effect in relativity.

=== Velocity
Consider a particle moving with $bold(u)'$ in a frame $K'$. We'd like the velocity $bold(u)$ of the particle in the frame $K$, wherein $K'$ travels with $bold(v)$. Here,
$
  bold(u) & = c dv(bold(x), x_0)",  " bold(u)' = c dv(bold(x)', x'_0),
$
and using the Lorentz transformations one finds
$
    u_parallel & = (u'_parallel + v)/(1 + bold(v) dot bold(u)'\/c^2) \
  bold(u)_perp & = (bold(u)'_perp)/(gamma_v (1 + bold(v) dot bold(u)'\/c^2)).
$
Here, $bold(u)_perp eq.not bold(u)'_perp$ implying velocity doesn't transform as a four-vector!

Assuming all $bold(u)$ and $bold(v)$ are colinear we find
$
  bold(u)' parallel bold(u)",  " u = (u' + v)/(1 + (u' v)\/c^2).
$
We can define a "real" four-velocity by rescaling with $gamma_u$
$
  u^mu & = (U_0, bold(U)) \
       & = gamma_u (c, bold(u)).
$

=== Momentum
We'll now define the four-momentum
$
  p^mu & = (p_0, bold(p)) \
       & = m (U_0, bold(U)),
$
with $p_0 = E\/c$.

We find
$
  E & = gamma m c^2",  " bold(p) = gamma m bold(u),
$
for a particle with velocity $bold(u)$. Here,
$
  E = m c^2 + T,
$
with
$
  T = m c^2 (gamma -1).
$
Consider the corresponding Lorentz invariant
$
  p_mu p^mu & = p_0^2 - bold(p)^2 =^"rest frame" (m c)^2,
$
which is typically rewritten as
$
  E^2 = (m c^2)^2 + bold(p)^2 c^2,
$
and using $E = hbar omega$ and $bold(p) = hbar bold(k)$ for an electromagnetic wave implies $m_gamma = 0$.

One can expand $E$ as
$
  E & = m c^2 (1 + 1/2 (p c)^2/(m c^2)^2 + dots.c) \
    & = m c^2 + 1/2 m bold(u)^2 + dots.c,
$
where we recognise $1/2 m bold(u)^2$ as the "usual" kinetic energy.

Note, the four-momentum is always conserved!

#pagebreak()
= On formalism
== Spacetime
Recall, the Lorentz transformations mix space and time. Hence, we should regard time as simply another dimension of "space".

The "spacetime" is therefore a four-dimensional vector space $M$. On this space we'll consider four functions $x^0, x^1, x^2, x^3$ which each assign a number $x^i in RR$ to all points on $M$. These are the coordinates on $M$. Our choice of coordinates isn't unique. We may consider some other choice
$
  x'^alpha = x'^alpha (x^0, x^1, x^2, x^3).
$
These will be related by some coordinate transformation.

== Tensors
Lorentz transformations are an example of a linear coordinate transformation. These can be written as
$
  x'^mu = underbracket(pdv(x'^mu, x^nu), tensor(Lambda, mu, -nu)) x^nu,
$
and likewise with any other four-vector. We'll only consider Lorentz transformations!

We may now define tensors as objects with well-defined transformation properties under the coordinate transformation in consideration. All tensors of rank $(m,n)$ are objects $tensor(T, alpha_1 dots alpha_m, -beta_1 dots beta_n)$ transforming as
$
  tensor(T', alpha_1 dots alpha_m, -lambda_1 dots lambda_n) = tensor(T, beta_1 dots beta_m, -mu_1 dots mu_n) [pdv(x'^(alpha_1), x^(beta_1)) dots.c pdv(x'^(alpha_m), x^(beta_m))][pdv(x^(mu_1), x'^(lambda_1)) dots.c pdv(x^(mu_n), x'^(lambda_n))].
$

1. All scalars are rank zero tensors. They are by definition invariant as they have no indices.

2. A rank $(1,0)$ tensor is called a contravariant vector. This is a vector $A^alpha$ transforming as $ A'^alpha = pdv(x'^alpha, x^beta) A^beta. $ Hence, $x^alpha$ is a contravariant four-vector under Lorentz transformations.

2. A rank $(0,1)$ tensor is called a covariant vector. This is a vector $A_alpha$ transforming as $ A'_alpha = pdv(x^beta, x'^alpha) A_beta. $

3. A rank $(2, 0)$ tensor $F^(alpha beta)$ transforms as $ F'^(alpha beta) = pdv(x'^alpha, x^lambda) pdv(x'^beta, x^mu) F^(lambda mu). $

4. A rank $(1,1)$ tensor $tensor(G, alpha, -beta)$ transforms as $ tensor(G', alpha, -beta) = pdv(x'^alpha, x^lambda) pdv(x^mu, x'^beta) tensor(G, lambda, -mu). $

By combining tensors we'll obtain other tensors.

1. A scalar is found by contracting a rank $(1,0)$ tensor with a rank $(0,1)$ tensor $ A^alpha B_beta tilde "scalar". $ This is immediate upon writing $A'^alpha B'_beta$.

2. Likewise, contracting a rank $(m,n)$ tensor with a rank $(n,m)$ tensor yields a scalar. Otherwise complicated contractions yielding a rank $(0,0)$ tensor is always a scalar.

3. The product of two rank $(1,0)$ tensors transforms as a rank $(2,0)$ tensor $ A^alpha B^beta = F^(alpha beta). $

4. Likewise, the product of a rank $(m, n)$ tensor and a rank $(k, l)$ tensor yields a rank $(m + k, n +l)$ tensor.

The single most important scalar is $s^2$ defined as
$
  s^2 = x_alpha x^alpha,
$
and by comparison with above we find
$
  x_alpha = g_(alpha beta) x^beta,
$
with $g_(alpha beta) = diag(1, -1, -1, -1)$ being the metric tensor.#footnote[Here, the Minkowski metric.]

Using the metric we can lower indices
$
  g_(alpha beta) A^beta = A_alpha,
$
of any tensor! The inverse metric $g^(alpha beta)$ is defined by
$
  g_(alpha beta) g^(beta gamma) = delta_alpha^gamma,
$
which can be used to raise indices
$
  A^alpha = g^(alpha beta) A_beta.
$
Our usual differential operators transform "oppositely"
$
  partial_alpha = pdv(, x^alpha)",  " partial^alpha = pdv(, x_alpha).
$
The d'Alembertian can then be written as
$
  square = partial_alpha partial^alpha,
$
implying the invariance of the wave equation.

== The Lorentz group
Above we defined tensors as objects transforming in a specific way.

We'll now do the "opposite" and define Minkowski spacetime as a four-dimensional vector space endowed with a metric $g_(alpha beta) = diag(1, -1, -1, -1)$, and then consider which linear coordinate transformations leave the Minkowski scalar product invariant. This is the Lorentz group.

Consider a linear coordinate transformation of the form
$
  x'^mu = tensor(Lambda, mu, -nu) x^nu,
$
Recall,
$
  "scalar" = v^alpha g_(alpha beta) w^beta,
$
which becomes after a coordinate transformation
$
  "scalar" &= v'^alpha g_(alpha beta) w'^beta \
  &= v^mu tensor(Lambda, alpha, -mu) g_(alpha beta) tensor(Lambda, beta, -nu) w^nu,
$
implying
$
  tensor(Lambda, alpha, -mu) g_(alpha beta) tensor(Lambda, beta, -nu) = g_(mu nu).
$
This is the defining property of the Lorentz group.#footnote[Here, we'll only consider transformations with $det Lambda = +1$.] We also see the Lorentz groups is determined by six parameters. We'll divide these as

1. Three angles $omega_i$.
2. Three "boost" parameters $zeta_i$.

To see how these parameters describe a transformation we'll introduce an associated matrix $L$ by
$
  Lambda = e^L.
$

1. We know $tr L = 0$ since $det Lambda = +1$.

2. This implies $ g dot Lambda^TT dot g = e^(g dot L^TT dot g) = e^(-L) = Lambda^(-1), $ and $(g dot L)^TT = - g dot L$. This means $L_(0i) = L_(i 0)$ and $L_(i j) = - L_(j i)$ for $i, j in {1,2,3}$.

Hence,
$
  L = mat(0, L_(01), L_(02), L_(03); L_(01), 0, L_12, L_13; L_02, -L_12, 0, L_23; L_03, -L_13, -L_23, 0),
$
with $L_0i = - zeta_i$ and $L_(i j) = epsilon.alt_(i j k) omega_k$. This allows us to write $L$ in terms of six Lorentz generators
$
  L = - sum_i omega_i S_i + zeta_i K_i,
$
which satisfy the following Lie algebra
$
  underbracket([S_i, S_j] = epsilon.alt_(i j k) S_k, "rotations")",  " [S_i, K_j] = epsilon.alt_(i j k) K_k",  " [K_i, K_j] = - epsilon.alt_(i j k) S_k.
$
Here, the $S_i$ generate rotations and $K_i$ generate boosts. This can be shown explicitly by writing out the corresponding $Lambda$'s.
