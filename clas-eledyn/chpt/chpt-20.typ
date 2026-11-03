#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")


= Relativistic dynamics of EM fields
== Classical field theory
Recall, any particle in non-relativistic mechanics is described by a finite number of degrees of freedom. This could be $x_i (t)$ and $dot(x)_i (t)$ which fully determine the particle's trajectory for all $t$.

However, a generic field $phi.alt_k (x)$ is a collection of functions indexed by $k$ defined at all points $x^alpha$ in spacetime.#footnote[We've already seen $phi.alt_k = F^(alpha beta)$ and $phi.alt_k = A^alpha$ and so on.] Hence, fields generalise the particle notion as
$
             t & -> x^alpha \
       x_i (t) & -> phi.alt_k (x) \
  dot(x)_i (t) & -> partial^alpha phi.alt_k (x).
$
Typically $phi.alt_k (x)$ leads to infinitely many degrees of freedom.#footnote[One for each point in spacetime.]

Our action will be written in terms of the Lorentz invariant Lagrangian density $cal(L)$
$
  S[phi.alt] = integral dd(x, 4) cal(L) (phi.alt_k, partial^alpha phi.alt_k),
$
where $dd(x, 4)$ is Lorentz invariant by definition. The action and the Lagrangian density are functionals $ S : underbracket("space of functions", "fields") -> RR. $ We'll need to take derivatives of such objects. This is defined by
$
  dv(phi.alt_k (x), phi.alt_j (y), d: delta) = delta_(k j) delta^((4)) (x-y),
$
and
$
  dv(, phi.alt_j (y), d: delta) F(phi.alt_k (x)) = pdv(F, phi.alt_j (x)) delta^((4)) (x-y).
$
The usual rules of differentiation apply
$
  dv(, phi.alt(y), d: delta) [phi.alt^3 (x) e^(phi.alt(x))] = [3 phi.alt^2 (y) e^(phi.alt (y)) + phi.alt^3 (y) e^(phi.alt(y))] delta^((4)) (x-y).
$
With the action above the Euler-Lagrange equations become
$
  dv(S, phi.alt_k (x), d: delta) = pdv(cal(L), phi.alt_k) - partial^alpha (pdv(cal(L), (partial^alpha phi.alt_k))) =^"by minimal action" 0,
$
with $alpha = 0dots 3$.

== The Maxwell Lagrangian
We'll have $phi.alt_k = A^alpha$ in electrodynamics. Hence,
$
  cal(L)_"EL" &= - 1/(16 pi) F_(alpha beta) F^(alpha beta) - 1/c J_alpha A^alpha \
  &= -1/(16 pi) g_(alpha mu) g_(beta nu) (partial^alpha A^beta - partial^beta A^alpha)(partial^mu A^nu - partial^nu A^mu) - 1/c J_alpha A^alpha,
$
with the corresponding action
$
  S_"EL" = integral dd(x, 4) cal(L)_"EL",
$
being the Maxwell action.

We'll now use the Euler-Lagrange equations. Consider
$
  pdv(cal(L)_"EL", A^alpha) & = -1/c J_alpha,
$
and
$
  pdv(cal(L)_"EL", (partial^beta A^alpha)) &= -1/(16 pi) g_(gamma mu) g_(delta nu) pdv(, (partial^beta A^alpha)) F^(gamma delta) F^(mu nu).
$
We'll have two terms of the form
$
  F^(gamma delta) pdv(F^(mu nu), (partial^beta A^alpha), d: partial) &= F^(gamma delta) pdv(, (partial^beta A^alpha)) (partial^mu A^nu - partial^nu A^mu) \
  &= F^(gamma delta) (pdv((partial^mu A^nu), (partial^beta A^alpha)) - pdv((partial^nu A^mu), (partial^beta A^alpha))) \
  &= F^(gamma delta) (delta_beta^mu delta_alpha^nu - delta_beta^nu delta_alpha^mu),
$
so
$
  pdv(cal(L)_"EL", (partial^beta A^alpha)) &= - 1/(16 pi) g_(gamma mu) g_(delta nu) underbracket([F^(gamma delta) (delta_beta^mu delta_alpha^nu - delta_beta^nu delta_alpha^mu) + F^(mu nu) (delta_beta^gamma delta_alpha^delta - delta_beta^delta delta_alpha^gamma)], "the same twice") \
  &= -1/(8 pi) F^(mu nu) (g_(beta mu) g_(alpha nu) - g_(alpha mu) g_(beta nu)) \
  &=^"by antisymmetry" 1/(4 pi) F_(alpha beta).
$
Hence,
$
  partial^beta F_(beta alpha) = (4 pi)/c J_alpha,
$
which are the inhomogeneous Maxwell's equations.

The homogeneous Maxwell's equations are obtained by definition
$
  partial_alpha tilde(F)^(alpha beta) &= partial_alpha epsilon.alt^(alpha beta mu nu) F_(mu nu) \
  &= partial_alpha epsilon.alt^(alpha beta mu nu) (partial_mu A_nu - partial_nu A_mu) \
  &=^"by antisymmetry" 0,
$
and the continuity equation follows from
$
  (4 pi)/c partial^alpha J_alpha & = partial^alpha partial^beta F_(beta alpha) \
                                 & =^"by antisymmetry" 0.
$

== The Proca Lagrangian
We'll now consider an extension of the Maxwell Lagrangian called the Proca Lagrangian
$
  cal(L)_"Proca" = -1/(16 pi) F_(alpha beta) F^(alpha beta) + underbracket(mu^2/(8 pi) A_alpha A^alpha, "mass term") - 1/c J_alpha A^alpha,
$
where $mu$ is some mass parameter. #footnote[This Lagrangian seems unphysical as photons have no mass $mu -> 0$. However, we'll see some interesting applications.]

One immediately finds an additional term in our equations of motion
$
  pdv(cal(L)_"Proca", A^alpha) tilde mu^2/(4 pi) A_alpha,
$
implying
$
  partial^beta F_(beta alpha) + mu^2 A_alpha = (4 pi)/c J_alpha.
$
Here, both the gauge invariant $F_(alpha beta)$ and gauge dependent $A_alpha$ appear!

We can expand the LHS as
$
  partial^beta F_(beta alpha) + mu^2 A_alpha &= partial^beta (partial_beta A_alpha - partial_alpha A_beta) + mu^2 A_alpha \
  &= (square + mu^2) A_alpha - partial_alpha (partial^beta A_beta).
$

We'll proceed in the Lorenz gauge $ partial^beta A_beta = 0, $
so
$
  (square + mu^2) A_alpha = (4 pi)/c J_alpha
$


and assuming $partial_0 A_alpha = 0$ we find
$
  (laplacian - mu^2) A_alpha = - (4 pi)/c J_alpha,
$
which appears similar to the Helmholtz equation. The difference is replacing
$
  + omega^2/c^2 -> -mu^2.
$
Consider the field sourced by a static charge $q$#footnote[Here, $rho = q delta^((3)) (bold(x))$.]
$
  J^alpha = vecrow(c q delta^((3))(bold(x)), bold(0))",  " A^alpha = vecrow(Phi, bold(0)).
$
Here, $alpha = 0$ becomes
$
  (laplacian - mu^2) Phi(bold(x))/q = - 4 pi delta^((3)) (bold(x)).
$
This is the definition of the Green's function for the Helmholtz equation with $mu -> i k$. Hence,
$
  Phi(bold(x)) = (q e^(-mu abs(bold(x))))/abs(bold(x)),
$
which is called the Yukawa potential.

== London's equation and superconductivity
London's equation is
$
  bold(J) = - (Q^2 n_Q)/(m_Q c) bold(A),
$
which assumes there'll be an effective current $bold(J)$ in superconductors proportional to the potential $bold(A)$. This is the defining property of superconductors.#footnote[Following the London brothers.]

With the Lorenz gauge and assuming everything is static one can obtain#footnote[This is completely analogous to our derivation of the Yukawa potential.]
$
  (laplacian - (4 pi Q^2 n_Q)/(m_Q c^2) )bold(A) & = 0.
$
This coincides with the Proca equation of motion with
$
  mu^2 = (4 pi Q^2 n_Q)/(m_Q c^2),
$
and $J_alpha = 0$. The solution is easily seen to be
$
  bold(A) tilde e^(-mu x),
$
where $x$ is some coordinate normal to the superconductor surface.

The decay is determined by the London penetration depth
$
  lambda_L = sqrt((m_Q c^2)/(4 pi Q^2 n_Q)),
$
which is related to the effective photon mass
$
  m_gamma^"eff" = (hbar lambda_L)/c.
$
The idea of photons having an effective mass inside superconductors was motivated by the Meissner effect. Superconductivity occurs below some critical temperature, and Meissner observed that magnetic fields were "expelled" from the interior of the superconductor. Likewise, if a magnetic field is applied after a material becomes superconducting then this field'll only penetrate a small London depth $lambda_L$ into the superconductor.#footnote[The Meissner effect is usually demonstrated by magnets levitating above superconductors due to the pressure from this "expulsion" of fields.]

== Canonical stress tensor
The Hamiltonian for fields is the Hamiltonian density $cal(H)$ which is a funtional of fields $phi.alt_k (x)$ and their canonical momenta $pi_k^alpha (x)$ defined by
$
  pi_k^alpha = pdv(cal(L), (partial_alpha phi.alt_k (x))).
$
We can obtain $cal(H)$ by a Legendre transform as
$
  cal(H) = sum_k pi_k^0 dot(phi.alt)_k - cal(L),
$
which is unsatisfactory since we only consider $alpha = 0$.

We have#footnote[By definition!]
$
  H tilde integral dd(x, 3) cal(H),
$
and since $p^0 tilde H$ there should be three functionals $cal(P)_i$ satisfying
$
  p_i tilde integral dd(x, 3) cal(P)_i.
$
We'll assume the $cal(H)$ and $cal(P)_i$ are timelike components of four-currents satisfying
$
        partial_0 cal(H) + div bold(J)_cal(H) & = 0 \
  partial_0 cal(P)_i + div bold(J)_(cal(P)_i) & = 0,
$
as energy and momentum should be conserved.

Covariance of $p^alpha$ now heavily implies these four-currents mix under Lorentz transformations. Hence, they'll be components of a tensor $T^(alpha beta)$ with
$
  partial_alpha T^(alpha beta) = 0,
$
where $beta = 0dots, 3$ and
$
  T^(alpha 0) & tilde vecrow(cal(H), bold(J)_cal(H)) \
  T^(alpha i) & tilde vecrow(cal(P)_i, bold(J)_(cal(P)_i)).
$
This is realised by introducing the canonical stress tensor
$
  T^(alpha beta) = sum_k pdv(cal(L), (partial_alpha phi.alt_k)) partial^beta phi.alt_k - g^(alpha beta) cal(L),
$
which also follows immediately by Noether's theorem. Here,
$
  cal(H) tilde T^(00).
$

== Symmetric stress tensor
Poynting's theorem seems to imply
$
  partial_beta T^(alpha beta) =^? 0.
$
This requires $T^(alpha beta)$ is symmetric. However, this is generally not true with the above!

Consider the free Maxwell Lagrangian
$
  cal(L)_"EL"^"free" = - 1/(16 pi) F_(mu nu) F^(mu nu).
$
Here, the canonical stress tensor is
$
  T^(alpha beta) = -1/(4 pi) g^(alpha mu) F_(mu lambda) partial^beta A^lambda - g^(alpha beta) cal(L)_"EL"^"free".
$
This isn't symmetric
$
  T^(alpha beta) eq.not T^(beta alpha),
$
which is annoying.

One usually considers a symmetrised version of $T^(alpha beta)$
$
  Theta^(alpha beta) = 1/(4 pi) [g^(alpha mu) F_(mu lambda) F^(lambda beta) + 1/4 g^(alpha beta) F_(mu lambda) F^(mu lambda)],
$
which is the symmetric stress tensor. We explicitly have
$
  Theta^00 & = 1/(8 pi) (E^2 + B^2) tilde "energy density" \
  Theta^(0i) & = 1/(4 pi) (bold(E) times bold(B))_i tilde "Poynting's vector" \
  Theta^(i j) & = -1/(4 pi) [E_i E_j + B_i B_j - 1/2 delta_(i j) (E^2 + B^2)] tilde "Maxwell's stress tensor."
$
Hence, all components have nice physical meanings! We also have
$
  partial_alpha Theta^(alpha beta) = 0,
$
with $beta = 0$ being Poynting's theorem#footnote[These were both derived explicitly previously.]
$
  partial_alpha Theta^(alpha 0) = 1/c [pdv(u, t) + div bold(S)],
$
and $beta = i$ being conservation of momentum density
$
  partial_alpha Theta^(alpha i) &= 1/c^2 pdv(S_i, t) - sum_j pdv(T_(i j)^((M)), x_j).
$
This nicely shows several physical interpretations we've previously discussed. One being
$
  bold(S) tilde cal(P)_i "and" bold(J)_cal(H).
$

== On sources
Consider $J^alpha (x) eq.not 0$. Here, we'll have#footnote[This also follows from Noether's theorem.]
$
  partial_alpha Theta^(alpha beta) eq.not 0.
$
We'll instead find
$
  partial_alpha Theta^(alpha beta) = -1/c F^(beta lambda) J_lambda.
$
The RHS is called the Lorentz force density
$
  f^beta = 1/c F^(beta lambda) J_lambda.
$
This corresponds to the expression found by taking $J^alpha = q u^alpha$ in Lorentz' force law.

We can write
$
  - dv(P_"particles"^beta, t) &= - integral dd(x, 3) f^beta \
  &= integral dd(x, 3) partial_alpha Theta^(alpha beta) \
  &= integral dd(x, 3) (partial_0 Theta^(0 beta) + nabla_i Theta^(i beta)) \
  &=^"divergence" integral dd(x, 3) partial_0 Theta^(0 beta) \
  &= dv(P_"fields"^beta, t),
$
implying total four-momentum conservation
$
  integral dd(x, 3) (partial_alpha Theta^(alpha beta) + f^beta) = dv(, t) (P_"fields"^beta + P_"particles"^beta) = 0.
$

== The wave equation
Recall, in the Lorenz gauge#footnote[Consider Proca Lagrangian with $mu -> 0$.]
$
  square A^beta = (4 pi)/c J^beta
$
This is the generalisation of the Poisson equation of electrostatics. We've already solved this in terms of Green's functions previously.

We'll briefly repeat the analysis in a nicer way respecting covariance. We need a function $D(x,x')$ satisfying
$
  square_x D(x,x') = delta^((4)) (x-x').
$
The Green's function can only depend on $z = x - x'$
$
  D(x,x') = D(z).
$
Consider
$
  D(z) = 1/(2 pi)^4 integral dd(k, 4) tilde(D) (k) e^(-i k dot z),
$
implying
$
  tilde(D) = - 1/(k dot k),
$
and
$
  D(z) & = - 1/(2 pi)^4 integral dd(k, 4) e^(-i k dot z)/(k dot k) \
  & = - 1/(2 pi)^4 integral dd(k, 3) e^(i bold(k) dot bold(z)) integral_RR dd(k_0) e^(-i k_0 z_0)/(k_0^2 - bold(k)^2).
$
We see the $k_0$ integrand has poles when
$
  k_0 = plus.minus abs(bold(k)).
$

Consider the following contours

1. $Gamma = r$ where we "go above" both poles.

2. $Gamma = a$ where we "go below" both poles.

We'll always close our contours by semicircles $-> oo$

1. For $z_0 > 0$ we close in the lower half-plane so $e^(-i k_0 z_0)$ vanishes.

2. For $z_0 < 0$ we close in the upper half-plane so $e^(-i k_0 z_0)$ vanishes.

This immediately leads to
$
  D_r (z) = 0",  " z_0 < 0,
$
and by the Residue theorem for $z_0 > 0$ we find
$
  D_r (z) &= - 1/(2 pi)^4 integral dd(k, 3) e^(i bold(k) dot bold(z)) [- 2pi i sum Res (e^(-i k_0 z_0)/(k_0^2 - bold(k)^2))] \
  &= delta(z_0 - abs(bold(z)))/(4 pi abs(bold(z))).
$
Hence (for all $z_0$),
$
  D_r (x-x') = (theta(x_0 - x'_0))/(4 pi abs(bold(x)-bold(x)')) delta(x_0 - x'_0 - abs(bold(x)-bold(x)')) tilde G^((+)),
$
which is the retarded Green's function. This can also be written as
$
  D_r (x-x') = 1/(2 pi) theta(x_0-x'_0) delta((x-x')^2).
$
Likewise,
$
  D_a (x-x') = 1/(2 pi) theta(x'_0 - x_0) delta((x-x')^2) tilde G^((-)),
$
which is the advanced Green's function.

The potentials $A^alpha$ are then obtained by
$
  A^alpha (x) &= cases(display(A_"in"^alpha + (4 pi)/c integral dd(x', 4) D_r (x-x') J^alpha (x')), display(A_"out"^alpha + (4 pi)/c integral dd(x', 4) D_a (x-x') J^alpha (x'))),
$
where $A_"in"^alpha$ and $A_"out"^alpha$ are solutions to the homogeneous wave equation for early and late times. We can interpret $A_"in"^alpha$ as the "incoming" field ($x_0 -> -oo$) and $A_"out"^alpha$ as the "scattered" field ($x_0 -> +oo$). Hence, we can define the radiation field as their difference
$
  A_"rad"^alpha = (4 pi)/c integral dd(x', 4) D(x-x') J^alpha (x'),
$
where we've also defined the full propagator by
$
  D(z) = D_r (z) - D_a (z).
$
This represents the contribution to $A^alpha$ because of the sources localised between $x_0 = -oo$ and $x_0 = +oo$.
