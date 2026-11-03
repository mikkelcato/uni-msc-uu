#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Multipole radiation
== Localised oscillating source
Consider a time-dependent charge distribution of size $d$ localised in space. We'll assume the time-dependence is harmonic#footnote[We handle each Fourier mode independently.]
$
      rho(bold(x), t) & = rho(bold(x)) e^(-i omega t) \
  bold(J) (bold(x),t) & = bold(J) (bold(x)) e^(-i omega t).
$
This is completely general as more complicated time-dependencies can be constructed by superposition. The source is located in otherwise empty space.

Recall the potentials $Phi$ and $bold(A)$ are described by the wave equations#footnote[Here, we'll focus on $bold(A)$.]
$
      square Phi & = - rho/epsilon.alt_0 \
  square bold(A) & = - mu_0 bold(J),
$
in the Lorenz gauge. We've already shown the solution for $bold(A)$ is
$
  bold(A) (bold(x),t) &= mu_0/(4 pi) integral dd(x', 3) [bold(J) (bold(x)',t')]_"ret"/abs(bold(x)-bold(x)') \
  &=^"harmonic" underbracket([mu_0/(4 pi) integral dd(x', 3) (bold(J)(bold(x)'))/abs(bold(x)-bold(x)') e^(i k abs(bold(x)-bold(x)'))], bold(A) (bold(x))) e^(-i omega t),
$
where $k = omega\/c$. The fields outside the source ($rho = 0$ and $bold(J) = 0$) are then given by
$
  bold(H) & = 1/mu_0 curl bold(A) \
  bold(E) & =^"Amperé-Maxwell" i/k sqrt(mu_0/epsilon.alt_0) curl bold(H).
$
The equation for $bold(E)$ is funny here. We know Maxwell's equations are linear. This means any homogeneous (vacuum) solution can be added to an inhomogeneous solution (with sources)
$
  bold(E)_(rho, bold(J)) tilde bold(E)_(rho, bold(J)) + bold(E)_0.
$
These solutions are both valid. The $bold(E)_0$ would here describe some waves propagating in the region outside the source. This is problematic since our equation for $bold(E)$ would imply that $bold(E)_0$ is determined by $bold(A)$, and by extension $bold(J)$.

We also know that $bold(A)$ only knows about $bold(J)$, and by the continuity equation the time-derivative of $rho$. Hence, $bold(A)$ is "missing" information about the source. This is also reflected by $bold(E)$ depending on both $bold(A)$ and $Phi$ as
$
  bold(E) = - pdv(bold(A), t) - grad Phi.
$
Our equation above is missing the $-grad Phi$ contribution.

When saying our source is localised we mean
$
  d << r, lambda,
$
where $r$ is the distance from the source, and $lambda = 2pi\/k$ is the wavelength of radiation. We'll initially consider two regimes

1. The "near" zone $ r << lambda. $

2. The "far" zone $ r >> lambda. $

However, later we study solutions across the entire range of $lambda\/r$.

For $r << lambda$ we have $e^(i k abs(bold(x)-bold(x)')) tilde 1$ so
$
  bold(A) (bold(x)) &tilde.eq^"near" mu_0/(4 pi) integral dd(x', 3) (bold(J) (bold(x)'))/abs(bold(x)-bold(x)').
$
This shows the near fields becomes quasi-static.#footnote[Only having $tilde e^(-i omega t)$.] This happens because waves emitted with $tilde lambda$ and received by the observer don't have enough space to develop phase differences. All "electrodynamical" effects are therefore suppressed.

For $r >> lambda$ consider
$
  abs(bold(x)') <= d",  " r = abs(bold(x)),
$
implying with $d << r$
$
  abs(bold(x)') << abs(bold(x)).
$
We can then expand#footnote[This expansion actually holds everywhere! (when $d << lambda$ and $d << r$)] ($d << lambda$)
$
  e^(i k abs(bold(x)-bold(x)')) &= e^(i k r (1 - (bold(n) dot bold(x)')/r + dots.c)) \
  &tilde.eq^(d<<lambda "or" k bold(n) dot bold(x)' << 1) e^(i k r) underbracket(sum_(n>= 0) (-i k bold(n) dot bold(x)')^n/n!, "size effects"),
$
where $bold(n) = bold(x)\/r$. Here, $(k bold(n) dot bold(x)')^n$ corresponds to corrections which are small when the wavelength is large compared to the size of the source. With this expansion we have
$
  bold(A)(bold(x)) &tilde.eq^"far" mu_0/(4 pi) e^(i k r)/r sum_(n>=0) (- i k)^n/n! integral dd(x', 3) bold(J)(bold(x)') (bold(n) dot bold(x)')^n,
$
where $1\/abs(bold(x)-bold(x)') tilde.eq 1\/r$.

== Zeroth order
We've so far ignored $Phi$. We'll rectify this now. The solution for $Phi$ is
$
  Phi(bold(x), t) &= 1/(4 pi epsilon.alt_0) integral dd(x', 3) [rho(bold(x)', t')]_"ret"/abs(bold(x)-bold(x)') \
  &= [1/(4 pi epsilon.alt_0) integral dd(x', 3) (rho(bold(x)'))/abs(bold(x)-bold(x)') e^(i k abs(bold(x)-bold(x)'))] e^(-i omega t). \
$
Considering only the $0$th order contribution in $(bold(n) dot bold(x)')\/r$ we obtain
$
  Phi(bold(x), t) &tilde.eq^"ignoring higher order terms" [1/(4 pi epsilon.alt_0) integral dd(x', 3) (rho(bold(x)'))/r e^(i k r)] e^(- i omega t) \
  &eq 1/(4 pi epsilon.alt_0 r) integral dd(x', 3) rho(bold(x)', t- (k r)/omega) \
  &eq^"charge conservation" q/(4 pi epsilon.alt_0 r) \
  &eq Phi_"monopole"^((0)) (bold(x),t),
$
Hence, the electric monopole mode of $Phi$ is always static! This mode is missing when we consider $bold(E) tilde bold(A)$.

Likwise, for $bold(A)$ we find
$
  bold(A)^((0)) (bold(x),t) &tilde.eq mu_0/(4 pi) e^(i k r)/r integral dd(x', 3) bold(J)(bold(x)',t) \
  &eq^("i.b.p") - mu_0/(4 pi) e^(i k r)/r integral dd(x', 3) bold(x)' grad' dot bold(J)(bold(x)',t) \
  &eq^"continuity" mu_0/(4 pi) e^(i k r)/r integral dd(x', 3) bold(x)' pdv(rho(bold(x'), t), t) \
  &eq - (i mu_0 omega)/(4 pi) e^(-i (omega t - k r))/r underbracket(integral dd(x', 3) bold(x)' rho(bold(x)'), "dipole moment") \
  &eq [- (i mu_0 omega)/(4 pi) bold(p) e^(i k r)/r] e^(-i omega t).
$
Here, we've used
$
  [grad' dot (bold(x)' bold(J))]_i & = partial'_j (x'_i J_j) \
  &= underbracket((partial'_j x'_i) J_j, J_i) + x'_i underbracket((partial'_j J_j), grad' dot bold(J)),
$
implying
$
  grad' dot (bold(x)' bold(J)) = bold(J) + bold(x)' grad' dot bold(J),
$
or after integrating and applying the divergence theorem
$
  integral bold(J) dd(x', 3) &= -integral bold(x)' grad' dot bold(J) dd(x', 3) + underbracket(integral.cont (bold(x)' bold(J)) dot dd(bold(a)'), 0 "when localised" bold(J)) \ &= - integral bold(x)' grad' dot bold(J) dd(x', 3),
$
which is simply integration by parts. This $bold(A)$ is due to an oscillating electric dipole with dipole moment
$
  bold(p)(t) = bold(p) e^(-i omega t).
$
This can be seen by using $bold(J)(bold(x),t) = dot(bold(p))(t) delta^((3)) (bold(x))$ in our solution for $bold(A)$.

With $bold(A)$ we can compute $bold(H)$ and $bold(E)$. One eventually finds#footnote[Take $bold(p) = p bold(hat(z))$ and $bold(n) = bold(hat(r))$ while using spherical coordinates.]
$
  bold(H)_"el.dipole" (bold(x),t) &= [(c k^2)/(4 pi) (bold(n) times bold(p)) e^(i k r)/r (1 - 1/(i k r))] e^(-i omega t) \
  bold(E)_"el.dipole" (bold(x),t) &= 1/(4 pi epsilon.alt_0) [k^2 (bold(n) times bold(p)) times bold(n) e^(i k r)/r + (3 bold(n) (bold(n) dot bold(p))-bold(p)) (1/r^3 - (i k)/r^2) e^(i k r)] e^(-i omega t),
$
and as expected $bold(E)_"el.monopole"$ is clearly missing.

1. Consider $omega = 0$ ($k = 0$) $ bold(H)_"el.dipole" &= 0 \
  bold(E)_"el.dipole" &= (3 bold(n) (bold(n) dot bold(p))-bold(p))/(4 pi epsilon.alt_0 r^3). $ These correspond to the fields of a static dipole.

2. We see $bold(n) dot bold(H)_"el.dipole" = 0$ always. However, $bold(E)_"el.dipole"$ has both transverse ($tilde (bold(n) times bold(p)) times bold(n)$) and radial ($tilde bold(n)$) components. Therefore, the Poynting vector is non-zero, and energy will be radiated.

3. For $r << lambda$ we find $ bold(H)_"el.dipole" &tilde.eq^"near" i (k c)/(4 pi) (bold(n) times bold(p)) e^(-i omega t)/r^2 \
  bold(E)_"el.dipole" &tilde.eq^"near" (3 bold(n) (bold(n) dot bold(p))-bold(p))/(4 pi epsilon.alt_0) e^(-i omega t)/r^3. $ Here, $bold(E)_"el.dipole"$ corresponds to a quasi-static dipole, and $ bold(H)_"el.dipole" & tilde r/lambda bold(E)_"el.dipole", $ meaning $bold(E)_"el.dipole"$ completely dominates the near region.

  Taking $k -> 0$ we recover the static case, and $lambda -> oo$ extending the near region to infinity!


4. For $r >> lambda$ we find $ bold(H)_"el.dipole" &tilde.eq^"far" (c k^2)/(4 pi) (bold(n) times bold(p)) e^(i k r)/r e^(-i omega t) \
  bold(E)_"el.dipole" &tilde.eq^"far" k^2/(4 pi epsilon.alt_0) (bold(n) times bold(p)) times bold(n) e^(i k r)/r e^(-i omega t) \
  &= sqrt(mu_0/epsilon.alt_0) bold(H)_"el.dipole" times bold(n). $ Here, the fields both decay as $tilde 1\/r$ and are transverse to $bold(n)$.

Using the far fields we can compute the power radiated, corresponding to the flux of the time-averaged Poynting vector through a sphere of radius $r >> lambda$ (with $dd(a) = r^2 dd(Omega)$)
$
  dv(P_"el.dipole", Omega) &=r^2 expval(bold(S)) dot bold(n) \ &= 1/2 Re[r^2 bold(n) dot (bold(E) times bold(H)^*)] \
  &= sqrt(mu_0/epsilon.alt_0) (c^2 k^4)/(32 pi^2) abs((bold(n) times bold(p)) times bold(n))^2 \
  &= sqrt(mu_0/epsilon.alt_0) (c^2 k^4)/(32 pi^2) (abs(bold(p))^2 - abs(bold(n) dot bold(p))^2) \
  &=^(bold(p) = abs(bold(p)) bold(hat(z))) sqrt(mu_0/epsilon.alt_0) (c^2 k^4)/(32 pi^2) abs(bold(p))^2 sin^2 theta.
$
The total radiated power by an oscillating dipole is then
$
  P_"el.dipole" & = sqrt(mu_0/epsilon.alt_0) (c^2 k^4)/(12 pi) abs(bold(p))^2 tilde k^4 tilde omega^4.
$
This is the dominant mode of radiation when $omega$ is small. Here, $P_"el.dipole" tilde omega^4$ is essentially Rayleigh's law.

=== An example
Consider an antenna made of two linear conductors of length $d\/2$ placed along the $z$-axis. We'll take the current to be
$
  I(z,t) & = I_0 [1- (2 abs(z))/d] e^(-i omega t).
$
By the continuity equation (in $z$)
$
  pdv(rho, t) = - pdv(J_z, z),
$
or defining a "linear density" $rho_l = A rho$
$
  pdv(rho_l, t) & = - pdv(I, z) \
                & = ("sign of" z) (2 I_0)/d e^(-i omega t),
$
Then integrating we find
$
  rho_l (t) & = ("sign of" z) (2 i I_0)/(omega d) e^(-i omega t).
$
The dipole moment is then
$
  p_z (t) & = integral_(-d\/2)^(d\/2) z rho_l (z,t) dd(z) \
          & = (i I_0 d)/(2 omega) e^(-i omega t),
$
implying
$
  dv(P, Omega) &= sqrt(mu_0/epsilon.alt_0) (I_0^2 k^2 d^2)/(128 pi^2) sin^2 theta \
  P &= sqrt(mu_0/epsilon.alt_0) (I_0^2 k^2 d^2)/(48 pi).
$
Here, $P tilde omega^2$ since $bold(p) tilde 1\/omega$.

== First order
We'll now consider terms at first order in $d\/r$ and $d\/lambda$ in our expansion for $bold(A)$. Here, we ignore $Phi$ since the only mode not included in $bold(A)$ is the monopole mode which we have already covered.

Recall our expansion for $bold(A)$
$
  bold(A) tilde.eq mu_0/(4 pi) e^(i k r) sum_(n>= 0) (-i k)^n/n! integral dd(x', 3) (bold(J)(bold(x)'))/abs(bold(x)-bold(x)') (bold(n) dot bold(x)')^n.
$
When considering far fields we took $1\/abs(bold(x)-bold(x)') tilde.eq 1\/r$. We'll now expand this as
$
  1/abs(bold(x)-bold(x)') tilde.eq 1/r [1 + (bold(n) dot bold(x)')/r + dots.c].
$
Our expansion for $bold(A)$ is then
$
  bold(A) &tilde.eq mu_0/(4 pi) e^(i k r)/r sum_(n>= 0) (-i k)^n/n! integral dd(x', 3) [1 + (bold(n) dot bold(x)')/r + dots.c] bold(J)(bold(x)') (bold(n) dot bold(x)')^n.
$
$bold(A)^((1))$ then contains a term from $n = 0$ and the "usual" term from $n = 1$
$
  bold(A)^((1)) (bold(x)) &eq mu_0/(4 pi) e^(i k r)/r (1/r - i k) integral bold(J) (bold(x)') (bold(n) dot bold(x)') dd(x', 3) \
  &eq mu_0/(4 pi) e^(i k r)/r (1/r - i k) integral 1/2 [underbracket(bold(J) (bold(n) dot bold(x)') + bold(x)' (bold(n) dot bold(J)), "electric quadrupole") + underbracket((bold(x)' times bold(J)) times bold(n), "magnetic dipole")] dd(x', 3).
$
Consider the magnetic dipole piece
$
  bold(A)^((1))_"m.dipole" (bold(x)) &= mu_0/(4 pi) e^(i k r)/r (1/r - i k) integral 1/2 (bold(x)' times bold(J)) times bold(n) dd(x', 3) \
  &= (i mu_0 k)/(4 pi) (bold(n) times bold(m)) e^(i k r)/r (1-1/(i k r)),
$
where $bold(m)$ is the magnetic dipole moment. By noting $bold(A)^((1))_"m.dipole" tilde bold(H)_"el.dipole"$ with $bold(p) -> bold(m)\/c$ one can immediately find
$
  bold(H)_"m.dipole" &= 1/(4 pi) [k^2 (bold(n)times bold(m)) times bold(n) e^(i k r)/r + [3 bold(n) (bold(n) dot bold(m))- bold(m)] (1/r^3 - (i k)/r^2) e^(i k r)] e^(-i omega t) \
  bold(E)_"m.dipole" &= [- sqrt(mu_0/epsilon.alt_0) k^2/(4 pi) (bold(n) times bold(m)) e^(i k r)/r (1 - 1/(i k r))] e^(-i omega t)
$
These are the fields of an oscillating magnetic dipole with
$
  bold(m)(t) = bold(m) e^(-i omega t).
$

1. For $r << lambda$ we find $ bold(H)_"m.dipole" &tilde.eq^"near" (3 bold(n) (bold(n) dot bold(m))- bold(m))/(4 pi r^3) e^(-i omega t) \
  bold(E)_"m.dipole" &tilde.eq^"near" i sqrt(mu_0/epsilon.alt_0) k/(4 pi) (bold(n) times bold(m)) e^(-i omega t)/r^2. $ Here, $bold(H)_"m.dipole"$ corresponds to a quasi-static dipole, and completely dominates the near region.

2. For $r >> lambda$ we find $ bold(H)_"m.dipole" &tilde.eq^"far" k^2/(4 pi) (bold(n) times bold(m)) times bold(n) e^(i k r)/r e^(-i omega t) \
  bold(E)_"m.dipole" &tilde.eq^"far" - sqrt(mu_0/epsilon.alt_0) k^2/(4 pi) (bold(n) times bold(m)) e^(i k r)/r e^(-i omega t) $ Here, the fields both decay as $tilde 1\/r$ and are transverse to $bold(n)$. However, the polarisation is differs as compared to the electric dipole.

Clearly many things are analogous between the electric- and magnetic dipoles.

Consider the electric quadrupole piece
$
  bold(A)^((1))_"el.quadrupole" (bold(x)) &eq (mu_0)/(4 pi) e^(i k r)/r (1/r - i k) integral 1/2 [bold(J) (bold(n) dot bold(x)') + bold(x)' (bold(n) dot bold(J))] dd(x', 3) \
  &eq^"i.b.p" (i mu_0 k)/(4 pi) e^(i k r)/r (1 - 1/(i k r)) integral 1/2 (div bold(J)) bold(x)' (bold(n) dot bold(x)') dd(x', 3) \
  &eq^"continuity" -(mu_0 c k^2)/(8 pi) e^(i k r)/r (1 - 1/(i k r)) integral rho(bold(x)') bold(x)' (bold(n) dot bold(x)') dd(x', 3)
$
We'll only consider the far region where we can approximate
$
  curl bold(A)^((1))_"el.quadrupole" &=^"far" i k bold(n) times bold(A)^((1))_"el.quadrupole",
$
since all other terms vanish are dominated. Hence,
$
  bold(H)^((1))_"el.quadrupole" &tilde.eq^"far" (i k)/mu_0 bold(n) times bold(A)^((1))_"el.quadrupole" \
  bold(E)^((1))_"el.quadrupole" &tilde.eq^"far" (i k)/sqrt(mu_0 epsilon.alt_0) [bold(n) times bold(A)^((1))_"el.quadrupole"] times bold(n).
$
We find
$
  bold(H)^((1))_"el.quadrupole" &tilde.eq^"far" - (i c k^3)/(8 pi) e^(i k r)/r integral rho(bold(x)') (bold(n) times bold(x)') (bold(n) dot bold(x)') dd(x', 3) \
  &tilde.eq - (i c k^3)/(24 pi) e^(i k r)/r bold(n) times bold(Q)(bold(n)),
$
Here, we've used
$
  bold(n) times integral bold(x)' (bold(n) dot bold(x)') rho(bold(x)') dd(x', 3) = 1/3 bold(n) times bold(Q)(bold(n)),
$
where $bold(Q)(bold(n))$ is defined by
$
  [bold(Q)(bold(n))]_alpha = Q_(alpha beta) n_beta,
$
with $Q_(alpha beta)$ being the electric quadrupole tensor
$
  Q_(alpha beta) &= integral (3 x_alpha x_beta - r^2 delta_(alpha beta)) rho(bold(x)) dd(x, 3).
$
Now, one can show the radiated power is
$
  dv(P_"el.quadrupole", Omega) &= sqrt(mu_0/epsilon.alt_0) (c^2 k^6)/(1152 pi^2) abs((bold(n) times bold(Q)(bold(n)))times bold(n))^2 \
  P_"el.quadrupole" &= sqrt(mu_0/epsilon.alt_0) (c^2 k^6)/(1440pi) sum_(alpha, beta) abs(Q_(alpha beta))^2.
$
Here, $P_"el.quadrupole" tilde omega^6$.

