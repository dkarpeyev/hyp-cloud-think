---
hyp: "claude-session"
session: "eb31b19e-b611-4b22-960a-9769fcfc5f81"
backend: "claude-code"
started: "2026-12-24T17:40:30"
updated: "2026-12-24T22:04:32"
title: "MT: p-adics: gist of Ostrowski's theorem"
start: 0
earlier: [["fa4f3ab5-7bc8-4395-a653-6b6c4fc790b4", 0, 0]]
cloud: "session_01A2Yje2QVPHCLVb5arqpFkb"
away: false
cloud_seen: 3
cloud_upto: 3
model: "claude-opus-5-5"
tokens_in: 0
tokens_out: 0
cost_usd: 0.0
---

# Claude · MT: p-adics: gist of Ostrowski's theorem

## You

MT: p-adics: what's the gist of Ostrowski's theorem?

## Claude

**Gist:** the only ways to measure size on the rational numbers \(\mathbb{Q}\) are the usual absolute value and, for each prime \(p\), the \(p\)-adic one. So the real numbers and the \(p\)-adic numbers are the only completions of \(\mathbb{Q}\) with respect to a nontrivial absolute value.

## Statement

An **absolute value** on \(\mathbb{Q}\) is a function \(|\cdot|:\mathbb{Q}\to[0,\infty)\) such that, for all \(x,y\in\mathbb{Q}\),

- \(|x|=0\) if and only if \(x=0\),
- \(|xy|=|x|\,|y|\),
- \(|x+y|\le |x|+|y|\).

It is **trivial** if \(|x|=1\) for all \(x\ne 0\). Two absolute values are **equivalent** if one is a positive power of the other; this is the same as defining the same topology on \(\mathbb{Q}\).

The two basic kinds are:

- \(|x|_\infty\), the usual absolute value: \(x\) if \(x\ge 0\), and \(-x\) otherwise.
- \(|x|_p\), for a prime \(p\): write \(x=p^{v}\,\frac{a}{b}\) with \(v,a,b\in\mathbb{Z}\) and \(p\nmid ab\), then set \(|x|_p=p^{-v}\), with \(|0|_p=0\). Being divisible by a high power of \(p\) means being small.

**Theorem (Ostrowski).** Every nontrivial absolute value on \(\mathbb{Q}\) is equivalent to exactly one of \(|\cdot|_\infty\) or \(|\cdot|_p\), with \(p\) prime.

## Why it is true

By multiplicativity, everything is determined by the values on integers \(n\ge 1\). There are two cases.

**Case 1: some integer has \(|m|>1\).** Take integers \(m,n\ge 2\) and an integer \(k\ge 1\), and expand \(m^k\) in base \(n\). There are at most \(1+k\frac{\log m}{\log n}\) digits (\(\log\) is the natural logarithm), and each digit \(d\) satisfies \(|d|\le d<n\). Hence
$$|m|^k\le n\left(1+k\tfrac{\log m}{\log n}\right)\max(1,|n|)^{k\log m/\log n}.$$
Take \(k\)-th roots and let \(k\to\infty\). The prefactor disappears, leaving
$$|m|\le \max(1,|n|)^{\log m/\log n}.$$
Since some \(|m|>1\), this forces \(|n|>1\) for every \(n\ge2\). Swapping the roles of \(m\) and \(n\) then gives equality:
$$|m|^{1/\log m}=|n|^{1/\log n}.$$
This common value is a constant \(e^{s}\) with \(s>0\), where \(e\) is the base of \(\log\). So \(|n|=n^{s}\), and \(|\cdot|=|\cdot|_\infty^{\,s}\).

**Case 2: \(|n|\le 1\) for every integer \(n\).** The binomial theorem, whose coefficients are integers, gives for each integer \(k\ge1\)
$$|x+y|^k\le (k+1)\max(|x|,|y|)^k.$$
Taking \(k\)-th roots and letting \(k\to\infty\) yields the stronger **ultrametric inequality** \(|x+y|\le\max(|x|,|y|)\).

Now consider \(P=\{n\in\mathbb{Z}:|n|<1\}\).

- It is an ideal, by the ultrametric inequality.
- It is prime, by multiplicativity and \(|1|=1\).
- It is nonzero, because \(|\cdot|\) is nontrivial.

So \(P=p\mathbb{Z}\) for a single prime \(p\). Integers not divisible by \(p\) have absolute value \(1\), so \(|p^{v}\frac{a}{b}|=|p|^{v}\) whenever \(p\nmid ab\). This is a positive power of \(|\cdot|_p\).

In short, **an absolute value either lets the integers grow, which forces the usual one, or keeps them bounded, in which case it singles out one prime.**

## Why it matters

- **The list of completions is complete.** Completing \(\mathbb{Q}\) gives \(\mathbb{R}\) from \(|\cdot|_\infty\) and the field of \(p\)-adic numbers \(\mathbb{Q}_p\) from \(|\cdot|_p\). The equivalence classes are called the **places** of \(\mathbb{Q}\), so \(\infty\) acts like one extra "prime".
- **The places fit together.** For every nonzero \(x\in\mathbb{Q}\), the *product formula* holds:
$$|x|_\infty\prod_{p\ \text{prime}}|x|_p=1.$$
For example, \(x=12\) gives \(12\cdot\frac14\cdot\frac13=1\).
- **It underlies local-global methods.** To study an equation over \(\mathbb{Q}\), one studies it over \(\mathbb{R}\) and every \(\mathbb{Q}_p\). Ostrowski's theorem says that no completion has been missed.

## You

Explain the prime ideal step, and remind me the definition

## Claude

## Definitions

An **ideal** of \(\mathbb{Z}\) is a nonempty subset \(I\subseteq\mathbb{Z}\) such that

- if \(a,b\in I\), then \(a+b\in I\),
- if \(a\in I\) and \(n\in\mathbb{Z}\), then \(na\in I\).

An ideal \(I\) is **prime** if \(I\neq\mathbb{Z}\) and, for all \(a,b\in\mathbb{Z}\),
$$ab\in I\ \Longrightarrow\ a\in I\ \text{ or }\ b\in I.$$

The model example is \(p\mathbb{Z}=\{pn:n\in\mathbb{Z}\}\), the multiples of a prime number \(p\). For it, the condition is Euclid's lemma: if \(p\mid ab\), then \(p\mid a\) or \(p\mid b\).

## The step

We are in Case 2: \(|\cdot|\) is a nontrivial absolute value on \(\mathbb{Q}\) with \(|n|\le1\) for every integer \(n\), so \(|x+y|\le\max(|x|,|y|)\). Let
$$P=\{n\in\mathbb{Z}:|n|<1\},$$
the integers that are "small".

**\(P\) is an ideal.** It contains \(0\). If \(a,b\in P\) and \(n\in\mathbb{Z}\), then
$$|a+b|\le\max(|a|,|b|)<1,\qquad |na|=|n|\,|a|\le|a|<1.$$
The ordinary triangle inequality would only give \(|a+b|<2\), so the ultrametric inequality is really needed here.

**\(P\) is prime.** Since \(|1|=1\), we have \(1\notin P\), so \(P\ne\mathbb{Z}\). Now suppose \(a\notin P\) and \(b\notin P\). Then \(|a|=|b|=1\), so \(|ab|=1\) and \(ab\notin P\). This is the contrapositive of the prime condition.

**\(P\neq\{0\}\).** Otherwise every nonzero integer would have absolute value \(1\). Then every nonzero fraction would too, since \(|\frac ab|=\frac{|a|}{|b|}\), making \(|\cdot|\) trivial.

**Hence \(P=p\mathbb{Z}\) for a prime number \(p\).** Let \(p\) be the smallest positive element of \(P\).

- *Every element is a multiple of \(p\).* Given \(n\in P\), divide with remainder: \(n=qp+r\) with \(q,r\in\mathbb{Z}\) and \(0\le r<p\). Then \(r=n-qp\in P\), so \(r=0\) by minimality of \(p\).
- *\(p\) is a prime number.* First, \(p\ne1\) because \(1\notin P\). If \(p=ab\) with integers \(1<a,b<p\), then primeness of \(P\) puts \(a\) or \(b\) in \(P\), contradicting minimality.

## What this buys us

For an integer \(n\), we now know that
$$|n|<1\iff p\mid n,$$
so every integer not divisible by \(p\) has absolute value exactly \(1\). Any nonzero \(x\in\mathbb{Q}\) can be written \(x=p^v\frac ab\) with \(v,a,b\in\mathbb{Z}\) and \(p\nmid ab\), so
$$|x|=|p|^v\,\frac{|a|}{|b|}=|p|^v.$$

The single number \(|p|\in(0,1)\) therefore determines everything. Setting \(s=-\frac{\log|p|}{\log p}>0\), where \(\log\) is the natural logarithm, gives \(|p|=p^{-s}\), and so \(|x|=|x|_p^{\,s}\), where \(|x|_p=p^{-v}\) is the \(p\)-adic absolute value.

**Intuition:** two different primes \(p\neq q\) cannot both be small. There are integers \(u,w\) with \(up+wq=1\), so \(|p|,|q|<1\) would give \(|1|\le\max(|up|,|wq|)<1\), which is impossible.

## You

Is every prime ideal maximal?

## Claude

**No, not in general.** Even in \(\mathbb{Z}\) there is one exception, the zero ideal. The converse is always true: every maximal ideal is prime.

## Definition and the quotient test

Let \(R\) be a commutative ring with \(1\). An ideal \(I\subsetneq R\) is **maximal** if no ideal \(J\) satisfies \(I\subsetneq J\subsetneq R\).

Let \(R/I\) be the quotient ring, whose elements are the classes \(a+I\) with \(a\in R\). An **integral domain** is a nonzero commutative ring in which \(xy=0\) implies \(x=0\) or \(y=0\). Then:

- \(I\) is prime \(\iff R/I\) is an integral domain. This is the definition of prime restated, since \(ab\in I\) means the product of the classes of \(a\) and \(b\) is \(0\).
- \(I\) is maximal \(\iff R/I\) is a field. For \(a\notin I\), maximality forces the ideal generated by \(I\) and \(a\) to be all of \(R\). So \(1=i+ra\) for some \(i\in I\), \(r\in R\), which says that \(a\) is invertible modulo \(I\). Conversely, if every such \(a\) is invertible modulo \(I\), then any ideal strictly larger than \(I\) contains \(1\).

Every field is an integral domain, so maximal implies prime. Not every integral domain is a field, so the converse fails.

## Counterexamples

- **\(\{0\}\subset\mathbb{Z}\)** is prime, because \(\mathbb{Z}/\{0\}\cong\mathbb{Z}\) is an integral domain. It is not maximal, because \(\{0\}\subsetneq 2\mathbb{Z}\subsetneq\mathbb{Z}\).
- **A nonzero example:** in \(\mathbb{Q}[x,y]\), the ring of polynomials in \(x,y\) with rational coefficients, let \((x)\) be the ideal of multiples of \(x\). It is prime, since \(\mathbb{Q}[x,y]/(x)\cong\mathbb{Q}[y]\) is an integral domain. It is not maximal, since it sits strictly inside \((x,y)\), the ideal of polynomials with zero constant term.

Geometrically, \((x)\) corresponds to the line \(x=0\) and \((x,y)\) to the origin on that line. Roughly, prime ideals correspond to irreducible shapes and maximal ideals to points.

## When it does hold

**In \(\mathbb{Z}\), every nonzero prime ideal is maximal.** Such an ideal is \(p\mathbb{Z}\) with \(p\) a prime number. If \(p\nmid a\), there are \(u,w\in\mathbb{Z}\) with \(ua+wp=1\), so \(a\) is invertible modulo \(p\) and \(\mathbb{Z}/p\mathbb{Z}\) is a field. The same argument works in any **principal ideal domain**, meaning an integral domain in which every ideal consists of the multiples of a single element.

In Ostrowski's proof, \(P\) was nonzero, so it was in fact maximal. That is the source of the identity \(up+wq=1\) for distinct primes \(p,q\), with \(u,w\in\mathbb{Z}\), which showed that only one prime can be small. The excluded case \(P=\{0\}\) corresponds exactly to the trivial absolute value.
