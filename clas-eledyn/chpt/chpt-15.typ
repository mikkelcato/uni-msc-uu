#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Long wavelength scattering
== Generalities
Consider scattering of waves with wavelength $lambda$ off some dielectric with size $d$. We'll assume
$
  lambda >> d.
$
Under this assumption our fields are spatially homogeneous as seen from the scattering centre. Our fields will have some non-trivial time-dependence.

Consider an incoming plane wave with polarisation $bold(epsilon.alt)_0$ propagating along $bold(n)_0$ in a medium with $epsilon.alt\/epsilon.alt_0, mu\/mu_0 = 1$. Hence,
$
  bold(E)_i (bold(x)) & = bold(epsilon.alt)_0 E_0 e^(i k bold(n)_0 dot bold(x)) \
  bold(H)_i (bold(x)) & = sqrt(epsilon.alt_0/mu_0) bold(n)_0 times bold(E)_i,
$
where we ignore $tilde e^(-i omega t)$.

1. When the fields in the wave begin interacting with the scattering centre, they'll induce a rearrangement of charges $rho$ and currents $bold(J)$. This response can be organised into oscillating multipoles, which will radiate as some scattered wave.

2. We've seen the power of $l$-modes grows as $ P tilde omega^(2+2l). $ We're working with small $omega$ $ omega = v/lambda << v/d, $ implying the radiation will be dominated by dipoles ($l = 1$).

3. Recall, the monopole mode ($l = 0$) is static and emits no radiation. Otherwise, this mode would dominate our dipoles.

== Dipole scattering
We'd like a relation between incoming ($bold(n)_0, bold(epsilon.alt)_0$) and emitted ($bold(n), bold(epsilon.alt)$) radiation.

Suppose $bold(p)$ and $bold(m)$ are the induced oscillating dipole moments in the scatterer. These should depend on $bold(n)_0$ and $bold(epsilon.alt)_0$. Recall, in the far region ($r >> lambda$) we'll have
$
  bold(E)_"scatter" &tilde.eq k^2/(4 pi epsilon.alt_0) e^(i k r)/r [underbracket((bold(n) times bold(p)) times bold(n), "el.dipole") - underbracket(1/c bold(n) times bold(m), "m.dipole")] \
  bold(B)_"scatter" &tilde.eq sqrt(epsilon.alt_0/mu_0) bold(n) times bold(E)_"scatter".
$
These waves are emitted in all directions. However, the intensity depends on $bold(n)$. This notion is captured in the differential cross section#footnote[Here, $expval(bold(S)) dot bold(n) tilde abs(bold(epsilon.alt)^* dot bold(E))^2$ is the intensity with polarisation $bold(epsilon.alt)$.]
$
  dv(sigma, Omega) (bold(n), bold(epsilon.alt); bold(n)_0, bold(epsilon.alt)_0) &= r^2 [(expval(bold(S)_"scatter") dot bold(n))/(expval(bold(S)_i) dot bold(n)_0)] \
  &= r^2 abs(bold(epsilon.alt)^* dot bold(E)_"scatter")^2/abs(bold(epsilon.alt)_0^* dot bold(E)_i)^2 \
  &= k^4/(4 pi epsilon.alt_0 E_0)^2 abs(bold(epsilon.alt)^* dot bold(p) + 1/c (bold(n) times bold(epsilon.alt)^*) dot bold(m))^2.
$

1. Here, we need specific $bold(n)_0, bold(n)$ and $bold(epsilon.alt)_0, bold(epsilon.alt)$ to determine the angular distribution.

2. We'll always have $ dv(sigma, Omega) tilde omega^4, $ which is Rayleigh's law proper.

To proceed we need $bold(p)$ and $bold(m)$, which depend on the scatterer in consideration.

== Small dielectric sphere
Consider a small dielectric sphere of radius $a$ and with $mu\/mu_0 = 1$. We'll immerse this sphere in our oscillating fields inducing
$
  bold(p) &= 4 pi epsilon.alt_0 ((epsilon.alt\/epsilon.alt_0-1)/(epsilon.alt\/epsilon.alt_0+2)) a^3 bold(epsilon.alt)_0 E_0 \
  bold(m) &= bold(0).
$
This'll then give
$
  dv(sigma, Omega) &= k^4 a^6 abs((epsilon.alt\/epsilon.alt_0 - 1)/(epsilon.alt\/epsilon.alt_0 + 2))^2 abs(bold(epsilon.alt)^* dot bold(epsilon.alt)_0)^2.
$

1. The polarisation isn't generally preserved $ bold(E)_"scatter" tilde bold(epsilon.alt)_0 - bold(n) (bold(n) dot bold(epsilon.alt)_0) tilde bold(epsilon.alt). $

2. The dipole has $bold(p) tilde bold(epsilon.alt)_0$, while the field $bold(E)_"scatter"$ is linearly polarised in the $bold(n) bold(epsilon.alt)_0$-plane.

3. The angular distributions doesn't depend explicitly on $bold(n)$. However, dependence on $bold(n)$ is clear through $bold(n) dot bold(epsilon.alt) = 0$.

4. Whenever $bold(n) tilde bold(epsilon.alt)_0$ (i.e. $bold(n) dot bold(n)_0 = 0$) we have $bold(epsilon.alt) dot bold(epsilon.alt)_0 = 0$ and the scattering cross section vanishes. This implies the existence of "dark spots".

We'll consider a scattered wave with $bold(n)$. We'd like a basis for $bold(epsilon.alt)$. The scattering plane is defined as the plane spanned by $bold(n)_0$ and $bold(n)$. We'll define two basis vectors with respect to this plane as
$
  bold(epsilon.alt)_perp &= (bold(n) times bold(n)_0)/abs(bold(n) times bold(n)_0) \
  bold(epsilon.alt)_parallel &tilde bold(epsilon.alt)_perp times bold(n) \ & = (bold(n)_0 - (bold(n) dot bold(n)_0) bold(n))/abs(bold(n)_0 - (bold(n) dot bold(n)_0) bold(n)), \
$
or with $bold(n) dot bold(n)_0 = cos theta$
$
      bold(epsilon.alt)_perp & = (bold(n) times bold(n)_0)/(sin theta) \
  bold(epsilon.alt)_parallel & = (bold(n)_0 - cos theta bold(n))/(sin theta).
$
Hence, $(bold(epsilon.alt)_perp, bold(epsilon.alt)_parallel, bold(n))$ is one basis where $bold(epsilon.alt)_perp$ is perpendicular to the scattering plane, and $bold(epsilon.alt)_parallel$ lies in the scattering plane.

Likewise, we'll have a basis $(bold(epsilon.alt)_perp, bold(epsilon.alt)_(0,parallel), bold(n)_0)$ where
$
  bold(epsilon.alt)_(0, parallel) & tilde bold(epsilon.alt)_perp times bold(n)_0 \
  & = (bold(n) - cos theta bold(n)_0)/(sin theta).
$

=== Unpolarised beam
When the incoming wave is unpolarised we need to average over all $bold(epsilon.alt)_0$. We'll choose
$
  bold(n)_0 = bold(hat(z)),
$
and pick a polarisation basis $(bold(hat(x)), bold(hat(y)))$. All $bold(epsilon.alt)_0$ can then be written as
$
  bold(epsilon.alt)_0 = cos phi.alt bold(hat(x)) + sin phi.alt bold(hat(y)),
$
and when averaging over $phi.alt$ we'll assume these angles are uniformly distributed.

Consider
$
  bold(n) = cos theta bold(hat(z)) + sin theta bold(hat(x)),
$
satisfying $bold(n) dot bold(n)_0 = cos theta$. We find
$
      bold(epsilon.alt)_perp & = - bold(hat(y)) \
  bold(epsilon.alt)_parallel & = sin theta bold(hat(z)) - cos theta bold(hat(x)).
$
All $bold(epsilon.alt)$ can then be written as
$
  bold(epsilon.alt) &= cos alpha bold(epsilon.alt)_parallel + sin alpha bold(epsilon.alt)_perp,
$
with $alpha$ measuring the angle between $bold(epsilon.alt)$ and the scattering plane.

Consider $alpha = 0$ ($bold(epsilon.alt) tilde bold(epsilon.alt)_parallel$)
$
  expval(dv(sigma_parallel, Omega))_phi.alt &= (k^4 a^6)/2 abs((epsilon.alt\/epsilon.alt_0 - 1)/(epsilon.alt\/epsilon.alt_0 + 2))^2 cos^2 theta,
$
and similarly consider $alpha = pi\/2$ ($bold(epsilon.alt) tilde bold(epsilon.alt)_perp$)
$
  expval(dv(sigma_perp, Omega))_phi.alt &= (k^4 a^6)/2 abs((epsilon.alt\/epsilon.alt_0 - 1)/(epsilon.alt\/epsilon.alt_0 + 2))^2.
$

1. These only depend on the scattering direction, and by extension $theta$.

2. The scattered radiation is linearly polarised normal to the scattering plane when $theta = pi\/2$.

Their sum will be the total cross section
$
  expval(dv(sigma, Omega))_phi.alt &= k^4 a^6 abs((epsilon.alt\/epsilon.alt_0 - 1)/(epsilon.alt\/epsilon.alt_0 + 2))^2 sum_(parallel, perp) abs(bold(epsilon.alt)_(parallel, perp)^* dot bold(epsilon.alt)_0)^2 \ &= k^4 a^6 abs((epsilon.alt\/epsilon.alt_0 - 1)/(epsilon.alt\/epsilon.alt_0 + 2))^2 (1 + cos^2 theta)/2.
$
We can also define the polarisation function
$
  Pi(theta) &= (dv(sigma_perp, Omega) - dv(sigma_parallel, Omega))/(dv(sigma_perp, Omega) + dv(sigma_parallel, Omega)) \
  &= (sin^2 theta)/(1 + cos^2 theta).
$
This is a measure of "equality" between the polarisation channels.

1. $Pi(theta) = 0$ means the normal and parallel channels are of equal size.

2. $Pi(theta) = plus.minus 1$ means the scattered radiation is linearly polarised along either the normal or parallel direction of the scattering plane.

== Small conducting sphere
Consider a small conducting sphere of radius $a$. Here, we'll have#footnote[Write $bold(A)_"background" + bold(A)_"dipole"$ and compare with $E_theta (a) =^! 0$ and $B_r (a) =^! 0$.]
$
  bold(p) & = 4 pi epsilon.alt_0 a^3 bold(E)_i \
  bold(m) & = - 2 pi a^3 bold(H)_i,
$
implying
$
  dv(sigma, Omega) &= k^4 a^6 abs(bold(epsilon.alt)^* dot bold(epsilon.alt)_0 - 1/2 (bold(n) times bold(epsilon.alt)^*) dot (bold(n)_0 times bold(epsilon.alt)_0))^2.
$

=== Unpolarised beam
When the incoming wave is unpolarised we find
$
  expval(dv(sigma_parallel, Omega))_phi.alt & = (k^4 a^6)/2 abs(cos theta - 1/2)^2 \
  expval(dv(sigma_perp, Omega))_phi.alt & = (k^4 a^6)/2 abs(1- 1/2 cos theta)^2,
$
and
$
  expval(dv(sigma, Omega))_phi.alt = k^4 a^6 [5/8 (1 + cos^2 theta) - cos theta],
$
implying maximal intensity occurs when $theta = - pi$.

The polarisation function is
$
  Pi(theta) = (3 sin^2 theta)/(5(1+cos^2 theta)-8 cos theta),
$
and $Pi=1$ when $theta = pi\/3$.

== Multiple scatterers
Considering a system of multiple scatterers in positions $bold(x)_j$ each will contribute dipole fields $bold(E)_"scatter"^((j))$ and $bold(B)_"scatter"^((j))$. Here, the fields are added linearly. This implies the cross section will contain crossterms because $tilde abs("fields")^2$. This leads to interference patterns.

Here, $bold(E)_"scatter"^((j))$ is given by
$
  bold(E)_"scatter"^((j)) tilde.eq k^2/(4 pi epsilon.alt_0) e^(i k abs(bold(x)-bold(x)_j))/abs(bold(x)-bold(x)_j) [(bold(n)_j times bold(p)_j) times bold(n)_j - 1/c bold(n)_j times bold(m)_j],
$
with
$
  bold(n) = (bold(x)-bold(x)_j)/abs(bold(x)-bold(x)_j).
$
Taking $r >> abs(bold(x)_j)$
$
  abs(bold(x)-bold(x)_j) &tilde.eq r - bold(n) dot bold(x)_j",  " bold(n)_j tilde.eq bold(n),
$
and
$
  bold(E)_"scatter"^((j)) &tilde.eq k^2/(4 pi epsilon.alt_0) e^(i k r)/r e^(-i k bold(n) dot bold(x)_j) [(bold(n) times bold(p)_j) times bold(n) - 1/c bold(n) times bold(m)_j].
$
Likewise,
$
  bold(E)_i^((j)) & = bold(epsilon.alt)_0 E_0 e^(i k bold(n)_0 dot bold(x)_j).
$
We'll assume linear response
$
  bold(p)_j & = bold(p)_j^((0)) e^(i k bold(n)_0 dot bold(x)_j) \
  bold(m)_j & = bold(m)_j^((0)) e^(i k bold(n)_0 dot bold(x)_j),
$
and identical scatterers $bold(p)_j^((0)) = bold(p)$ and $bold(m)_j^((0)) = bold(m)$ for all $j$. Hence,
$
  dv(sigma, Omega) &= k^4/(4 pi epsilon.alt_0 E_0)^2 abs(bold(epsilon.alt)^* dot bold(p) + 1/c (bold(n) times bold(epsilon.alt)^*) dot bold(m))^2 underbracket(abs(sum_j e^(i k (bold(n)_0 - bold(n)) dot bold(x)_j))^2, scr(F) (bold(n)_0-bold(n))),
$
where $scr(F)(bold(q))$ is called the form factor, and
$
  bold(q) = k bold(n)_0 - k bold(n).
$

1. Suppose the $bold(x)_j$ are randomly distributed. We'll expand $ scr(F) & = abs(sum_j e^(i k (bold(n)_0 - bold(n)) dot bold(x)_j))^2 \
  & = sum_(j, m) e^(i bold(q) dot (bold(x)_j - bold(x)_m)) \
  &= sum_(j = m) e^(i bold(q) dot (bold(x)_j - bold(x)_m)) + sum_(j eq.not m) e^(i bold(q) dot (bold(x)_j- bold(x)_m)) \
  &= N + sum_(j eq.not m) e^(i bold(q) dot (bold(x)_j - bold(x)_m)) \
  &= N + sum_(j < m) [e^(i bold(q) dot (bold(x)_j - bold(x)_m)) + e^(-i bold(q) dot (bold(x)_j - bold(x)_m))] \
  &= N + 2 sum_(j < m) cos(bold(q) dot (bold(x)_j - bold(x)_m)) $ Here, the second term dies after averaging, and $ expval(scr(F)) = N. $

2. Suppose the $bold(x)_j$ are in some regular lattice $bold(x)_j = n_1 bold(a)_1 + n_2 bold(a)_2 + n_3 bold(a)_3$ of spacing $a$. We'll expand $ sum_j e^(-i bold(q) dot bold(x)_j) &= sum_(n_1, n_2, n_3) e^(-i bold(q) dot (n_1 bold(a)_1 + dots.c)) \
  &= [sum_n_1 e^(-i n_1 bold(q) dot bold(a)_1) ] times dots.c \
  &=^"large lattice" (2 pi)^3 sum_(n_1,n_2,n_3) delta(bold(q) dot bold(a)_1 - 2 pi h) times dots.c \
  &= (2 pi)^3/V_c sum_bold(G) delta^((3)) (bold(q) - bold(G)). $ Here, we've defined some $bold(b)_i$ by $ bold(a)_i dot bold(b)_j = 2 pi delta_(i j), $ and $ bold(G) = h bold(b)_1 + k bold(b)_2 + l bold(b)_3. $ This expression shows $scr(F)(bold(q))$ is peaked whenever $bold(q) tilde.eq bold(G)$. With $lambda >> a$ only $bold(G) tilde.eq 0$ contributes.#footnote[We'll have $ abs(bold(G))_min tilde^"non-zero" (2 pi)/a",  " abs(bold(q)) <= 2 k, $ implying $ 2 k << (2 pi)/a. $ This can only be satisfied by $bold(G) = 0$.]

3. Consider a $N_1 times N_2 times N_3$ cubic lattice of spacing $a$ with $ bold(x)_j = n_1 a bold(hat(x)) + n_2 a bold(hat(y)) +n_3 a bold(hat(z)). $ Here, $ sum_j e^(-i bold(q) dot bold(x)_j) &= sum_(n_1, n_2, n_3) e^(-i (n_1 a q_1 + n_2 a q_2 + n_3 a q_3)) \
  &= sum_(n_1) e^(-i n_1 a q_1) sum_(n_2) e^(-i n_2 a q_2) sum_(n_3) e^(-i n_3 a q_3) \
  &= product_(i=1)^3 (sin (N_i a q_i\/2))/sin(a q_i\/2), $ or $ scr(F)(bold(q)) = N^2 product_(i=1)^3 (sin^2 (N_i a q_i\/2))/(N_i^2 sin^2 (a q_i\/2)). $ We see $scr(F)(bold(q))$ is peaked whenever $q_i a = 0, 2 pi, dots$ With $lambda >> a$ only $q_i a = 0$ contributes.

== "Proper" scattering by spheres
We've only worked in the regime $lambda >> a$, and assumed higher order ($l>=2$) multipoles aren't useful.

Consider an incoming wave scattering on a conducting sphere of radius $a$. The fields outside the sphere can be written as
$
  bold(E)(bold(x)) & = bold(E)_"inc" (bold(x)) + bold(E)_"sc" (bold(x)) \
  bold(B)(bold(x)) & = bold(B)_"inc" (bold(x)) + bold(B)_"sc" (bold(x)).
$

Here,

1. The incoming fields are#footnote[This is simply the multipoles expansion with only $j_l (k r)$. The coefficients can then be determined using orthogonality.] $ bold(E)_"inc" &= (bold(epsilon.alt)_1 plus.minus i bold(epsilon.alt)_2) e^(i k z) \ &= sum_(l>= 1) i^l sqrt(4 pi (2 l + 1)) [j_l (k r) bold(X)_(l, plus.minus 1) plus.minus 1/k curl j_l (k r) bold(X)_(l, plus.minus 1)] \
  bold(B)_"inc" &= 1/c bold(epsilon.alt)_3 times bold(E)_"inc" \
  &= 1/c sum_(l>=1) i^l sqrt(4 pi (2 l + 1)) [- i/k curl j_l (k r) bold(X)_(l, plus.minus 1) minus.plus i j_l (k r) bold(X)_(l, plus.minus 1)]. $

2. The scattered fields are#footnote[Here, we only have $h_l^((1)) (k r)$ as these are outgoing.] $ bold(E)_"sc" &= 1/2 sum_(l>=1) i^l sqrt(4 pi (2 l + 1)) [alpha_plus.minus (l) h_l^((1)) (k r) bold(X)_(l, plus.minus 1) plus.minus (beta_plus.minus (l))/k curl h_l^((1)) (k r) bold(X)_(l, plus.minus 1)] \
  bold(B)_"sc" &= 1/(2 c) sum_(l>= 1) i^l sqrt(4 pi(2l + 1)) [- i/k alpha_plus.minus (l) curl h_l^((1)) (k r) bold(X)_(l, plus.minus 1) minus.plus i beta_plus.minus (l) h_l^((1)) (k r) bold(X)_(l, plus.minus 1)]. $

Computing $alpha_plus.minus$ and $beta_plus.minus$ is involved. One finds
$
  alpha_plus.minus (l) + 1 &= - [display(h_l^((2)) - i (Z_s/Z_0) 1/x dv(, x) (x h_l^((2))))/display(h_l^((1)) - i (Z_s/Z_0) 1/x dv(, x) (x h_l^((1))))] \
  beta_plus.minus (l) + 1 &= "same with" Z_s/Z_0 -> Z_0/Z_s,
$
where $Z_s$ is the surface impedance of the sphere, and $x = k a$.

The differential cross section is
$
  dv(sigma_"sc", Omega) &= pi/(2 k^2) abs(sum_l sqrt(2l+1) [alpha_plus.minus (l) bold(X)_(l, plus.minus 1) plus.minus i beta_plus.minus (l) bold(n) times bold(X)_(l, plus.minus 1)])^2,
$
and
$
  sigma_"sc" & = pi/(2 k^2) sum_l (2 l + 1) (abs(alpha)^2 + abs(beta)^2)
$
There could also be absorption by the sphere with
$
  sigma_"abs" = pi/(2 k^2) sum_l (2 l + 1) (2 - abs(alpha + 1)^2 - abs(beta + 1)^2).
$
Taking $lambda >> a$ or $k a << 1$ one finds the dipole mode $l = 1$ dominates our expressions above. Hence, our previous assumption is justified.
