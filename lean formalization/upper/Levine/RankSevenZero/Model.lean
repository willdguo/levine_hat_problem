import Levine.RankSevenZero.Restrictions
import Levine.RankSevenZero.Values
import Levine.RankEightScoreLaw
import Levine.PhysicalCutMaskCoordinates

/-! Check the charges in the Walsh inputs against the physical labels.
The four character bits select an exterior. The other seven bits and
the character bits together identify a word of the chart. -/
namespace Levine.RankSeven.Zero

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus SignedCorePrice
open PhysicalCutMasks GradientMask WeightedCuts Finset
open private asBits all_code from Levine.RankEightScoreLaw
open scoped Classical BigOperators

set_option maxRecDepth 65536
set_option maxHeartbeats 2400000
set_option Elab.async false

def cost (u : Fin 7) (m : ℕ) : ℕ :=
  ∑ v : Fin 15, if m.testBit v.val then edges (index u) v else 0

private theorem cost_eq (j : Fin 7) (m : ℕ) (t : Fin 16) :
    SignedCorePrice.raw (weight j) (cutBits m) (pointOfNat t.val) =
      (cost j (m &&& simplexMask t.val) : ℤ) := by
  unfold SignedCorePrice.raw cost
  rw [← Equiv.sum_comp numbered (fun v =>
    edgeWeight (weight j) v * indicator (cutBits m v && member (pointOfNat t.val) v)), Nat.cast_sum]
  apply sum_congr rfl
  intro v _
  rw [edge,cutBits,Equiv.symm_apply_apply,Nat.testBit_and,simplex_bit]
  cases m.testBit v.val <;> cases member (pointOfNat t.val) (numbered v) <;> simp [indicator]

def compare (j : Fin 7) (x : GraphicMinor.Codes.Code 11) (t : Fin 16) : Bool :=
  let m := field (r:=7) 0 x
  let penalty := Penalty slot (price j) (cutBits m) (pointOfNat t.val)
  missing j (cutBits m) ||
    decide (cost j (m &&& simplexMask t.val) ≤ amount j x.val + if penalty then 2*scale j else 0)

def accurate (j : Fin 7) (start count : ℕ) :=
  (List.range count).all fun i => (List.finRange 16).all fun t =>
    compare j (GraphicMinor.Codes.fromNat 11 (start+i)) t

def Accurate (j : Fin 7) := ∀ x t, compare j x t = true

theorem all_of_accurate (j : Fin 7)
    (hs : ∀ n : Fin 16, accurate j (128*n.val) 128 = true) : Accurate j := by
  intro x t
  have hx : x.val < 2048 := x.isLt
  let n : Fin 16 := ⟨x.val/128,by omega⟩
  have h := hs n
  unfold accurate at h
  have ok := List.all_eq_true.mp (List.all_eq_true.mp h (x.val%128)
    (List.mem_range.mpr (Nat.mod_lt _ (by decide)))) t (List.mem_finRange _)
  have eq : GraphicMinor.Codes.fromNat 11 (128*n.val+x.val%128) = x := by
    apply Fin.ext
    change (128*(x.val/128)+x.val%128) % 2048 = x.val
    rw [Nat.div_add_mod,Nat.mod_eq_of_lt hx]
  rw [eq] at ok
  exact ok

private def cap (j : Fin 7) (c : Point → Bool) : ℤ :=
  univ.sup' univ_nonempty (charge j c)

private theorem adjusted (a b u : ℕ) (f g : Bool)
    (h : (f || decide (a ≤ b + if g then 2*u else 0)) = true) :
    (if f then 0 else (a : ℤ) - if g then 2*(u : ℤ) else 0) ≤ b := by
  cases f <;> cases g <;> simp at h ⊢ <;> omega

private theorem bound (j : Fin 7) (h : Accurate j) (x : Cube 11) :
    cap j (bits (Ambient.packed 7 0 x)) ≤ (amount j (encode x) : ℤ) := by
  apply sup'_le
  intro t _
  obtain ⟨r,rfl⟩ := all_code t
  let w := GraphicMinor.Codes.word x
  have hw : w.val = encode x := RankEight.Fourier.word_val x
  have read : signBits (field (r:=7) 0 w) = Ambient.packed 7 0 x := by
    rw [field_read,show GraphicMinor.Codes.vector w = x from GraphicMinor.Codes.vector_word x]
  rw [← read, asBits, charge, cost_eq, ← hw]
  exact adjusted _ _ _ _ _ (h w r)

theorem rejects {n : ℕ} {i j : Point → Fin n}
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 0))
    (rank : Module.finrank Bit (decode (Archive.basis 7 0)) = 7)
    (u : Fin 7) (h : Accurate u)
    (loss : ∀ (x : Word n) (a b : Four),
      hitsAt (weight u) i j x a - hitsAt (weight u) i j x b ≤ charge u (active i j x) (a+b))
    (total : 0 ≤ ∑ x : Ambient.physicalSpace (r:=7) (k:=0) (LinearMap.range (cutMap i j)),
      gain u (encode x.val))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  refine excludes image rank (weight u) (positive u) (cap u) ?_ ?_ f
  · intro x a b
    exact (loss x a b).trans (le_sup' _ (mem_univ _))
  · refine total.trans (sum_le_sum (fun x _ => ?_))
    have count : ∀ j, base j = 16 * (mass j : ℤ) := by decide +kernel
    rw [total_mass,gain,count]
    linarith only [bound u h x.val]

end Levine.RankSeven.Zero
