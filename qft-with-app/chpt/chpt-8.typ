#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Symmetries in QM and QFT
Consider an action $S(q)$ and some transformation $dd(q, d: delta)$. We'll say $dd(q, d: delta)$ is a symmetry if
$
  dd(S, d: delta) = 0,
$
under $dd(q, d: delta)$.

Take an action of the form
$
  S(q) = integral_RR dd(t) (1/2 dot(q)^2 + U(q)).
$
This has translational invariance under a finite transformation $t -> t + a$. Consider an infinitesimal transformation $dd(q, d: delta) = partial_t q$. Then
$
  dd(S, d: delta) &= integral dd(t) (1/2 (partial_t dd(q, d: delta)) partial_t q + 1/2 partial_t q partial_t dd(q, d: delta) + pdv(U, q) dd(q, d: delta)) \
  &= integral dd(t) ((partial_t partial_t q) partial_t q + pdv(U, q) partial_t q) \
  &= integral dd(t) (1/2 partial_t ((partial_t q)^2) + partial_t U) \
  &= 0.
$

== SUSY
Consider an action of the form
$
  S = integral dd(t) (1/2 dot(q)^2 - overline(Psi) partial_t Psi),
$
with the transformation
$
  dd(q, d: delta) &= underbracket(epsilon.alt Psi, "even") + tilde(epsilon.alt) overline(Psi) \
  dd(Psi, d: delta) &= tilde(epsilon.alt) partial_t q \
  dd(overline(Psi), d: delta) &= epsilon.alt partial_t q,
$
where $epsilon.alt, tilde(epsilon.alt)$ are Grassmann. Then
$
  dd(S, d: delta) &= integral dd(t) (partial_t (dd(q, d: delta)) partial_t q - dd(overline(Psi), d: delta) partial_t Psi - overline(Psi) partial_t (dd(Psi, d: delta))) \
  &= integral dd(t) (partial_t (epsilon.alt Psi + tilde(epsilon.alt) overline(Psi)) partial_t q - epsilon.alt partial_t q partial_t Psi - overline(Psi) partial_t (tilde(epsilon.alt) partial_t q)) \
  &= integral dd(t) (tilde(epsilon.alt) overline(Psi) partial_t^2 q + tilde(epsilon.alt) partial_t overline(Psi) partial_t q) \
  &= integral dd(t) partial_t (tilde(epsilon.alt) overline(Psi) partial_t q ) \
  &= 0.
$
This is again SUSY. These transformations are characterised by a mapping between even and odd variables.

== Global symmetries
Consider a correlator of the form
$
  expval(q(t_1) q(t_2)) = integral dd(q, d: cal(D)) q(t_1) q(t_2) e^S,
$
with $S$ having translational symmetry $dd(q, d: delta) = partial_t q$.

Take
$
  S = integral dd(t) (1/2 dot(q)^2 + U(q)),
$
and we'll always have
$
  expval(q(t_1) q(t_2)) = f(t_1-t_2).
$

== Ward identities
We've done all path integral computations by mimicking normal integration.#footnote[We assume everything carries over when $n -> oo$.] Some examples include
$
  integral dd(phi.alt, d: cal(D)) exp[- integral dd(x, [d]) 1/2 phi.alt (- partial_mu partial^mu + m^2) phi.alt] tilde 1/sqrt(det(-partial_mu partial^mu + m^2)),
$
and
$
  integral dd(phi.alt, d: cal(D)) exp[- integral dd(x, [d]) {1/2 phi.alt (-partial_mu partial^mu + m^2) phi.alt + 1/3! phi.alt^3}] tilde sum_Gamma hbar^(b(Gamma))/abs("Aut" Gamma) F_Gamma.
$
This approach can also be applied to other properties of integration. Recall,
$
  integral_RR dv(f, x) dd(x) = evaluated(f)_(-oo)^(+oo) = 0,
$
and
$
  integral_RR dd(x) f(x) & =^(x = y +a) integral_RR dd(y) f(y+a) = integral_RR dd(y) [f(y) + underbracket(dv(f, y) a + dots.c, =^! 0)],
$
or with some small variation
$
  integral_RR dd(x) f(x) = integral_RR dd(x) f(x+dd(x, d: delta)) = integral_RR dd(x) f(x) + integral_RR dd(x) underbracket(dv(f, x) dd(x, d: delta), dd(f, d: delta)).
$
This additional term should vanish
$
  integral_RR dd(x) dd(f, d: delta) =^! 0.
$
We'll apply this to path integrals. Consider
$
  expval(phi.alt (x_1) phi.alt (x_2)) = integral dd(phi.alt, d: cal(D)) phi.alt (x_1) phi.alt (x_2) e^(-S\/hbar).
$
Under a small variation
$
  integral dd(phi.alt, d: cal(D)) dd((phi.alt (x_1) phi.alt (x_2) e^(-S\/hbar)), d: delta) &eq integral dd(phi.alt, d: cal(D)) [dd(phi.alt(x_1), d: delta) phi.alt(x_2) + phi.alt(x_1) dd(phi.alt(x_2), d: delta) -1/hbar phi.alt(x_1) phi.alt(x_2) dd(S, d: delta)] e^(-S\/hbar).
$
Hence, by analogy we require
$
  integral dd(phi.alt, d: cal(D)) [dd(phi.alt(x_1), d: delta) phi.alt(x_2) + phi.alt(x_1) dd(phi.alt(x_2), d: delta) -1/hbar phi.alt(x_1) phi.alt(x_2) dd(S, d: delta)] e^(-S\/hbar) =^! 0,
$
which is an example of a Ward identity.

As an example we'll consider QM with
$
  S = integral dd(t) [1/2 dot(q)^2 + U(q)],
$
and $dd(q, d: delta) = partial_t q$ implying $dd(S, d: delta) = 0$. Hence,
$
  0&=^! integral dd(q, d: cal(D)) [dd(q(t_1), d: delta) q(t_2) + q(t_1) dd(q(t_2), d: delta) -1/hbar q(t_1) q(t_2) dd(S, d: delta)] e^(-S\/hbar) \
  &= integral dd(q, d: cal(D)) [partial_(t_1) q(t_1) q(t_2) + q(t_1) partial_(t_2) q(t_2)] e^(-S\/hbar) \
  &= expval(partial_(t_1) q(t_1) q(t_2)) + expval(q(t_1) partial_(t_2) q(t_2)) \
  &= (partial_(t_1) + partial_(t_2)) expval(q(t_1) q(t_2)),
$
implying
$
  expval(q(t_1) q(t_2)) = f(t_1-t_2).
$
This generalises with
$
  expval(q(t_1) dots q(t_n)) -> sum_(i=1)^n partial_(t_i) expval(q(t_1) dots q(t_n)) =^! 0,
$
implying
$
  expval(q(t_1) dots q(t_n)) tilde "function of" n-1 "variables."
$

=== Wick's theorem
Consider
$
  S = integral dd(x, [d]) [1/2 partial_mu phi.alt partial^mu phi.alt + 1/2 m^2 phi.alt^2].
$
We'll have by Wick's
$
  expval(phi.alt (x_1) phi.alt (x_2)) & = G_12 \
  expval(phi.alt (x_1) phi.alt (x_2) phi.alt (x_3)) & = 0 \
  expval(phi.alt (x_1) phi.alt (x_2) phi.alt (x_3) phi.alt (x_4)) & = underbracket(G_12 G_34 + G_13 G_24 + G_14 G_23, "all unique pairings"),
$
and so on.

We'll now prove Wick's theorem by using Ward identities. Consider
$
  expval(phi.alt (x_1) dots phi.alt (x_n)) = integral dd(phi.alt, d: cal(D)) phi.alt (x_1) dots phi.alt (x_n) e^(-S),
$
meaning by Ward
$
  expval(dd(phi.alt_1, d: delta) dots phi.alt_n) + dots.c + expval(phi.alt_1 dots dd(phi.alt_n, d: delta)) = expval(phi.alt_1 dots phi.alt_n dd(S, d: delta)).
$
We're free to pick $dd(phi.alt, d: delta) = epsilon.alt(x)$ giving
$
  epsilon.alt(x_1) expval(phi.alt_2 dots phi.alt_n) + dots.c + epsilon.alt(x_n) expval(phi.alt_1 dots phi_(n-1)) = expval(phi_1 dots phi_n evaluated(dd(S, d: delta))_(dd(phi.alt, d: delta) = epsilon.alt (x))).
$
Consider
$
  dd(S, d: delta) &= integral dd(x, [d]) [1/2 partial_mu dd(phi.alt, d: delta) partial^mu phi.alt + 1/2 partial_mu phi.alt partial^mu dd(phi.alt, d: delta) + m^2 dd(phi.alt, d: delta) phi.alt] \
  &=^(dd(phi.alt, d: delta) = epsilon.alt (x)) integral dd(x, [d]) [partial_mu epsilon.alt partial^mu phi.alt + m^2 epsilon.alt phi.alt] \
  &= integral dd(x, [d]) epsilon.alt [- partial_mu partial^mu + m^2] phi.alt \
  &=^(epsilon.alt (x) = delta^((d)) (x-z)) (- partial_z^2 + m^2) phi.alt (z).
$
Hence,
$
  delta^((d)) (x_1-z) expval(phi.alt_2 dots phi.alt_n) + dots.c + delta^((d)) (x_n - z) expval(phi.alt_1 dots phi.alt_(n - 1)) = expval(phi.alt_1 dots phi.alt_n (-partial_z^2 + m^2) phi.alt(z)),
$
which we'll write as
$
  product_(i=1)^n delta^((d)) (x_i - z) expval(phi.alt(x_1) dots hat(phi.alt (x_i)) dots phi.alt (x_n)) = (- partial_z^2 + m^2) expval(phi.alt(x_1) dots phi.alt(x_n) phi.alt(z)).
$
This is the same as Wick's theorem. Consider $n =3$ and $z = x_4$
$
  (- partial_(x_4)^2 + m^2) expval(phi.alt(x_1) dots phi.alt (x_4)) &= delta(x_1-x_4) expval(phi.alt (x_2) phi.alt (x_3)) + delta(x_2-x_4) expval(phi.alt(x_1) phi.alt(x_3)) \ &#h(3em)+ delta(x_3 - x_4) expval(phi.alt(x_1) phi.alt(x_2)).
$
This becomes Wick's after using
$
  (-partial_(x_4)^2 + m^2) expval(phi.alt (x_4) phi.alt(x_i)) = delta(x_i - x_4).
$
