#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Quantum mechanics ($d=1$ QFT)
With the machinery in place we are ready to tackle quantum mechanics as a one dimensional quantum field theory. The idea is to take everything we did in $n$ dimensions  and "assume" similar things still hold in infinite dimensions.

Here, $d = 1$ refers to our action!

== Wick rotation
Consider
$
  S[q] & = integral_RR (1/2 dot(q)^2 - U(q)) dd(t),
$
with
$
  U(0) = 0",  " U'(0) = 0",  " U''(0) = m^2,
$
where $m > 0$ is called the mass.

By analogy with the $n$ dimensional cases above the correlator is
$
  expval(q(t_1) dots q(t_n)) = (integral q(t_1) dots q(t_n) exp[i/hbar S[q]] dd(q, d: cal(D)))/(integral exp[i/hbar S[q]] dd(q, d: cal(D))) = underbracket(G^M (t_1, dots, t_n), "Minkowski Green's function").
$
Here, '$i$' is annoying and makes everything we have done so far ill-defined. This is solved by doing a Wick rotation
$
  tau -> i t,
$
or analytically continuing to imaginary time. Then
$
  i S[q] & = i integral (1/2 (dv(q, t))^2 - U(q)) dd(t) \
         & = - integral (1/2 (dv(q, tau))^2 + U(q)) dd(tau) \
         & = - S^E [q],
$
where $S^E [q]$ is the Euclidean action. Hence, the Euclidean Green's function is
$
  G^E (t_1, dots, t_n) = (integral q(t_1) dots q(t_n) exp[-1/hbar S^E [q]] dd(q, d: cal(D)))/(integral exp[-1/hbar S^E [q]] dd(q, d: cal(D))),
$
with
$
  G^M (t_1,dots,t_n) = G^E (i t_1, dots, i t_n).
$
We will always(!) use $G^E$.

== Feynman rules in configuration space
Suppose $U(q)$ is of the form
$
  U(q) = 1/2 m^2 q^2 + sum_(n = 3)^oo a_n/n! q^n,
$
meaning
$
  S[q] = integral [underbracket(1/2 dot(q)^2 + 1/2 m^2 q^2, bold(x)^TT B bold(x)) + underbracket(sum_(n=3)^oo a_n/n! q^n, sum_(r>=3) 1/r! B_r)] dd(t).
$
We can determine $B$ by
$
  integral (1/2 dot(q)^2 + 1/2 q^2 m^2) dd(t) &=^"integration by parts" integral 1/2 q(t) underbracket([-pdv(, t, 2) + m^2], B) q(t) dd(t).
$
$B^(-1)$ (which we actually need) is found by
$
  [-pdv(, t, 2) + m^2] underbracket(G (t), B^(-1)) = delta(t).
$
The solution is simple#footnote[Here, including '$i$' implies there is no solution.]
$
  G(t) = 1/(2 m) exp(-m abs(t)),
$
on $RR$!

We will assume
$
  expval(q(t_1) dots q(t_n)) = sum_(Gamma in G_(>= 3) (k)) hbar^(b(Gamma))/abs("Aut" Gamma) F_Gamma (t_1,dots, t_n),
$
which has no proof. This is simply a qualified guess from the $n$ dimensional case.

Computing the Feynman amplitude $F_Gamma$ is done by

1. All external vertices are labelled by $t_i$.

2. All internal vertices are labelled by $s_i$.

3. All internal edges carry $G(s_i-s_j)$.

4. All external edges carry $G(s_i-t_j)$.

5. Finally integrate over all $s_i$.

Also, all internal vertices carry their interaction strength.

== An example
We compute the correlator
$
  expval(q(t_1) q(t_2)),
$
with
$
  U(q) = 1/2 m^2 q^2 + g/24 q^4.
$
There is one graph with no interaction ($tilde g^0$), and one graph with one interaction vertex ($tilde g$). These are shown in @fig9.

#let loop(v, angle, loop-radius: 0.2pt, ..args) = {
  let delta = 1e-2pt
  let b = 90deg + calc.acos(delta / loop-radius)
  edge(
    (rel: (angle + 90deg, delta), to: v),
    (rel: (angle - 90deg, delta), to: v),
    bend: b,
    ..args,
  )
}



#let f1 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, 0), $t_1$, radius: 0.2em),
  node((1, 0), $t_2$, radius: 0.2em),
  edge((0, 0), (1, 0)),

  node((1.5, 0), $+ g times$, fill: none),

  node((2, 0), $t_1$, radius: 0.2em),
  node((4, 0), $t_2$, radius: 0.2em),
  node((3, 0), radius: 0.1em),
  edge((2, 0), (4, 0)),
  loop((3, 0), 90deg),

  node((4.5, 0), $+ g^2 times (dots.c)$, fill: none),

  node((0, .5)),
)

#figure(
  f1,
  caption: [Graphs contributing to $expval(q(t_1) q(t_2))$.],
)<fig9>

The "trivial" graph carries
$
  F_Gamma = 1/(2 m) exp(-m abs(t_1-t_2)),
$
and the $tilde g$ graph carries
$
  F_Gamma & = g integral [G(t_1-s) G(s-s) G(s-t_2)] dd(s) \
  & = g/(8 m^3) integral exp[-m (abs(s-t_1) + abs(s-t_2))] dd(s) \
  & =^(t_1 >= t_2) - g/(16 m^4) exp(-m abs(t_1-t_2)) [1/m + abs(t_1-t_2)].
$
Hence,
$
  F_Gamma = 1/(2 m) exp(-m abs(t_1-t_2)) [1- g/(8 m^3) (1/m + abs(t_1-t_2)) + dots.c].
$
Note, as $abs(t_1-t_2) -> oo$ then
$
  expval(q(t_1) q(t_2)) -> 0,
$
which is called the clustering property. This holds more generally
$
  lim_(zeta -> oo) G(t_1,dots.c, t_r, t_(r+1) + zeta, dots.c, t_n + zeta) = G(t_1,dots.c, t_r) G(t_(r+1), dots.c, t_n),
$
while the "connected Green's function" vanishes
$
  lim_(zeta -> oo) G^"connected" (dots.c) = 0.
$
This is expected(!).

== Divergences
Consider the vacuum graph in @fig10.

#let vacd = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, 0), radius: 0.2em),
  loop((0, 0), 180deg),
  loop((0, 0), 0deg),
)

#figure(
  vacd,
  caption: [A vacuum graph.],
)<fig10>

This graph carries
$
  F_Gamma & = integral_RR G(s-s) G(s-s) dd(s) \
          & = 1/(4 m^2) integral_RR dd(s) \
          & -> oo,
$
i.e. the amplitude diverges. This is an example of an IR divergence (long range). This is easily solved by either ignoring such graphs or by limiting the range as
$
  RR -> [-L, L].
$
Hence, IR divergences are able to be dealt with.

UV divergences (short range) are trouble. Luckily, these are nowhere to be found in quantum mechanics.

== Feynman rules in momentum space
Recall,
$
  [-pdv(, t, 2) + m^2] G(t) = delta(t).
$
On $RR$ the solution was found above
$
  G(t) = 1/(2 m) exp(-m^2 abs(t)).
$
On $S^1$ the solution would be periodic
$
  G(t+2 pi) = G(t),
$
and clearly changed. We'll consider this shortly.

Consider the Fourier transform of $G(t)$
$
  G(t) = 1/sqrt(2 pi) integral_RR e^(-i t E) G(E) dd(E),
$
and of $delta(t)$
$
  delta(t) = 1/sqrt(2 pi) integral_RR e^(-i t E) dd(E).
$
Hence, we find
$
  (E^2 + m^2) G(E) = 1,
$
or simply#footnote[This is one way to derive $G(t)$.]
$
  G(E) = 1/(E^2 + m^2).
$
Consider the graph

#let mom1 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((1, 0), $s_1$, radius: 0.2em),
  node((2, 0), $s_2$, radius: 0.2em),
  node((0, -.5), $t_1$, radius: 0em),
  node((0, .5), $t_2$, radius: 0em),
  node((3, -.5), $t_3$, radius: 0em),
  node((3, .5), $t_4$, radius: 0em),

  edge((0, -.5), (1, 0)),
  edge((0, .5), (1, 0)),
  edge((2, 0), (3, -.5)),
  edge((2, 0), (3, .5)),
  edge((1, 0), (2, 0), bend: 90deg),
  edge((1, 0), (2, 0), bend: -90deg),
)

#figure(
  mom1,
)

We'll use this guy to "determine" the Feynman rules in momentum space. We find
$
  F_Gamma &tilde integral dd(s_1, s_2) G(t_1-s_1) G(t_2-s_1) G^2 (s_1-s_2) G(s_2-t_3) G(s_2-t_4) \
  &tilde^"Fourier" integral dd(s_1, s_2) integral dd(E_1)/(E_1^2 +m^2) e^(-i E_1 (t_1-s_1)) integral dd(E_2)/(E_2^2 + m^2) e^(-i E_2 (t_2-s_1)) \
  &#h(5.5em) times integral dd(Q_1)/(Q_1^2 + m^2) e^(-i Q_1 (s_1 - s_2)) integral dd(Q_2)/(Q_2^2 + m^2) e^(-i Q_2 (s_1 - s_2)) \
  &#h(5.5em) times integral dd(E_3)/(E_3^2 + m^2) e^(-i E_3 (s_2 - t_3)) integral dd(E_4)/(E_4^2 + m^2) e^(-i E_4 (s_2 - t_4))
$
We'll think of this as having labelled the edges in our graph as

#let mom2 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((1, 0), radius: 0.2em),
  node((2, 0), radius: 0.2em),

  edge((0, -.5), (1, 0), $E_1$),
  edge((0, .5), (1, 0), $E_2$, label-sep: -2.5em),
  edge((2, 0), (3, -.5), $E_3$),
  edge((2, 0), (3, .5), $E_4$, label-sep: -2.5em),
  edge((1, 0), (2, 0), $Q_1$, bend: 90deg),
  edge((1, 0), (2, 0), $Q_2$, bend: -90deg),
)

#figure(
  mom2,
)

The integrals over $s_1$ and $s_2$ can be computed as
$
  integral dd(s_1) (dots.c) & = delta(Q_1 + Q_2 - E_1 - E_2) \
  integral dd(s_2) (dots.c) & = delta(Q_1 + Q_2 - E_3 - E_4),
$
implying
$
  F_Gamma &tilde integral dd(E_1 dots, E_4) e^(-i E_1 t_1 - i E_2 t_2 + i E_3 t_3 + i E_4 t_4)/((E_1^2 + m^2)(E_2^2 + m^2)(E_3^2 + m^2)(E_4^2 + m^2)) \
  &times integral dd(Q_1, Q_2) /((Q_1^2 + m^2)(Q_2^2 + m^2)) delta(Q_1+Q_2 - E_1 - E_2) delta(Q_1+Q_2-E_3-E_4).
$
We'll integrate over $Q_2$ and the $delta$-functions imply
$
  E_1+E_2 - E_3 -E_4 = 0,
$
and
$
  Q_2 = E_1+E_2 - Q_1.
$
This constrains our graph. Here, the signs will be encoded in our graph by arrows as

#let mom3 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((1, 0), radius: 0.2em),
  node((2, 0), radius: 0.2em),

  edge((0, -.5), (1, 0), $E_1$, "->-"),
  edge((0, .5), (1, 0), $E_2$, "->-", label-sep: -2.5em),
  edge((2, 0), (3, -.5), $E_3$, "-<-"),
  edge((2, 0), (3, .5), $E_4$, "-<-", label-sep: -2.5em),
  edge((1, 0), (2, 0), $Q_1$, bend: 90deg),
  edge((1, 0), (2, 0), $E_1+E_2-Q_1$, bend: -90deg),
)

#figure(
  mom3,
)

Then the $delta$-functions enforce "energy" conservation in the obvious way.

The amplitude becomes
$
  F_Gamma &tilde integral dd(E_1 dots, E_4) (dots.c) times underbracket(delta(E_1+E_2-E_3-E_4) integral dd(Q_1)/(Q_1^2+m^2) 1/((E_1+E_2-Q_1)^2 + m^2), "interesting part").
$

Our Feynman rules can be summarised as

1. Add arrows. All external edges "go inward".
2. Add $E_i$ on external edges and $Q_j$ on internal.
3. All vertices carry $delta$-functions and enforce conservation of "energy".

4. Add all external propagators $ integral dd(E_j)/(2 pi) e^(-i E_j t_j)/(E_j^2 + m^2), $ and internal propagators $ 1/(Q_j^2 + m^2). $

5. Lastly, integrate over all independent $Q_i$ with the measure $ dd(Q_i)/(2 pi) $

The correlator would then be computed by
$
  expval(q(E_1) dots.c q(E_n)) = sum_(Gamma in G_(>= 3) (k)) hbar^(b(Gamma))/abs("Aut" Gamma) F_Gamma (E_1,dots, E_n).
$
Hence, only the amplitude $F_Gamma$ changes.

== On formalism
We previously considered a generating function. We'll now consider a generating functional
$
  Z[J] & = integral dd(q, d: cal(D)) exp[-S_E [q] + integral_RR q(t) J(t) dd(t)].
$
Before in $RR^d$ we'd use
$
  expval(x^(i_1) dots x^(i_k)) = evaluated(pdv(, J_(i_1) dots, J_i_k, total: n) Z[J])_(J=0).
$
Now, we'll use functional derivatives defined by
$
  dv(J(s), J(t), d: delta) = delta(s-t),
$
implying
$
  expval(q(t_1) dots q(t_k)) &= 1/Z[0] evaluated(pdv(, J(t_1) dots, J(t_k), d: delta, total: n) Z[J])_(J=0) \
  expval(q(t_1) dots q(t_k))_"connected" &= evaluated(pdv(, J(t_1) dots, J(t_k), d: delta, total: n) log Z[J]/Z[0])_(J=0) \
  &= 1/hbar W_0 [J] + dots.c
$

== On $S^1$
Computing
$
  Z = integral dd(q, d: cal(D)) e^(-S_E),
$
requires knowing which space of functions we integrate on. We've so far considered functions
$
  q: RR -> RR.
$
We'll now consider periodic functions $q(t+L)=q(t)$ or functions
$
  q:S^1 -> RR.
$
These functions can be expanded as
$
  q(t) = sum_(n in ZZ) q_n exp((2 pi i t n)/L) tilde "Fourier"
$
We assume $q = overline(q)$ is real implying
$
  overline(q)_n = q_(-n).
$
Then
$
  S_E &= integral_0^L dd(t) (1/2 dot(q)^2 + 1/2 m^2 q^2) \
  &= 1/2 integral_0^L dd(t) q(t) [-pdv(, t, 2) + m^2] q(t) \
  &= 1/2 integral_0^L dd(t) sum_n q_n exp((2 pi i n t)/L) sum_k [((2 pi k)/L)^2 + m^2] q_n exp((2 pi i k t)/L) \
  &= L/2 sum_n [((2 pi n)/L)^2 + m^2] underbracket(q_n q_(-n), abs(q_n)^2),
$
and
$
  Z & = product_n integral dd(q_n) exp{-L/2 [((2 pi n)/L)^2 + m^2] abs(q_n)^2} \
    & = product_n integral dd(q_n) exp{-L/2 lambda_n abs(q_n)^2} \
    & tilde product_n 1/sqrt(lambda_n)
$
This can be understood physically by computing this in another way. We'll use
$
  S_E = 1/2 integral_0^L dd(t) q(t) cal(O) q(t),
$
with
$
  cal(O) = -pdv(, t, 2) + m^2.
$
Hence, by analogy with $RR^d$ we find
$
  Z tilde 1/sqrt(det cal(O)).
$
With
$
  cal(O) f_n = lambda_n f_n,
$
we'll have
$
  det cal(O) = product_n lambda_n.
$
The eigenfunctions $f_n$ are easily seen to be
$
  f_n = exp((2 pi i n t)/L),
$
implying
$
  lambda_n = [((2 pi n)/L)^2 + m^2].
$
Hence, as before
$
  Z tilde product_n 1/sqrt(lambda_n)
$
Consider $lambda_n$ and
$
  sin pi i x & = product_n (i x - n) \
             & = underbracket(i x, n = 0) product_(n > 0) (i x - n)(i x + n) \
             & = i x product_(n > 0) (-1)/x^2 (1 + n^2/x^2) \
             & = -1/i sinh pi x,
$
implying
$
  Z & tilde 1/(2 sinh (L m\/2)) \
    & tilde e^(-L m\/2) [1 + e^(-L m) + e^(-2 L m) + dots.c],
$
which is the partition function on $S^1$. This is simply the partition function for a harmonic oscillator! Hence,
$
  integral_S_1 dd(q, d: cal(D)) e^(-S_E [q]) = tr_cal(H) e^(-L H_"osc").
$



