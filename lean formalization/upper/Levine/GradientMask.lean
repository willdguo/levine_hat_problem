import Levine.GradientDistance

/-! The packed native table counts the set bits of `cut AND (negative
XOR character)` in the fifteen physical positions. Its range over the
sixteen characters gives the signed spread for one exterior, or one
eighth of the signed spread when all exterior weights are one. -/

namespace Levine.GradientMask

open Anchor CutSpace GradientDistance GradientScreen QuotientBridge Finset
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators Classical

def cutBits (cut : ℕ) (v : Point) := cut.testBit (numbered.symm v).val

def signBits (negative : ℕ) (v : Point) : Bit := if cutBits negative v then 1 else 0

def entry (cut negative : ℕ) (r : Fin 16) : ℤ :=
  Quotient.pop15 (cut &&& (negative ^^^ Quotient.simplexMask r.val))

def range {I : Type*} [Fintype I] [Nonempty I] (f : I → ℤ) := univ.sup' univ_nonempty f - univ.inf' univ_nonempty f

def distanceRange (cut negative : ℕ) := range (entry cut negative)

theorem ordinary_entry (cut negative : ℕ) (r : Fin 16) :
    ordinary (cutBits cut) (signBits negative) (pointOfNat r.val) = entry cut negative r := by
  unfold ordinary entry Quotient.pop15
  rw [← Equiv.sum_comp numbered (fun v => indicator (cutBits cut v && decide (signBits negative v ≠ dot (pointOfNat r.val) v.val))), pop_eq_sum]
  apply sum_congr rfl
  intro j _
  rw [Nat.testBit_and, Nat.testBit_xor, simplex_bit]
  simp only [cutBits, signBits, numbered.symm_apply_apply, member]
  exact congrArg (fun h : Bool => indicator (cut.testBit j.val && h))
    ((by decide : ∀ b : Bool, ∀ a : Bit, decide ((if b then (1 : Bit) else 0) ≠ a) = (b != decide (a≠0))) _ _)

private theorem le_range {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (f : I → ℤ) (g : J → ℤ) (h : ∀ a b, ∃ c d, f a-f b = g c-g d) : range f ≤ range g := by
  obtain ⟨a, _, h₁⟩ := exists_mem_eq_sup' univ_nonempty f
  obtain ⟨b, _, h₂⟩ := exists_mem_eq_inf' univ_nonempty f
  obtain ⟨c, d, eq⟩ := h a b
  rw [range, h₁, h₂, eq]
  exact sub_le_sub (le_sup' g (mem_univ c)) (inf'_le g (mem_univ d))

private theorem packedRange (cut negative : ℕ) :
    range (ordinary (cutBits cut) (signBits negative)) = distanceRange cut negative := by
  have all : ∀ t : Four, ∃ r : Fin 16, pointOfNat r.val=t := by decide
  apply le_antisymm
  · apply le_range
    intro t s
    obtain ⟨a, rfl⟩ := all t
    obtain ⟨b, rfl⟩ := all s
    exact ⟨a, b, by rw [ordinary_entry, ordinary_entry]⟩
  · apply le_range
    exact fun a b => ⟨pointOfNat a.val, pointOfNat b.val, by rw [ordinary_entry, ordinary_entry]⟩

private theorem scale {I : Type*} [Fintype I] [Nonempty I] (f : I → ℤ) (k : ℤ) (hk : 0 ≤ k) :
    range (fun t => k*f t) = k*range f := by
  have hi : (univ.sup' univ_nonempty (fun t => k*f t)) = k * univ.sup' univ_nonempty f := by
    apply le_antisymm (Finset.sup'_le _ _ fun t _ => mul_le_mul_of_nonneg_left (le_sup' f (mem_univ t)) hk)
    obtain ⟨t, _, ht⟩ := exists_mem_eq_sup' univ_nonempty f
    rw [ht]
    exact le_sup' (fun a => k*f a) (mem_univ t)
  have lo : (univ.inf' univ_nonempty (fun t => k*f t)) = k * univ.inf' univ_nonempty f := by
    apply le_antisymm _ (Finset.le_inf' _ _ fun t _ => mul_le_mul_of_nonneg_left (inf'_le f (mem_univ t)) hk)
    obtain ⟨t, _, ht⟩ := exists_mem_eq_inf' univ_nonempty f
    rw [ht]
    exact inf'_le (fun a => k*f a) (mem_univ t)
  simp only [range, hi, lo, mul_sub]

theorem uniform_spread (cut negative : ℕ) :
    spread (fun _ => 1) (signedCut (cutBits cut) (signBits negative)) = 8*distanceRange cut negative := by
  rw [spread_distance]
  change range (GradientDistance.distance (fun _ => 1) _ _) = _
  have h := funext (uniform_distance (cutBits cut) (signBits negative))
  rw [h, scale _ 8 (by decide), packedRange]

private theorem cut_intersection (cut : ℕ) (s : Fin 15) :
    cutBits (cut &&& Quotient.simplexMask (s.val+1)) = fun v => cutBits cut v && member (numbered s).val v := by
  funext v
  have eq := simplex_bit (⟨s.val+1,by omega⟩ : Fin 16) (numbered.symm v)
  rw [numbered.apply_symm_apply] at eq
  exact (Nat.testBit_and _ _ _).trans (congrArg (fun b => cutBits cut v && b) eq)

theorem exterior_spread (cut negative : ℕ) (s : Fin 15) :
    spread (single (numbered s)) (signedCut (cutBits cut) (signBits negative)) =
      distanceRange (cut &&& Quotient.simplexMask (s.val+1)) negative := by
  rw [spread_distance]
  change range (GradientDistance.distance (single (numbered s)) _ _) = _
  have h := funext (single_distance (numbered s) (cutBits cut) (signBits negative))
  rw [h, ← cut_intersection, packedRange]

def pack (z : Point → Bit) : ℕ := Quotient.encode (fun j : Fin 15 => z (numbered j))

theorem read_pack (z : Point → Bit) : signBits (pack z) = z := by
  funext v
  simp only [signBits, cutBits, pack, encode_testBit, numbered.apply_symm_apply]
  exact (by decide : ∀ y : Bit, (if decide (y ≠ 0) then 1 else 0) = y) _

end Levine.GradientMask
