# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s conjecture on a logarithmic power lower bound for runs of distinct prime gaps

## Original statement

    Does there exist a real constant $c>0$ such that $h(x)>(\log x)^c$ for every sufficiently large real $x$?

## Source or original work

    Paul Erdős, On some of my problems in number theory I would most like to see solved, Number Theory (Ootacamund, 1984), Lecture Notes in Mathematics 1122, Springer, 1985, pp. 74–84. Section 5, printed page 79, the logarithmic lower-bound conjecture immediately before equation (12).

## Definitions and assumptions

    List the primes in increasing order as $p_0=2,p_1=3,p_2=5,\ldots$ and put $d_n=p_{n+1}-p_n$ for each integer $n\ge 0$. For real $x>1$, let $h(x)$ be the largest nonnegative integer $H$ such that some integer $n$ with $0\le n<x$ starts a run of $H$ consecutive gaps $d_n,d_{n+1},\ldots,d_{n+H-1}$ that are pairwise distinct. The case $H=0$ denotes the empty run. The bound $n<x$ applies to the starting index only. The run can extend past $x$. Here $\log$ is the natural logarithm.

## Source attribution

Authors: Paul Erdős

Location: Section 5, printed page 79, the logarithmic lower-bound conjecture immediately before equation (12).

Paul Erdős posed the conjecture in the cited 1985 chapter. Przemek Chojecki proved a stronger unconditional lower bound in his note dated April 24, 2026, Theorem 1 and Section 3. Chojecki credits GPT-5.5 Pro in his public discussion of the result.

Previous manuscript commit: `54ec67b0d4074bb18ede2a4ee6fa7d04ba4b80d2`

## 中文题名

埃尔德什关于连续互异素数间隔串的对数幂下界猜想

## 中文题面

是否存在实常数 $c>0$，使得对所有充分大的实数 $x$，都有 $h(x)>(\log x)^c$？

## 中文假设

将素数按递增顺序记为 $p_0=2,p_1=3,p_2=5,\ldots$。对每个整数 $n\ge 0$，令 $d_n=p_{n+1}-p_n$。对实数 $x>1$，令 $h(x)$ 为最大的非负整数 $H$，使得存在整数 $n$ 满足 $0\le n<x$，使得从 $n$ 开始的 $H$ 个连续间隔 $d_n,d_{n+1},\ldots,d_{n+H-1}$ 两两互异。$H=0$ 表示空串。$n<x$ 只约束起始下标，间隔串可以越过 $x$。$\log$ 表示自然对数。

## 中文来源说明

保罗·埃尔德什，《On some of my problems in number theory I would most like to see solved》，Ootacamund 数论会议论文集，Lecture Notes in Mathematics 第 1122 卷，Springer，1985 年，第 74–84 页。第 5 节，印刷第 79 页，式（12）前关于对数幂下界的一句。
