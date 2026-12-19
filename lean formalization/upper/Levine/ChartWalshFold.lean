import Levine.ChartWalshMinimum

/-! Lower bounds on all sixteen syndrome classes, computed in parallel. -/

namespace Levine.ChartWalsh.Lanes
open SevenProduct.Packed

theorem digit_or (x y i : ℕ) : digit (x ||| y) i = digit x i ||| digit y i := by
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [digit_bit, Nat.testBit_or]
  cases decide (b < 32) <;> simp

theorem digit_clip {n i : ℕ} (hi : i < n) (x : ℕ) :
    digit (x % 2^(32*n)) i = digit x i := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [digit_bit, digit_bit, Nat.testBit_mod_two_pow]
  by_cases h : b < 32
  · simp [h, show 32*i+b < 32*n by omega]
  · simp [h]

/-- Discard half the table after each comparison. -/
def foldMin : ℕ → ℕ → ℕ
  | 0, x => x
  | n+1, x => foldMin n (halfMin (n+4) x % 2^(32*2^(n+4)))

theorem foldMin_le (n x i : ℕ) (hi : i < 2^(n+4))
    (small : ∀ j < 2^(n+4), digit x j < marker) :
    digit (foldMin n x) (i % 16) ≤ digit x i := by
  induction n generalizing i x with
  | zero =>
    rw [foldMin, Nat.mod_eq_of_lt (show i < 16 from hi)]
  | succ n ih =>
    rw [show n+1+4 = n+4+1 by omega] at hi small
    let w := 2^(n+4)
    let y := halfMin (n+4) x % 2^(32*w)
    have read (j : ℕ) (hj : j < w) :
        digit y j = min (digit x j) (digit x (w+j)) := by
      exact (digit_clip hj _).trans (halfMin_digit _ x _ hj small)
    have lt (j : ℕ) (hj : j < w) : digit y j < marker := by
      rw [read j hj]
      exact (min_le_left _ _).trans_lt (small j (by rw [pow_succ]; dsimp [w] at hj; omega))
    rw [foldMin]
    by_cases hit : i < w
    · exact (ih y i hit lt).trans ((read i hit).le.trans (min_le_left _ _))
    · have h : i-w < w := by rw [pow_succ] at hi; dsimp [w]; omega
      have mod : (i-w) % 16 = i % 16 := by
        have hw : w = 2^n*16 := by unfold w; rw [pow_add]; rfl
        rw [hw] at hit ⊢
        omega
      have low := ih y (i-w) h lt
      rw [mod,read _ h, Nat.add_sub_of_le (by omega : w ≤ i)] at low
      exact low.trans (min_le_right _ _)

/-- Mark every omitted entry by setting bit 30. The caller keeps
that bit clear in every score. -/
def markMissing (d keep x : ℕ) :=
  let flags := tile 5 (2^30) d
  x ||| (flags ^^^ (keep &&& flags))

theorem omit_small {d keep x i : ℕ} (hi : i < 2^d) (hx : digit x i < marker) :
    digit (markMissing d keep x) i < marker := by
  rw [markMissing, digit_or, digit_xor, digit_and, tile_digit _ _ _ hi (by decide)]
  apply Nat.lt_pow_two_of_testBit (n:=31)
  intro b hb
  have bigger : (2:ℕ)^31 ≤ 2^b := Nat.pow_le_pow_right (by decide) hb
  have a := Nat.testBit_lt_two_pow (lt_of_lt_of_le hx bigger)
  have c := Nat.testBit_lt_two_pow (show (2:ℕ)^30 < 2^b from lt_of_lt_of_le (by decide) bigger)
  rw [Nat.testBit_or, Nat.testBit_xor, Nat.testBit_and, a, c]
  simp

theorem omit_kept {d keep x i : ℕ} (hi : i < 2^d)
    (hit : keep.testBit (32*i+30) = true) :
    digit (markMissing d keep x) i = digit x i := by
  have b : (digit keep i).testBit 30 = true := by rw [digit_bit, hit]; rfl
  rw [markMissing, digit_or, digit_xor, digit_and, tile_digit _ _ _ hi (by decide), Nat.and_two_pow, b]
  simp

private theorem vector_read {n : ℕ} (f : Fin n → ℤ) (h : ∀ i, 0 ≤ f i ∧ f i < wordBase) :
    0 ≤ vector f ∧ ∀ i : Fin n, (digit (vector f).toNat i.val : ℤ) = f i := by
  induction n with
  | zero => exact ⟨le_rfl, fun i => Fin.elim0 i⟩
  | succ n ih =>
    let g := fun i : Fin n => f i.succ
    obtain ⟨pos,read⟩ := ih g (fun i => h i.succ)
    obtain ⟨a,b⟩ := h 0
    have code : vector f = f 0 + (wordBase:ℤ)*vector g := by
      rw [vector,List.ofFn_succ,packed]
      rfl
    have eq : (vector f).toNat = (f 0).toNat + wordBase*(vector g).toNat := by
      rw [code]
      unfold wordBase at *
      omega
    refine ⟨by rw [code]; unfold wordBase; omega, ?_⟩
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · rw [eq]
      simp only [digit, Fin.val_zero, pow_zero, Nat.div_one, wordBase] at *
      omega
    · rw [eq,Fin.val_succ,digit_succ]
      have div : ((f 0).toNat+wordBase*(vector g).toNat)/wordBase = (vector g).toNat := by
        unfold wordBase at *
        omega
      rw [div]
      exact read j

theorem vector_digit {n : ℕ} (f : Fin n → ℤ)
    (h : ∀ i, 0 ≤ f i ∧ f i < wordBase) (i : Fin n) :
    (digit (vector f).toNat i.val : ℤ) = f i :=
  (vector_read f h).2 i

end Levine.ChartWalsh.Lanes
