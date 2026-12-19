import Levine.LocalDoublePolar
import Levine.MarkedCutPrice
import Levine.FullCutCharts

/-! Pair a word with its global reversal. A nonzero penalty witness
requires a set of edges on which every near-optimal character is active.
It also requires that every character has even parity on those edges.
Odd parity at the first endpoints then forces a definite loss. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open MarkedCutTable SpaceCensus.CensusTable
open private cap from Levine.MarkedCutPrice
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators

def forces (c D L : ℕ) :=
  decide (L ≤ 2) && (List.finRange 16).all fun t =>
    let h := c &&& Quotient.simplexMask t.val
    (parity (D &&& Quotient.simplexMask t.val) == 0) &&
    (decide (Quotient.pop15 h + L ≤ peak c) || ((D &&& h) == D))

private theorem cap_peak (all : Holds verifiedTest 0 32768) (c : ℕ) (small : c < 32768) (a : Fin 16) :
    Quotient.pop15 (c &&& Quotient.simplexMask a.val) ≤ peak c := by
  simpa [MarkedCutPrice.extra, MarkedCutPrice.upper] using cap all 0 c small a

private theorem characters (t : Four) :
    signBits (Quotient.simplexMask (RankSeven.Ambient.fourCode t).val) =
      fun v => dot t v.val := by
  funext v
  simp only [signBits,cutBits,simplex_bit,numbered.apply_symm_apply,
    RankSeven.Ambient.point_code, member]
  exact (by decide : ∀ a : Bit, (if decide (a ≠ 0) then (1 : Bit) else 0) = a) _

private theorem hits_bits (c : ℕ) (t : Four) (v : Point) :
    cutBits (c &&& Quotient.simplexMask (RankSeven.Ambient.fourCode t).val) v =
      (bits (signBits c) v && member t v) := by
  simp only [cutBits,Nat.testBit_and,simplex_bit,numbered.apply_symm_apply,
    RankSeven.Ambient.point_code,bits,signBits]
  rw [(by decide : ∀ p : Bool, decide ((if p then (1 : Bit) else 0) ≠ 0) = p)]

private theorem pop_hits (c : ℕ) (t : Four) :
    (Quotient.pop15 (c &&& Quotient.simplexMask (RankSeven.Ambient.fourCode t).val) : ℤ) =
      hits (bits (signBits c)) t := by
  unfold hits
  simp only [←hits_bits]
  rw [←Equiv.sum_comp numbered (fun v => indicator (cutBits
    (c &&& Quotient.simplexMask (RankSeven.Ambient.fourCode t).val) v))]
  simp only [Quotient.pop15,pop_eq_sum,cutBits,numbered.symm_apply_apply]

variable {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)

def paired (X : Observations n) :=
  (∑ v, value i j f (physicalWord n X) v) + (∑ v, value i j f (flip (physicalWord n X)) v)

theorem peak_bound (all : Holds verifiedTest 0 32768) {c : ℕ} (small : c < 32768)
    (X : Observations n) (cut : signBits c = cutMap i j X) :
    paired i j f X ≤ 2*(peak c : ℤ) := by
  apply le_trans (paired_le i j f (physicalWord n X))
  apply mul_le_mul_of_nonneg_left _ (by decide : (0 : ℤ) ≤ 2)
  rw [←bits_cutMap,←cut]
  apply sup'_le
  intro t _
  rw [←pop_hits]
  exact_mod_cast cap_peak all c small (RankSeven.Ambient.fourCode t)

set_option maxHeartbeats 1000000 in
theorem signed_loss (all : Holds verifiedTest 0 32768) {c D L : ℕ} (small : c < 32768)
    (X : Observations n) (cut : signBits c = cutMap i j X)
    (ok : forces c D L = true) (bad : pairing D (X ∘ i) ≠ 0) :
    paired i j f X + 2*(L : ℤ) ≤ 2*(peak c : ℤ) := by
  let x := physicalWord n X
  obtain ⟨t, ht⟩ := represent (f x + f (flip x))
  let h := c &&& Quotient.simplexMask (RankSeven.Ambient.fourCode t).val
  have hitsEq : (Quotient.pop15 h : ℤ) = hits (active i j x) t := by
    rw [pop_hits,cut,bits_cutMap]
  let slack (v : Point) := 2 * indicator (active i j x v && member t v) -
    (value i j f x v + value i j f (flip x) v)
  have nonneg (v : Point) : 0 ≤ slack v := by
    have hb : ∀ p q : Bool, ∀ a b : Bit,
        0 ≤ 2 * indicator ((p != q) && decide (a+b ≠ 0)) -
          ((indicator p - indicator q) * hatCharacter a +
            (indicator (!p) - indicator (!q)) * hatCharacter b) := by decide
    simpa only [slack,value,active,member,ht,LinearMap.add_apply,FiniteGame.flip] using
      hb (x (i v)) (x (j v)) (f x v.1) (f (flip x) v.1)
  have total : (∑ v, slack v) = 2 * (Quotient.pop15 h : ℤ) - paired i j f X := by
    simp only [hitsEq,slack,sum_sub_distrib,←Finset.mul_sum,sum_add_distrib,hits,paired,x]
  simp only [forces,Bool.and_eq_true,decide_eq_true_eq] at ok
  have checks (s : Four) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok.2 (RankSeven.Ambient.fourCode s)
    (List.mem_finRange _))
  have ctest := (checks t).2
  change (decide (Quotient.pop15 h + L ≤ peak c) || ((D &&& h) == D)) = true at ctest
  simp only [Bool.or_eq_true,decide_eq_true_eq,beq_iff_eq] at ctest
  rcases ctest with loose | forced
  · have good := Finset.sum_nonneg (s := univ) (fun v _ => nonneg v)
    omega
  obtain ⟨a,ha⟩ := represent (f x)
  have orth : pairing D (fun v => f x v.val) = 0 := by
    have ch := beq_iff_eq.mp (checks a).1
    rw [←pairing_read,characters] at ch
    simpa only [ha] using ch
  have mismatch : ∃ v, cutBits D v = true ∧ X (i v) ≠ f x v.val := by
    by_contra! matched
    apply bad
    rw [←orth]
    apply sum_congr rfl
    intro v _
    by_cases yes : cutBits D v = true
    · rw [Function.comp_apply,matched v yes]
    · simp [signBits,yes]
  obtain ⟨v,inside,wrong⟩ := mismatch
  have hit : (active i j x v && member t v) = true := by
    have mem : cutBits (D &&& h) v = true := by rw [forced,inside]
    have and : cutBits (D &&& h) v = (cutBits D v && cutBits h v) := Nat.testBit_and _ _ _
    rw [and,inside,Bool.true_and,hits_bits,cut,bits_cutMap] at mem
    exact mem
  have loss : 4 ≤ slack v := by
    have hb : ∀ p q a b : Bit,
        ((bitToHat p != bitToHat q) && decide (a+b ≠ 0)) = true → p ≠ a →
        4 ≤ 2 * indicator true -
          ((indicator (bitToHat p) - indicator (bitToHat q)) * hatCharacter a +
          (indicator (!(bitToHat p)) - indicator (!(bitToHat q))) * hatCharacter b) := by decide
    dsimp only [slack]
    rw [hit]
    simp only [active,member,ht,LinearMap.add_apply] at hit
    exact hb (X (i v)) (X (j v)) (f x v.val) (f (flip x) v.val) hit wrong
  have cost := loss.trans (single_le_sum (f := slack) (fun v _ => nonneg v) (mem_univ v))
  have bound : Quotient.pop15 h ≤ peak c := cap_peak all _ small _
  have lim := ok.1
  omega

end Levine.LocalDoubleCut.Polar
