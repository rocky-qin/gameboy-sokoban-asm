# Formalization of Analytic Number Theory Results in Lean 4

This repository contains Lean 4 + Mathlib formalizations of elementary and analytic number theory results related to covering systems, Wieferich primes, and Erdős Problem #11.

## Contents

### 1. `erdos_prgression.lean` — Covering System & Arithmetic Progression
- **Main Theorem (`exists_progression_no_prime_add_pow_two`)**: Formally proves (with zero `sorry`) that no integer $n \equiv 7629217 \pmod{11184810}$ can be written in the form $n = p + 2^k$ for any prime $p$ and natural number $k$.
- **Proof Structure**: Constructs a mod-24 covering system (`cover`), derives forced prime divisors $p \in \{3, 5, 7, 13, 17, 241\}$ for each congruence branch, and rules out every candidate prime via modular periodicity of $2^k \pmod{3}$ and $\pmod{7}$.

### 2. `thm1_final.lean` — Reciprocal Order Series & Erdős Problem #11 Bounds
- **Convergence of the Reciprocal Order Series (`ReciprocalOrderSeries_of_nonW_primes_converges`)**: Fully proves (with zero `sorry`) that for odd primes $p \notin W$:

  $$\sum_{p > 2,\; p \notin W} \frac{1}{\mathrm{ord}_{p^2}(2)} < \infty$$

  where $W$ is the set of odd Wieferich primes. The proof partitions non-Wieferich primes by $r = \mathrm{ord}_p(2)$, proves finiteness and lower bounds for each partition $P(r)$, bounds each block via harmonic numbers $H(r) \le 2\sqrt{r}$, and applies `Summable` comparison and Tonelli-style sum swapping.
- **Modular Covering Bounds for Erdős Problem #11**: Fully proves `max_covers_by_prime`, `small_primes_bound`, and `large_primes_lower_bound` (zero `sorry`), establishing that for odd $n \in (2^T, X]$ with $n - 2^k$ non-squarefree for all $1 \le k \le T$, the number of indices $k$ covered by large primes $p > P$ is bounded below by $T(1 - S(P)) - \pi(P)$.
- **Work in Progress**: `double_counting_upper_bound` and `erdos_problem_11_bound` currently use an unconstrained existential `O_term` as a structural placeholder; formally bounding `O_term` as $O(T \cdot \pi(\sqrt{X}))$ remains future work.

## Dependencies & Verification
- Standalone proof files written in **Lean 4 (`v4.28.0`)** with **Mathlib**.
- See `lean-toolchain` for the exact Lean 4 version used.
