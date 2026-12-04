import Levine.PhysicalStarPatterns
import Levine.GraphicMinorCodes
import Levine.Quotient.CensusPacked

/-! Each chosen hat contributes one generator of the physical cut space. Its
chart code translates the current membership mask by XOR. At a completed
layout this gives the exact cut space, even when several hats have the same
star or the graph has several connected components. -/
namespace Levine.GraphCutSpan

open Anchor CutSpace QuotientBridge PhysicalStarPatterns
open GraphicMinor.Codes (Code vector xor)

private def address {d : ℕ} (x : Code d) : SpaceCensus.Code :=
  ⟨x.val % 2048, Nat.mod_lt _ (by decide)⟩

private theorem address_eq {d : ℕ} (small : d ≤ 11) (x : Code d) : (address x).val = x.val :=
  Nat.mod_eq_of_lt (x.isLt.trans_le (Nat.pow_le_pow_right (by decide) small))

/-- Starting with the zero cut, adjoin the chosen generators one at a time. -/
def mask {d : ℕ} (tag : ℕ → Code d) : List ℕ → ℕ
  | [] => 1
  | t :: ts => let old := mask tag ts
               old ||| SpaceCensus.Packed.shift (address (tag t)) old

private theorem insert_bit {d : ℕ} (small : d ≤ 11) (tag : ℕ → Code d) (t : ℕ)
    (ts : List ℕ) (x : Code d) :
    (mask tag (t :: ts)).testBit x.val =
      ((mask tag ts).testBit x.val || (mask tag ts).testBit (xor x (tag t)).val) := by
  have shift := SpaceCensus.Packed.shift_bit (address (tag t)) (mask tag ts) (address x)
  simp only [SpaceCensus.wordXor, address_eq small] at shift
  simp only [mask, Nat.testBit_or, shift, GraphicMinor.Codes.xor]

private theorem span_cons (t : ℕ) (ts : List ℕ) :
    spanOf (t :: ts) = spanOf ts ⊔ Submodule.span Bit {LowStarChart.star t} := by
  have union : {c | ∃ z ∈ t :: ts, LowStarChart.star z = c} =
      {c | ∃ z ∈ ts, LowStarChart.star z = c} ∪ {LowStarChart.star t} := by
    ext c
    simp only [Set.mem_setOf_eq, List.mem_cons, Set.mem_union, Set.mem_singleton_iff]
    constructor
    · rintro ⟨z, (rfl | hz), rfl⟩
      · exact Or.inr rfl
      · exact Or.inl ⟨_, hz, rfl⟩
    · rintro (⟨z, hz, rfl⟩ | rfl)
      · exact ⟨_, Or.inr hz, rfl⟩
      · exact ⟨_, Or.inl rfl, rfl⟩
  unfold spanOf
  rw [union, Submodule.span_union]

private theorem bit_mem (S : Submodule Bit (Point → Bit)) (u y : Point → Bit) :
    y ∈ S ⊔ Submodule.span Bit {u} ↔ y ∈ S ∨ y + u ∈ S := by
  have twice (v : Point → Bit) : v + u + u = v := by
    funext e
    exact (by decide : ∀ x a : Bit, x + a + a = x) _ _
  constructor
  · intro h
    obtain ⟨a, ha, b, hb, eq⟩ := Submodule.mem_sup.mp h
    obtain ⟨s, rfl⟩ := Submodule.mem_span_singleton.mp hb
    rcases Quotient.bit_cases s with zero | one
    · rw [zero, zero_smul, add_zero] at eq
      exact Or.inl (eq ▸ ha)
    · rw [one, one_smul] at eq
      exact Or.inr (eq ▸ (twice a).symm ▸ ha)
  · rintro (h | h)
    · exact (le_sup_left : S ≤ S ⊔ Submodule.span Bit {u}) h
    · exact Submodule.mem_sup.mpr ⟨_, h, u, Submodule.mem_span_singleton_self _, twice y⟩

theorem span_read {d : ℕ} (small : d ≤ 11) (F : Quotient.Cube d →ₗ[Bit] (Point → Bit))
    (inj : Function.Injective F) (tag : ℕ → Code d) (stars : List ℕ)
    (read : ∀ t ∈ stars, LowStarChart.star t = F (vector (tag t))) (x : Code d) :
    (mask tag stars).testBit x.val = true ↔ F (vector x) ∈ spanOf stars := by
  induction stars generalizing x with
  | nil =>
    have zero : vector (0 : Code d) = 0 := by funext e; simp [GraphicMinor.Codes.vector]
    simp only [mask, Nat.testBit_one_eq_true_iff_self_eq_zero, spanOf, List.not_mem_nil,
      false_and, exists_false, Set.setOf_false, Submodule.span_empty, Submodule.mem_bot]
    constructor
    · intro h
      have eq : x = 0 := Fin.ext h
      rw [eq, zero, map_zero]
    · intro h
      change x.val = (0 : Code d).val
      apply congrArg Fin.val
      apply GraphicMinor.Codes.vector_injective
      apply inj
      rw [zero, map_zero, h]
  | cons t ts ih =>
    have tail := ih (fun z hz => read z (List.mem_cons_of_mem _ hz))
    rw [insert_bit small, Bool.or_eq_true, tail, tail, span_cons, bit_mem,
      GraphicMinor.Codes.vector_xor, map_add, read t List.mem_cons_self]

end Levine.GraphCutSpan
