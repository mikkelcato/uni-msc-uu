#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Reformulating electrodynamics
== Maxwell's equations
We're now able to "repackage" everything we've done so far in terms of various tensors:

1. The sources are components of the four-current $J^alpha$ $ J^alpha = (c rho, bold(J)). $ These being in the same object is expected.

2. The scalar- and vector potentials are components of the four-potential $A^alpha$ $ A^alpha = (Phi, bold(A)) $

3. All the fields are components of an antisymmetric tensor, the Faraday#footnote[Or field strength.] tensor $F^(alpha beta)$ defined by $ F^(alpha beta) = partial^alpha A^beta- partial^beta A^alpha, $ which ensures gauge invariance. Writing $F^(alpha beta)$ explicitly we have $ F^(alpha beta) = mat(0, -E_x, -E_y, -E_z; E_x, 0, - B_z, B_y; E_y, B_z, 0, - B_x; E_z, - B_y, B_x, 0). $

4. The dual tensor $tilde(F)^(alpha beta)$ also contains the fields $ tilde(F)^(alpha beta) = epsilon.alt^(alpha beta delta gamma) F_(delta gamma). $ Here, this corresponds to $bold(E) -> bold(B)$ and $bold(B) -> - bold(E)$.

All our laws of electrodynamics can now be written covariantly. Consider
$
  partial_alpha J^alpha & = 0 tilde "continuity" \
         square A^alpha & = (4 pi)/c J^alpha tilde "wave equation" \
  partial_alpha A^alpha & = 0 tilde "Lorenz gauge" \
$
Maxwell's equations become especially simple#footnote[This tells us the laws of electrodynamics are consistent with relativity! We'll derive these cleanly using the Maxwell action shortly.]
$
         partial_alpha F^(alpha beta) & = (4 pi)/c J^beta \
  partial_alpha tilde(F)^(alpha beta) & = 0,
$
and the Lorentz force becomes
$
  dv(p^alpha, tau) & = q/c F^(alpha beta) u_beta.
$
The macroscopic Maxwell's equations can similarly be written covariantly by defining a new "Faraday" tensor $G^(alpha beta)$ with components $bold(D)$ and $bold(H)$. Then#footnote[These hold in the rest frame of the medium.]
$
         partial_alpha G^(alpha beta) & = (4 pi)/c J^beta \
  partial_alpha tilde(F)^(alpha beta) & = 0.
$
This implies the polarisation and magnetisation $bold(P)$ and $bold(M)$ also belong to some rank $(2,0)$ tensor.

== Transformation of the fields
Finding how our fields will transform is simple since we know the Faraday tensor transforms as
$
  F'^(alpha beta) = tensor(Lambda, alpha, -mu) tensor(Lambda, beta, -nu) F^(mu nu).
$
One eventually finds the following transformation laws for $bold(E)$ and $bold(B)$#footnote[The inverse transforms are obtained by $bold(beta) -> - bold(beta).$]
$
  bold(E)' &= gamma(bold(E) + bold(beta) times bold(B)) - gamma^2/(gamma + 1) bold(beta) (bold(beta) dot bold(E)) \
  bold(B)' &= gamma (bold(B) - bold(beta) times bold(E)) - gamma^2/(gamma+1) bold(beta) (bold(beta) dot bold(B)),
$
where $bold(E)'$ and $bold(B)'$ are the fields in a frame $K'$ moving with velocity $bold(v)$ relative to $K$.

As an example we'll consider a charged particle at rest in $K$. Here,
$
  bold(E) & = q/(4 pi epsilon.alt_0) bold(r)/r^3",  " bold(B) = 0.
$
An observer in $K'$ sees this particle moving with velocity $-bold(v)$.

1. There'll be a non-trivial $bold(B)'$ field $ bold(B)' & = - gamma bold(beta) times bold(E) \
           & = -gamma q/c (bold(v) times bold(r))/r^3, $ which is similar to Biot-Savart's law! However, there is an additional factor $gamma$.

2. The field $bold(E)'$ is no longer spherically symmetric $ bold(E)' &= gamma bold(E) - gamma^2/(gamma+1) bold(beta) (bold(beta) dot bold(E)). $ Here, $bold(beta)$ acts to "squeeze" the field along the direction of motion.

#pagebreak()
= Relativistic dynamics
We'll now try to describe electrodynamics in the relativistic regime. Whether we're in this regime depends on the charge to mass ratio
$
  "speed" tilde q/m.
$
This number is typically extremely small when considering materials. However, when considering single particles this number can become large. Hence, the dynamics of elementary particles usually lies in the relativistic regime
$
  beta gt.tilde 0.1.
$

== The Lagrangian formalism
Recall, for a particle of charge $e$ and mass $m$ the equation of motion is
$
  dv(p^alpha, tau) = q/c F^(alpha beta) u_beta.
$
This equation can be obtained from the Euler-Lagrange equations with an appropriate Lagrangian
$
  L = L[q_i (t), dot(q)_i (t), t],
$
where $q_i (t)$ are some generalised coordinates. We'll use coordinates $(t, bold(x))$ in the frame $K$.

Here, the equation of motion isn't "invariant" even though the form of the equation is. However, the action
$
  S = integral_(t_1)^(t_2) L dd(t),
$
needs to be! Otherwise, our equations of motion would change "shape".

By the principle of least action one finds#footnote[Assuming the laws of nature are the same in all frames implies the trajectory followed by some particle is the same in all frames. This trajectory is described by the Euler-Lagrange equations, which follow by supposing the trajectory minimises the action. Hence, there should be a unique minimum and a unique action.]
$
  dv(, t) (pdv(L, dot(q)_i)) - pdv(L, q_i) = 0,
$
which are the Euler-Lagrange equations.

We'll rewrite the action as
$
  S & = integral_(t_1)^(t_2) L dd(t) \
    & = integral_(tau_1)^(tau_2) gamma L dd(tau).
$
Here, $S$ and $dd(tau)$ are invariant implying
$
  gamma L,
$
is invariant!

We'll now try to determine the Lagrangian for a single free particle. This is simply done by considering the simplest non-trivial scalar
$
  p_alpha p^alpha = (m c)^2,
$
with an additional factor of $c^2$
$
  p_alpha p^alpha c^2 = m^2 c^4 tilde E^2.
$
Hence, we'll guess a Lagrangian of the form
$
  L_"free" & = - (m c^2)/gamma \
           & = - m c^2 sqrt(1 - u^2/c^2).
$
By the Euler-Lagrange equations we find
$
  dv(, t) (gamma m bold(u)) = 0,
$
which generalises Newton's second law.

We'll now consider the presence of some fields. Here, the Lagrangian is modified by additional potential energy terms#footnote[This isn't gauge invariant! However, the shift is by a total derivative which doesn't change our equations of motion.]
$
  L = -(m c^2)/gamma + underbracket(e/c bold(u) dot bold(A) - e Phi, 1/gamma J_alpha A^alpha),
$
where we've simply added the scalar $J_alpha A^alpha$ scaled by $gamma$. The Euler-Lagrange equations applied to this guy will give the Lorentz force as written above.

== The Hamiltonian formalism
We'll define the canonical momentum by
$
  P_i = pdv(L, u_i),
$
implying
$
  bold(P) = bold(p) + e/c bold(A),
$
where $bold(p) = gamma m bold(u)$.

Our Hamiltonian is then obtained by a Legendre transform
$
  H & = bold(P) dot bold(u) - L \
    & = sqrt((c bold(P) - e bold(A))^2 + m^2 c^4) + e Phi,
$
or
$
  (H - e Phi)^2 - (c bold(P) - e bold(A))^2 = (m c^2)^2.
$
We'll now define the total four-momentum $P^alpha = (H\/c, bold(P))$ and write#footnote[We see the Hamiltonian transforms as the time-components of a four-vector. This'll be related to the notion of conservation laws.]
$
  (P^alpha - e/c A^alpha) (P_alpha - e/c A_alpha) = (m c)^2.
$
Hence,
$
  p^alpha = P^alpha - e/c A^alpha.
$

== Charged particle in a uniform static $bold(B)$
Consider a uniform and static field $bold(B)$.

We'll assume $bold(E) = 0$ in the lab frame $K$. This implies energy is conserved
$
  dv(E, t) = 0,
$
and
$
  E = gamma m c^2.
$
This implies
$
  dv(gamma, t) = 0,
$
and
$
  dv(bold(p), t) = gamma m dv(bold(v), t).
$
This allows us to rewrite the spatial parts of the Lorentz force
$
  dv(bold(v), t) & = e/(gamma m c) bold(v) times bold(B) \
                 & = omega_B bold(v) times bold(epsilon.alt)_3,
$
with $bold(epsilon.alt)_3$ being parallel to $bold(B)$ and $omega_B$ is the precession frequency#footnote[Here, $E$ is the energy!]
$
  omega_B = (e c B)/E.
$
This tells us the acceleration of the particle due to the Lorentz force! The equation can be solved as#footnote[Consider $bold(v) = v_parallel bold(epsilon.alt)_3 + bold(v)_perp$ and $bold(v)_perp = v_1 bold(epsilon.alt)_1 + v_2 bold(epsilon.alt)_2$.]
$
  bold(v) = v_parallel bold(epsilon.alt)_3 + underbracket(omega_B (c p_perp)/(e B), v_perp) (bold(epsilon.alt)_1 - i bold(epsilon.alt)_2) e^(-i omega_B t),
$
where $bold(epsilon.alt)_(1,2)$ complete the orthonormal basis, and $parallel,perp$ are defined relative to $bold(B)$.

This also gives the trajectory
$
  bold(x) = bold(x)_0 + v_parallel t bold(epsilon.alt)_3 + i underbracket((c p_perp)/(e B), r_"helix") (bold(epsilon.alt)_1 - i bold(epsilon.alt)_2) e^(-i omega_B t),
$
which describes the usual helical motion of charged particles.

== Charged particle in perpendicular $bold(E)$ and $bold(B)$
Consider both $bold(E)$ and $bold(B)$ non-zero in the lab frame $K$. We'll assume $bold(E) dot bold(B) = 0$.

We'll switch to a frame $K'$ moving with velocity $bold(u)$ relative to $K$. We choose
$
  bold(u) = c/B^2 bold(E) times bold(B)",  " beta = E/B,
$
implying
$
  bold(E)' = 0",  " bold(B)' = bold(B)/gamma.
$
This is then exactly the situation we considered in the previous section, and the motion in $K'$ will be helical along $bold(B)$. However, the field $bold(B)'$ is weakened by $gamma$ implying $r_"helix"$ will be larger by $gamma$.

Within the lab frame $K$ the motion is still helical along $bold(B)$. However, there'll be an additional drift by $bold(u)$ in the direction perpendicular to $bold(E)$ and $bold(B)$. Hence, $bold(u)$ is called the drift velocity.

== Magnetic mirrors
Consider a charged particle in a uniform and static field $bold(B)$. An integral of motion#footnote[i.e. a function which remains constant along the trajectory under adiabatic changes.] is the generalised angular momentum
$
  J = integral.cont bold(P)_perp dot dd(bold(l)),
$
where $integral.cont$ refers to integration along a revolution of the helix, and $bold(P)_perp$ is the spatial component of $P^alpha$ perpendicular to $bold(B)$.

We'll compute this guy
$
  J &= integral.cont gamma m bold(v)_perp dot dd(bold(l)) + e/c integral.cont bold(A) dot dd(bold(l)) \
  &= integral.cont gamma m omega_B r_"helix"^2 dd(theta) + e/c integral_S bold(B) dot bold(n) dd(a) \
  &= 2 pi gamma m omega_B r_"helix"^2 - e/c B pi r^2_"helix" \
  &= e/c B pi r_"helix"^2,
$
where we've used $bold(v)_perp dot dd(bold(l)) = v_perp dd(l)$ and used $bold(n)$ is antiparallel to $bold(B)$. We see
$
  J tilde phi_"loop" (B).
$
This means changing $B$ adiabatically requires a corresponding change of $r_"helix"$.

Consider a particle with helical motion along $bold(hat(z))$ and assume
$
  v(z=0) = v_0.
$
Recall, $bold(E) = 0$ implying
$
  dv(abs(bold(u)), t) =0,
$
and
$
  v(z>0) = v_0.
$
The velocity can be written as
$
  v_0^2 = v_parallel^2 + v_perp^2,
$
and $v_perp$ determines $r_"helix"$
$
  r_"helix" tilde v_perp/B
$
By invariance of $J$ we find
$
  B r_"helix"^2 = B_0 r_("helix", 0)^2,
$
implying
$
  v_perp^2/B = v_(0,perp)^2/B_0,
$
and
$
  v_parallel^2 = v_0^2 - v_(perp,0)^2 B(z)/B_0.
$
This can vanish! However, $v_parallel^2$ is always positive and when $v_parallel^2$ would become negative the particle "reflects" when
$
  B = v_0^2/v_(perp,0)^2 B_0.
$
This leads to charged particles being "trapped" in regions with weaker fields.
