#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Spherical waves
We'll now develop tools needed for a systematic description of all(!) multipole moments.

== Scalar waves
Consider a scalar function $psi(bold(x), t)$ satisfying the wave equation
$
  square psi(bold(x), t) = 0.
$
Applying the Fourier transform we find an equation for each mode with $omega$
$
  (laplacian + k^2) psi(bold(x), omega) = 0,
$
which is the familiar Helmholtz equation.

We'll solve this by separation of variables. We may expand
$
  psi(bold(x), omega) = sum_(l, m) f_(l m) (r) Y_(l m) (theta, phi.alt),
$
where $f_(l m)$ satisfies the radial equation.#footnote[This is analogous to our earlier treatment of the Laplace equation.] With this ansatz the Helmholtz equation becomes
$
  0 &= (laplacian + k^2) psi(bold(x), omega) \
  &= {1/r^2 pdv(, r) (r^2 pdv(, r))+ 1/r^2 [1/(sin^2 theta) pdv(, phi.alt, 2) + 1/(sin^2 theta) pdv(, theta) (sin theta pdv(, theta))] + k^2} psi(bold(x), omega) \
  &= [1/r^2 pdv(, r) (r^2 pdv(, r)) +1/r^2 laplacian_Omega + k^2] psi(bold(x), omega),
$
with $laplacian_Omega Y_(l m) = -l(l+1) Y_(l m)$. Hence,
$
  0 &= sum_(l, m) [1/r^2 pdv(, r) (r^2 pdv(, r)) + 1/r^2 laplacian_Omega + k^2] f_(l m) (r) Y_(l m) (theta,phi.alt) \
  &= sum_(l, m) {[1/r^2 pdv(, r) (r^2 pdv(, r)) + k^2 - (l(l+1))/r^2] f_(l m) (r)} Y_(l m) (theta,phi.alt),
$
implying (by orthogonality)
$
  [dv(, r, 2) + 2/r dv(, r) + k^2 - (l(l+1))/r^2] f_l (r) =^! 0,
$
which is independent of $m$. This equation is essentially the Bessel equation, and
$
  f_(l m) (r) = A_(l m)/(r^(1\/2)) J_(l+1\/2) (k r) + B_(l m)/r^(1\/2) N_(l+1\/2) (k r),
$
where $J_alpha$ and $N_alpha$ are Bessel functions. We'll write the solution in terms of spherical Bessel and Hankel functions defined by
$
          j_l (z) & = (pi/(2 z))^(1\/2) J_(l+1\/2) (z) \
          n_l (z) & = (pi/(2 z))^(1\/2) N_(l+1\/2) (z) \
  h_l^((1,2)) (z) & = j_l (z) plus.minus i n_l (z).
$
Hence,
$
  psi(bold(x), omega) = sum_(l, m) [A_(l m)^((1)) h_l^((1)) (k r) + A_(l m)^((2)) h_l^((2)) (k r)] Y_(l m) (theta,phi.alt),
$
which is the spherical wave expansion for $psi(bold(x), omega)$.

We'll do a similar thing again to determine the Green's function for the Helmholtz equation
$
  (laplacian + k^2) G(bold(x),bold(x)') = - delta^((3)) (bold(x)-bold(x)').
$
We've already seen
$
  G(bold(x),bold(x)') = e^(i k abs(bold(x)-bold(x)'))/(4 pi abs(bold(x)-bold(x)')).
$
Consider an expansion of the form#footnote[Here, we ignore sums over $l'$ and $m'$ since they collapse.]
$
  G(bold(x),bold(x)') &= sum_(l, m) underbracket(g_(l m) (r, r') Y_(l m)^* (theta',phi.alt'), A_(l m) (r,r',theta',phi.alt')) Y_(l m) (theta, phi.alt),
$
and recall
$
  delta^((3)) (bold(x)-bold(x)') &= delta(r-r')/r^2 delta^((2))(Omega-Omega') \
  &= delta(r-r')/r^2 sum_(l, m) Y_(l m)^* (Omega') Y_(l m) (Omega).
$
Hence, the Helmholtz equation becomes
$
  sum_(l,m) [1/r^2 pdv(, r) (r^2 pdv(, r)) +1/r^2 laplacian_Omega + k^2] g_(l m) (r,r') Y_(l m)^* (Omega') Y_(l m) (Omega) &= - sum_(l, m) delta(r-r')/r^2 Y_(l m)^* (Omega') Y_(l m) (Omega),
$
or with $laplacian_Omega Y_(l m) = -l(l+1) Y_(l m)$
$
  [dv(, r, 2) + 2/r dv(, r) + k^2 - (l(l+1))/r^2 ] g_(l) (r,r') =- delta(r-r')/r^2,
$
which is independent of $m$. For $r eq.not r'$ we have
$
  [dv(, r, 2) + 2/r dv(, r) + k^2 - (l(l+1))/r^2] g_l (r,r') = 0,
$
which is again the Bessel equation, and
$
  g_l (r,r') = cases(A_l (r') j_l (k r) + B_l (r') n_l (k r)",  " & r < r', C_l (r') j_l (k r) + D_l (r') n_l (k r)",  " & r > r')
$
For $r < r'$ we require our solution is regular as $r -> 0$, implying $B_l = 0$. For $r > r'$ we require our solution is an outgoing wave, implying $g_l tilde h^((1))$. Hence,
$
  g_l (r,r') = cases(A_l (r') j_l (k r)",  " & r < r', B_l (r') h_l^((1)) (k r)",   " & r > r')
$
When $r = r'$ we require
$
  A_l (r') j_l (k r') =^! B_l (r') h_l^((1)) (k r'),
$
by continuity. This'll allow us to write#footnote[For $r < r'$ this becomes $ g_l (r,r') = underbracket(C_l h_l^((1)) (k r'), A_l (r')) j_l (k r). $

  For $r > r'$ this becomes $ g_l (r,r') = underbracket(C_l j_l (k r'), B_l (r')) h_l^((1)) (k r) $]
$
  g_l (r,r') = C_l j_l (k r_<) h_l^((1)) (k r_>),
$
which is nice and tidy.

To determine $C_l$ consider our equation for $g_l$
$
  [dv(, r) (r^2 dv(, r)) + k^2 r^2 -l (l+1)] g_l (r,r') = - delta(r-r').
$
We'll integrate this equation over $[r'-epsilon,r'+epsilon.alt]$. We find
$
  -1/r'^2 & = evaluated(dv(g_l, r))_(r'^+) - evaluated(dv(g_l, r))_(r'^-) \
  & = C_l k underbracket([j_l (k r') h'_l^((1)) (k r') - j'_l (k r') h_l^((1)) (k r')], "Wronskian" = i\/(k r')^2) \
  &= -(C_l)/(i k) 1/r'^2,
$
implying $C_l = i k$. Hence,
$
  g_l (r,r') = i k j_l (k r_<) h_l^((1)) (k r_>),
$
implying
$
  G(bold(x),bold(x)') = i k sum_(l>=0) j_l (k r_<) h_l^((1)) (k r_>) sum_m Y_(l m)^* (theta',phi.alt') Y_(l m) (theta,phi.alt),
$
which is the spherical wave expansion for $G(bold(x),bold(x)')$.

== Vector waves
Recall Maxwell's equations with no sources (assuming $tilde e^(-i omega t)$)
$
  curl bold(E) & = i k sqrt(mu_0/epsilon.alt_0) bold(H) \
   div bold(E) & = 0 \
  curl bold(H) & = - i k sqrt(epsilon.alt_0/mu_0) bold(E) \
   div bold(H) & = 0.
$
Eliminating $bold(E)$ with the two $curl$ equations we obtain for $bold(H)$
$
  (laplacian + k^2) bold(H) = 0",  " div bold(H) = 0,
$
with $bold(E)$ given by
$
  bold(E) & = i/k sqrt(mu_0/epsilon.alt_0) curl bold(H).
$
Likewise, eliminating $bold(H)$ we obtain for $bold(E)$
$
  (laplacian + k^2) bold(E) = 0",  " div bold(E) = 0,
$
with $bold(H)$ given by
$
  bold(H) & = -i/k sqrt(epsilon.alt_0/mu_0) curl bold(E).
$
Hence, all components of $bold(E)$ and $bold(H)$ satisfy the Helmholtz equation, and in principle the expansions considered in the previous section are sufficient. However, we still require the components satisfy
$
  div bold(E) = 0",  " div bold(H) = 0,
$
and Cartesian coordinates in general are horrible when dealing with multipoles. We'd essentially like to generalise the decomposition of scalar functions to a decomposition of vector fields in a basis of vector fields.

Consider
$
  laplacian (bold(r) dot bold(A)) = bold(r) dot (laplacian bold(A)) + 2 div bold(A),
$
where $bold(A)$ is "well-behaved" and $bold(r) dot bold(A) = A_r$ is clearly a scalar. Hence,
$
  (laplacian + k^2) (bold(r) dot bold(E)) & = 0 \
  (laplacian + k^2) (bold(r) dot bold(H)) & = 0.
$
This allows us to use a scalar spherical wave expansion for both $E_r$ and $H_r$.

For the angular pieces $bold(E)_Omega$ and $bold(B)_Omega$ consider the vector spherical harmonics
$
  bold(X)_(l m) (theta, phi.alt) = 1/sqrt(l(l+1)) bold(L) Y_(l m) (theta, phi.alt),
$
with $bold(L) = - i bold(r) times grad$ implying $bold(r) dot bold(X)_(l m) = 0$. These satisfy
$
  integral bold(X)^*_(l' m') dot bold(X)_(l m) dd(Omega) &= delta_(l l') delta_(m m') \
  integral bold(X)^*_(l' m') dot (bold(r) times bold(X)_(l m)) dd(Omega) &= 0.
$
We'll now consider the magnetic multipole field of order $(l, m)$ defined by imposing
$
  bold(r) dot bold(H)_(l m)^((M)) &= (l (l+1))/k g_l (k r) Y_(l m) (theta, phi.alt) \
  bold(r) dot bold(E)_(l m)^((M)) &= 0,
$
where (as before)
$
  g_l (k r) = A_l^((1)) h_l^((1)) (k r) + A_l^((2)) h_l^((2)) (k r).
$

1. Both satisfy the (radial) Helmholtz equation by construction.

2. $bold(r) dot bold(H)_(l m)^((M))$ corresponds to a pure $l m$-mode of the spherical wave expansion.

3. $bold(r) dot bold(E)_(l m)^((M))$ vanishes so $ bold(E)_(l m)^((M)) = bold(E)_Omega. $

4. With $ bold(H)_(l m)^((M)) = - i/k sqrt(epsilon.alt_0/mu_0) curl bold(E)_(l m)^((M)), $ $bold(E)_(l m)^((M))$ is actually fully determined#footnote[Consider $bold(r) dot bold(H)_(l m)^((M))$ and $bold(L) dot bold(E)_(l m)^((M))$.] $ bold(E)_(l m)^((M)) = sqrt(mu_0/epsilon.alt_0) g_l (k r) sqrt(l(l+1)) bold(X)_(l m). $

Similarly we define the electric multipole field of order $(l, m)$ by imposing
$
  bold(r) dot bold(E)_(l m)^((E)) &= - sqrt(mu_0/epsilon.alt_0) (l(l+1))/k f_l (k r) Y_(l m) (theta,phi.alt) \
  bold(r) dot bold(H)_(l m)^((E)) &= 0,
$
where (as before)
$
  f_l (k r) & = B_l^((1)) h_l^((1)) (k r) + B_l^((2)) h_l^((2)) ( k r).
$
Here,
$
  bold(H)_(l m)^((E)) & = f_l (k r) sqrt(l(l+1)) bold(X)_(l m) \
  bold(E)_(l m)^((E)) & = i/k sqrt(mu_0/epsilon.alt_0) curl bold(H)_(l m)^((E)),
$
which is nice.

Combining the two types of waves we find the general solution
$
  bold(H) &= sum_(l,m) [a_E (l,m) f_l (k r) bold(X)_(l m) - i/k a_M (l, m) curl [g_l (k r) bold(X)_(l m)]] \
  bold(E) &= sqrt(mu_0/epsilon.alt_0) sum_(l, m) [i/k a_E (l, m) curl [f_l (k r) bold(X)_(l m)] + a_M (l ,m) g_l (k r) bold(X)_(l m)],
$
with
$
  a_M (l, m) &= k/sqrt(l(l+1)) integral Y_(l m)^* bold(r) dot bold(H) dd(Omega) \
  a_E (l, m) &= - sqrt(epsilon.alt_0/mu_0) k/sqrt(l(l+1)) integral Y_(l m)^* bold(r) dot bold(E) dd(Omega).
$
These coefficients encode the physics!

/*
Consider the time-averaged energy density carried by radiation
$
  u = epsilon.alt_0/4 abs(bold(E))^2 + mu_0/4 abs(bold(H))^2.
$
With $k r >> 1$ we find
$
  dv(U, r) & = integral u dd(Omega) \
           & = mu_0/(2 k^2) sum_(l, m) (abs(a_E)^2 + abs(a_M)^2),
$
which is nice.
*/

Suppose both $f_l (k r)$ and $g_l (k r)$ correspond to outgoing spherical waves $h_l^((1)) (k r)$. With $k r >> 1$ our expansion becomes#footnote[With $ h_l^((1)) ( k r) tilde (-i)^(l+1) e^(i k r)/(k r), $ and $curl -> i k bold(n) times$.]
$
  bold(H) &tilde.eq^"far" e^(i k r)/(k r) sum_(l, m) (-i)^(l+1) (a_E bold(X)_(l m) + a_M bold(n) times bold(X)_(l m)) e^(-i omega t) \
  bold(E) &tilde.eq^"far" sqrt(mu_0/epsilon.alt_0) bold(H) times bold(n).
$
Hence, the radiated power is
$
  dv(P, Omega) &= sqrt(mu_0/epsilon.alt_0) 1/(2 k^2) abs(sum_(l, m) (-i)^(l+1) (a_E bold(X)_(l m) times bold(n) + a_M bold(X)_(l m)))^2,
$
implying for a pure $l m$-mode
$
  dv(P, Omega) &= sqrt(mu_0/epsilon.alt_0) 1/(2 k^2) abs(a)^2 abs(bold(X)_(l m))^2 \
  &= sqrt(mu_0/epsilon.alt_0) abs(a)^2/(2 k^2 l(l+1)) [1/2 (l-m) (l+m+1) abs(Y_(l,m+1))^2 \ & #h(9em)+ 1/2 (l+m)(l-m+1) abs(Y_(l,m-1))^2 + m^2 abs(Y_(l m))^2].
$
The total power radiated by a pure $l m$-mode is (since $bold(X)_(l m)$ are normalised)
$
  P(l,m) & = sqrt(mu_0/epsilon.alt_0) 1/(2 k^2) abs(a(l, m))^2,
$
which implies-ish#footnote[This follows by integration of our sum above.]
$
  P & = sqrt(mu_0/epsilon.alt_0) 1/(2 k^2) sum_(l, m) (abs(a_E)^2 + abs(a_M)^2).
$
