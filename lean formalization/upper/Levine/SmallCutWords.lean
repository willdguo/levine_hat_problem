import Levine.CutHyperplane
import Levine.LowStarChart
import Levine.RankSevenBitScores
import Levine.GradientCutIndex

/-! The eleven binary coefficients below select four simplex generators
and up to seven quotient generators. A character of the physical edge
space induces a character on these coefficients. -/
namespace Levine.SmallCutWords

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven GradientMask Finset
open private bits_list bits_zero from Levine.GradientCutIndex
open private coordinates_lift from Levine.LowStarChart
open private encode_lt from Levine.Quotient.RankOne
open scoped BigOperators Classical

def rows (b : Basis) (j : Fin 11) : ℕ :=
  if h : j.val < 4 then CensusStars.liftMask 0 ⟨2^j.val, by
    have : ∀ t : Fin 4, 2^t.val < 16 := by decide
    exact this ⟨j.val,h⟩⟩
  else CensusStars.liftMask (if hj : j.val-4 < b.length then b[j.val-4] else 0) 0

private theorem basis_mem (b : Basis) {q : Code} (h : q ∈ b) : vector q ∈ decode b := by
  rw [Ambient.decode_span]
  exact Submodule.subset_span ⟨q,h,rfl⟩

private theorem row_mem (b : Basis) (j : Fin 11) : coordinates (signBits (rows b j)) ∈ decode b := by
  have lift (q : Code) (a : Fin 16) : coordinates (signBits (CensusStars.liftMask q a)) = vector q :=
    coordinates_lift q a
  unfold rows
  split
  · rw [lift, vector_zero]; exact Submodule.zero_mem _
  · rw [lift]
    split
    · exact basis_mem b (List.getElem_mem _)
    · rw [vector_zero]; exact Submodule.zero_mem _

def word (b : Basis) (x : Code) : ℕ := GradientCutIndex.rowMask (rows b) x

theorem expand (b : Basis) (x : Code) :
    signBits (word b x) = ∑ j : Fin 11, (vector x j) • signBits (rows b j) := by
  funext v
  rw [word, GradientCutIndex.rowMask, bits_list, List.map_ofFn, List.sum_ofFn, sum_apply]
  apply sum_congr rfl
  intro j _
  cases e : x.val.testBit j.val <;> simp [Function.comp_apply,e,vector,QuotientRankOne.unpack,bits_zero]

theorem projected_mem (b : Basis) (x : Code) : coordinates (signBits (word b x)) ∈ decode b := by
  rw [expand, map_sum]
  apply Submodule.sum_mem
  intro j _
  rw [map_smul]
  exact Submodule.smul_mem _ _ (row_mem b j)

def color (l : Module.Dual Bit (Point → Bit)) (b : Basis) : Quotient.Q :=
  fun j => l (signBits (rows b j))

theorem character_word (l : Module.Dual Bit (Point → Bit)) (b : Basis) (x : Code) :
    (BitScores.mask (vector x)).testBit (encoded (color l b)).val =
      decide (l (signBits (word b x)) ≠ 0) := by
  rw [BitScores.mask_at, expand, map_sum]
  simp only [map_smul,smul_eq_mul,Quotient.dot,color]

private theorem pack_word (m : ℕ) (small : m < 2^15) : pack (signBits m) = m := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases h : i < 15
  · have e := encode_testBit (fun j : Fin 15 => signBits m (numbered j)) ⟨i,h⟩
    rw [pack,e]
    simp only [signBits,cutBits,numbered.symm_apply_apply]
    exact (by decide : ∀ a : Bool, decide ((if a then (1:Bit) else 0) ≠ 0) = a) _
  · have gap : 2^15 ≤ 2^i := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
    have small' : pack (signBits m) < 2^15 :=
      encode_lt (fun j : Fin 15 => signBits m (numbered j))
    rw [Nat.testBit_lt_two_pow (small'.trans_le gap), Nat.testBit_lt_two_pow (small.trans_le gap)]

theorem word_injective {a b : ℕ} (ha : a < 2^15) (hb : b < 2^15) (h : signBits a = signBits b) :
    a=b := (pack_word a ha).symm.trans ((congrArg pack h).trans (pack_word b hb))

end Levine.SmallCutWords
