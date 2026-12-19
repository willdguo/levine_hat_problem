import Levine.ChartWalshLanes
import Levine.RankSevenWalsh

/-! A packed Walsh transform for cubes of dimension at most ten. Each
stage doubles the largest possible entry. With 22 input bits all sums
fit, even if every term has the same sign. -/

namespace Levine.ChartWalsh.Lanes

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier
open SevenProduct.Packed RankSeven.Walsh

set_option maxHeartbeats 650000

def flip (d j x : ℕ) :=
  blend d j (x >>> (32*2^j)) (x <<< (32*2^j))

theorem flip_digit {d : ℕ} (hd : d ≤ 10) (j : Fin d) (x : ℕ) (i : Codes.Code d) :
    digit (flip d j.val x) i.val = digit x (Codes.xor i (Codes.unit j)).val := by
  let w : SpaceCensus.Code := ⟨i.val, lt_of_lt_of_le i.isLt
    (Nat.pow_le_pow_right (by decide) (by omega : d ≤ 11))⟩
  let a : Fin 11 := ⟨j.val, by omega⟩
  have ok := (Bool.and_eq_true_iff.mp (SpaceCensus.Packed.address_ok a w)).2
  change (if (SpaceCensus.Packed.highMask a.val).testBit w.val then _ else _) = true at ok
  rw [SpaceCensus.Packed.high_bit] at ok
  change (if i.val.testBit j.val then
    decide (i.val ≥ 2^j.val ∧ i.val-2^j.val=i.val ^^^ 2^j.val)
    else decide (2^j.val+i.val=i.val ^^^ 2^j.val)) = true at ok
  rw [flip, blend_digit j.isLt i.isLt]
  change _ = digit x (i.val ^^^ 2^j.val)
  split at ok
  · rename_i h
    obtain ⟨le,e⟩ := of_decide_eq_true ok
    rw [if_pos h, left_digit _ _ _ le, e]
  · rename_i h
    rw [if_neg h, right_digit, of_decide_eq_true ok]

abbrev Pair := ℕ × ℕ

def step {d : ℕ} (j : Fin d) (p : Pair) : Pair :=
  (flip d j.val p.1 + blend d j.val p.1 p.2,
   flip d j.val p.2 + blend d j.val p.2 p.1)

def small (d n x : ℕ) := ∀ i : Codes.Code d, digit x i.val < 2^(22+n)

def validPair (d n : ℕ) (p : Pair) := small d n p.1 ∧ small d n p.2

private theorem component {d n x y : ℕ} (hd : d ≤ 10) (hn : n < d) (j : Fin d)
    (hx : small d n x) (hy : small d n y) (i : Codes.Code d) :
    let u := flip d j.val x + blend d j.val x y
    digit u i.val < 2^(22+(n+1)) ∧
      digit u i.val = digit x (Codes.xor i (Codes.unit j)).val +
        (if i.val.testBit j.val then digit y i.val else digit x i.val) := by
  have lim (w : Codes.Code d) :
      digit (flip d j.val x) w.val + digit (blend d j.val x y) w.val < 2^(22+(n+1)) := by
    rw [flip_digit hd j x w, blend_digit j.isLt w.isLt, ← Nat.add_assoc, pow_succ]
    have h₁ := hx (Codes.xor w (Codes.unit j))
    have h₂ := hx w
    have h₃ := hy w
    split <;> omega
  have guard : 2^(22+(n+1)) ≤ wordBase :=
    Nat.pow_le_pow_right (n := 2) (by decide) (by omega : 22+(n+1) ≤ 32)
  dsimp only
  rw [digit_add _ _ _ (fun u hu => (lim ⟨u, lt_of_le_of_lt hu i.isLt⟩).trans_le guard)]
  exact ⟨lim i, by rw [flip_digit hd j x i, blend_digit j.isLt i.isLt]⟩

def atWord {d : ℕ} (p : Pair) (x : Cube d) : ℤ :=
  (digit p.1 (encode x) : ℤ) - digit p.2 (encode x)

theorem step_correct {d n : ℕ} (hd : d ≤ 10) (hn : n < d) (j : Fin d)
    (p : Pair) (h : validPair d n p) :
    validPair d (n+1) (step j p) ∧
      ∀ x : Cube d, atWord (step j p) x = butterfly j (atWord p) x := by
  have pos := component hd hn j h.1 h.2
  have neg := component hd hn j h.2 h.1
  refine ⟨⟨fun i => (pos i).1, fun i => (neg i).1⟩, ?_⟩
  intro x
  have flip_eq : Codes.xor (Codes.word x) (Codes.unit j) = Codes.word (x+coordinate j) := by
    rw [Codes.word_add, Codes.word_coordinate]
  simp only [atWord, step, butterfly, ← word_val, (pos (Codes.word x)).2,
    (neg (Codes.word x)).2, flip_eq]
  simp only [word_val, encode_testBit, character]
  by_cases h : x j = 0 <;> simp [h] <;> ring

def run (d x : ℕ) : Pair :=
  (List.finRange d).foldr step (x,0)

theorem run_correct {d x : ℕ} (hd : d ≤ 10) (hx : restricted d x = true) (q : Cube d) :
    atWord (run d x) q = coefficient (fun z => (digit x (encode z) : ℤ)) q := by
  have aux (js : List (Fin d)) (len : js.length ≤ d) :
      validPair d js.length (js.foldr step (x,0)) ∧
      ∀ z, atWord (js.foldr step (x,0)) z =
        applyAxes js (fun z => (digit x (encode z) : ℤ)) z := by
    induction js with
    | nil =>
      refine ⟨⟨fun i => digit_lt hx i.isLt, ?_⟩, ?_⟩
      · intro i
        simp [digit]
      · intro z
        simp [atWord, digit, applyAxes]
    | cons j js ih =>
      rw [List.length_cons] at len
      obtain ⟨valid, eq⟩ := ih (by omega)
      obtain ⟨good, read⟩ := step_correct hd (by omega : js.length < d) j _ valid
      refine ⟨good, fun z => ?_⟩
      rw [List.foldr_cons, read, funext eq]
      rfl
  rw [run, (aux (List.finRange d) (by simp)).2, axes_correct]

end Levine.ChartWalsh.Lanes
