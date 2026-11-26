#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Aspects of non-perturbative QFT
== Borel resummation
When doing perturbation theory we'll find series of the form
$
  Sigma(hbar) = sum_(n=0)^oo a_n hbar^n tilde "asymptotic expansion",
$
which are generally non-convergent. However, using the above expansion we're sometimes able to guess the exact solution
$
  sigma(hbar),
$
which shares the same asymptotic expansion $sigma(hbar) tilde Sigma(hbar)$.

One way to do this is by using _Borel resummation_. Consider a series of the form
$
  sigma(hbar) = sum_(n=0)^oo a_n/n! hbar^n,
$
which is convergent since $n!$ dominates. Hence,
$
  Sigma(hbar) &= integral_0^oo sigma(hbar u) e^(-u) dd(u) \
  &= integral_0^oo sum_(n=0)^oo a_n/n! hbar^n u^n e^(-u) dd(u) \
  &= sum_(n=0)^oo a_n hbar^n 1/n! underbracket(integral_0^oo u^n e^(-u) dd(u), n!) \
  &= sum_(n=0)^oo a_n hbar^n,
$
where we assume everything is well-behaved.

Consider
$
  Sigma(hbar) = sum_(n=0)^oo (-1)^n n! hbar^n.
$
Hence,
$
  sigma(hbar) & = sum_(n=0)^oo (-1)^n hbar^n \
              & =^(abs(hbar) < 1) 1/(1 + hbar).
$
Then by Borel resummation
$
  Sigma(hbar) & = integral_0^oo (e^(-u) dd(u))/(1 + hbar u),
$
which is convergent! We'd call $Sigma(hbar)$ Borel resummable. One can show many solutions in QM are Borel resummable, which is nice. However, in general QFTs ($d >= 2$) no solutions are Borel resummable. This makes the method quite limited in scope which is why we need symmetries.

== Ward identities
Consider
$
  Z[J] = integral dd(x) exp[-1/2 x^2 + J x],
$
which generates correlators. Here, one can explicitly compute
$
  Z[J] = Z[0] exp[1/2 J^2].
$
However, we could also write
$
  0 & = integral dd(x) dv(, x) (exp[-1/2 x^2 + J x]) \
    & = integral dd(x) (dv(, J) + J) exp[-1/2 x^2 + J x] \
    & = (dv(, J) + J) Z[J],
$
which follows from
$
  integral dd(x) dv(f, x, d: delta) =^! 0.
$
The equation
$
  0 & = (dv(, J) + J) Z[J],
$
is a Ward identity. We could then solve for $Z[J]$ by assuming
$
  Z[J] = sum_(n=0)^oo a_n J^n.
$
Likewise, consider
$
  Z[J] = integral dd(x) exp[-1/3 x^3 + J x],
$
which satisfies
$
  0 & = (dv(, J, 2) - J) Z[J] tilde "Airy equation",
$
and
$
  Z[J] = integral dd(x) exp[-1/2 x^2 - 1/6 x^6 + J x],
$
which satisfies
$
  0 & = (dv(, J, 5) + dv(, J) - J) Z[J].
$
These are all examples of Ward identities for finite dimensional integrals and are related to a symmetry in $x$ by some infinitesimal change of variables.

With path integrals we'll have
$
  integral dd(phi.alt, d: cal(D)) dv(, phi.alt, d: delta) (dots.c) & = 0,
$
or simply
$
  integral dd(phi.alt, d: cal(D)) delta (dots.c) = 0,
$
with essentially everything carrying over.

Consider
$
  Z[J] = integral dd(phi.alt, d: cal(D)) exp[-1/hbar S[phi.alt] + integral phi.alt J dd(x, [d])].
$
Here,
$
  0 &= integral dd(phi.alt, d: cal(D)) dv(, phi.alt, d: delta) (exp[-1/hbar S[phi.alt] + integral phi.alt J dd(x, [d])]) \
  &= integral dd(phi.alt, d: cal(D)) (-1/hbar dv(S, phi.alt, d: delta) + J(x)) exp[dots.c] \
  &= [-1/hbar evaluated(dv(S[phi.alt], phi.alt(x), d: delta))_(phi.alt -> dv(, J, d: delta)) + J(x)] Z[J],
$
which is usually called the Schwinger-Dyson equation. Consider a simple action of the form
$
  S[phi.alt] = - 1/2 integral phi.alt square phi.alt dd(x, [d]),
$
implying
$
  dd(S, d: delta) & = - integral dd(phi.alt, d: delta) square phi.alt dd(x, [d]),
$
and
$
  dv(S[phi.alt], phi.alt(x), d: delta) = -square_x phi.alt(x).
$
Hence,
$
  0 & = [-square_x dv(, J(x), d: delta) + J(x)] Z[J].
$
Consider
$
  expval(phi.alt_1 dots phi.alt_n) = integral dd(phi.alt, d: cal(D)) phi.alt_1 dots phi.alt_n exp[-1/hbar S[phi.alt]].
$
Here,
$
  expval(dd(phi.alt_1, d: delta) phi.alt_2 dots phi.alt_n) + dots.c + expval(phi.alt_1 dots phi.alt_(n-1) dd(phi.alt_n, d: delta)) - 1/hbar expval(phi.alt_1 dots phi.alt_n dd(S, d: delta)) =^! 0,
$
which is a extremely general! With $ dd(phi.alt, d: delta) (y) = delta^((d)) (y-z), $ we recover Wick's theorem after
$
  -1/hbar square_(x_1) expval(phi.alt_1 phi.alt_y) = delta^((d)) (x_1-y).
$
With symmetries $dd(phi.alt, d: delta)$ where $dd(S, d: delta) = 0$ we'll have
$
  expval(dd(phi.alt_1, d: delta) phi.alt_2 dots phi.alt_n) + dots.c + expval(phi.alt_1 dots phi.alt_(n-1) dd(phi.alt_n, d: delta)) = 0.
$
Consider
$
  dd(phi.alt, d: delta) = epsilon.alt^mu partial_mu phi.alt tilde "translational symmetry",
$
implying
$
  epsilon.alt_mu partial_(x_1)^mu expval(phi.alt_1 phi.alt_2 dots phi.alt_n) + dots.c + epsilon.alt_mu partial_(x_n)^mu expval(phi.alt_1 dots phi.alt_(n-1) phi.alt_n) = 0.
$
With $expval(phi.alt_1 phi.alt_2)$ this becomes
$
  epsilon.alt_mu (partial_(x_1)^mu + partial_(x_2)^mu) expval(phi.alt_1 phi.alt_2) = 0,
$
implying
$
  expval(phi.alt_1 phi.alt_2) = f(x_1-x_2).
$
This also holds when including some potential $U(phi.alt)$ since this'll contribute with
$
  dd(S, d: delta) tilde epsilon.alt_mu partial^mu U(phi.alt) tilde "total derivative",
$
which vanishes.

Consider
$
  dd(phi.alt, d: delta) = epsilon.alt_(mu nu) x^mu partial^nu phi.alt tilde "rotational symmetry,"
$
where $epsilon.alt_(mu nu)$ is antisymmetric. With $expval(phi.alt_1 phi.alt_2)$ we find
$
  epsilon.alt_(mu nu) (x_1^mu partial_(x_1)^nu + x_2^mu partial_(x_2)^nu) expval(phi.alt_1 phi.alt_2) = 0,
$
implying
$
  expval(phi.alt_1 phi.alt_2) = f(abs(x_1-x_2)),
$
as is familiar.

=== in QED
Recall the BRST symmetry in QED,
$
  dd(A_mu, d: delta) & = partial_mu c",  " dd(b, d: delta) = 0, \
     dd(c, d: delta) & = 0",  " dd(overline(c), d: delta) = b,
$
and the gauge-fixed QED action
$
  S_"gf" &= integral dd(x, 4) [F_(mu nu) F^(mu nu) + 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) square c],
$
where we've integrated over $b$. When doing the $b$-integral we can think of this as taking
$
  b -> 1/(2 alpha) partial_mu A^mu.
$
Hence, our _on-shell_ BRST symmetry becomes
$
  dd(A_mu, d: delta) &= partial_mu c, \
  dd(c, d: delta) &= 0",  " dd(overline(c), d: delta) = 1/(2 alpha) partial_mu A^mu,
$
with our action clearly satisfying $dd(S, d: delta) = 0$. However,
$
  delta^2 overline(c) = 1/(2 alpha) square c eq.not 0.
$
This is solved by the equations of motion ensuring $square c = 0$ and $delta^2 = 0$.#footnote[i.e. why we write on-shell.] We'll always have $dd(S, d: delta)=0$ no matter what!

With $dd(S, d: delta) = 0$ under BRST we'll have
$
  0 & = integral dd(phi.alt, d: cal(D)) delta (dots e^(-S[phi.alt])) \
    & = integral dd(phi.alt, d: cal(D)) delta(dots.c) e^(-S[phi.alt]).
$
Consider
$
  expval(A_mu (x) overline(c) (y)) &= integral dd(A, c, overline(c), d: cal(D)) A_mu (x) overline(c) (y) e^(-S[phi.alt]).
$
Here,
$
  0 &= expval(delta A_mu (x) overline(c) (y)) + expval(A_mu (x) delta overline(c) (y)) \
  &= expval(partial_mu^x c(x) overline(c) (y)) + 1/(2 alpha) expval(A_mu (x) partial_nu^y A^nu (y)) \
  &=^(partial_x^mu (dots.c)) expval(square c overline(c)(y)) + 1/(2 alpha) partial_x^mu partial_y^nu expval(A_mu (x) A_nu (y)).
$
Consider
$
  expval(overline(c)(y)) = integral dd(A, c, overline(c), d: cal(D)) overline(c)(y) e^(-S[phi.alt]),
$
with
$
  0 &= integral dd(A, c, overline(c), d: cal(D)) dv(, overline(c)(x), d: delta) (overline(c) (y) e^(-S[phi.alt])) \
  &= delta(x-y) - expval(square_x c(x) overline(c)(y)).
$
Hence,
$
  1/(2 alpha) partial_x^mu partial_y^nu expval(A_mu (x) A_nu (y)) = delta(x-y),
$
which also holds in interacting theories. Within QED such equations are called Ward-Takahashi identities.

=== in Yang-Mills
Recall the BRST symmetry in Yang-Mills,
$
  dd(A_mu, d: delta) & = partial_mu c + [A_mu, c]",  " dd(b, d: delta) = 0, \
     dd(c, d: delta) & = -1/2 [c,c]",  " dd(overline(c), d: delta) = b,
$
and the gauge-fixed Yang-Mills action
$
  S_"gf" = integral dd(x, 4) tr [F_(mu nu) F^(mu nu) + 1/(4 alpha) (partial_mu A^mu)^2 - overline(c) partial_mu (partial^mu c + [A^mu, c])].
$
This is essentially the same as for QED. Hence, our on-shell BRST symmetry has
$
  dd(overline(c), d: delta) = 1/(2 alpha) partial_mu A^mu,
$
with $dd(S, d: delta) = 0$ as always.

Consider
$ expval(A_mu (x) overline(c) (y)), $
as before. Here,
$
  0 &= expval((partial_mu c + [A_mu,c]) overline(c) (y)) + 1/(2 alpha) expval(A_mu (x) partial_nu^y A^nu (y)),
$
which one can show implies
$
  1/(2 alpha) expval(partial_mu^x A^mu (x) partial_nu^y A^nu (y)) = delta(x-y),
$
which is needlessly more complicated due to everything being in higher dimensions. Within Yang-Mills such equations are called Slavnov-Taylor identities.

== Instantons
Consider
$
  cal(I) = integral dd(x) exp[-f(x)/hbar].
$
Taking $hbar$ as small we can expand around saddlepoints
$
  f'(c_i) & = 0",  " f''(c_i) > 0,
$
as
$
  cal(I) = sum_(c_i) sqrt(hbar) exp[-f(c_i)/hbar] cal(I)_i (hbar),
$
with
$
  cal(I)_i (hbar) = sum_(n=0)^oo a_n^((i)) hbar^n.
$
Consider
$
  cal(I) = integral dd(x) exp[+1/2 x^2 - alpha/4 x^4].
$
Here#footnote[We're loose with $hbar$ in the following.],
$
    f(x) & = - 1/2 x^2 + alpha/4 x^4 \
   f'(x) & = -x + alpha x^3 \
  f''(x) & = -1 + 3 alpha x^2.
$
Hence, we'll have $f'(x) = 0$ when $ x = {0, plus.minus 1/sqrt(alpha)}, $
with
$
  f''(0) < 0",  " f''(plus.minus 1/sqrt(alpha)) > 0,
$
and
$
  f(0) = 0",  " f(plus.minus 1/sqrt(alpha)) = - 1/(4 alpha).
$
Hence,
$
  cal(I) = underbracket(exp[1/(4 alpha hbar)] cal(I)_+ (hbar) + exp[1/(4 alpha hbar)] cal(I)_- (hbar), "minima") + overbracket(cal(I)_0 (hbar), "maxima"),
$
where the minima will clearly dominate since $hbar$ is assumed to be small. This will always be the case.

Consider QM with the action
$
  S = integral dd(t) [1/2 dot(q)^2 + U(q)].
$
When doing perturbation theory we'd expand
$
  U(q) = 1/2 m^2 q^2 + sum_(n>=3) a_n/n! q^n,
$
and assume critical points of the action are $q_i = 0$. Here, we'll instead consider
$
  dd(S, d: delta) &= integral dd(t) [dd(dot(q), d: delta) dot(q) + pdv(U, q) dd(q, d: delta)] \
  &= integral dd(t) (-partial_t^2 q + pdv(U, q)) dd(q, d: delta),
$
with $dd(S, d: delta) = 0$ implying
$
  partial_t^2 q - pdv(U, q) = 0.
$
Here, all solutions $q_"classical"$ are by definition saddlepoints of the action which we like. One solution is
$
  partial_t^2 q = 0",  " pdv(U, q) = 0,
$
implying $q_"classical" tilde "constant"$. We'd then compute
$
  cal(I) = exp[-S(q_"classical")/hbar] cal(I)(hbar).
$
However, we'd like more general solutions with
$
  U(q) = (pdv(h, q))^2,
$
where $h(q)$ is arbitrary. Hence,
$
  S = integral dd(t) [1/2 dot(q)^2 + (pdv(h, q))^2].
$
We'll also have a _minimal energy bound_
$
  0 &<= (1/sqrt(2) dot(q) plus.minus pdv(h, q))(1/sqrt(2) dot(q) plus.minus pdv(h, q)) \
  &<= 1/2 dot(q)^2 plus.minus sqrt(2) dot(q) pdv(h, q) + (pdv(h, q))^2,
$
implying
$
  1/2 dot(q)^2 + (pdv(h, q))^2 & >= minus.plus sqrt(2) dot(q) pdv(h, q) \
                               & >= minus.plus sqrt(2) dv(h, t),
$
or
$
  S & >= minus.plus sqrt(2) integral dv(h, t) dd(t) \
    & >= minus.plus sqrt(2) [h(q(+oo))-h(q(-oo))],
$
where we'll assume $q(plus.minus oo)$ are critical points of $h(q)$ and therefore of $U$.

Our action is minimal when we have equality implying
$
  1/sqrt(2) dot(q) plus.minus pdv(h, q) = 0,
$
which is the _instanton_ equation and once can easily show this equation implies our equation of motion.

All solutions $q_"instanton"$ will by definition be minima of the action! With
$
  q(+oo) & = q_i",  " q(-oo) = q_j,
$
we'll have#footnote[This explains tunneling in QM between $q_i <-> q_j$.]
$
  S(q_"instanton") = minus.plus sqrt(2) [h(q_i) - h(q_j)],
$
and
$
  cal(I) = sum_"instanton" exp[-S(q_"instanton")/hbar] cal(I)_"instanton" (hbar).
$

=== in QED
Consider
$
  S = integral dd(x, 4) F_(mu nu) F^(mu nu).
$
We already know the equation of motion
$
  partial^mu F_(mu nu) =^! 0,
$
We'll write the action as
$
  S & = integral dd(x, 4) [2 F_(0i) F^(0i) + F_(i j) F^(i j)] \
    & = 2 integral dd(x, 4) (E_i E^i + B_i B^i),
$
where we've defined
$
  E_i = F_(0i)",  " tensor(epsilon.alt, -i j, k) B_k = F_(i j).
$
We can again form a bound
$
  0 & <= (E_i plus.minus B_i)(E^i plus.minus B^i) \
    & <= E_i E^i plus.minus 2 E_i B^i + B_i B^i,
$
implying
$
  S >= minus.plus 2 integral dd(x, 4) E_i B^i.
$
This is minimal when
$
  E_i = minus.plus B_i,
$
which can be written as
$
  F_(0 i) = minus.plus 1/2 tensor(epsilon.alt, -i, j k) F_(j k),
$
or
$
  F_(mu nu) = plus.minus tensor(epsilon.alt, -mu nu, rho sigma) F_( rho sigma),
$
with this being the QED instanton equation. This clearly solves our equation of motion.

=== in Yang-Mills
Consider
$
  S_"YM" = integral dd(x, 4) tr F_(mu nu) F^(mu nu).
$
Hence,
$
  dd(S, d: delta) &=2 integral dd(x, 4) tr dd(F_(mu nu), d: delta) F^(mu nu) \
  &= 2 integral dd(x, 4) tr [(partial_mu dd(A_nu, d: delta)- partial_nu dd(A_mu, d: delta) + [dd(A_mu, d: delta),A_nu]+[A_mu,dd(A_nu, d: delta)]) F^(mu nu)] \
  &= 4 integral dd(x, 4) tr [partial_mu dd(A_nu, d: delta) F^(mu nu) + [dd(A_mu, d: delta),A_nu] F^(mu nu)] \
  &= 4 integral dd(x, 4) tr [- dd(A_nu, d: delta) partial_mu F^(mu nu) + dd(A_mu, d: delta) [A_nu, F^(mu nu)]] \
  &= -4 integral dd(x, 4) tr [dd(A_nu, d: delta) (partial_mu F^(mu nu) + [A_mu, F^(mu nu)])],
$
implying the Yang-Mills equation of motion is
$
  partial_mu F^(mu nu) + [A_mu, F^(mu nu)] = 0.
$
We can again write
$
  S = 2 integral dd(x, 4) tr [E_i E^i + B_i B^i],
$
and form a bound
$
  0 & <=tr [(E_i plus.minus B_i)(E^i plus.minus B^i)] \
    & <= tr[E_i E^i plus.minus E_i B^i plus.minus B_i E^i + B_i B^i] \
    & <= tr[E_i E^i + B_i B^i] plus.minus 2 tr E_i B^i,
$
which holds when our Lie algebra is compact which is the case for $frak("su")(n)$. Hence,
$
  S_"YM" >= minus.plus 2 integral dd(x, 4) tr E_i B^i,
$
implying our action is minimal when
$
  E_i = minus.plus B_i,
$
or
$
  F_(mu nu) = plus.minus tensor(epsilon.alt, -mu nu, rho sigma) F_(rho sigma),
$
which is the Yang-Mills instanton equation. This has been solved in $RR^4$ with $S_"YM" < oo$!

== Spontaneous symmetry breaking
Consider
$
  cal(I)_x = integral dd(x) exp[-f(x)/hbar],
$
which can can be expanded as
$
  cal(I)_y = sqrt(hbar) integral dd(y) exp[-1/hbar f(c) - 1/2 f'' (c) y^2 + dots.c],
$
with $x = c - sqrt(hbar) y$ where $c$ is a saddlepoint of $f(x)$. We could compute $expval(x^k)$ using $cal(I)_x$ or $expval(y^k)$ using $cal(I)_y$. The relation between these'll generally be non-trivial and their symmetries usually differ.

Consider
$
  f(x) = - 1/2 x^2 + alpha/4 x^4,
$
we've already computed
$
  c_i = {0, plus.minus 1/sqrt(alpha)}.
$
Here, $cal(I)_x$ corresponds to expanding around $x = 0$ which has a clear symmetry
$
  x -> -x,
$
implying $expval(x^(2 k + 1)) = 0$. Consider instead expanding around $c_i = 1\/sqrt(alpha)$. Here, we'll have
$
  cal(I)_y = integral dd(y) exp[1/2 (1/sqrt(alpha) - y)^2 - alpha/4 (1/sqrt(alpha) - y)^4],
$
where $y -> - y$ is clearly not a symmetry. This is _spontaneous symmetry breaking_. With the $f(x)$ above we know $c_i = 0$ is a maximum, while both $c_i = plus.minus 1\/sqrt(alpha)$ are minima. Hence, these matter more and should be used when expanding our integrand. We could say $y$ is the "proper" variable to use even if our theory is written in terms of $x$. Here, moving to $y$ spontaneously breaks our symmetry.

Consider a complex scalar field $phi.alt = phi.alt_1 + i phi.alt_2 : RR^d -> CC$ with
$
  S &= integral dd(x, [d]) [1/2 partial_mu phi.alt partial^mu overline(phi.alt) + U(phi.alt overline(phi.alt))] \
  &= integral dd(x, [d]) [1/2 partial_mu phi.alt_1 partial^mu phi.alt_1 + 1/2 partial_mu phi.alt_2 partial^mu phi.alt_2 + U(phi.alt_1^2 + phi.alt_2^2)].
$
This action is symmetric under a global $"U"(1)$ gauge transformation
$
            phi.alt & -> e^(i alpha) phi.alt \
  overline(phi.alt) & -> e^(-i alpha) overline(phi.alt).
$
We'll consider the _mexican hat potential_
$
  U(phi.alt overline(phi.alt)) = (phi.alt overline(phi.alt) - a overline(a))^2,
$
where $a in CC$.

Our equations of motion are
$
  -1/2 partial_mu partial^mu overline(phi.alt) + pdv(U, phi.alt) & = 0 \
  -1/2 partial_mu partial^mu phi.alt + pdv(U, overline(phi.alt)) & = 0,
$
or
$
  -1/2 square overline(phi.alt) + 2 (phi.alt overline(phi.alt) - a overline(a)) overline(phi.alt) &= 0 \
  -1/2 square phi.alt + 2 (phi.alt overline(phi.alt) - a overline(a)) phi.alt &= 0.
$
Taking $phi.alt =$ constant we obtain two solutions
$
  phi.alt & = 0",  " phi.alt overline(phi.alt) = a overline(a).
$
We know by definition these satisfy $dd(S, d: delta) = 0$ and are therefore saddlepoints. We'd like to know which one is "better". Consider
$
  phi.alt = 0,
$
implying
$
  S = integral dd(x, [d]) (a overline(a))^2 tilde oo.
$
Hence, $phi.alt = 0$ will be heavily suppressed since
$
  e^(-S) -> 0,
$
making this a "bad" choice. This stems from $phi.alt = 0$ being a maxima of our $U$.

Consider instead
$
  phi.alt = a,
$
which is a degenerate minima of $U$. We'll define a new complex scalar $lambda$ by
$
  phi.alt = a + lambda.
$
With $lambda$ we find
$
  S &= integral dd(x, [d]) [1/2 partial_mu lambda partial^mu overline(lambda) + {(lambda+ a)(overline(lambda) + overline(a)) - a overline(a)}^2] \
  &= integral dd(x, [d]) [1/2 partial_mu lambda partial^mu overline(lambda) + 2 (overline(a) lambda + overline(lambda) a)^2 + 2 lambda overline(lambda) (lambda overline(a) + overline(lambda) a) + (lambda overline(lambda))^2].
$
Here, our global $"U"(1)$ symmetry
$
            lambda & -> e^(i alpha) lambda \
  overline(lambda) & -> e^(-i alpha) overline(lambda),
$
is spontaneously broken due to additional terms.#footnote[Within the context of the Hamiltonian formalism we'd say $phi.alt = 0$ is a _false vacuum_, while $phi.alt overline(phi.alt) = a overline(a)$ is the _true vacuum_. Here, spontaneous symmetry breaking provides a dynamical transition between these.] Consider writing $lambda = lambda_1 + i lambda_2$ and taking $overline(a) = a$ then
$
  S &= integral dd(x, [d]) [1/2 partial_mu lambda_1 partial^mu lambda_1 + 1/2 partial_mu lambda_2 partial^mu lambda_2 + 8 a^2 lambda_1^2 + 4 a lambda_1 (lambda_1^2 + lambda_2^2) + (lambda_1^2 + lambda_2^2)^2],
$
and $lambda_1$ becomes massive with
$
  m_(lambda_1) = 4 a,
$
while $lambda_2$ is massless.#footnote[Here, $lambda$ corresponds to a _Nambu-Goldstone boson_ which arises due to SSB.] Here, $lambda_1$ is approximately the radial fluctuation $h$ and $lambda_2$ is approximately the angular fluctuation $pi = a theta$ where
$
  phi.alt = rho e^(i theta),
$
and $rho = a + h$.

== The Higgs mechanism
We'd like to couple our scalar $phi.alt$ with a local gauge symmetry $alpha -> alpha(x)$ in Maxwell theory
$
     A_mu & -> A_mu - i partial_mu alpha(x) \
  phi.alt & -> e^(i alpha(x)) phi.alt.
$
Consider
$
  D_mu phi.alt = partial_mu phi.alt + A_mu phi.alt,
$
which is the _covariant derivative_. This transforms in the same way as $phi.alt$ by construction
$
  D_mu phi.alt -> e^(i alpha) D_mu phi.alt.
$
Hence, we'll consider an action of the form
$
  S = integral dd(x, [d]) [1/2 D_mu phi.alt D^mu overline(phi.alt) + (phi.alt overline(phi.alt) - a overline(a))^2 + underbracket(F_(mu nu) F^(mu nu), "usual gauge term")],
$
which has a local $"U"(1)$ gauge symmetry.

Consider the following solutions to our equations of motion
$
  & {A_mu = 0", " phi.alt = 0} \
  & {A_mu = 0", " phi.alt = a}.
$
Here, $phi.alt = 0$ leads to $S -> oo$ which is again "bad". Hence, we'll consider $phi.alt = a$ and write
$
  phi.alt = a + lambda.
$
This'll spontaneously break the $"U"(1)$ symmetry. Consider
$
  D_mu phi.alt D^mu overline(phi.alt) &= (partial_mu lambda + A_mu lambda + A_mu a) (partial^mu overline(lambda) + A^mu overline(lambda) + A^mu overline(a)) \
  &= dots.c + underbracket(a overline(a) A_mu A^mu, "mass term").
$
Hence, our gauge fields $A^mu$ become massive due to spontaneous symmetry breaking! This is the _Higgs mechanism_.

With Yang-Mills where we'll have some general gauge group $G$ and corresponding Lie algebra $frak(g)$ this becomes more complicated. Here, things will depend on which _representation_ we use. This is simply a homomorphism $rho : frak(g) -> "Aut"(V)$ satisfying
$
  rho([a,b]) = [rho(a), rho(b)].
$
We say differing representations $rho$ correspond to different types of matter.

Recall,
$
  A_mu -> g^(-1) A_mu g + g^(-1) partial_mu g.
$
When our matter field $phi.alt$ is a $n$ dimensional vector#footnote[This is the _fundamental representation_.] then we'll have
$
  phi.alt -> g^(-1) phi.alt,
$
with $g in "SU"(n)$ we also have $g^(-1) = g^dagger$. Here, the covariant derivative is constructed analogously
$
  D_mu phi.alt & = partial_mu phi.alt + A_mu phi.alt \
               & -> g^(-1) (partial_mu phi.alt + A_mu phi.alt) \
               & -> g^(-1) D_mu phi.alt.
$
Hence,
$
  (D_mu phi.alt)^dagger D^mu phi.alt = (partial_mu phi.alt^dagger + phi.alt^dagger A_mu) (partial^mu phi.alt + A^mu phi.alt),
$
will be gauge invariant, and we could add a potential of the form
$
  (phi.alt^dagger phi.alt - a overline(a))^2 tilde "Mexican hat",
$
and by Higgs we'd have $"SU"(n) -> "SU"(n-1)$ by spontaneous symmetry breaking with some gauge fields becoming massive. This is sometimes called _partial_ symmetry breaking.

When our matter field $phi.alt$ is a $n times n$ matrix#footnote[This is the _adjoint representation_.] then we'll have
$
  phi.alt -> g^(-1) phi.alt g,
$
implying
$
  D_mu phi.alt = partial_mu phi.alt + [A_mu, phi.alt].
$

