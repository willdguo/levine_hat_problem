import Levine.GradientReceipts

/-! Sum the checked upper bounds and use the same orientation for all
cuts. A second price may be used for an individual orientation. -/
namespace Levine.GradientLanes
open Anchor CutSpace FiniteGame GradientColumn GradientCutIndex GradientMask GradientMixture
open GradientOrientation GradientTransport GraphicGradient QuotientBridge WeightedCuts
open PhysicalBasis GradientSigning SevenProduct.Packed Finset
open scoped BigOperators

set_option maxHeartbeats 1800000

def Paid {m : ℕ} (F : Form m) (a n : Point → ℕ) (z : Fin 1024) : Prop :=
  ∃ w : Weights, (∃ j, 0 < w j) ∧
    5 * (∑ u : Fin (2^m), (oriented F.edge (coeff a n) (CensusOrientation.bitRepresentative z)).cap
      (physicalWeights w) (cutBits (rowMask F.rows u))) ≤ 16 * (2^m : ℕ) * (∑ j, (w j : ℤ))

namespace Page
variable {m k : ℕ} (p : Page m) (b : Batch k)

def allowance (skipped : Option (Fin k)) (i : Fin k) : ℤ :=
  if skipped = some i then 20000000 else 0

def extra (skipped : Option (Fin k)) : ℤ :=
  match skipped with
  | none => 0
  | some j => vector (allowance (some j))

def budget (m : ℕ) (b : Batch k) : ℤ := 16 * (2^m : ℕ) * (∑ j, (b.w j : ℤ))

def total (skipped : Option (Fin k)) : Bool :=
  decide (budget m b ≤ 100000000) &&
    accepted (budget m b * ones k + extra skipped -
      5 * (List.ofFn fun u : Fin (2^m) => p.code k u.val).sum) k

theorem summed {a n : Point → ℕ} {F : Form m} (hm : 2^m ≤ 1024)
    (checks : ∀ u, p.check b a n F.rows u = true) (skipped : Option (Fin k))
    (ok : p.total b skipped = true) (i : Fin k) (hi : skipped ≠ some i) :
    5 * (∑ u : Fin (2^m), p.amount u.val i) ≤ budget m b := by
  obtain ⟨lim,e⟩ := Bool.and_eq_true_iff.mp ok
  have high : budget m b ≤ 100000000 := of_decide_eq_true lim
  have low : 0 ≤ budget m b := by unfold budget; positivity
  have extraEq : vector (allowance skipped) = extra skipped := by
    cases skipped with
    | none => exact vector_zero _
    | some => rfl
  suffices 5 * (∑ u : Fin (2^m), p.amount u.val i) ≤ budget m b + allowance skipped i by
    simpa only [allowance,if_neg hi,add_zero] using this
  apply vector_dominates (fun j => budget m b + allowance skipped j)
    (fun j => 5 * (∑ u : Fin (2^m), p.amount u.val j)) _ _ i
  · intro j
    have small (u : Fin (2^m)) := (p.encoded (checks u)).2 j
    have lo : 0 ≤ ∑ u : Fin (2^m), p.amount u.val j := sum_nonneg fun u _ => (small u).1
    have up : (∑ u : Fin (2^m), p.amount u.val j) ≤ 1024 * 2048 := by
      apply (sum_le_sum fun u _ => (small u).2).trans
      simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
      omega
    dsimp only [marker, allowance]
    split <;> omega
  · have enc (u : Fin (2^m)) := (p.encoded (checks u)).1
    rw [vector_add, constant, extraEq, vector_mul, vector_sum]
    simp_rw [enc]
    rwa [List.sum_ofFn] at e

theorem paid {a n : Point → ℕ} (F : Form m)
    (hm : 2^m ≤ 1024) (checks : ∀ u, p.check b a n F.rows u = true)
    (skipped : Option (Fin k)) (ok : p.total b skipped = true) (i : Fin k) (hi : skipped ≠ some i)
    (active : ∀ u : Fin (2^m), ∀ t, cutBits (rowMask F.rows u) (F.edge t) = u.val.testBit t.val) :
    Paid F a n (b.labels i) := by
  refine ⟨b.w, b.pos, ?_⟩
  apply le_trans _ (p.summed b (F:=F) hm checks skipped ok i hi)
  exact mul_le_mul_of_nonneg_left
    (sum_le_sum fun u _ => p.cap_at b a n F.rows u (checks u) i F.edge (active u)) (by decide)

end Page

def Active {m : ℕ} (F : Form m) : Prop :=
  ∀ u : Fin (2^m), ∀ t, cutBits (rowMask F.rows u) (F.edge t) = u.val.testBit t.val

theorem safe {m : ℕ} (F : Form m) (a n : Point → ℕ)
    (sign : Certified (binary F) a n)
    (prices : Active F → ∀ z, Paid F a n z) : F.Safe := by
  intro N i j basis sys read f high
  have eq : binary F = fun t => (basis t).val := funext read
  rw [eq] at sign
  obtain ⟨support,k,q,full,tested⟩ := sign
  obtain ⟨z, needs⟩ := high_requires_native i j F.edge basis sys q full (coeff a n) support tested
  have active : Active F := by
    intro u t
    rw [cut_rowMask basis F.rows read, at_pivot basis F.edge sys]
  obtain ⟨w,⟨t, ht⟩, reject⟩ := prices active z
  have positive : 0 < physicalWeights w (numbered t) := by
    simpa only [physicalWeights, numbered.symm_apply_apply] using ht
  have lower := needs _ ⟨_, positive⟩ f high
  let cap := (oriented F.edge (coeff a n) (CensusOrientation.bitRepresentative z)).cap (physicalWeights w)
  have count : Nat.card (LinearMap.range (cutMap i j)) = 2^m := by
    simpa using Nat.card_congr (cuts basis).symm
  have weightTotal : (∑ v, (physicalWeights w v : ℤ)) = ∑ t, (w t : ℤ) := by
    simpa only [physicalWeights, numbered.symm_apply_apply] using
      (Equiv.sum_comp numbered (fun v => (physicalWeights w v : ℤ))).symm
  change 16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ v, (physicalWeights w v : ℤ)) <
      5*QuotientBridge.rangeSum (cutMap i j) (fun x => cap (bits x)) at lower
  rw [count, weightTotal, GradientNative.physical_rows i j basis F.rows read cap] at lower
  exact not_lt_of_ge reject lower

end Levine.GradientLanes
