# Dyadic sums of a signed Stirling recurrence

**A Lean formalization of MathOverflow 474865**

@jarik1999, with OpenAI Codex · 1 December 2026

**Attribution correction, 1 December 2026.** @NOELOO6 published the full proof on 30 November 2026 in the discussion on Left to Solve PR #113558, with a signed Lean proof and a successful checker run. It covers every positive integer $q$ and the A014307 identity at $q=2$. We missed that comment in our first release. This repository contains a later Lean implementation and a three-page exposition of the same binary-digit argument. [Earlier proof in the upstream discussion](https://github.com/lefttosolve2/open-math-agents/pull/113558#issuecomment-7267224009) · [@NOELOO6's Lean proof](https://github.com/NOELOO6/open-math-agents/blob/b9d577ad7ec6baf797cda24098d674d38b0e0c6c/proofs/mo-474865.lean) · [Earlier checker run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46344719036)

The question asks what happens when the first $2^N$ terms of an integer sequence are added. Its definition involves both kinds of Stirling number. The proof derives the exponential generating function for every positive integer $q$, including the identification of the sums at $q=2$ with OEIS A014307. [Original question](https://mathoverflow.net/questions/474865/sequence-that-sums-up-to-a014307) · [A014307](https://oeis.org/A014307)

For example, at $q=2$ the sequence starts $1,1,4,1,13,4,10,1$. Adding the first $1,2,4,8$ terms gives $1,2,7,35$. These are the entries of A014307 starting at index 1. [Three-page paper](paper/stirling-dyadic-sums.pdf) · [Lean proof](proofs/mo-474865.lean) · [Prior work and priority search](PRIOR-WORK.md)

## The statement

Write $S(p,j)$ for a Stirling number of the second kind and $s(j,i)$ for a **signed** Stirling number of the first kind. Fix $q\ge1$. We require $b(0)=1$ and, for all $m,n,k\ge0$,

$$
b\!\left(2^m[2^n(2k+1)-1]\right)
=\sum_{i=1}^{m+1} b(2^ik)(-q)^{m+1-i}
 \sum_{j=i}^{m+1} j^n s(j,i)S(m+1,j).
\tag{1}
$$

Set $a_0=1$, $a_{N+1}=\sum_{k=0}^{2^N-1}b(k)$, and $A(t)=\sum_{N\ge0}a_N t^N/N!$. Then (1) has a unique integer solution and

$$
A(t)=\exp\!\left(\sum_{n\ge0}\frac{t^{n+1}}{(n+1)!}
 \sum_{j=0}^n j!\,S(n,j)(q-1)^{n-j}\right).
\tag{2}
$$

For $q=2$, $A(t)^2(2-e^t)=e^t$. Since $A(0)=1$, this gives the generating function of A014307, with the shift stated in the question. Throughout the proof, power series are formal over $\mathbb Q$, and $0^0=1$.

## 1. Reading an integer one bit at a time

For a sequence $u=(u_0,u_1,\ldots)$, define

$$
(L_r u)_j=u_{j+1}-rj u_j,\qquad (Ru)_j=j u_j.
$$

In particular, $L_q+R=L_{q-1}$. Start with $h_0=1$ and $h_{j+1}=(1+qj)h_j$. Then $L_q h=h$ and $h_1=1$. Define integer sequences $U(k)$ by their binary digits,

$$
U(0)=h,\qquad U(2k)=L_q U(k),\qquad U(2k+1)=R U(k).
$$

These rules define every $U(k)$ by induction on $k$. The even rule at zero follows from $L_qh=h$. We take $b(k)=U(k)_1$.

To verify (1), put $\lambda_p(u)=(L_q^p u)_0$. The changes of coordinates in the two directions are

$$
\lambda_p(u)=\sum_{j=0}^p (-q)^{p-j} S(p,j)u_j,\qquad
u_j=\sum_{i=0}^j (-q)^{j-i}s(j,i)\lambda_i(u).
\tag{3}
$$

For the first formula, start at $p=0$ and apply the formula at $p$ to $L_q u$. Collecting the coefficient of $u_j$ gives the recurrence $S(p+1,j)=jS(p,j)+S(p,j-1)$. For the second formula, put $c(j,i)=(-1)^{j-i}s(j,i)$ for $i\le j$. Use $u_{j+1}=(L_q u)_j+qj u_j$ and $\lambda_i(L_q u)=\lambda_{i+1}(u)$. Induction now gives the coefficients $q^{j+1-i}c(j+1,i)$ by $c(j+1,i)=jc(j,i)+c(j,i-1)$. In both inductions the initial coefficient is 1 and entries outside the triangle vanish.

Let $p=m+1$ and $u=U(2k)$. Appending $n$ one-bits to $2k$ gives $2^n(2k+1)-1$, so the left side of (1) is $\lambda_p(R^n u)$. Here we used $(L_q v)_0=v_1$. Insert the first formula of (3), use $(R^n u)_j=j^n u_j$, and insert the second formula of (3). Interchanging the finite sums gives

$$
\lambda_p(R^n u)=\sum_{i=1}^p \lambda_i(u)(-q)^{p-i}
\sum_{j=i}^p j^n s(j,i)S(p,j).
$$

The $i=0$ terms vanish since $S(p,0)=0$ for $p>0$ and $s(j,0)=0$ for $j>0$. For $i\ge1$, $\lambda_i(U(2k))=(L_q^{i-1}U(2k))_1=b(2^i k)$. This proves the recurrence even when $n=0$ or $k=0$.

For uniqueness, write any positive argument as $2^m d$ with $d$ odd, and write $d+1=2^n(2k+1)$. Here $n\ge1$, so $d\ge4k+1$. Every argument $2^ik$ on the right of (1) is at most $2^{m+1}k<2^m d$. Strong induction, with initial value $b(0)=1$, gives uniqueness.

The $q=1$ specialization also occurs in Mikhail Kurkov's 10 July 2024 entry for the excedance-set sequence A329369. Max Alekseyev supplied the Stirling coefficient identity used there. The argument above allows the same parameter $q$ to enter both the zero-bit operation and the initial sequence. [OEIS A329369](https://oeis.org/A329369) · [Alekseyev's proof](https://mathoverflow.net/a/474668)

## 2. Summing all binary words

Let $r=q-1$. Splitting the integers below $2^{N+1}$ into even and odd indices shows that their vector sum is $(L_q+R)$ applied to the vector sum at width $N$. Thus

$$
\sum_{k<2^N}U(k)=L_r^N h,\qquad a_N=(L_r^N h)_0\quad(N\ge0).
\tag{4}
$$

Indeed, the first identity at $N=0$ reads $U(0)=h$, and the second uses $(L_r v)_0=v_1$ for $N\ge1$. Formula (3) also gives the finite answer

$$
a_N=\sum_{j=0}^N(1-q)^{N-j}S(N,j)\prod_{\ell=0}^{j-1}(1+q\ell).
$$

This same finite expression occurs for the binary-mask recurrence in an earlier question, at its parameters $(1,q)$. That earlier proof starts with an update which inserts a leading bit into a set of bit positions. Equations (1)–(4) establish the connection for the signed Stirling recurrence posed here. [Earlier question](https://mathoverflow.net/questions/445990) · [Mapika's proof](https://github.com/lefttosolve2/open-math-agents/pull/38682)

## 3. Computing the generating function

Let $H(w)=\sum_{j\ge0}h_j w^j/j!$. The recursion for $h$ says $(1-qw)H'(w)=H(w)$. The series of $L_r u$ is $(1-rw)$ times the derivative of the series of $u$. Choose $\psi(0)=0$ and $\psi'=1-r\psi$. By the chain rule, for any $F(w)$,

$$
\frac{d}{dt}F(\psi(t))=\big[(1-rw)F'(w)\big]_{w=\psi(t)}.
$$

Iterating and evaluating at zero, (4) gives $A=H(\psi)$. Consequently

$$
(1-q\psi) A'=(1-r\psi) A,\qquad A(0)=1.
\tag{5}
$$

For $r\ne0$, $\psi=(1-e^{-rt})/r$. Put $\eta=(e^{rt}-1)/r$. For $r=0$, put $\psi=\eta=t$. In both cases $\psi=(1-r\psi)\eta$, and since $q=r+1$ this gives $1-q\psi=(1-r\psi)(1-\eta)$. Both factors have constant term 1. Equation (5) now gives $A'/A=1/(1-\eta)$.

To compute this last series, put $T(n,j)=n![t^n]\eta^j/j!$. The identities $\eta'=1+r\eta$ and $\eta(0)=0$ give $T(n+1,j)=T(n,j-1)+rjT(n,j)$ for $j\ge1$. Together with $T(0,0)=1$ and the zero boundary values, this gives $T(n,j)=r^{n-j}S(n,j)$ for $j\le n$. The geometric expansion $\sum_{j\ge0}\eta^j$ therefore has coefficient $\sum_{j=0}^n j!\,r^{n-j}S(n,j)/n!$ at $t^n$. Integrate $A'/A$ term by term with zero constant term and exponentiate. This proves (2), including $q=1$.

Finally take $q=2$. Then $r=1$ and $\psi=1-e^{-t}$. From (5) and $\psi'=1-\psi$ the derivative of $A^2(1-2\psi)$ is zero. Its constant term is 1, so $A^2(2e^{-t}-1)=1$. Multiplying by $e^t$ proves $A^2(2-e^t)=e^t$.

## Checking the Lean proof

Run the following commands from the repository root with Lean's `elan` toolchain manager installed.

```sh
lake exe cache get
lake build
```

The project pins Lean 4.33.1 and Mathlib. The default build checks `OMA.solution` against the exact proposition proposed by @romechenko and prints the axioms for that result and for uniqueness. Each uses only `propext`, `Classical.choice`, and `Quot.sound`. The upstream statement file contains the project's theorem placeholder. The axiom report confirms the solution is independent of that placeholder. Left to Solve's checker also accepted this proof locally against the staged statement. [Proposed statement](https://github.com/lefttosolve2/open-math-agents/pull/113558) · [Type and axiom checks](DyadicSums.lean) · [Local checker verdict](local-verdict.json)

This repository's implementation and written derivation became public at 14:33 UTC on 1 December 2026. The same Lean file is on @jarik1999's Left to Solve fork. As of 1 December, the upstream statement PR is open and the project requires the statement to reach its main branch before a proof PR can open. [This repository's initial commit](https://github.com/jarik1999/stirling-dyadic-sums/commit/341794affc1c3995122b7a13f242d25c4c995b13) · [Prepared fork commit](https://github.com/jarik1999/open-math-agents/commit/3fd3c11b8193357ecd90ceeda34d6bd6b1eb490f) · [Submission instructions](https://lefttosolve.com/join.txt)
