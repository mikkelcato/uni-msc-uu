#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Fermions
Consider a $d = 0$ action with two variables $x$ and $y$ of the form
$
  S = x^i B_(i j) x^j + y^a C_(a b) y^b + y^a y^b x^i x^j K_(a b i j).
$
This seems like we'd have a propagator corresponding to both $B^(-1)$ and $C^(-1)$. However, we can combine the variables $x$ and $y$ and write our action as
$
  S tilde vecrow(x, y) mat(B, 0; 0, C) vec(x, y),
$
and nothing interesting happens.

Now, consider a $d >= 2$ QFT with two variables $phi.alt_1$ and $phi.alt_2$. The action will be of the form
$
  S = integral dd(x, [d]) (1/2 partial_mu phi.alt_1 partial^mu phi.alt_1 + 1/2 m_1^2 phi.alt_1^2 + 1/2 partial_mu phi.alt_2 partial^mu phi.alt_2 +1/2 m_2^2 phi.alt_2^2 + g phi.alt_1^2 phi.alt_2^2).
$
This will lead to "colored" graphs, as the variables $phi.alt_1$ and $phi.alt_2$ are genuinely different.

However, we'll never have terms of the form
$
  tilde integral q partial_t q dd(t).
$
This is because
$
  partial_t (q^2) = 2 q partial_t q tilde "total derivative".
$
Here, we've assumed $q$ and $partial_t q$ commute. Hence, we have a "way out" if our variables anti-commute
$
  Psi partial_t Psi = - (partial_t Psi) Psi.
$
This is needed if we'd like to describe fermions.#footnote[See the Dirac Lagrangian.]

== Grassmann variables
Recall with $x_i, x_j in RR^n$ we'll typically have
$
  x_i x_j = x_j x_i.
$
We'll define Grassmann variables $theta_a$ by the algebra
$
  theta_a theta_b = - theta_b theta_a.
$
We combine "normal" variables in $RR^n$ with Grassmann variables by working in the space $RR^(n|m)$ which contains
$
     "even" tilde x_i",  " & i = 1, dots n \
  "odd" tilde theta_a",  " & a = 1, dots m,
$
and satisfies the algebra
$
          x_i x_j & = x_j x_i \
      x_i theta_a & = theta_a x_i \
  theta_a theta_b & = - theta_b theta_a.
$
This immediately implies $theta_a^2 = 0$ and
$
  theta_(a_1) dots theta_(a_n) = epsilon.alt_(a_1 dots a_n) theta_1 theta_2 dots theta_n,
$
where $epsilon.alt_(a_1 dots a_n)$ is the Levi-Civita symbol and ${a_1, dots a_n}$ is some permutation of ${1, dots n}$.

Consider a function $f : RR^(1|1) -> RR$. These can all be written in the form
$
  f(x,theta) = f_0 (x) + theta f_1 (x),
$
as all terms with $theta^2$ or higher vanish. Likewise, all functions $f : RR^(1|2) -> RR$ can be written in the form
$
  f(x,theta_1,theta_2) = f_0 (x) + f_1 (x) theta_1 + f_2 (x) theta_2 + f_(12) (x) theta_1 theta_2.
$
We'll consider functions $f : RR^(n|m) -> RR$. These can be written in the form
$
  f(x_1,dots x_n, theta_1, dots theta_m) = f_0 (x_1, dots x_n) + dots +f_(1 dots m) (x_1, dots x_n) theta_1 dots theta_m.
$
We say $f$ is even when $\# theta$ is even. Likewise, $f$ is odd when $\# theta$ is odd. We define the function $abs(f)$ by
$
  abs(f) = cases(0",  " f "even", 1",  " f "odd").
$
Then
$
  f g = (-1)^(abs(f) abs(g)) g f.
$

== Grassmann calculus
Recall, the ordinary derivative can be defined algebraically by
$
  dv(, x) (f g) & = dv(f, x) g + f dv(g, x) \
       dv(x, x) & = 1.
$
We'll define the Grassmann derivative in a similar fashion
$
  dv(, theta_a) (f g) &= pdv(f, theta_a) g + overbracket((-1)^(abs(f)), "by jumping") f pdv(g, theta_a) \
  pdv(theta_a, theta_b) &= delta_a^b.
$
Consider $f : RR^(1|2) -> RR$ defined above. Here, we'll have
$
  pdv(f, theta_1) & = f_1 + f_12 theta_2 \
  pdv(f, theta_2) & = f_2 - f_12 theta_1.
$

We'll can also define the Grassmann integral by
$
  integral dd(theta) & tilde "linear operator": "functions on" RR^(n|m) -> "number or functions on" RR^n \
  integral dd(theta) dot 1 & = 0 \
  integral dd(theta) dot theta & = 1.
$
Consider redefining $theta$ by $tilde(theta) = a theta$. Then
$
               integral dd(tilde(theta)) & = 0 \
  integral dd(tilde(theta)) tilde(theta) & = 1,
$
implying
$
  dd(tilde(theta)) = 1/a dd(theta),
$
which is weird.

Consider $f : RR^(1|1) -> RR$ defined above. Here, we'll have
$
  integral dd(theta) f(x,theta) &= integral dd(theta) (f_0 (x) + theta f_1 (x)) \
  &= f_0 integral dd(theta) + f_1 integral dd(theta) theta \
  &= f_1.
$

Consider $f : RR^(1|2) -> RR$ defined above. Here, we'll have
$
  integral dd(theta_1, theta_2) f(x, theta_1, theta_2) &= integral dd(theta_1, theta_2) (f_0 (x) + f_1 (x) theta_1 + f_2 (x) theta_2+ f_12 (x) theta_1 theta_2) \
  &= f_0 integral dd(theta_1) integral dd(theta_2) + f_1 (- integral dd(theta_1) theta_1) integral dd(theta_2) \ &#h(7.9em)+ f_2 integral dd(theta_1) integral dd(theta_2) theta_2 + f_12 integral dd(theta_1, theta_2) theta_1 theta_2 \
  &= f_12 integral dd(theta_1, theta_2) theta_1 theta_2 \
  &= f_12 (- integral dd(theta_1) theta_1) integral dd(theta_2) theta_2 \
  &= -f_12.
$
Here, there are two possible conventions
$
  integral dd(theta, [n]) f &=^((1)) integral dd(theta_1, theta_2 dots, theta_n) f \
  &=^((2)) integral dd(theta_n, theta_(n-1) dots, theta_1) f.
$
These will lead to overall signs differing.

== The Grassmann Gaussian
We're interested in computing Gaussian integrals of the form
$
  cal(I) = integral dd(theta, [n]) exp[1/2 theta^a A_(a b) theta^b],
$
with $A^TT = - A^TT$ being a $n times n$ antisymmetric matrix.#footnote[This is analogous to our computing of Gaussian integrals in $n$-dimensions.]

Consider
$
  e^(f(theta)) = sum_(k=0)^oo (f^k (theta))/k!.
$
This expansion will terminate since we have a finite number $n$ of Grassman variables. We'll expand our integrand as
$
  exp[1/2 theta^a A_(a b) theta^b] &= sum_(k=0)^oo 1/k! (1 /2 theta^a A_(a b) theta^b)^k \
  &= sum_(k=0)^oo 1/(2^k k!) (theta^a A_(a b) theta^b)^k.
$
We see the factors are all even $tilde theta^a theta^b$. Hence, if $n = 2 m$ is even all terms with $k > m$ die
$
  exp[1/2 theta^a A_(a b) theta^b] = sum_(k=0)^m 1/(2^k k!) (theta^a A_(a b) theta^b)^k
$
Our integral $cal(I)$ becomes
$
  cal(I) &= integral dd(theta, [2m]) sum_(k=0)^m 1/(2^k k!) (theta^a A_(a b) theta^b)^k \
  &= 1/(2^m m!) integral dd(theta, [2m]) theta^(a_1) A_(a_1 a_2) theta^(a_2) dots theta^(a_(2m-1)) A_(a_(2m-1) a_(2 m)) theta^(a_(2m)),
$
since only the $k = m$ term survives integrating. This can be rewritten using the Levi-Civita symbol as
$
  cal(I) &= 1/(2^m m!) A_(a_1 a_2) dots A_(a_(2m-1) a_(2 m)) integral dd(theta, [2 m]) theta^(a_1) theta^(a_2) dots theta^(a_(2m-1)) theta^(a_(2 m)) \
  &= 1/(2^m m!) A_(a_1 a_2) dots A_(a_(2m-1) a_(2m)) epsilon.alt^(a_1 a_2 dots a_(2m-1) a_(2m)) underbracket(integral dd(theta, [2m]) theta^(1) theta^2 dots theta^(2m-1) theta^( 2m), plus.minus 1) \
  &= plus.minus 1/(2^m m!) epsilon.alt^(a_1 dots a_(2 n)) A_(a_1 a_2) dots A_(a_(2m-1) a_(2 m)) \
  &= plus.minus "Pf"(A) \
  &= plus.minus sqrt(det A).
$

Consider a similar integral
$
  cal(I) = integral dd(Psi, [n]) dd(overline(Psi), [n]) exp[1/2 overline(Psi)^a C_(a b) Psi^b].
$
This can be rewritten by defining
$
  vecrow(theta_1, dots theta_(2n)) = vecrow(Psi_1, dots Psi_n, overline(Psi)_1, dots overline(Psi)_n),
$
and
$
  A = mat(0, C; - C^TT, 0).
$
Then
$
  1/2 theta^a A_(a b) theta^b = 1/2 overline(Psi)^a C_(a b) Psi^b,
$
implying
$
  cal(I) = plus.minus sqrt(det A) = plus.minus det C.
$

== QM ($d = 0$ QFT)
With normal variables we had
$
  x_i tilde q(t_i).
$
Now, we'll have
$
  theta_a tilde Psi (t),
$
with $Psi(t) Psi(t') = - Psi(t') Psi(t)$ and so on.

We're now able to write actions of the form
$
  S tilde 1/2 integral dd(t) Psi partial_t Psi,
$
and compute path integrals of the form
$
  Z tilde integral dd(Psi, d: cal(D)) exp[1/2 integral dd(t) Psi partial_t Psi] tilde sqrt(det partial_t),
$
and
$
  Z tilde integral dd(overline(Psi), Psi, d: cal(D)) exp[1/2 integral overline(Psi) partial_t Psi] tilde det partial_t.
$
This has some interesting consequences. Consider a theory on $RR^(1|2)$ with
$
  Z &tilde integral dd(q, Psi, overline(Psi), d: cal(D)) exp[integral dd(t) (1/2 (partial_t q)^2 - overline(Psi) partial_t Psi)] \
  &tilde (det partial_t)/sqrt(det partial_t^2) \
  &tilde 1.
$
Here, we've rewritten the $q$ term as
$
  S tilde -1/2 integral q partial_t^2 q,
$
and used our typical generalisation of the $n$-dimensional case. The triviality $Z tilde 1$ is related to this action describing supersymmetric quantum mechanics or SUSY.
