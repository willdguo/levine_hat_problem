import Levine.PhysicalStarPatterns
import Levine.PhysicalCutMaskCoordinates
import Levine.Quotient.CensusCosts

/-! The cut space of a physical layout can be read directly
from its list of vertex stars. The chart coordinates consist of four character coordinates
and one coordinate for each quotient generator. -/
namespace Levine.PhysicalLayoutSpan

open Anchor CutSpace Quotient QuotientBridge PhysicalCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (packed)

private def widen {d : ℕ} (hd : d ≤ 11) (x : Code d) : SpaceCensus.Code :=
  ⟨x.val, x.isLt.trans_le (Nat.pow_le_pow_right (n := 2) (by decide) hd)⟩

/-- One bit for each point of the chart. -/
def cutMask {d : ℕ} (hd : d ≤ 11) (stars : List (Code d)) :=
  SpaceCensus.Packed.members (stars.map (widen hd))

private def pad (d : ℕ) : Cube d →ₗ[Bit] Cube 11 where
  toFun v j := if h : j.val < d then v ⟨j.val, h⟩ else 0
  map_add' a b := by ext j; dsimp; split <;> simp
  map_smul' z a := by ext j; dsimp; split <;> simp

private theorem pad_inj {d : ℕ} (hd : d ≤ 11) : Function.Injective (pad d) := by
  intro u v h
  funext j
  have eq := congrFun h (⟨j.val, j.isLt.trans_le hd⟩ : Fin 11)
  simpa [pad, j.isLt] using eq

private theorem vector_widen {d : ℕ} (hd : d ≤ 11) (x : Code d) :
    SpaceCensus.vector (widen hd x) = pad d (vector x) := by
  funext j
  by_cases h : j.val < d
  · simp [pad, SpaceCensus.vector, QuotientRankOne.unpack, widen, vector, h]
  · have ht : x.val < 2 ^ j.val :=
      x.isLt.trans_le (Nat.pow_le_pow_right (n := 2) (by decide) (by omega))
    simp [pad, SpaceCensus.vector, QuotientRankOne.unpack, widen, h, Nat.testBit_lt_two_pow ht]

private def generated {d : ℕ} (xs : List (Code d)) : Submodule Bit (Cube d) :=
  Submodule.span Bit {v | ∃ x ∈ xs, vector x = v}

private theorem padded_span {d : ℕ} (hd : d ≤ 11) (xs : List (Code d)) :
    (generated xs).map (pad d) = SpaceCensus.decode (xs.map (widen hd)) := by
  rw [generated, Submodule.map_span, RankSeven.Ambient.decode_span]
  congr 1
  ext y
  constructor
  · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact ⟨widen hd x, List.mem_map_of_mem hx, vector_widen hd x⟩
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hu
    exact ⟨vector x, ⟨x, hx, rfl⟩, (vector_widen hd x).symm⟩

private theorem map_read {V W : Type*} [AddCommGroup V] [AddCommGroup W] [Module Bit V]
    [Module Bit W] (F : V →ₗ[Bit] W) (inj : Function.Injective F) (S : Submodule Bit V) (x : V) :
    F x ∈ S.map F ↔ x ∈ S := by
  constructor
  · rintro ⟨z, hz, h⟩
    exact inj h ▸ hz
  · exact fun h => ⟨x, h, rfl⟩

theorem cutMask_read {d : ℕ} (hd : d ≤ 11) (xs : List (Code d)) (x : Code d) :
    (cutMask hd xs).testBit x.val = true ↔ vector x ∈ generated xs := by
  change (SpaceCensus.Packed.members _).testBit (widen hd x).val = true ↔ _
  rw [SpaceCensus.Packed.members_bit, ← SpaceCensus.decode_mem, ← padded_span, vector_widen]
  exact map_read (pad d) (pad_inj hd) _ _

private theorem star_span (r k : ℕ) (xs : List (Code (r+4))) (word : Code (r+4) → ℕ)
    (read : ∀ x, GradientMask.signBits (word x) = packed r k (vector x)) :
    (generated xs).map (packed r k) = PhysicalStarPatterns.spanOf (xs.map word) := by
  rw [generated, Submodule.map_span, PhysicalStarPatterns.spanOf]
  congr 1
  ext y
  constructor
  · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact ⟨word x, List.mem_map_of_mem hx, read x⟩
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hu
    exact ⟨vector x, ⟨x, hx, rfl⟩, (read x).symm⟩

/-- The membership mask at a search leaf describes every cut of the
actual graph, including when the scoring rule sees further hats. -/
theorem represents {r k n : ℕ} (hr : r+4 ≤ 11) {i j : Point → Fin n} (xs : List (Code (r+4)))
    (word : Code (r+4) → ℕ) (read : ∀ x, GradientMask.signBits (word x) = packed r k (vector x))
    (p : LowStarChart.Pattern i j (xs.map word))
    (rank : Module.finrank Bit (SpaceCensus.decode (SpaceCensus.Archive.basis r k)) = r) :
    Represents r k (cutMask hr xs) i j := by
  intro x
  rw [cutMask_read, PhysicalStarPatterns.cut_span p, ← star_span r k xs word read]
  exact (map_read (packed r k) (RankSeven.Ambient.packed_injective rank) _ _).symm

end Levine.PhysicalLayoutSpan
