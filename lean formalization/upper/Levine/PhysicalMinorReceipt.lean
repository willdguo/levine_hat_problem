import Mathlib.Data.Nat.Bitwise
import Levine.GradientMask
import Levine.GraphicMinorDual

/-! To exhibit a non-graphic minor it suffices to name four actual cuts,
four unit columns and some zero columns. The pivot test verifies that every
physical cut vanishing on all the distinguished columns is zero. -/
namespace Levine.PhysicalMinorReceipt
open Anchor CutSpace QuotientBridge GraphicMinor.Codes
open scoped Classical

structure Witness (r : ℕ) where
  rows : Fin 4 → GraphicMinor.Codes.Code (r+4)
  units : Fin 4 → Fin 15
  rest : List (Fin 15)

namespace Witness

def piv {r : ℕ} (w : Witness r) : Fin (4+w.rest.length) → Fin 15 :=
  Fin.addCases w.units w.rest.get

def selected {r : ℕ} (w : Witness r) : Fin 4 ↪ Fin (4+w.rest.length) := Fin.castAddEmb _

def column {r : ℕ} (w : Witness r) (field : GraphicMinor.Codes.Code (r+4) → ℕ) (v : Fin 15) :=
  word (fun t => if (field (w.rows t)).testBit v.val then (1:Bit) else 0)

def verified {r : ℕ} (w : Witness r) (field : GraphicMinor.Codes.Code (r+4) → ℕ) (m : ℕ) :=
  decide (∀ t, m.testBit (w.rows t).val=true) &&
  decide (∀ t a, (field (w.rows t)).testBit (w.piv a).val=decide (w.selected t=a)) &&
  decide (∀ x : GraphicMinor.Codes.Code (r+4), m.testBit x.val=true →
    (∀ a, (field x).testBit (w.piv a).val=false) → field x=0) &&
  GraphicMinor.Forbidden.roster.all fun M =>
    (List.finRange 15).any fun v => !M.testBit (w.column field v).val

/-- Precompute the indices that must be active and the nonzero cuts missed
by the pivots. A single witness can then reject many proposed spaces. -/
structure Receipt (r : ℕ) where
  witness : Witness r
  required : ℕ
  forbidden : ℕ

private def edgeMask : List (Fin 15) → ℕ
  | [] => 0
  | e :: es => 2^e.val ||| edgeMask es

private theorem misses (z : ℕ) (es : List (Fin 15)) (h : ∀ e∈es, z.testBit e.val=false) :
    z &&& edgeMask es = 0 := by
  induction es with
  | nil => simp [edgeMask]
  | cons e es ih =>
    rw [edgeMask, Nat.and_or_distrib_left, Nat.and_two_pow, h e List.mem_cons_self,
      ih (fun e he => h e (List.mem_cons_of_mem _ he))]
    simp

def Receipt.static {r : ℕ} (a : Receipt r) (field : GraphicMinor.Codes.Code (r+4) → ℕ) :=
  let w := a.witness
  decide (∀ t, a.required.testBit (w.rows t).val=true) &&
  decide (∀ t j, (field (w.rows t)).testBit (w.piv j).val=decide (w.selected t=j)) &&
  decide (∀ x : GraphicMinor.Codes.Code (r+4), a.forbidden.testBit x.val=false →
    field x &&& edgeMask (List.ofFn w.piv)=0 → field x=0) &&
  GraphicMinor.Forbidden.roster.all fun M =>
    (List.finRange 15).any fun v => !M.testBit (w.column field v).val

def Receipt.accepts {r : ℕ} (a : Receipt r) (m : ℕ) :=
  ((a.required &&& m) == a.required) && ((a.forbidden &&& m) == 0)

theorem Receipt.verified_of_accepts {r m : ℕ} (a : Receipt r) (field : GraphicMinor.Codes.Code (r+4) → ℕ)
    (valid : a.static field=true) (ok : a.accepts m=true) : a.witness.verified field m=true := by
  simp only [static, Bool.and_eq_true, decide_eq_true_eq] at valid
  obtain ⟨⟨⟨required, pivots⟩, unique⟩, conflict⟩ := valid
  obtain ⟨kept, skipped⟩ := Bool.and_eq_true_iff.mp ok
  simp only [verified, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨⟨fun t => ?_, pivots⟩, fun x hx => ?_⟩,conflict⟩
  · have h := congrArg (fun n : ℕ => n.testBit (a.witness.rows t).val) (beq_iff_eq.mp kept)
    simpa only [Nat.testBit_and, required t, Bool.true_and] using h
  · intro none
    apply unique x
    · have h := congrArg (fun n : ℕ => n.testBit x.val) (beq_iff_eq.mp skipped)
      simpa only [Nat.testBit_and, hx, Bool.and_true, Nat.zero_testBit] using h
    · apply misses
      intro e he
      obtain ⟨j, rfl⟩ := List.mem_ofFn.mp he
      exact none j

private theorem read_slot (m : ℕ) (v : Fin 15) :
    GradientMask.signBits m (numbered v) = (if m.testBit v.val then (1 : Bit) else 0) := by
  simp only [GradientMask.signBits, GradientMask.cutBits, numbered.symm_apply_apply]

theorem excludes {n r m : ℕ} (i j : Point → Fin n)
    (field : GraphicMinor.Codes.Code (r+4) → ℕ)
    (cover : ∀ c∈LinearMap.range (cutMap i j), ∃ x : GraphicMinor.Codes.Code (r+4),
      m.testBit x.val=true ∧ GradientMask.signBits (field x)=c)
    (inside : ∀ x : GraphicMinor.Codes.Code (r+4), m.testBit x.val=true →
      GradientMask.signBits (field x)∈LinearMap.range (cutMap i j))
    (w : Witness r) (ok : w.verified field m = true) : False := by
  simp only [verified, Bool.and_eq_true, decide_eq_true_eq] at ok
  obtain ⟨⟨⟨active, pivots⟩, unique⟩, missing⟩ := ok
  let S := LinearMap.range (cutMap i j)
  let P (a) := numbered (w.piv a)
  let F (t) := GradientMask.signBits (field (w.rows t))
  have deter : GraphicMinor.Determines i j P := by
    intro c hc zero
    obtain ⟨x, hx, lift⟩ := cover c hc
    have empty := unique x hx (fun a => by
      have raw := congrFun lift (P a)
      rw [zero a] at raw
      change GradientMask.signBits (field x) (numbered (w.piv a)) = 0 at raw
      rw [read_slot] at raw
      cases hx : (field x).testBit (w.piv a).val <;> simp_all)
    rw [← lift, empty]
    funext v
    simp [GradientMask.signBits, GradientMask.cutBits]
  have actual (t) : F t∈S := by
    change GradientMask.signBits (field (w.rows t)) ∈ S
    exact inside _ (active t)
  have sys (t a) : F t (P a) = (if w.selected t = a then 1 else 0) := by
    change GradientMask.signBits _ (numbered _) = _
    rw [read_slot, pivots]
    simp
  obtain ⟨M,member,_,covers⟩ := GraphicMinor.Dual.masks_of_pivots i j P deter w.selected F actual sys
  obtain ⟨v,_,absent⟩ := List.any_eq_true.mp (List.all_eq_true.mp missing M member)
  have appears := covers (numbered v)
  have cols : (w.column field v) = word (fun t => F t (numbered v)) := by
    unfold column
    apply congrArg word
    funext t
    exact (read_slot _ _).symm
  rw [cols, appears] at absent
  contradiction

end Witness
end Levine.PhysicalMinorReceipt
