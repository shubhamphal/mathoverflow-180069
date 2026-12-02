# Finiteness and Exact Divisibility for Orders of Quotients of Multivariable $p$-Adic Power Series Rings (MathOverflow 180069)

Unconditional Lean 4 affirmative resolution and exact divisibility sharpening of
[MathOverflow question 180069](https://mathoverflow.net/questions/180069) (*"Orders of certain
quotients of power series rings"*, posed on September 4, 2014), together with a standalone AMS LaTeX
paper.

## Main Results

Let $p$ be a prime, let $d \ge 0$ be an integer, and let
$\Lambda_d = \mathbb{Z}_p[[T_1, \dots, T_d]]$ be the $d$-variable formal power series ring over the
$p$-adic integers (`MvPowerSeries (Fin d) (PadicInt p)`). Given an irreducible element
$g \in \Lambda_d$, an integer $n \ge 1$, an ideal $C \trianglelefteq \Lambda_d$ containing $g^n$ as
well as two coprime elements of $\Lambda_d$, and monic polynomials
$f_1, \dots, f_d \in \mathbb{Z}_p[X]$, set

$$E = \Lambda_d / (g^n), \qquad A = C / (g^n) \trianglelefteq E, \qquad I = \bigl(f_1(T_1), \dots, f_d(T_d)\bigr) E.$$

Combining a self-contained proof of adic completeness and Nagata-shear unique factorization in
$\Lambda_d$, continuous $p$-adic Weierstrass finite-free substitution over
$S_d = \mathbb{Z}_p[[Y_1, \dots, Y_d]]$, an adjugate determinant-trick faithfulness argument,
height-one discrete valuation ring localizations yielding the zeroth Fitting ideal inclusion
$\mathrm{Fitt}_0^{S_d}(A) \subseteq (\det \Psi)$, and Smith normal form over $\mathbb{Z}_p$ after
augmentation, we prove:

1. **`Mathoverflow180069.mathoverflow_180069`**: $E / I$ is finite if and only if $A / I A$ is
   finite, and whenever $E / I$ is finite one has $|E / I| \le |A / I A|$.
2. **`Mathoverflow180069.mathoverflow_180069_dvd`**: Sharper exact divisibility — $E / I$ is finite
   if and only if $A / I A$ is finite, and whenever $E / I$ is finite the order $|E / I|$ divides
   $|A / I A|$. (The companion paper also establishes equality $|A / I A| = |E / I|$ for $d \le 1$,
   realizes every prime-power ratio $|A / I A| / |E / I| = p^m$ for $d \ge 2$, and shows that for
   $d \ge 2$ and $n \ge 2$ neither $E / I \hookrightarrow A / I A$ nor
   $A / I A \twoheadrightarrow E / I$ need exist.)

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and ten
fine-grained Mathlib imports.

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (52 lines).
- `Solution.lean` — re-exports `Mathoverflow180069` for mechanical verification by `lake comparator`.
- `Mathoverflow180069.lean` — complete self-contained Lean 4 formalization (3,788 lines).
- `paper/mathoverflow_180069.tex`, `paper/mathoverflow_180069.pdf` — standalone 9-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (2 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
