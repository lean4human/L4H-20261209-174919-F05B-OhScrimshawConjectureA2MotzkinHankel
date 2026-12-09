-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S0.Certificates.OhScrimshawQMotzkinHankelRefutation

open scoped BigOperators
open Polynomial
open D5.S0.Certificates.OhScrimshawQMotzkinHankelRefutation

private theorem ohScrimshawA2_qMotzkin_eq (q : ℤ[X]) (n : ℕ) :
    OhScrimshawA2.qMotzkin q n = qMotzkin q n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    cases n with
    | zero => simp only [OhScrimshawA2.qMotzkin, qMotzkin]
    | succ n =>
      have hsum :
          (∑ k : Fin n, q ^ (k.val + 1) * OhScrimshawA2.qMotzkin q k.val *
            OhScrimshawA2.qMotzkin q (n - k.val - 1)) =
          ∑ k : Fin n, q ^ (k.val + 1) * qMotzkin q k.val * qMotzkin q (n - k.val - 1) := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [ih k.val (by omega), ih (n - k.val - 1) (by omega)]
      simpa only [OhScrimshawA2.qMotzkin, qMotzkin] using
        congrArg₂ (· + ·) (ih n (by omega)) hsum

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, OhScrimshawA2.hankelTwoShifted, hankelTwoShifted,
    OhScrimshawA2.fPrinted, fPrinted, ohScrimshawA2_qMotzkin_eq] using result
