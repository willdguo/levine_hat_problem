import Levine.RankThreePriceMachine
import Levine.RankThreePriceWidthChecks
import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Batteries.Tactic.OpenPrivate

/-! The numerical worker uses only the list of width planes of a cut.
Identify its arithmetic for an arbitrary bank first. The generated
width checks then discharge the one bank-specific equality. -/
namespace Levine.RankThreePriceBridge

open GraphCutSpan.Kernel
open private keys from Levine.RankThreeLowProfiles
open private below belowAux marked total plus addPlanes RankThreePriceMachine.add
  RankThreePriceMachine.pairs RankThreePriceMachine.sumPairs RankThreePriceMachine.paidPairs
  from Levine.RankThreePriceMachine
open private RankThreeSparse.add RankThreeSparse.pairs RankThreeSparse.sumPairs
  from Levine.RankThreeSparseFast
open private RankThreeSparse.paidPairs from Levine.RankThreeSparsePairs

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 800000
set_option exponentiation.threshold 524289

private theorem below_eq : below = SpaceCensus.Packed.below := by
  have aux : belowAux = SpaceCensus.Packed.belowAux := by
    funext xs n c
    induction xs generalizing n c with
    | nil => rfl
    | cons x xs ih =>
      simp only [belowAux, SpaceCensus.Packed.belowAux, ih]
      rfl
  funext xs n
  rw [below, SpaceCensus.Packed.below, aux]

private theorem total_eq : total = GradientPacked.total := by
  have aux : addPlanes = SpaceCensus.Packed.addPlanes := by
    funext a b c
    induction a generalizing b c with
    | nil => cases b <;> rfl
    | cons x xs ih =>
      cases b <;> simp only [addPlanes, SpaceCensus.Packed.addPlanes, ih]
  have step : plus = GradientPacked.plus := by
    funext a b
    unfold plus GradientPacked.plus
    rw [aux]
    rfl
  funext xs
  rw [total, GradientPacked.total, step]

private theorem add_eq : RankThreePriceMachine.add = RankThreeSparse.add := by
  funext a b c
  induction a generalizing b c with
  | nil => cases b <;> rfl
  | cons x xs ih =>
    cases b with
    | nil => rfl
    | cons y ys =>
      rw [RankThreePriceMachine.add, RankThreeSparse.add]
      have eq : RankThreePriceMachine.add xs = RankThreeSparse.add xs := funext fun b => funext (ih b)
      rw [eq]
      rfl

private theorem pairs_eq : ∀ xs, RankThreePriceMachine.pairs xs = RankThreeSparse.pairs xs
  | [] => rfl
  | [_] => rfl
  | _ :: _ :: xs => by
    rw [RankThreePriceMachine.pairs, RankThreeSparse.pairs, add_eq, pairs_eq xs]
    rfl

private theorem sum_eq : RankThreePriceMachine.sumPairs = RankThreeSparse.sumPairs := by
  funext n xs
  induction n generalizing xs with
  | zero => exact congrFun total_eq xs
  | succ n ih =>
    rw [RankThreePriceMachine.sumPairs, RankThreeSparse.sumPairs, pairs_eq, ih]

private theorem paired_eq (q : Nat → LowSigned.Profile) (L : LowSigned.Layout) :
    RankThreePriceMachine.paired L (fun c => (q c).table) = RankThreeSparse.paired L q := by
  funext tags mask exception
  simp only [RankThreePriceMachine.paired, RankThreeSparse.paired,
    RankThreePriceMachine.paidPairs, RankThreeSparse.paidPairs, below_eq, sum_eq]
  rfl

private theorem marked_eq : marked = LowSigned.marked := by
  funext xs
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [marked, LowSigned.marked, ih]

theorem same (q : Nat → LowSigned.Profile) (i : Nat) :
    RankThreePriceMachine.testWith (fun c => (q c).table) i = RankThreeLowModel.testWith q i := by
  simp only [RankThreePriceMachine.testWith, RankThreeLowModel.testWith, marked_eq, paired_eq]
  rfl

private theorem outside (c : Nat) (h : 32768 ≤ c) :
    RankThreePriceData.width c = (RankThreeLowProfiles.profile c).table := by
  have sk : keys < 2^524288 := by decide +kernel
  have zero : keys >>> (16*c) = 0 := by
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_eq_of_lt (Nat.lt_of_lt_of_le sk (Nat.pow_le_pow_right (by decide) (by omega)))
  rw [RankThreePriceData.width, if_neg (Nat.not_lt.mpr h), RankThreeLowProfiles.profile, zero]
  rfl

theorem tables :
    RankThreePriceData.width = fun c => (RankThreeLowProfiles.profile c).table := by
  funext c
  by_cases h : c < 32768
  · exact beq_iff_eq.mp (widths c (Nat.zero_le _) h)
  · exact outside c (Nat.le_of_not_lt h)

theorem test_eq : RankThreePriceMachine.test = RankThreeLowModel.test := by
  funext i
  rw [RankThreePriceMachine.test, tables]
  exact same RankThreeLowProfiles.profile i

theorem lift {a b} (h : Segment RankThreePriceMachine.test a b) :
    SpaceCensus.CensusTable.Holds RankThreeLowModel.test a b := by
  rw [test_eq] at h
  exact h

end Levine.RankThreePriceBridge
