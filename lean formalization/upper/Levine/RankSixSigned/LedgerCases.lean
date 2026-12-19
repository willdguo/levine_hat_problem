import Levine.RankSixSigned.ColourLedger
import Levine.RankSixSigned.HubData

/-! A single price can exclude a page orientation outright. Otherwise
we use an endpoint-colour test for each of the four off-page edges. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GradientMask GradientMixture
open private pop_eq from Levine.RankSixSigned.PageKeys
open private page_eq price_bound from Levine.RankSixSigned.ColourLedger
open private total_members from Levine.PhysicalCutMaskBatch
open private pack_word from Levine.SmallCutWords
open private touches from Levine.RankSixSigned.HubSigns

set_option maxHeartbeats 165000
set_option maxRecDepth 65536

def Ledger.peak (t : Ledger) (x : ℕ) : ℤ := max (t.cap 0 x 0) (t.cap 0 x 1)

def Ledger.cost (t : Ledger) (m : ℕ) :=
  (List.ofFn fun x : Cells 6 => t.peak x.val * switch m x.val).sum

def Ledger.excludes (t : Ledger) (m : ℕ) :=
  decide (5*t.cost m ≤ 16*(pop m:ℤ)*t.price.mass)

def Ledger.resolves (t : Ledger) (m : ℕ) : Prop :=
  t.excludes m = true ∨ ∀ u ∈ free, t.test m u = true

variable {n m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem cost_bound (model : PageModel i j) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) (right : model.row 1 = 0)
    (t : Ledger) (checked : t.Checked (model.row 0)) : t.excludes m ≠ true := by
  intro bad
  unfold Ledger.excludes at bad
  have budget := of_decide_eq_true bad
  let w := LowSigned.field t.price.weights
  have big := high_envelope model rep chart rank high w ⟨0,checked.pos⟩
  have weights : (∑ u, (w u : ℤ)) = t.price.mass := by
    rw [LowSigned.Price.mass,List.sum_ofFn,Nat.cast_sum]
  rw [weights,←pop_eq] at big
  have bound : (∑ x : Members 6 m, envelope model.row w (signBits (field 251 x.val))) ≤
      t.cost m := by
    have eq := total_members m (fun x : Cells 6 => t.peak x.val)
    unfold total at eq
    rw [Ledger.cost,List.sum_ofFn,eq]
    apply Finset.sum_le_sum
    intro x _
    rw [envelope, pack_word _ (field_small _ _)]
    apply Finset.sup'_le
    intro y hy
    rw [page_eq model.row right]
    have ub := price_bound checked (u:=0) (by decide) x.val y (List.mem_toFinset.mp hy)
    unfold Ledger.peak
    apply ub.trans
    rcases Quotient.bit_cases (signBits y (numbered 0)) with h|h <;> rw [h]
    · exact le_max_left _ _
    · exact le_max_right _ _
  exact (not_lt_of_ge (le_trans (mul_le_mul_of_nonneg_left bound (by decide : (0:ℤ) ≤ 5)) budget)) big

theorem all_incident (different : ∀ v, i v ≠ j v) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) (s : Sheets)
    (cuts : labels s = true) (keys : keyCheck s m = true)
    (prices : ∀ z : Fin 64, z = 0 ∨ z = 10 ∨ z = 48 ∨ z = 58 →
      ∃ t : Ledger, t.Checked z ∧ t.resolves m) :
    ∀ u : Fin 15, touchesHub i j (numbered u) := by
  obtain ⟨model⟩ := page_model different chart
  have keep := keys_of_check model rep chart rank high s cuts keys
  simp only [survives,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at keep
  obtain ⟨t,checked,done⟩ := prices (model.row 0) (by simpa only [or_assoc] using keep.2)
  rcases done with cheap | tests
  · exact (cost_bound model rep chart rank high keep.1 t checked cheap).elim
  intro u
  by_cases hu : u ∈ free
  · exact ledger_incident model rep chart rank high keep.1 t checked u hu (tests u hu)
  · exact touches different chart u hu

end Levine.RankSixSigned
