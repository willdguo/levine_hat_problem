import Levine.LocalDoubleFast
import Levine.PhysicalMinorRoster

/-! Check a reusable minor witness once. The largest mask avoiding its
forbidden cuts contains every mask to which the witness may be applied.
For a pivot set to distinguish the zero cut it suffices that its edge
columns cover the nonzero bits of this largest mask. -/
namespace Levine.LocalDoubleCut.Fast

open PhysicalCutMasks PhysicalMinorReceipt
open private edgeMask from Levine.PhysicalMinorReceipt

private theorem edge_in (es : List (Fin 15)) (e : Fin 15) (mem : e ∈ es) :
    (edgeMask es).testBit e.val = true := by
  induction es with
  | nil => simp at mem
  | cons d es ih =>
    rw [edgeMask, Nat.testBit_or, Bool.or_eq_true]
    rcases List.mem_cons.mp mem with rfl | later
    · exact .inl (by rw [Nat.testBit_two_pow]; simp)
    · exact .inr (ih later)

private def largest {r : ℕ} (a : Witness.Receipt r) :=
  (2^(2^(r+4))-1) ^^^ a.forbidden

def reusable {r : ℕ} (k : ℕ) (a : Witness.Receipt r) :=
  decide (∀ t, a.required.testBit (a.witness.rows t).val = true) &&
    a.witness.quick (field k) (Witness.chartColumns r k) (largest a)

theorem static_of_reusable {r k : ℕ} (a : Witness.Receipt r)
    (ok : reusable k a = true) : a.static (field k) = true := by
  obtain ⟨req, quick⟩ := Bool.and_eq_true_iff.mp ok
  have good := a.witness.verified_of_packedTest _ _ (Witness.chartColumns_read r k)
    (largest a) (a.witness.packedTest_of_quick _ _ _ quick)
  simp only [Witness.verified, Bool.and_eq_true, decide_eq_true_eq] at good
  obtain ⟨⟨⟨_,piv⟩, unique⟩, conflict⟩ := good
  simp only [Witness.Receipt.static, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨⟨of_decide_eq_true req, piv⟩, ?_⟩, conflict⟩
  intro x allowed miss
  apply unique x
  · rw [largest, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, decide_eq_true x.isLt, allowed]
    rfl
  intro j
  have bit := congrArg (fun m : ℕ => m.testBit (a.witness.piv j).val) miss
  simpa only [Nat.testBit_and, edge_in _ _ (List.mem_ofFn.mpr ⟨j,rfl⟩),
    Bool.and_true,Nat.zero_testBit] using bit

open private budget from Levine.LocalDoubleFast

def precheck {r : ℕ} (L k : ℕ) (w : Receipt r) :=
  decide (L ≤ MiddleRankCosts.lookup (SpaceCensus.Archive.basis r k) 0) &&
  w.prices.all (fun t => LocalStarPrice.rawValid t.1 && t.2 == budget (r:=r) k t.1) &&
  w.minors.all (reusable k)

theorem data_of_precheck {r L k : ℕ} (w : Receipt r)
    (ok : precheck L k w = true) : data L k w = true := by
  obtain ⟨prices, minors⟩ := Bool.and_eq_true_iff.mp ok
  exact Bool.and_eq_true_iff.mpr ⟨prices, List.all_eq_true.mpr
    (fun a ha => static_of_reusable a (List.all_eq_true.mp minors a ha))⟩

end Levine.LocalDoubleCut.Fast
