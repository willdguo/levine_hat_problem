import Levine.BookPairPacked
import Levine.BookPairTransport
import Levine.GraphRankOneUnsigned

/-! A single book has at most ten visible hats. The table gives an
integer upper bound on its sixteen scores for each visible word. Its
sum is preserved whenever those hats occur inside a larger pair. -/

namespace Levine.BookPair
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 1600000

structure Local where
  last : ℕ
  chart : Chart
  caps : Array ℕ
  total : ℤ

def Local.count (L : Local) := L.last+1

def Local.value (L : Local) (j : ℕ) : ℤ := ((L.caps[j/32]! >>> (12*(j%32)))%4096 : ℕ)

def Local.cap (L : Local) (w : Word L.count) : ℤ := L.value (GraphPrice.visible _ w).val

def Local.valid (L : Local) : Bool :=
  (List.finRange (2^L.count)).all (fun j => below (L.chart.packed (binaryWord _ j) 0) (L.value j.val)) &&
  decide ((∑ j : Fin (2^L.count),L.value j.val)=L.total)

theorem Local.value_bounds (L : Local) (j : ℕ) : 0≤L.value j ∧ L.value j≤4095 := by
  have hh := Nat.mod_lt (L.caps[j/32]! >>> (12*(j%32))) (by decide : 0<4096)
  unfold Local.value
  omega

private theorem shifted_zero : ∀ r : Code,shifted 0 r=r := by decide +kernel

theorem Local.score_le (L : Local) (good : L.valid=true) (w : Word L.count) (r : Code) : L.chart.score w r ≤ L.cap w := by
  have checks := (Bool.and_eq_true_iff.mp good).1
  let j := GraphPrice.visible _ w
  have ck := List.all_eq_true.mp checks j (List.mem_finRange j)
  have input : binaryWord (L.last+1) j=w := by
    funext i
    exact GraphPrice.binary_bit _ _
  rw [input,←Chart.packed_eq] at ck
  have b := L.value_bounds j.val
  have sc (s : Code) := L.chart.score_abs w (shifted 0 s)
  have result := below_sound _ _ (by rw [abs_le];omega) (fun t => (sc t).trans (by decide)) ck r
  simpa only [shifted_zero] using result

theorem Local.sum_cap (L : Local) (good : L.valid=true) : (∑ w,L.cap w)=L.total := by
  change (∑ w,L.value (GraphPrice.visible _ w).val)=_
  rw [(GraphPrice.visible L.count).sum_comp (fun t => L.value t.val)]
  exact of_decide_eq_true (Bool.and_eq_true_iff.mp good).2

/-- Physical labels of the distinct hats of a local chart, in its
first-occurrence order. -/
def placed {k : ℕ} (mapping last : ℕ) (i : Fin k) : Fin (last+1) :=
  Fin.ofNat (last+1) ((mapping >>> (5*i.val))%32)

def CheckedView (C : Chart) (last : ℕ) (L : Local) (mapping : ℕ) : Prop :=
  Function.Injective (placed (k:=L.count) mapping last) ∧
  (∀ j : Fin 16,placed mapping last (L.chart.hat L.last j.val)=C.hat last j.val) ∧
  ∀ t : Fin 7,L.chart.weight t=C.weight t

instance (C : Chart) (last : ℕ) (L : Local) (mapping : ℕ) : Decidable (CheckedView C last L mapping) := by
  unfold CheckedView
  infer_instance

def CheckedView.embedding {C last L mapping} (h : CheckedView C last L mapping) : Fin L.count ↪ Fin (last+1) :=
  ⟨placed mapping last,h.1⟩

theorem CheckedView.score {C last L mapping} (h : CheckedView C last L mapping) (w : Word (last+1)) (r : Code) :
    C.score w r=L.chart.score (SevenProduct.restrict h.embedding w) r := by
  unfold Chart.score
  apply Finset.sum_congr rfl
  intro t _
  have ht (j : ℕ) (hj : j<16) : placed mapping last (L.chart.hat L.last j)=C.hat last j := h.2.1 ⟨j,hj⟩
  simp only [SevenProduct.restrict,embedding,Function.Embedding.coeFn_mk,h.2.2,
    ht 0 (by decide),ht 1 (by decide),ht (2*(t.val+1)) (by omega),ht (2*(t.val+1)+1) (by omega)]

end Levine.BookPair
