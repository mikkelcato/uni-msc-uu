#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Yang-Mills $(d = 4)$
== Building Yang-Mills
Recall, in Maxwell theory we had $A_mu$ and defined
$
  F_(mu nu) = partial_mu A_nu - partial_nu A_mu,
$
which had a gauge symmetry $A_mu -> A_mu + partial_mu alpha$.

We'll now say the _gauge connection_ $A_mu$ is an element of a Lie algebra $frak(g)$ which has some basis ${T_a}$. Hence,
$
  A_mu = A_mu^a T_a,
$
implying
$
  [A_mu, A_nu] & = [A_mu^a T_a, A_nu^b T_b] \
               & = A_mu^a A_nu^b [T_a, T_b] \
               & = tensor(f, -a b, c) A_mu^a A_nu^b T_c.
$
Then we'll define the _gauge field strength_
$
  F_(mu nu) & = partial_mu A_nu - partial_nu A_mu + [A_mu, A_nu],
$
which is also in $frak(g)$. This can also be written as
$
  tensor(F, -mu nu, a) T_a = partial_mu A_nu^a T_a - partial_nu A_mu^a T_a + tensor(f, -b c, a) A_mu^b A_nu^c T_a.
$
Consider the map $g : RR^4 -> G$ where $G$ is a Lie group.#footnote[This map merely takes $x |-> g(x)$.]

Then we'll define gauge transformations as
$
  A_mu -> underbracket(g^(-1) A_mu g, "Ad"_g "on" frak(g)) + overbracket(g^(-1) partial_mu g, "in" frak(g)).
$

#example[
  Maxwell theory is Yang-Mills for $G = "U"_1$. Consider $g : RR^4 -> "U"_1$ with
  $
    "U"_1 = {a in CC : overline(a) a = 1},
  $
  implying $ g(x) = e^(i alpha(x)) tilde "a phase". $ The corresponding Lie algebra $frak(u)_1$ will be $i RR$.

  We'll compute
  $
    A_mu -> g^(-1) A_mu g + g^(-1) partial_mu g = A_mu + i partial_mu alpha,
  $
  which we recognise!
]

We'll now show
$
  F_(mu nu) -> g^(-1) F_(mu nu) g,
$
which'll allows us to build the Yang-Mills action. Consider
$
  F_(mu nu) &-> partial_mu (g^(-1) A_nu g + g^(-1) partial_nu g) - partial_nu (g^(-1) A_mu g + g^(-1) partial_mu g) \
  &#h(2em)+ [g^(-1) A_mu g + g^(-1) partial_mu g, g^(-1) A_nu g + g^(-1) partial_nu g] \
  &=^#footnote[Here, we use $ partial_mu g^(-1) = - g^(-1) partial_mu g g^(-1). $] - g^(-1) partial_mu g g^(-1) A_nu g + g^(-1) partial_mu A_nu g + g^(-1) A_nu partial_mu g - g^(-1) partial_mu g g^(-1) partial_nu g + g^(-1) partial_mu partial_nu g - (mu <-> nu) \
  &#h(2em) + g^(-1) A_mu A_nu g + g^(-1) A_mu partial_nu g + g^(-1) partial_mu g g^(-1) A_nu g + g^(-1) partial_mu g g^(-1) partial_nu g - (mu <-> nu) \
  &=^"after cancellation" g^(-1) underbracket((partial_mu A_nu - partial_nu A_mu + [A_mu, A_nu]), F_(mu nu)) g.
$
Hence, we can write
$
  S_"YM" = 1/g_"YM"^2 integral dd(x, 4) tr F_(mu nu) F^(mu nu),
$
where gauge invariance is immediate by cyclicity.

We'll expand the trace
$
  tr F_(mu nu) F^(mu nu) &= tr [(partial_mu A_nu - partial_nu A_mu + [A_mu, A_nu])(partial^mu A^nu - partial^nu A^mu + [A^mu, A^nu])] \
  &= tr [(partial_mu A_nu^a - partial_nu A_mu^a + tensor(f, -b c, a) A_mu^b A_nu^c) (partial^mu A^(nu k) - partial^nu A^(mu k) + tensor(f, -l n, k) A^(mu l) A^(nu n)) T_a T_k] \
  &= eta_(a k) (partial_mu A_nu^a - partial_nu A_mu^a + tensor(f, -b c, a) A_mu^b A_nu^c) (partial^mu A^(nu k) - partial^nu A^(mu k) + tensor(f, -l n, k) A^(mu l) A^(nu n)) \
  &= eta_(a k) (partial_mu A_nu^a - partial_nu A_mu^a)(partial^mu A^(nu k) -partial^nu A^mu k) \ &#h(2em)+ 4 f_(l n a) partial_mu A_nu^a A^(mu l) A^(nu n) \ &#h(2em)+ tensor(f, -b c, a) f_(l n a) A_mu^b A_nu^c A^(mu l) A^(nu n).
$
Here, we've collected terms of the same order and used anti-symmetry. Then we'll rescale our $A_mu$ as
$
  tilde(A)_mu^a = 1/g_"YM" A_mu^a,
$
and we find
$
  S_"YM" &= integral dd(x, 4) [eta_(a k) overbracket((partial_mu tilde(A)_nu^a - partial_nu tilde(A)_mu^a)(partial^mu tilde(A)^(nu k) - partial^nu tilde(A)^(mu k)), "free theory") \ &#h(6em)+ underbracket(4 g_"YM" f_(l n a) partial_mu tilde(A)_nu^a tilde(A)^(mu l) tilde(A)^(nu n), "cubic interaction") + underbracket(g_"YM"^2 tensor(f, -b c, a) f_(l n a) tilde(A)_mu^b tilde(A)_nu^c tilde(A)^(mu l) tilde(A)^(nu n), "quartic interaction")],
$
Here, $g_"YM" = 0$ becomes $\# dim frak(g)$ copies of our Maxwell theory.

To quantise this guy we'll need BRST again.

== Quantising Yang-Mills
Recall, for Maxwell theory we had $delta_"gt" A_mu = partial_mu alpha$ and the BRST symmetry
$
  delta A_mu & = partial_mu c",  " delta b = 0 \
     delta c & = 0",  " delta overline(c) = b,
$
with $c$ and $overline(c)$ being ghosts. We were then able to write
$
  S_"M" = integral dd(x, 4) [F_(mu nu) F^(mu nu) + delta W],
$
where $W$ is arbitrary. This allowed us to pick a gauge which led to a good perturbation theory.

With Yang-Mills we have $g : RR^4 -> G$ and
$
  A_mu -> g^(-1) A_mu g + g^(-1) partial_mu g,
$
which is a _finite_ transformation. We'd like a _infinitesimal_ transformation so we'll consider the exponential map
$
  g = e^(beta epsilon.alt),
$
with $epsilon.alt : RR^4 -> frak(g)$. Hence,
$
  A_mu &-> e^(-beta epsilon.alt) A_mu e^(beta epsilon.alt) + e^(-beta epsilon.alt) partial_mu e^(beta epsilon.alt) \
  &= (1- beta epsilon.alt) A_mu (1+ beta epsilon.alt) + beta partial_mu epsilon.alt + cal(O)(beta^2) \
  &= A_mu + (A_mu epsilon.alt - epsilon.alt A_mu) beta + beta partial_mu epsilon.alt + cal(O)(beta^2),
$
or#footnote[We could also have defined
  $ A_mu -> g A_mu g^(-1) + partial_mu g g^(-1), $
  which would imply $ delta_"gt" A_mu = partial_mu epsilon.alt + [epsilon.alt, A_mu]. $
]
$
  delta_"gt" A_mu = partial_mu epsilon.alt + [A_mu, epsilon.alt],
$
and similarly
$
  delta_"gt" F_(mu nu) = [F_(mu nu), epsilon.alt].
$
The action transforms as
$
  delta_"gt" S_"YM" &= 2/g_"YM"^2 integral dd(x, 4) tr delta_"gt" F_(mu nu) F^(mu nu) \
  &= 2/g_"YM"^2 integral dd(x, 4) tr ([F_(mu nu), epsilon.alt] F^(mu nu)) \
  &=^"by cyclicity" 0,
$
which is comforting.

We're then able to write the BRST symmetry for Yang-Mills as
$
         delta A_mu & = partial_mu c + [A_mu, c] \
            delta c & = - 1/2 [c,c] \
  delta overline(c) & = b \
            delta b & = 0.
$
Here, $c$ is a ghost with values in $frak(g)$ meaning $c = c^a T_a$. Likewise, for $overline(c)$ and $b$. The transformation of $c$ is chosen to ensure $delta^2 = 0$. When writing $[c,c]$ we mean
$
  [c,c] & = [c^a T_a, c^b T_b] \
        & = c^a c^b [T_a, T_b] \
        & = c^a c^b tensor(f, -a b, c) T_c.
$
This is non-vanishing!

We trivially have $delta^2 overline(c) = 0$ and $delta^2 b = 0$. We'll compute#footnote[This is _safer_ to do by writing $ delta A_mu^a = partial_mu c^a + tensor(f, -b c, a) A_mu^b c^c, $ and $ delta c^a = - 1/2 tensor(f, -b c, a) c^b c^c. $]
$
  delta^2 A_mu &= partial_mu delta c + delta A_mu c + A_mu delta c - delta c A_mu + c delta A_mu \
  &= (partial_mu c + [A_mu, c]) c + c (partial_mu c + [A_mu, c]) - 1/2 partial_mu [c,c] - 1/2 A_mu [c,c] + 1/2 [c,c] A_mu \
  &= 0,
$
and
$
  delta^2 c^a &= - 1/4 tensor(f, -b c, a) delta c^b c^c + 1/4 tensor(f, -b c, a) c^b delta c^c \
  &=^"by Jacobi" -1/2 tensor(f, -b c, a) tensor(f, -l k, b) c^l c^k c^c \ &= 0.
$
Hence, $delta^2 = 0$.

We'll now add the BRST term. This'll look very similar#footnote[This is the Lorenz gauge.]
$
  delta W &= 1/g_"YM"^2 integral dd(x, 4) delta tr [overline(c) (partial_mu A^mu - alpha b)] \
  &= integral dd(x, 4) {tr [b partial_mu A^mu - alpha b^2] - tr [overline(c) partial_mu (partial^mu c + [A^mu , c])]} \
  &tilde^("integrating out" b) integral dd(x, 4) tr [1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c - overline(c) partial_mu [A^mu, c]].
$
Hence, we'll have
$
  S_"YM" &= integral dd(x, 4) [eta_(a k) (partial_mu tilde(A)_nu^a - partial_nu tilde(A)_mu^a)(partial^mu tilde(A)^(nu k) - partial^nu tilde(A)^(mu k)) + 1/(4 alpha) eta_(a k) partial_mu tilde(A)^(mu a) partial_nu tilde(A)^(nu k) - overbracket(eta_(a k) overline(c)^a square c^k, "ghost propagator") \ &#h(6em) + 4 g_"YM" f_(l n a) partial_mu tilde(A)_nu^a tilde(A)^(mu l) tilde(A)^(nu n) - underbracket(g_"YM" overline(c)^a partial_mu (tilde(A)^(mu b) c^c) f_(a b c), "interaction with ghosts!") + g_"YM"^2 tensor(f, -b c, a) f_(l n a) tilde(A)_mu^b tilde(A)_nu^c tilde(A)^(mu l) tilde(A)^(nu n) ].
$
This is the gauge-fixed action for _pure_ Yang-Mills which describes interactions between our gauge fields and ghosts. We could easily introduce matter by adding terms of the form#footnote[Here, $D_mu$ would depend on our choice of gauge group $G$.]
$
   cal(L)_"scalar" & = (D_mu phi.alt)^dagger D^mu phi.alt - V(phi.alt) \
  cal(L)_"fermion" & = overline(psi) (i gamma^mu D_mu - m) psi,
$
and similar. However, our theory as it stands would be able to describe gluons interacting among themselves if $G = "SU"_3$ for example.

We can again read off possible interactions and propagators.

#let YM1 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, -.5)),

  node((0, 0), place(dy: -1.75em, dx: -1.5em)[$A, a, mu$], radius: 0.1em),
  edge("wave"),
  node((1, 0), place(dy: -1.75em, dx: -1.5em)[$A, b, nu$], radius: 0.1em),

  node((0, .5), place(dy: -1.75em, dx: -1.5em)[$c, a$], radius: 0.1em),
  edge("--"),
  node(
    (1, .5),
    place(dy: -1.75em, dx: -0em)[$overline(c), b$],
    radius: 0.1em,
  ),
)

#let YM2 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((-0.5, .5), $g_"YM" times$, radius: 0em),

  node((0, 0), place(dy: -1.75em, dx: -1.5em)[$A, a, mu$], radius: 0.1em),
  node((.5, .5), radius: 0em),
  node((0, 1), place(dy: -0.5em, dx: -1.5em)[$A, c, rho$], radius: 0.1em),
  edge((.5, .5), (1, .5), "wave"),
  node((1, .5), place(dy: -1.5em, dx: -0em)[$A, b, nu$], radius: 0.1em),
  edge((0, 0), (.5, .5), "wave"),
  edge((0, 1), (.5, .5), "wave"),

  node((-0.5, 2), $g_"YM" times$, radius: 0em),

  node(
    (0, 1.5),
    place(dy: -1.5em, dx: -1.5em)[$overline(c), a$],
    radius: 0.1em,
  ),
  node((.5, 2), radius: 0em),
  node((0, 2.5), place(dy: -0.5em, dx: -1.5em)[$c, c$], radius: 0.1em),
  edge((.5, 2), (1, 2), "wave"),
  node((1, 2), place(dy: -1.5em)[$A, b, mu$], radius: 0.1em),
  edge((0, 1.5), (.5, 2), "--"),
  edge((0, 2.5), (.5, 2), "--"),

  node((2.5, .5), $g_"YM"^2 times$, radius: 0em),

  node((3, 0), place(dy: -1.75em, dx: -1.5em)[$A, a, mu$], radius: 0.1em),
  node((3.5, .5), radius: 0em),
  node((3, 1), place(dy: -0.5em, dx: -1.5em)[$A, c, rho$], radius: 0.1em),
  edge((3.5, .5), (4, 0), "wave"),
  node((4, 0), place(dy: -1.75em, dx: -1.5em)[$A, b, nu$], radius: 0.1em),
  edge((3, 0), (3.5, .5), "wave"),
  edge((3, 1), (3.5, .5), "wave"),

  node((4, 1), place(dy: -0.5em, dx: -1.5em)[$A, d, kappa$], radius: 0.1em),
  edge((4, 1), (3.5, .5), "wave"),

  node((0, 2.75)),
)

#figure(
  grid(
    row-gutter: 3em,
    columns: 1,
    YM1,
    YM2,
  ),
  caption: [Our propagators and interactions in Yang-Mills. Here, ghosts interact! We could call $tilde$ gluons as this is what they'll be in QCD.],
)

== Remarks on Yang-Mills
When computing diagrams in Yang-Mills one typically runs into UV divergences due to momentum integrals of the form
$
  integral dd(k, 4) #h(.25em) [dots.c].
$
This issue can be partially solved by introducing a cutoff $Lambda$ and writing
$
  integral_(abs(k) <= Lambda) dd(k, 4) #h(.25em) [dots.c].
$
This is referred to as _regularising_ the integrals. By 't Hooft and Veltman we can write
$
  g_"YM" = g_"YM" (Lambda\/mu),
$
where $mu$ is some normalisation, and miraculously introducing this dependence on the cutoff in the coupling is enough to kill all UV divergences. Hence, $d = 4$ Yang-Mills is _renormalisable_ with $g_"YM"$ no longer being a free parameter. However, all physical values shouldn't depend on the cutoff since we inserted $Lambda$ by hand.

Another interesting property of Yang-Mills is _asymptotic freedom_ described by Gross, Wilczek, and Politzer. This is essentially the observation that $g_"YM"$ becomes larger at lower energies. Hence, perturbation theory only works at sufficiently high energy when $g_"YM" << 1$. This also means our knowledge of Yang-Mills when $g_"YM"$ becomes large is limited.

#let af = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  edge((0, 0), (0, -2), "->"),
  edge((0, 0), (2.5, 0), "->"),
  edge((1.75, 0.5), (1.75, -2), "wave"),

  node((2.75, 0.25), $Lambda\/mu$, radius: 0em),
  node((0, -2.1), $g_"YM"$, radius: 0em),

  edge((0.25, -1.75), (2.25, -.25), bend: -30deg),
)

#figure(
  af,
  caption: [Sketch of asymptotic freedom. Here, $tilde$ separates the region where perturbation theory breaks (the left) from where it works (the right).],
)

This can intuitively make sense of _confinement_ which says fundamental particles can't be isolated.#footnote[i.e. colour confinement in QCD.] With asymptotic freedom in mind we can think of $g_"YM"$ becoming practically infinite as a pair of particles is being pulled apart, thereby making it impossible.

Lastly, we'll touch upon the _mass gap_. We'd expect a massless ground state in Yang-Mills since we never introduce a mass parameter. However, computing the Yang-Mills spectrum shows no massless states in the non-perturbative regime.#footnote[e.g. by lattice gauge theory.] Here, the energy of the ground state is called the mass gap. However, in the pertubative regime there is no such mass gap. Hence, there is seemingly a dynamical mass in Yang-Mills!

== Toy model in $RR^2$
Consider
$
  [- hbar^2/(2 m) laplacian - lambda delta^((2)) (x)] Psi (x) = E Psi(x),
$
which is simply the Schrödinger equation with
$
  V(x,y) = - lambda delta^((2)) (x).
$
With $lambda = 0$ the solution is well known
$
  Psi(x) = e^(i bold(p) dot bold(x)),
$
and notably these aren't normalisable which is problematic. However, can we have normalisable states with $lambda eq.not 0$?

We'll write
$
  [laplacian + lambda_0 delta^((2)) (x)] Psi(x) = B_0 Psi (x),
$
with
$
  lambda_0 = (2 m lambda)/hbar^2",  " B_0 = - (2 m E)/hbar^2.
$
Consider the Fourier transform
$
  Psi(x) & = 1/(2 pi)^2 integral dd(k, 2) e^(i bold(k) dot bold(x)) phi(k) \
  phi(k) & = integral dd(x, 2) e^(-i bold(k) dot bold(x)) Psi(x),
$
and
$
  delta^((2)) (x) = 1/(2 pi)^2 integral dd(k, 2) e^(i bold(k) dot bold(x)).
$
Hence,
$
  -k^2 phi(k) + lambda_0 Psi(0) = B_0 phi(k),
$
implying
$
  phi(k) = (lambda_0 Psi(0))/(k^2 + B_0),
$
which is the same as
$
  underbracket(integral dd(k, 2) phi(k), Psi(0)) = lambda_0 Psi(0) integral dd(k, 2)/(k^2 + B_0),
$
or#footnote[Here, we've assumed some normalised state $Psi(x)$ exists.]
$
  1/lambda_0 = integral dd(k, 2)/(k^2 + B_0) tilde^("large" k) log abs(k).
$
This integral diverges which is problematic.

We introduce a cutoff $Lambda$ so
$
  1/lambda_0 & = integral_(abs(k) <= Lambda) dd(k, 2)/(k^2 + B_0) \
             & = 1/(4 pi) ln [(Lambda^2 + B_0)/B_0],
$
which we can be inverted to find the energy
$
  E = - (hbar^2 Lambda^2)/(2 m) exp[-(4 pi)/lambda_0].
$
Here, our physical quantity is $E$ so we need
$
  dv(E, Lambda) =^! 0,
$
which we can ensure by fixing $lambda_0$. Hence, $lambda_0$ is no longer a free parameter! We introduce a renormalised $lambda_R$ by
$
  1/lambda_R = 1/lambda_0 - 1/(4 pi) ln Lambda^2/mu^2,
$
where $mu$ is some normalisation. The energy is then
$
  E = -(hbar^2 mu^2)/(2 m) exp[-(4 pi)/lambda_R].
$
Here, the behaviour of $lambda_R$ is that of asymptotic freedom.

We'll conclude with brief summaries of the two philosophies which we've illustrated in the example above, either:

1. We have no normalised states with $E tilde oo$ and $lambda$ being a free parameter.

2. We have normalised states with $E < oo$ and $lambda$ being a fixed parameter.


