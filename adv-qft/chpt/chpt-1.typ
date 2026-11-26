#import "../../temp.typ": *
#show: chpt-note.with()
#set enum(numbering: "(i)")

= Gauge symmetry
Consider an integral of the form
$
  cal(I) & = integral dd(x, y) exp[-1/2 vecrow(x, y) mat(1, 0; 0, 0) vec(x, y)] \
         & = integral dd(x, y) exp[-1/2 x^2].
$
Here,
$
  B = mat(1, 0; 0, 0),
$
and clearly the inverse $B^(-1)$ doesn't exist. Hence, everything we know  breaks. This is related to there being a symmetry in $y$ as $cal(I)$ is the same after
$
  y -> y+a.
$
This is an example of gauge symmetry.

== Quantum mechanics $(d = 1)$
Consider an action of the form
$
  S = integral_RR [1/2 dot(x)^2 + dot(x) y + 1/2 (x-y)^2] dd(t).
$
We'll show this action has a gauge symmetry.

Consider
$
  dd(S, d: delta) = integral_RR [dot(x) dd(dot(x), d: delta) + dd(dot(x), d: delta) y + dot(x) dd(y, d: delta) + x dd(x, d: delta) - dd(x, d: delta) y - x dd(y, d: delta) + y dd(y, d: delta)] dd(t).
$
Choose
$
  dd(x, d: delta) = epsilon_1 (t)",  " dd(y, d: delta) = epsilon_2 (t).
$
Hence,
$
  dd(S, d: delta) &= integral [-dot.double(x) epsilon_1 - epsilon_1 dot(y) + dot(x) epsilon_2 + x epsilon_1 - epsilon_1 y - x epsilon_2 + y epsilon_2] dd(t) \
  &= integral [(-dot.double(epsilon)_1 - dot(epsilon)_2 + epsilon_1 - epsilon_2) x + (dot(epsilon)_1 - epsilon_1 + epsilon_2) y] dd(t) \
  &=^! 0.
$
This implies
$
  epsilon_2 = epsilon_1 - dot(epsilon)_1,
$
or both
$
  dd(x, d: delta) & = epsilon_1 (t) \
  dd(y, d: delta) & = epsilon_1 (t) - dot(epsilon)_1 (t),
$
ensure $dd(S, d: delta) = 0$. Here, $epsilon_1 (t)$ is completely arbitrary! This is what characterises a gauge- or local symmetry.#footnote[The dependence $epsilon_1 = epsilon_1 (t)$ makes this a local symmetry.] These symmetries are also called gauge _redundancies_ as they are fundamentally associated to redundancies in our physical description.

This gauge symmetry is "problematic". Recall, the Hamiltonian formalism where we use
$
  S = integral dd(t) cal(L)(q,dot(q))",  " p = pdv(cal(L), dot(q)),
$
and write our Hamiltonian
$
  cal(H) = evaluated(p dot(q) - cal(L))_(dot(q) (q,p)),
$
in terms of $q$ and $p$. Our Lagrangian is
$
  cal(L) = 1/2 dot(x)^2 + dot(x) y + 1/2 (x-y)^2,
$
implying
$
  p_x & = dot(x) + y \
  p_y & = - x,
$
which tells us there is "no Hamiltonian"!#footnote[We'd need a relation between $p_y$ and $dot(y)$.] This is troubling as we'd usually quantise our theory starting with the Hamiltonian.

Another problem can be seen by writing our action as
$
  S &= integral [-1/2 x partial_t^2 x + 1/2 y partial_t x - 1/2 x partial_t y + 1/2 x^2 - 1/2 x y - 1/2 y x + 1/2 y^2] dd(t) \ &= integral [1/2 vecrow(x, y) mat(-partial_t^2 + 1, -partial_t - 1; partial_t - 1, 1) vec(x, y)] dd(t).
$
Hence,
$
  B = mat(-partial_t^2 + 1, -partial_t - 1; partial_t - 1, 1),
$
which has $det B = 0$! This implies the inverse $B^(-1)$ doesn't exist.

== Maxwell theory $(d=4)$
Consider the Maxwell action
$
  S_M = integral dd(x, 4) F_(mu nu) F^(mu nu),
$
with
$
  F_(mu nu) = partial_mu A_nu - partial_nu A_mu.
$
We'll compute the variation
$
  dd(S_M, d: delta) &= 2 integral dd(x, 4) dd(F_(mu nu), d: delta) F^(mu nu) \
  &= 2 integral dd(x, 4) (partial_mu dd(A_nu, d: delta) - partial_nu dd(A_mu, d: delta)) F^(mu nu) \
  &= 4 integral dd(x, 4) partial_mu dd(A_nu, d: delta) F^(mu nu) \
  &=^"i.b.p" -4 integral dd(x, 4) dd(A_nu, d: delta) partial_mu F^(mu nu).
$
By $dd(S_M, d: delta) =^! 0$ we immediately find Maxwell's equations
$
  partial_mu F^(mu nu) = 0.
$
Consider
$
  A_mu tilde A_mu + partial_mu alpha(x),
$
with $alpha(x)$ being arbitrary. By construction
$
  F_(mu nu) tilde F_(mu nu),
$
implying $dd(S, d: delta) = 0$. Hence, this is a gauge symmetry and we'd call Maxwell theory a gauge theory.

Consider the simpler Lagrangian
$
  cal(L) = 1/2 partial_mu phi.alt partial^mu phi.alt.
$
We'll do the following rewriting
$
  cal(L) &=^"Euclidean" 1/2 partial_0 phi.alt partial^0 phi.alt + 1/2 partial_i phi.alt partial^i phi.alt \
  &= pi partial_0 phi.alt - 1/2 pi^2 + 1/2 partial_i phi.alt partial^i phi.alt \
  &= pi partial_0 phi.alt - underbracket(1/2 (pi^2 - partial_i phi.alt partial^i phi.alt), cal(H)).
$
Here, $pi = partial_0 phi.alt$ by applying the Euler-Lagrange equations on $pi$. This shows an alternative way to determine $cal(H)$. We'll try the same with the Maxwell action
$
  S_M & = 2 integral dd(x, 4) [F_(0 i) F^(0 i) + 1/2 F_(i j) F^(i j)] \
  &=^(pi_i = F_(0i)) 2 integral dd(x, 4) [2 pi^i F_(0 i) - pi^i pi_i + 1/2 F_(i j) F^(i j)] \
  &= 2 integral dd(x, 4) [2 pi^i partial_0 A_i - 2 pi^i partial_i A_0 - pi^i pi_i + 1/2 F_(i j) F^(i j)] \
  &=^("i.b.p") 2 integral dd(x, 4) [2 pi^i partial_0 A_i - underbracket((pi^i pi_i + 1/2 F_(i j) F^(i j)), cal(H)) + 2 A_0 partial_i pi^i].
$
Here, the final term is similar to a Lagrange multiplier and we'd be happy if
$
  partial_i pi^i =^! 0,
$
which is simply Gauss' law! This is called a $1^"st"$ class constraint and these typically show up in gauge theories.

We can also rewrite $S_M$ as
$
  S_M &= integral dd(x, 4) F_(mu nu) F^(mu nu) \
  &= 2 integral dd(x, 4) (- A_nu partial_mu partial^mu A^nu + A_nu partial_mu partial^nu A^mu) \
  &= 2 integral dd(x, 4) (-A_nu square A^mu delta_mu^nu + A_nu partial_mu partial^nu A^mu) \
  &= 2 integral dd(x, 4) A_nu (-square delta_mu^nu + partial_mu partial^nu) A^mu.
$
Hence,
$
  B = -square delta_mu^nu + partial_mu partial^nu.
$
By inspection all $A^mu = partial^mu alpha(x)$ satisfy
$
  B A^mu = 0,
$
implying the inverse $B^(-1)$ doesn't exist.


