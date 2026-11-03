#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Perturbation theory of scattering
Waves propagating in a non-uniform medium will scatter. We'll consider some perturbation leading to regions of the medium having a non-linear response
$
  bold(D) eq.not epsilon.alt_0 bold(E)",  " bold(B) eq.not mu_0 bold(H),
$
where $mu_0$ and $epsilon.alt_0$ describe the unperturbed medium.

== The amplitude
Recall, Maxwell's equations in macroscopic media#footnote[With $rho = 0$ and $bold(J) = 0$.]
$
   div bold(D) & = 0 \
  curl bold(E) & = - pdv(bold(B), t) \
   div bold(B) & = 0 \
  curl bold(H) & = pdv(bold(D), t).
$
These imply
$
  laplacian bold(D) - mu_0 epsilon.alt_0 pdv(bold(D), t, 2) = - curl curl underbracket((bold(D) - epsilon.alt_0 bold(E)), "small") + epsilon.alt_0 pdv(, t) curl underbracket((bold(B) - mu_0 bold(H)), "small"),
$
We'll take the usual $tilde e^(-i omega t)$ time-dependence
$
  (laplacian + k^2) bold(D) = - curl curl (bold(D)-epsilon.alt_0 bold(E)) - i epsilon.alt_0 omega curl (bold(B)- mu_0 bold(H)),
$
where $k^2 = omega^2 mu_0 epsilon.alt_0$.

Suppose the medium is homogeneous and linear with $bold(D) = epsilon.alt_0 bold(E)$ and $bold(B)=mu_0 bold(H)$. Here, the RHS clearly vanishes. We'll denote the solution to this equation by $bold(D)^((0))$. This equation is analogous to the usual wave equation. However, our sources depend on the fields $bold(D)$ and $bold(H)$. We'll formally treat the RHS as sources. Hence#footnote[Compare with $ square Psi = - 4 pi f, $ or equivalently $ (laplacian + k^2) Psi = - 4 pi f. $],
$
  bold(D) = underbracket(bold(D)^((0)), Psi_"in") -1/(4 pi) integral dd(x', 3) underbracket(e^(i k abs(bold(x)-bold(x)'))/abs(bold(x)-bold(x)'), "Green's function") times "RHS".
$
With scattering we have $abs(bold(x)') lt.tilde d$ and the second term becomes a source for multipole radiation. We're interested in the field when $r >> d$, where
$
  abs(bold(x)-bold(x)') tilde.eq r - bold(n) dot bold(x)',
$
and
$
  bold(D) &tilde.eq^"far" bold(D)^((0)) - 1/(4 pi) integral dd(x', 3) e^(-i k bold(n) dot bold(x)') e^(i k r)/r times "RHS" \
  &tilde.eq^"far" underbracket(bold(D)^((0)), "incoming") + underbracket(AA_"scatter" e^(i k r)/r, "scattered"),
$
where
$
  bb(A)_"scatter" = - 1/(4 pi) integral dd(x', 3) e^(-i k bold(n) dot bold(x)') times "RHS",
$
is the scattering amplitude vector.

With some work one can express $bb(A)_"scatter"$ as
$
  bb(A)_"scatter" = k^2/(4 pi) integral dd(x, 3) e^(-i bold(n) dot bold(x)) {[bold(n) times (bold(D) - epsilon.alt_0 bold(E))] times bold(n) - (epsilon.alt_0 omega)/k bold(n) times (bold(B) - mu_0 bold(H))}.
$
Comparing with the scattered dipole field we may identify
$
  bold(p) & = bold(D) - epsilon.alt_0 bold(E) \
  bold(m) & = bold(B) - mu_0 bold(H),
$
which are induced by small perturbations.

The differential cross section can be written as
$
  dv(sigma, Omega) = abs(bold(epsilon.alt)^* dot bb(A)_"scatter")^2/abs(bold(D)^((0)))^2,
$
where $bold(epsilon.alt)$ is the polarisation of the scattered radiation.

== Born and Rayleigh
We'll consider spatial variations in the linear response of the form
$
  bold(D)(bold(x)) &= [epsilon.alt_0 + dd(epsilon.alt(bold(x)), d: delta)] bold(E)(bold(x)) \
  &tilde.eq epsilon.alt_0 bold(E)(bold(x)) + dd(epsilon.alt(bold(x)), d: delta)/epsilon.alt_0 bold(D)^((0)) (bold(x)) \
  bold(B) (bold(x)) &= [mu_0 + dd(mu(bold(x)), d: delta)] bold(H)(bold(x)) \
  &tilde.eq mu_0 bold(H)(bold(x)) + dd(mu(bold(x)), d: delta)/mu_0 bold(B)^((0))(bold(x)),
$
where $bold(D)^((0))$ and $bold(B)^((0))$ are unperturbed fields, and $tilde.eq$ is the Born approximation.#footnote[We're keeping terms to first order in $dd(epsilon.alt, d: delta)\/epsilon.alt_0$ and similarly for $mu$. This means dropping all $bold(E)^((1))$ and higher.] However, Rayleigh used this some decades before Born.

We'll take
$
  bold(D)^((0)) (bold(x)) &= bold(epsilon.alt)_0 D_0 e^(i k bold(n)_0 dot bold(x)) \
  bold(B)^((0)) (bold(x)) &= sqrt(mu_0/epsilon.alt_0) bold(n)_0 times bold(D)^((0)) (bold(x)),
$
implying
$
  (bold(epsilon.alt)^* dot bb(A)_"scatter"^((1)))/D_0 = k^2/(4 pi) integral dd(x, 3) e^(i bold(q) dot bold(x)) [bold(epsilon.alt)^* dot bold(epsilon.alt)_0 dd(epsilon.alt(bold(x)), d: delta)/epsilon.alt_0 + (bold(n) times bold(epsilon.alt)^*) dot (bold(n)_0 times bold(epsilon.alt)_0) dd(mu(bold(x)), d: delta)/mu_0],
$
where $bold(q) = k bold(n)_0 - k bold(n)$.

Consider a gas and denote the position of the $j$th molecule by $bold(x)_j$. We'll assume
$
  bold(p)_j & = underbracket(epsilon.alt_0, "of vacuum") gamma_"mol" bold(E)(bold(x)_j) \
  bold(m)_j & tilde.eq 0,
$
where $gamma_"mol"$ is some number. Hence#footnote[Consider $ bold(P) = sum_j bold(p)_j delta(bold(x)-bold(x)_j), $ with $bold(D) = epsilon.alt bold(E)$ and $ bold(D) = epsilon.alt_0 bold(E) + bold(P). $],
$
  dd(epsilon.alt(bold(x)), d: delta) &= epsilon.alt_0 sum_i gamma_"mol" delta(bold(x)-bold(x)_j) \
  dd(mu, d: delta) &tilde.eq 0,
$
implying
$
  dv(sigma, Omega) &= k^4/(16 pi^2) abs(gamma_"mol")^2 abs(bold(epsilon.alt)^* dot bold(epsilon.alt)_0)^2 scr(F)(bold(q)),
$
where $scr(F) tilde^"random" N V$. We'll average over $bold(epsilon.alt)_0$ as we've done before
$
  dv(sigma, Omega) = (k^4 N V)/(32 pi^2) abs(gamma_"mol")^2 (1 + cos^2 theta),
$
and
$
  sigma/(N V) &= (k^4)/(6 pi) abs(gamma_"mol")^2 \
  &=^(N gamma_"mol" tilde.eq epsilon.alt\/epsilon.alt_0 - 1) (k^4)/(6 pi N^2) abs(epsilon.alt/epsilon.alt_0 - 1)^2 \
  &tilde.eq^(abs(n-1) << 1) (2 k^4)/(3 pi N^2) abs(n-1)^2,
$
where $n$ is the index of refraction.#footnote[We've used $ abs(epsilon.alt/epsilon.alt_0 - 1) = abs(n^2 - 1) tilde.eq 2abs(n-1). $]

When the scattered radiation travels a length $dd(x)$ there'll be a loss of flux#footnote[This is Beer-Lambert's law. Here, $ "blocked area" = underbracket("number of molecules", N A dd(x)) times sigma. $]
$
  dd(I)/I = -N sigma_"mol" dd(x),
$
implying
$
  I(x) = I_0 e^(-alpha x),
$
where
$
  alpha & = N sigma_"mol" \
        & tilde.eq (2 k^4)/(3 pi N) abs(n-1)^2,
$
is the absorption coefficient.

These equations describe Rayleigh scattering, and we again see Rayleigh's law $ sigma tilde omega^4. $

1. This explains why the sky is blue since larger values of $omega$ are scattered more.

2. This explains why sunsets and sunrise are red since larger values of $omega$ decay quicker.
