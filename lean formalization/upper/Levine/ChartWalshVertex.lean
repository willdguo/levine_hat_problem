import Levine.ChartWalshSection
import Levine.LocalStarPrice
import Levine.LocalDoubleSpectrumStar

/-! Reuse one vertex bound on many different cut spaces. A table records
the shortfall of each nonzero cut. Counting the four score planes on a
mask adds the shortfalls over exactly that space, in any dimension. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Vertex

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven WeightedStarBudget
open GraphCutSpan LocalDoubleCut PhysicalCutMasks
open private countBits countBits_eq Pivot.total from Levine.ChartWalshSection
open private across localLoss from Levine.LocalStarPrice
open private sum_eq from Levine.WeightedStarCriteria
open scoped Classical BigOperators

variable {r k m n : ℕ} {i j : Point → Fin n}

private theorem length (r : ℕ) : 8*2^(r+1) = 2^(r+4) :=
  (Nat.mul_comm 8 _).trans (pow_add 2 (r+1) 3).symm

set_option maxHeartbeats 1200000 in
private theorem dimension (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) :
    (countBits r m).log2 = Module.finrank Bit (LinearMap.range (cutMap i j)) := by
  have h := across rep image rank (fun _ => 1)
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one,
    Module.card_eq_pow_finrank (K:=Bit) (V:=LinearMap.range (cutMap i j)),
    show Fintype.card Bit = 2 by decide] at h
  simp only [PhysicalCutMasks.total, one_mul] at h
  have size : countBits r m = 2 ^ Module.finrank Bit (LinearMap.range (cutMap i j)) := by
    rw [countBits_eq, pop_fin, length]
    apply Int.ofNat_inj.mp
    rw [Nat.cast_sum]
    refine Eq.trans ?_ h
    apply Finset.sum_congr rfl
    intro x _
    simp [GraphCutSpan.bit, switch]
  rw [size, Nat.log2_two_pow]

structure Table where
  weights : WeightedStarBudget.Certificate
  scores : Peaks

def Table.test (r k : ℕ) (z : Table) :=
  Spectrum.ready z.weights &&
    (List.finRange (2^(r+4))).all fun x =>
      SevenProduct.Packed.digit (Spectrum.stars r k z.weights) x.val == z.scores.atCut x.val

private theorem loss_total (patterns : Patterns r) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0) (z : Table)
    (ok : z.test r k = true) (m : ℕ) :
    PhysicalCutMasks.total m (fun x : Cells r => (loss z.weights (field k x) : ℤ)) =
      (Pivot.total r m z.scores : ℤ) := by
  obtain ⟨ready, digits⟩ := Bool.and_eq_true_iff.mp ok
  have eq : Pivot.total r m z.scores = z.scores.sumOver (2^(r+1)) m := by
    simp only [Pivot.total, countBits_eq, Peaks.sumOver]
  rw [eq, Peaks.sum_eq, length, Nat.cast_sum, PhysicalCutMasks.total]
  apply Finset.sum_congr rfl
  intro x _
  have h := Spectrum.read_stars patterns rk zero z.weights ready x
  rw [beq_iff_eq.mp (List.all_eq_true.mp digits x (List.mem_finRange x)), cachedField_eq] at h
  simp only [LocalStarPrice.value, one_mul, zero_sub, neg_inj] at h
  cases e : m.testBit x.val <;> simp [switch, GraphCutSpan.bit, e, h]

def Table.paid (r m : ℕ) (z : Table) :=
  decide (2*edgeSum z.weights + Pivot.total r m z.scores <
    z.weights.threshold*((countBits r m).log2+1))

def check (r : ℕ) (tables : Array Table) (idx m : ℕ) :=
  tables[idx]?.any (Table.paid r m)

theorem safe (patterns : Patterns r) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0) (tables : Array Table)
    (valid : tables.toList.all (Table.test r k) = true) :
    Spaces.Safe r k (check r tables) := by
  intro n i j distinct odd image rank a m rep ok
  unfold check at ok
  cases e : tables[a]? with
  | none => simp [e] at ok
  | some z =>
    rw [e, Option.any_some] at ok
    have mem : z ∈ tables.toList := by
      apply Array.mem_toList_iff.mpr
      exact Array.mem_of_getElem? e
    have good := List.all_eq_true.mp valid z mem
    have scale := (of_decide_eq_true (Bool.and_eq_true_iff.mp good).1).1
    have bound := WeightedStarBudget.bound_with_loss i j distinct odd z.weights _
      (localLoss rep image rank _ (field_read _) (field_small _) z.weights)
    dsimp only at bound
    rw [← sum_eq, scale, Nat.cast_zero, zero_mul, add_zero, loss_total patterns rk zero z good] at bound
    have pay := of_decide_eq_true ok
    rw [dimension rep image rank] at pay
    exact False.elim (pay.not_ge (by exact_mod_cast bound))

end Levine.ChartWalshPrice.Adaptive.Pivot.Vertex
