#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= On diffraction
== Scalar diffraction
Consider two regions $I$ and $I I$ separated by a surface $S_1$. We'll assume all sources are located in region $I$, and we are interested in the radiation in region $I I$.

All scalar fields with $tilde e^(-i omega t)$ are described by the Helmholtz equation (no sources)
$
  (laplacian + k^2) psi(bold(x)) = 0.
$
We've already computed the corresponding Green's function
$
  G(bold(x), bold(x)') = e^(i k abs(bold(x)-bold(x)'))/abs(bold(x)-bold(x)').
$
Applying Green's theorem with $phi.alt = G$ and $psi = psi$ we find Kirchhoff's integral
$
  psi(bold(x)) = - 1/(4 pi) integral.cont_(S_1) e^(i k abs(bold(x)-bold(x)'))/abs(bold(x)-bold(x)') bold(n)' dot [grad' psi + i k (1 + i/(k abs(bold(x)-bold(x)'))) (bold(x)-bold(x)')/abs(bold(x)-bold(x)') psi] dd(a'),
$
where $S_1 union "sphere at infinity" = dd(V_(I I), d: partial)$. Computing this requires BC ($psi$ and $dd(psi, d: partial)\/dd(n, d: partial)$) on $S_1$. By Kirchhoff we'll assume

1. $psi$ and $dd(psi, d: partial)\/dd(n, d: partial)$ are only(!) non-zero for apertures on $S_1$.

2. The fields are "free" near openings on $S_1$.

However, these are quite bad. One problem is using the free space Green's function. We'd be better off using either $G_D$ or $G_N$ with appropriate BC
$
          G_D (bold(x),bold(x)') & = 0",  for" bold(x)' in S_1 \
  pdv(G_N, n) (bold(x),bold(x)') & = 0",  for" bold(x)' in S_1,
$
and
$
  psi(bold(x)) &= integral_S_1 psi(bold(x)') pdv(G_D, n') (bold(x),bold(x)') dd(a') \
  psi(bold(x)) &= - integral_(S_1) pdv(psi, n') G_N (bold(x),bold(x)') dd(a'),
$
which are the generalised Kirchhoff integrals.

Suppose $S_1$ is an infinite plane screen ($z = 0$). Then by the method of images
$
  G_(D, N) (bold(x),bold(x)') = 1/(4 pi) (e^(i k abs(bold(x)-bold(x)'))/abs(bold(x)-bold(x)') minus.plus e^(i k abs(bold(x)-bold(x)''))/abs(bold(x)-bold(x)'')),
$
where $bold(x)''$ is $bold(x)'$ mirrored.

== Vector diffraction
By applying Green's theorem to each components of $bold(E)$ one finds
$
  bold(E)(bold(x)) = integral.cont_S [bold(E) (bold(n)' dot grad' G) - G (bold(n)' dot grad') bold(E)] dd(a'),
$
with $bold(x)$ inside the volume $V$ bounded by $S$.

We'll write
$
  bold(E)(bold(x)) &= integral.cont_S_1 [i omega (bold(n)' times bold(B)) G + (bold(n)' times bold(E)) times grad' G + (bold(n)' dot bold(E)) grad' G] dd(a').
$
Taking $bold(E) -> c bold(B)$ and $c bold(B) -> - bold(E)$ one finds a similar expression for $bold(B)(bold(x))$.

The diffracted field can be shown to be (plane surface)
$
  bold(E)_"diff" (bold(x)) = 1/(2 pi) curl integral_"apertures" (bold(x) times bold(E)) e^(i k abs(bold(x)-bold(x)'))/abs(bold(x)-bold(x)') dd(a'),
$
where $bold(E)$ is the total field.

== Diffraction by a circular aperture
Consider a surface $S_1$ with a circular aperture. We'll denote the distance between the center of the aperture and $bold(x)$ by $R$. Assuming $abs(bold(x)) = r >> d$ we'll write
$
  k R = k r - k bold(n) dot bold(x)' + k/(2 r) [r'^2 - (bold(n) dot bold(x)')^2] + dots.c
$
where $bold(x)'$ is the center of the aperture, and $bold(n) = bold(x)\/r$.

1. This is called Fraunhofer diffraction if higher order terms can be neglected.

2. This is called Fresnel diffraction if we need higher order terms $d tilde lambda$.

Hence,
$
  bold(E)_"diff" (bold(x)) &= (i e^(i k r))/(2 pi r) bold(k) times integral_S_1 bold(n) times bold(E) (bold(x)') e^(-i bold(k) dot bold(x)') dd(a').
$
We'll consider a plane wave incoming with an angle $alpha$ on a thin, conducting screen with a circular hole of radius $a$. One eventually finds
$
  bold(E)_"diff" (bold(x)) = (i e^(i k r))/r a^2 E_0 cos alpha (bold(k) times bold(epsilon.alt)_2) (J_1 (k a xi))/(k a xi),
$
with
$
  xi = sqrt(sin^2 theta + sin^2 alpha - 2 sin theta sin alpha cos phi.alt).
$
Using this one can compute
$
  dv(P, Omega) &= P_"inc" cos alpha (k a)^2/(4 pi) (cos^2 theta + cos^2 phi.alt sin^2 theta) abs((2 J_1 (k a xi))/(k a xi))^2,
$
where
$
  P_"inc" = (E_0^2/(2 Z_0)) pi a^2 cos alpha.
$

1. For $k a >> 1$ the Bessel function is peaked sharply at $0$. This implies there'll be $tilde$ no diffraction.

2. For $k a tilde 1$ the Bessel function varies slowly. Taking $alpha = 0$ (normal incidence) we find $ I(theta) tilde abs((2 J_1 (k a sin theta))/(k a sin theta))^2, $ which is oscillating.

3. For $k a << 1$ everything breaks. We'd need to account for BC on the screen since $a -> 0$.
