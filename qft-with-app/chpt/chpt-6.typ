#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= QFT with arbitrary $d$
We'll consider an action of the form
$
  S_E = integral_(RR^d) dd(x, [d]) [1/2 partial_mu phi.alt partial^mu phi.alt + 1/2 m^2 phi.alt^2 + sum_(n>=3) a_n/n! phi.alt^n],
$
where $phi.alt$ is typically called a "field".

Our metric will be of the form $eta^(mu nu) = bb(1)$, since we'll always work with the Euclidean action. With the normal Minkowski action we'd have
$
  eta^(mu nu) = diag(1, dots.c, 1, -1).
$
However, we'll always analytically continue so $-1 -> +1$ by
$
  expval(phi.alt(x_1, dots.c, x_d) dots)_E -> expval(phi.alt(x_1, dots.c, i x_d) dots.c)_M.
$

== Feynman rules
Consider
$
  S_E^"free" &= integral_(RR^d) dd(x, [d]) [1/2 partial_mu phi.alt partial^mu phi.alt + 1/2 m^2 phi.alt^2] \
  &= 1/2 integral_(RR^d) dd(x, [d]) phi.alt (- partial_mu partial^mu + m^2) phi.alt.
$
Hence, our propagator is obtained by
$
  (-partial_mu partial^mu + m^2) G(x) = delta^((d)) (x).
$
Requiring $G -> 0$ as $r = abs(x) -> oo$ one finds
$
  G(r) = C r^((2-d)/2) [J_((2-d)/2) (i m r) + i^d J_(-(2-d)/2) (i m r)].
$
Consider a simple graph we've seen before

#let qft1 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, 0), $t_1$, radius: 0.1em),
  edge(),
  node((1, 0), $s_1$, radius: 0.2em),
  node((2, 0), $s_2$, radius: 0.2em),
  edge(),
  node((3, 0), $t_2$, radius: 0.1em),

  edge((1, 0), (2, 0), bend: 90deg),
  edge((1, 0), (2, 0), bend: -90deg),
)

#figure(
  qft1,
)

Here,
$
  F_Gamma tilde^"before" integral G(t_1-s_1) G^2 (s_1-s_2) G(s_2-t_2) dd(s_1, s_2)
$

Considering $RR^d$ all vertices become vectors

#let qft2 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((0, 0), $bold(x)_1$, radius: 0.1em),
  edge(),
  node((1, 0), $bold(y)_1$, radius: 0.2em),
  node((2, 0), $bold(y)_2$, radius: 0.2em),
  edge(),
  node((3, 0), $bold(x)_2$, radius: 0.1em),

  edge((1, 0), (2, 0), bend: 90deg),
  edge((1, 0), (2, 0), bend: -90deg),
)

#figure(
  qft2,
)

However, the rules are essentially unchanged
$
  F_Gamma tilde^"now" integral G(bold(x)_1 - bold(y)_1) G^2 (bold(y)_1-bold(y)_2) G(bold(y)_2 - bold(x)_2) dd(y_1, y_2, [d,d]).
$
Before these could be computed-ish because the $d=1$ propagator is relatively simple. This is basically impossible to compute with Bessel functions as above.

Consider momentum space by
$
  G(bold(x)) &= 1/(2pi)^d integral dd(p, [d]) G(bold(p)) e^(i bold(x) dot bold(p)) \
  delta^((d)) (bold(x)) &= 1/(2 pi)^d integral dd(p, [d]) e^(i bold(x) dot bold(p)),
$
implying
$
  G(bold(p)) = 1/(p^2 + m^2).
$
This is the same as for $d=1$!

Hence, the Feynman rules are the same for arbitrary $d$ with
$
  E_i ->^"external" bold(p)_i",  " Q_i ->^"internal" bold(k)_i,
$
and momentum conservation enforced by $delta^((d)) (Sigma p + Sigma k)$ for all vertices.

== UV issues and a simple example
Consider the graph
#let qft3 = diagram(
  node-fill: black,
  spacing: 5em,
  node-inset: 1em,

  node((1, 0), radius: 0.2em),
  node((2, 0), radius: 0.2em),

  edge((0, 0), (1, 0), $p$, "->-"),
  edge((2, 0), (3, 0), $p$, "->-"),
  edge((1, 0), (2, 0), $k$, "->-", bend: 90deg),
  edge((1, 0), (2, 0), "->-", $p-k$, bend: -90deg),
)

#figure(
  qft3,
)

We'll only consider the internal propagators, since the external propagators are "trivial". We obtain
$
  F_Gamma (p) tilde integral dd(k, [d]) 1/((k^2 + m^2)((p-k)^2 + m^2)) equiv Sigma(p).
$
Recall in QM ($d = 1$) we had IR problems arising due to "large-ness" of space. By Fourier this corresponds to "small-ness" of momentum. We'll now see similar problems arise due to "large-ness" of momentum, and therefore "small-ness" of space! These are called UV divergences.

Consider the Feynman identity
$
  1/(A B) = integral_0^1 dd(alpha)/(alpha A + (1-alpha) B)^2,
$
or in $N$ dimensions
$
  1/(A_1 dots A_N) = integral_0^1 dd(alpha, [N])/(sum_(i=1)^N alpha_i A_i)^N,
$
with
$
  sum_(i=1)^N alpha_i = 1.
$
We'll apply this to $Sigma$
$
  Sigma(p) &= integral_0^1 dd(alpha) integral dd(k, [d]) 1/[alpha underbracket((k^2 + m^2), A) + (1-alpha)underbracket(((p-k)^2 + m^2), B)]^2 \
  &= integral_0^1 dd(alpha) integral dd(k, [d]) 1/[k^2 + 2 (alpha-1) bold(p) dot bold(k) + (1- alpha) p^2 + m^2]^2.
$
Taking $k -> oo$ we'll have
$
  Sigma(p) tilde integral dd(k, [d])/abs(k)^4 tilde integral dd(abs(k)) abs(k)^(d-1)/abs(k)^4,
$
where we've used $dd(k, [d]) = abs(k)^(d-1) dd(abs(k)) dd(Omega)$. Hence,
$
  Sigma(p) & tilde^(d=1) 1/abs(k)^3 -> 0 \
           & tilde^(d=2) 1/abs(k)^2 -> 0 \
           & tilde^(d=3) 1/abs(k) -> 0 \
           & tilde^(d=4) integral dd(abs(k))/abs(k) tilde log abs(k) -> oo,
$
implying $Sigma$ diverges for $d >= 4$. We see this happens because $dd(k, [d])$ carries $abs(k)^(d-1)$.

== Renormalisation and ODE's
UV divergences are problematic. We'll introduce a cutoff
$
  abs(Lambda) >= abs(k).
$
Consider
$
  S_E = integral dd(x, [d]) [1/2 partial_mu phi.alt partial^mu phi.alt + 1/2 m^2 phi.alt^2 + g/3! phi.alt^3].
$
The graph above would contribute to the corresponding correlators. By introducing a cutoff $Lambda$ we'll have
$
  Sigma -> Sigma(p, Lambda, m, g).
$
We'd like functions $m -> m(Lambda)$ and $g -> g(Lambda)$ with#footnote[All more complicated interactions would have more parameters, and thereby more functions.]
$
  dv(, Lambda) Sigma(p, Lambda, m(Lambda), g(Lambda)) = 0
$
implying $Lambda$ is arbitrary!

The trouble is finding functions $m(Lambda)$ and $g(Lambda)$ which solve all problematic graphs. Whenever this is possible we say a theory is renormalisable. This is usually the case when $d = 4$ and never the case for $d > 6$.

We'll illustrate how this can be done by considering an ODE where similar issues appear. Consider
$
  dot.double(x) + omega^2 x + epsilon.alt x^3 = 0,
$
where $epsilon.alt x^3$ is troubling and makes the ODE non-linear. We'll assume $epsilon.alt$ is a small parameter and try proceeding pertubatively by expanding
$
  x = x_0 + epsilon.alt x_1 + epsilon.alt^2 x_2 + dots
$
with the hope that $x_1$ and higher are bounded. Otherwise, the expansion breaks horribly.

With this expansion the ODE becomes
$
  dot.double(x)_0 + epsilon.alt dot.double(x)_1 + epsilon.alt^2 dot.double(x)_2 + dots.c + omega^2 x_0 + omega^2 epsilon.alt x_1 + omega^2 epsilon.alt^2 x_2 + dots.c + epsilon.alt (x_0 + epsilon.alt x_1 + epsilon.alt^2 x_2 + dots.c)^3 = 0.
$
Here, we match orders in $epsilon.alt$ and find
$
  epsilon.alt^0: 0 & = dot.double(x)_0 + omega^2 x_0 \
  epsilon.alt^1: 0 & = dot.double(x)_1 + omega^2 x_1 + x_0^3 \
  epsilon.alt^2: 0 & = dot.double(x)_2 + omega^2 x_2 + 3 x_0^2 x_1 \
            dots.v
$
These equations are all simple forced oscillators with only the $0$th order equation being free.

The $epsilon.alt^0$-equation is a simple harmonic oscillator, whose solution we'll write in the form
$
  x_0 = A cos (omega t + theta),
$
with $A$ being some arbitrary amplitude and $theta$ being some arbitrary phase.

With $x_0$ known the $epsilon.alt^1$-equation becomes
$
  dot.double(x)_1 + omega^2 x_1 = underbracket(-A^3 cos^3 (omega t + theta), "forcing term").
$
Here, we can write the forcing term as
$
  cos^3 (omega t + theta) = (3 cos (omega t + theta) + cos(3[omega t +theta]))/4,
$
so
$
  dot.double(x)_1 + omega^2 x_1 = - (3 A^3)/4 cos(omega t + theta) - A^3/4 cos(3[omega t +theta]).
$
The general solution to this type of equation takes the form
$
  x_1 = x_(1"homogeneous") + x_(1"particular"),
$
where the homogeneous solution solves the equation with $"RHS" = 0$.

Hence, we'll need some particular solution. By linearity we can "split" our forcing term and essentially find two particular solutions which we can then add, giving our full particular solution
$ x_(1p) = x_(1 p_1) + x_(1 p_2). $
We'll start by considering
$
  dot.double(x)_(1 p_1) + omega^2 x_(1 p_1) = -(3 A^3)/4 cos(omega t + theta).
$
Here, the forcing term is oscillating with the "natural" frequency $omega$. This means our solution will be resonant, so we'll try an ansatz of the form
$
  x_(1 p_1) = C t sin(omega t +theta).
$
Upon plugging in we find
$
  2omega C cos(omega t + theta) underbracket(- omega^2 C t sin(omega t +theta) + omega^2 C t sin(omega t + theta), 0) = (-3A^3)/4 cos(omega t + theta),
$
implying
$
  C = - (3 A^3)/(8 omega),
$
so
$
  x_(1 p_1) = - (3 A^3)/(8 omega) t sin (omega t +theta).
$

The second particular solution is found by considering
$
  dot.double(x)_(1 p_2) + omega^2 x_(1 p_2) = -A^3/4 cos(3[omega t +theta]).
$
Here, the forcing term is oscillating with the frequency $3 omega eq.not omega$, so we'll try an ansatz of the form
$
  x_(1 p_2) = D cos(3[omega t + theta]),
$
which matches the forcing term. Upon plugging in we find
$
  (-9 + 1) omega^2 D cos(3[omega t + theta]) = -A^3/4 cos(3[omega t +theta]),
$
implying
$
  D = A^3/(32 omega^2),
$
so
$
  x_(1 p_2) = A^3/(32 omega^2) cos(3[omega t + theta]).
$
Lastly, we'll need a homogeneous solution
$
  dot.double(x)_(1 h) + omega^2 x_(1 h) = 0,
$
which is again of the form
$
  x_(1 h) = A_h cos(omega t + theta_h).
$
We'll explicitly choose
$
  x_(1 h) = -A^3/(32 omega^2) cos(omega t + theta),
$
Our full $x_1$ is then
$
  x_1 = A^3/(32 omega^2) {overbracket(cos (3 [omega t+theta]), x_(1 p_2)) - underbracket(cos (omega t+theta), x_(1 h))} - overbracket((3 A^3)/(8 omega) t sin (omega t+theta), x_(1 p_1)),
$
implying our solution $x$ is
$
  x = A cos (omega t+theta) + (A^3 lambda)/(32 omega^2) {cos (3 [omega t+theta]) - cos (omega t+theta)} - underbracket((3 A^3 epsilon.alt)/(8 omega) t sin (omega t+theta), "unbounded!") + cal(O)(epsilon.alt^2).
$
We find an unbounded term $tilde t$ due to resonance. This is quite problematic as $x_1$ should be small by assumption.

We'll try to solve this by defining a cutoff $mu$ and replace $t -> t-mu$
$
  x(t,mu) &= A(mu) cos(omega t + theta(mu)) + epsilon.alt (A^3 (mu))/(32 omega^2) {cos(3[omega t + theta(mu)]) - cos(omega t + theta(mu))} \ &#h(9.75em)- epsilon.alt (3 A^3 (mu))/(8 omega) (t - mu) sin (omega t + theta(mu)) + cal(O)(epsilon.alt^2),
$
where we require
$
  pdv(x, mu) =^! 0,
$
meaning $x$ doesn't depend on $mu$. This allows the seemingly arbitrary insertion of $mu$. The amplitude and phase also both become functions of $mu$
$
  A = A(mu)",  " theta = theta(mu).
$
The condition on $x$ becomes
$
  pdv(x, mu) &= pdv(A, mu) cos(omega t+theta) - A sin(omega t + theta) pdv(theta, mu) \
  &+ epsilon.alt [(3 A^2)/(32 omega^2) pdv(A, mu) {cos(3[omega t + theta]) - cos(omega t + theta)} - A^3/(32 omega^2) pdv(theta, mu) {-3 sin(3[omega t +theta]) + sin(omega t +theta) }] \
  &- epsilon.alt [(9 A^2)/(8 omega) pdv(A, mu) (t-mu) sin(omega t + theta) - (3 A^3)/(8 omega) sin(omega t + theta) + (3 A^3)/(8 omega) (t-mu) cos(omega t +theta) pdv(theta, mu)] =^! 0,
$
where both $A$ and $theta$ still depend on $mu$.

We'll assume the "corrections"
$
  pdv(A, mu)",  " pdv(theta, mu),
$
are both of order $cal(O)(epsilon.alt)$. Then only keeping terms of order $cal(O)(epsilon.alt)$ the above simplifies as
$
  0 &= pdv(A, mu) cos(omega t + theta) - A sin(omega t + theta) pdv(theta, mu) + epsilon.alt (3 A^3)/(8 omega) sin(omega t+ theta) + cal(O)(epsilon.alt^2) \
  &= pdv(A, mu) cos(omega t + theta) + (epsilon.alt (3 A^3)/(8 omega) - A pdv(theta, mu)) sin(omega t + theta) + cal(O)(epsilon.alt^2).
$
This should hold for all $t$ implying to order $cal(O)(epsilon.alt)$
$
  pdv(A, mu) = 0",  " pdv(theta, mu) = (3 A^2 epsilon.alt)/(8 omega),
$
so $A = "constant"$ and after integrating
$
  theta = mu (3 A^2 epsilon.alt)/(8 omega) + theta_0.
$
With these $A(mu)$ and $theta(mu)$ we can now take $mu = t$, since $mu$ is arbitrary, and our solution becomes
$
  x &= A cos([omega + (3 A^2 epsilon.alt)/(8 omega)] t + theta_0) \ &#h(2em)+ (A^3 epsilon.alt)/(32 omega^2) {cos(3[omega + (3 A^2 epsilon.alt)/(8 omega)] t + 3 theta_0) - cos([omega + (3 A^2 epsilon.alt)/(8 omega)] t + theta_0)} + cal(O)(epsilon.alt^2),
$
which is no longer problematic since the term $tilde t$ dies. We see this solution corresponds to defining a renormalised frequency $Omega$ by
$
  underbracket(Omega, "renormalised") = overbracket(omega, "bare") + (3 A^2)/(8 omega) epsilon.alt.
$


An example of a non-renormalisable theory is GR as a perturbative QFT. Consider an action of the form
$
  S = integral dd(x, [d]) (1/2 partial_mu phi.alt partial^mu phi.alt + 1/2 m^2 (Lambda) phi.alt^2 + 1/3! g(Lambda) phi.alt^3).
$
Here, we could expand
$
  m^2 (Lambda) & tilde sum m_k Lambda^k \
               & tilde log Lambda,
$
and so on. These become counterterms and cancel infinities making our theory renormalisable. However, this only makes sense when the counterterms have the same order as the problematic terms. One can show GR as a pertubative QFT requires infinite counterterms. This makes the theory non-renormalisable.
