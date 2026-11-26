#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= BRST quantisation
== Faddeev-Popov trick
Recall,
$
  cal(I) = integral dd(x, y) exp[-1/2 x^2].
$
We'd like if this became
$
  cal(I) =^"want" integral dd(x) exp[-1/2 x^2].
$
This can essentially be done by the insertion of a $delta$-function
$
  cal(I) = integral dd(x, y) delta(y) exp[-1/2 x^2],
$
or using $delta(y) = delta(f(y)) f'(y)$
$
  cal(I) & = integral dd(x, y) delta(f(y)) f'(y) exp[-1/2 x^2].
$
We'll rewrite this using
$
  delta(f(y)) & = 1/(2 pi i) integral dd(b) exp[i b f(y)] \
        f'(y) & = 1/i integral dd(overline(c), c) exp[-i overline(c) f'(y) c],
$
where $c$ and $overline(c)$ are Grassmann variables. Hence,
$
  cal(I) = 1/i integral dd(x, y, b, overline(c), c) exp[-1/2 x^2 + i b f(y) - i overline(c) f'(y) c].
$
This is the Faddeev-Popov trick. We've rewritten our integral by introducing compensating _ghost_ fields $c$ and $overline(c)$. However, this integral is still simply $cal(I)$!

== BRST symmetry
Consider
$
  dd(x, d: delta) & = 0",  " dd(y, d: delta) = c",  " dd(b, d: delta) = 0 \
  dd(c, d: delta) & = 0",  " dd(overline(c), d: delta) = b,
$
which "swaps" bosonic and fermionic variables. This makes the symmetry _odd_ and clearly $delta^2 = 0$. This is an example of Becchi-Rouet-Stora-Tyutin or BRST symmetry.#footnote[Here, we take $dd(y, d: delta) = c$ because our gauge symmetry is $y -> y + a$ and we'd like $delta^2 = 0$. This also ensures our original "action" is BRST invariant.] Consider
$
  cal(s) &= -1/2 x^2 + i b f(y) - i overline(c) f'(y) c \
  &=^"BRST" -1/2 x^2 + i dd(overline(c), d: delta) f(y) - i overline(c) f'(y) dd(y, d: delta) \
  &= - 1/2 x^2 + i dd((overline(c) f(y)), d: delta).
$
Here,
$
  delta cal(s) = - x dd(x, d: delta) + i delta^2 (dots) = 0,
$
and we call $cal(s)$ a BRST invariant.

Hence, our integral is of the form
$
  Z = integral dd(x, y, b, overline(c), c) exp[-1/2 x^2 + delta W],
$
where $W$ is some function of the fields. We'll show the choice of $W$ is "arbitrary"! Consider taking $W -> W + t V$ where $V$ is odd
$
  Z(t) = integral dd(x, y, b, overline(c), c) exp[-1/2 x^2 + delta W+t delta V].
$
We'll differentiate
$
  dv(Z, t) &= integral dd(x, y, b, overline(c), c) delta V exp[-1/2 x^2 + delta W + t delta V] \
  &= integral dd(x, y, b, overline(c), c) delta(V exp[-1/2 x^2 + delta W + t delta V]),
$
where we've used BRST invariance of the form
$
  delta(-1/2 x^2 + delta W + t delta V) = 0,
$
which'll always hold for any action! Hence, we'll have something of the form
$
  dv(Z, t) = integral dd(phi.alt, d: cal(D)) delta F(phi.alt),
$
with $phi.alt$ being the collection of fields and $dd(phi.alt, d: cal(D))$ being our measure.#footnote[Otherwise, we'd end up with BRST anomalies.] Here, our measure is BRST invariant by definition. Then by Ward
$
  integral dd(phi.alt, d: cal(D)) delta F(phi.alt) =^! 0,
$
since the integral should be unchanged under some infinitesimal BRST transformation. This implies
$
  dv(Z, t) = 0.
$
Hence, the choice of $W$ is arbitrary and physically we'd say picking some $W$ corresponds to choosing a gauge.

Hence, in our example we're free to pick $ W = 1/2 overline(c) (f-b), $ implying
$
  cal(s) & = -1/2 x^2 + + 1/2 delta(overline(c) (f-b)) \
         & = -1/2 x^2 + 1/2 b (f-b) - 1/2 overline(c) f'(y) c \
         & = -1/2 x^2 -1/2 (b-f/2)^2 + 1/8 f^2 -1/2 overline(c) f'(y) c.
$
The $b$-integral is now a simple Gaussian so
$
  cal(I) &= sqrt(2 pi) integral dd(x, y, overline(c), c) exp[-1/2 x^2 + 1/8 f^2 - 1/2 overline(c) f'(y) c] \
  &=^(f = 2 i y alpha) sqrt(2 pi) integral dd(x, y, overline(c), c) exp[-1/2 x^2 - 1/2 y^2 alpha^2 - i overline(c) c alpha] \
  &= integral dd(x) exp[-1/2 x^2],
$
where the $c$ and $overline(c)$-integrals compensate the Gaussian $y$-integral. This is nice. However, now we could pick some other $f(y)$ and do perturbation theory as before! This'll allow us to quantise gauge theories.

== Maxwell theory $(d = 4)$
Consider a path integral of the form
$
  Z = integral dd(A, d: cal(D)) e^(-S_M),
$
which has the usual gauge symmetry $A_mu tilde A_mu + partial_mu alpha$.

Hence, we can use the following BRST symmetry
$
  delta A_mu & = partial_mu c",  " delta b = 0, \
     delta c & = 0",  " delta overline(c) = b,
$
with an action of the form
$
  S = underbracket(integral dd(x, 4) F_(mu nu) F^(mu nu), S_M) + delta W,
$
and corresponding changes in the path integral measure. Our goal is to pick a "nice" $W$ leading to "good" kinetic terms. Consider#footnote[This is the Lorenz gauge.]
$
  W = overline(c) (partial_mu A^mu - alpha b),
$
implying
$
  delta W &= b partial_mu A^mu - alpha b^2 - overline(c) partial_mu partial^mu c \
  &= -alpha (b - 1/(2 alpha) partial_mu A^mu)^2 + 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c \
  &tilde^("after" b"-integral") 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c.
$
Hence,
$
  S &= integral dd(x, 4) [F_(mu nu) F^(mu nu) + 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c] \
  &= integral dd(x, 4) [-2 A_nu square A^nu - 2 (partial_mu A^mu)^2 + 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c] \
  &=^(alpha = 1/8) integral dd(x, 4) [underbracket(-2 A_nu square A^nu, "bosonic") - overline(c) square c] \
  &= S_"gf".
$
This is the free theory QED action. Here, we're able to compute the path integral
$
  Z &tilde integral dd(A, c, overline(c), d: cal(D)) e^(-S_"gf") \
  &tilde underbracket(det square, c"," overline(c)) times underbracket(1/(sqrt(det square))^4, A^mu) \
  &tilde 1/(det square).
$
This acts like two bosons! We see the ghosts $c$ and $overline(c)$ "eat" degrees of freedom.

== QED with interactions
Recall,
$
  A_mu tilde A_mu + partial_mu alpha.
$
We'll consider a charged complex bosonic field $phi.alt$ which'll transform as
$
            phi.alt & tilde e^(-i alpha) phi.alt \
  overline(phi.alt) & tilde e^(+i alpha) overline(phi.alt).
$
When adding terms to our action we'd like to preserve our gauge symmetry. Consider the term
$
  D_mu phi.alt overline(D^mu phi.alt) = (partial_mu phi.alt + i A_mu phi.alt) (partial^mu overline(phi.alt) - i A^mu overline(phi.alt)),
$
which is a scalar. Under a gauge transformation this transforms as
$
  D_mu phi.alt overline(D^mu phi.alt) &tilde e^(-i alpha) D_mu phi.alt e^(+i alpha) overline(D^mu phi.alt) \
  &tilde D_mu phi.alt overline(D^mu phi.alt),
$
meaning our symmetry is preserved. Hence,
$
  S_"QED" &= integral dd(x, 4) [F_(mu nu) F^(mu nu) + (partial_mu phi.alt + i A_mu phi.alt)(partial^mu overline(phi.alt) - i A^mu overline(phi.alt)) + 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c] \
  &= integral dd(x, 4) [-2 A_nu square A^nu + (partial_mu phi.alt + i A_mu phi.alt) (partial^mu overline(phi.alt) - i A^mu overline(phi.alt)) - overline(c) square c],
$
is gauge invariant! With the action in hand we can now begin reading off possible interactions and propagators.

#let QED1 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, 0), $A$, radius: 0.1em),
  edge("wave"),
  node((1, 0), $A$, radius: 0.1em),

  node((0, .5), $c$, radius: 0.1em),
  edge("--"),
  node((1, .5), $overline(c)$, radius: 0.1em),

  node((0, 1), $phi.alt$, radius: 0.1em),
  edge(),
  node((1, 1), $overline(phi.alt)$, radius: 0.1em),
)

#let QED2 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, 0), $phi.alt$, radius: 0.1em),
  node((.5, .5), radius: 0em),
  node((0, 1), $overline(phi.alt)$, radius: 0.1em),
  edge((.5, .5), (1, .5), "wave"),
  node((1, .5), $A$, radius: 0.1em),
  edge((0, 0), (.5, .5)),
  edge((0, 1), (.5, .5)),

  node((2, 0), $phi.alt$, radius: 0.1em),
  node((2, 1), $overline(phi.alt)$, radius: 0.1em),
  node((2.5, .5), radius: 0em),
  node((3, 0), $A$, radius: 0.1em),
  node((3, 1), $A$, radius: 0.1em),

  edge((2, 0), (2.5, .5)),
  edge((2, 1), (2.5, .5)),
  edge((2.5, .5), (3, 0), "wave"),
  edge((2.5, .5), (3, 1), "wave"),
)

#figure(
  grid(
    row-gutter: 2em,
    columns: 1,
    QED1,
    QED2,
  ),
  caption: [Our propagators and interactions in QED.],
)

Here, we luckily have no interactions between our ghosts $c$ and $overline(c)$ and matter.

However, there are still many problems with QED. One such problem is non-renormalisability. We'll see Yang-Mills solves these.
