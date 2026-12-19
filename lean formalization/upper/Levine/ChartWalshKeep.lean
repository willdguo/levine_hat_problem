import Levine.ChartWalshFloors

/-! Each possible dual frequency occupies one field in the price table.
A set bit at position 30 of this field keeps the frequency in the search. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel
open Anchor Quotient GraphicMinor RankEight.Fourier SevenProduct.Packed
open PhysicalCutMasks ChartWalsh ChartWalsh.Lanes RankSeven RankSeven.Ambient
open private matrix_eq from Levine.LocalDoubleSpectrum

def Hits {r : ℕ} (T : Submodule Bit (Cube (r+4))) (keep : ℕ) :=
  ∀ z : orthogonal T, keep.testBit (32*encode z.val+30) = true

def allExceptZero (r : ℕ) :=
  2^30 ||| tile 9 ((2^512-1) ^^^ 2^30) r

private theorem bitBound {r i : ℕ} (h : i < 2^(r+4)) : 32*i+30 < 2^(9+r) := by
  rw [show 9+r=5+(r+4) by omega, pow_add]
  change 32*i+30 < 32*2^(r+4)
  omega

theorem first {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (formal r) = ⊤) : Hits T (allExceptZero r) := by
  intro z
  by_cases hz : syndrome (r:=r) z.val = 0
  · have e : z = 0 := syndrome_injective T cover
      (hz.trans (show syndrome (r:=r) (0 : Cube (r+4)) = 0 from rfl).symm)
    subst z
    rw [allExceptZero, Nat.testBit_or, Bool.or_eq_true]
    left
    simp only [Submodule.coe_zero, show encode (0 : Cube (r+4)) = 0 by simp [encode]]
    decide
  · have h : encode z.val < 2^(r+4) := by rw [← word_val]; exact (Codes.word z.val).isLt
    have nz : encode z.val % 16 ≠ 0 := by
      rw [syndrome_code]
      exact fun e => hz (Fin.ext e)
    have ne : 30 ≠ (32*encode z.val+30) % 2^9 := by omega
    have sm : (32*encode z.val+30) % 2^9 < 512 := Nat.mod_lt _ (by decide)
    rw [allExceptZero, Nat.testBit_or, tile_bit _ _ _ _ (bitBound h), Nat.testBit_xor,
      Nat.testBit_two_pow_of_ne ne, Nat.testBit_two_pow_sub_one, decide_eq_true sm]
    simp

def repeated (r a : ℕ) :=
  tile 9 (vector (fun i : Fin 16 => switch a i.val)).toNat r

def update (r d keep a : ℕ) :=
  let q := LocalDoubleCut.Fast.parity 32 (normal r d).val (r+4)
  keep &&& ((q ^^^ repeated r a) <<< 30)

private theorem switch_bit {n : ℕ} (a : ℕ) (i : Fin n) :
    (vector (fun j : Fin n => switch a j.val)).toNat.testBit (32*i.val) = a.testBit i.val := by
  have e := vector_digit (fun j : Fin n => switch a j.val) (by
    intro j
    dsimp only [switch]
    split <;> decide) i
  let x := (vector (fun j : Fin n => switch a j.val)).toNat
  have read := digit_bit x i.val 0
  change (digit x i.val:ℤ) = switch a i.val at e
  change x.testBit _ = _
  rw [Nat.add_zero, decide_eq_true (by decide : 0 < 32), Bool.true_and] at read
  rw [← read]
  simp only [switch] at e
  cases hb : a.testBit i.val
  · rw [hb] at e
    rw [show digit x i.val = 0 by simpa using e]
    decide
  · rw [hb] at e
    rw [show digit x i.val = 1 by simpa using e]
    decide

private theorem repeated_bit {r i : ℕ} (hi : i < 2^(r+4)) (a : ℕ) :
    (repeated r a).testBit (32*i) = a.testBit (i%16) := by
  have bound : 32*i < 2^(9+r) := by have := bitBound hi; omega
  rw [repeated, tile_bit _ _ _ _ bound, show 32*i % 2^9 = 32*(i%16) by omega]
  exact switch_bit a (⟨i%16, Nat.mod_lt _ (by decide)⟩ : Fin 16)

private theorem parity_bit {r i : ℕ} (hi : i < 2^(r+4)) (x : ℕ) :
    (LocalDoubleCut.Fast.parity 32 x (r+4)).testBit (32*i) =
      (LocalDoubleCut.Parity.bits x (r+4)).testBit i := by
  have e := congrArg Int.toNat (matrix_eq x (r+4))
  rw [Int.toNat_natCast, LocalDoubleCut.Parity.lanes_eq] at e
  rw [e]
  exact switch_bit _ (⟨i,hi⟩ : Fin (2^(r+4)))

theorem update_hits {r keep : ℕ} {T : Submodule Bit (Cube (r+4))}
    (kept : Hits T keep) {d m a} (child : Fits T (branch r d m a)) :
    Hits T (update r d keep a) := by
  intro z
  have hi : encode z.val < 2^(r+4) := by rw [← word_val]; exact (Codes.word z.val).isLt
  have yes := child z
  simp only [update, Nat.testBit_and, kept z, Bool.true_and, Nat.testBit_shiftLeft,
    decide_eq_true (by omega : 32*encode z.val+30 ≥ 30), Nat.add_sub_cancel,
    Nat.testBit_xor, repeated_bit hi, parity_bit hi, syndrome_code]
  unfold branch at yes
  dsimp only at yes
  split at yes <;> simp_all only [Nat.testBit_and, Nat.testBit_xor] <;> grind

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel
