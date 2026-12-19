import Levine.ChartWalshButterfly
import Levine.ChartWalshPivotSearch

/-! The packed transform is a drop-in replacement for the scalar table.
The equality holds even for an invalid plan. Larger inputs retain the
scalar calculation. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.PackedSearch

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier
open SpaceCensus PhysicalCutMasks.Exterior ChartWalsh
open private force force_eq add labels from Levine.ChartWalshSparse

private theorem constant (d : ℕ) (v : ℤ) (q : Cube d) :
    coefficient (fun _ => v) q = if encode q = 0 then 2^d*v else 0 := by
  induction d with
  | zero => simp [encode, coefficient, dot]
  | succ d ih =>
    obtain ⟨⟨b,z⟩,he⟩ := (Fin.consEquiv (fun _ : Fin (d+1) => Bit)).surjective q
    change Fin.cons b z = q at he
    subst q
    rw [coefficient_cons, ih, encode_cons]
    rcases bit_cases b with rfl | rfl
    · by_cases h : encode z = 0 <;> simp [character, h, pow_succ] <;> ring
    · by_cases h : encode z = 0 <;> simp [character, h]

def read (v i : ℕ) := (v >>> (32*i)) % 4294967296

private theorem read_eq (v i : ℕ) : read v i = SevenProduct.Packed.digit v i := by
  change (v >>> (32*i)) % 2^32 = (v / (2^32)^i) % 2^32
  rw [Nat.shiftRight_eq_div_pow, pow_mul]

def sample (r : ℕ) (c : Certificate) (i : ℕ) : ℤ :=
  if r+4 ≤ 10 ∧ i < 2^(r+4) ∧ Lanes.restricted (r+4) c.upper = true then
    let v := Lanes.run (r+4) c.upper
    (if i = 0 then 2^(r+4) * (16*(c.mass : ℤ)) else 0) -
      5 * ((read v.1 i : ℤ) - read v.2 i)
  else entry (r+4) (spectrum r (profit c)) i

theorem sample_eq (r : ℕ) (c : Certificate) (i : ℕ) :
    sample r c i = entry (r+4) (spectrum r (profit c)) i := by
  unfold sample
  split
  · rename_i h
    let q := Codes.vector (k:=r+4) ⟨i,h.2.1⟩
    have e : encode q = i := by rw [← word_val, Codes.word_vector]
    dsimp only
    have hr := Lanes.run_correct h.1 h.2.2 q
    unfold Lanes.atWord at hr
    rw [← e, spectrum_entry, read_eq, read_eq, hr, ← constant _ _ q]
    simp only [coefficient, profit, mul_sub, Finset.sum_sub_distrib, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intros
    ring
  · rfl

def minimumAt (r : ℕ) (c : Certificate) (s : Fin 16) : ℕ → ℕ → ℕ → ℤ
  | 0, off, _ => sample r c (off+s.val)
  | n+1, off, m =>
    let w := 16*2^n
    force (m >>> w) fun hi =>
      if hi = 0 then minimumAt r c s n off m else
      force (m % 2^w) fun lo =>
        if lo = 0 then minimumAt r c s n (off+w) hi else
          min (minimumAt r c s n off lo) (minimumAt r c s n (off+w) hi)

theorem minimumAt_eq (r : ℕ) (c : Certificate) (s : Fin 16) (n off m : ℕ) :
    minimumAt r c s n off m = bandMin (r+4) (spectrum r (profit c)) s n off m := by
  induction n generalizing off m with
  | zero => rw [minimumAt, bandMin, sample_eq]
  | succ n ih => simp only [minimumAt, bandMin, force_eq, ih]

def fastBound (r : ℕ) (c : Certificate) (m : State) (s : Fin 16) : ℤ :=
  if s = 0 then sample r c 0 else force (m s) (minimumAt r c s r 0)

theorem fastBound_eq (r : ℕ) (c : Certificate) (m : State) :
    fastBound r c m = bound r c m := by
  funext s
  simp only [fastBound, bound, force_eq, sample_eq, minimumAt_eq]

def fastPay (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  w.prices[j]?.any fun c => decide (0 ≤ add (fastBound r c m) (labels p))

theorem fastPay_eq (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (m : State) :
    fastPay r w p m = pay r w p m := by
  funext j
  simp only [fastPay, pay, fastBound_eq]

end Levine.ChartWalshPrice.Adaptive.Pivot.PackedSearch
