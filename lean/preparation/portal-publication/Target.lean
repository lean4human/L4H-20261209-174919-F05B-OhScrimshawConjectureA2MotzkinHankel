import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.NormNum

open scoped BigOperators
open Polynomial

/-- Cigler's recursion for the q-Motzkin numbers in Appendix A. -/
def OhScrimshawA2.qMotzkin {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 1
  | n + 1 => OhScrimshawA2.qMotzkin q n +
      ∑ k : Fin n, q ^ (k.val + 1) * OhScrimshawA2.qMotzkin q k.val *
        OhScrimshawA2.qMotzkin q (n - k.val - 1)
decreasing_by all_goals omega

/-- The factor in the printed formula, with lower bound one when three divides n. -/
def OhScrimshawA2.fPrinted {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  if n % 3 = 0 then ∑ k ∈ (Finset.Icc 1 n).filter (fun k => k % 3 ≠ 1), q ^ k
  else (q + 1) * ∑ k ∈ Finset.range (n / 3 + 1), q ^ (3 * k)

/-- The size-n Hankel determinant with shift two. -/
def OhScrimshawA2.hankelTwoShifted {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  Matrix.det (Matrix.of fun i j : Fin n => OhScrimshawA2.qMotzkin q (i.val + j.val + 2))

/-- Oh and Scrimshaw, arXiv:1805.00113v1, p. 62, Conjecture A.2 as printed. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ c : ℕ,
    OhScrimshawA2.hankelTwoShifted (X : ℤ[X]) n = X ^ c * OhScrimshawA2.fPrinted (X : ℤ[X]) n
