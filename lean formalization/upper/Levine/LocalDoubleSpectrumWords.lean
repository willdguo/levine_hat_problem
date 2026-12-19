import Levine.LocalDoubleSpectrum

/-! Extract the same consecutive bits from every 32-bit digit of a
packed word. A single packed chart of nineteen-bit records provides all
sixteen marked prices. -/
namespace Levine.LocalDoubleCut.Spectrum

open SevenProduct ChartWalsh PhysicalCutMasks BookPair.Block LocalStarPrice
open private record force force_eq from Levine.LocalDoubleReuse

set_option maxHeartbeats 800000

def pack {n : ℕ} (f : Fin n → ℕ) :=
  (Packed.vector (fun i => (f i : ℤ))).toNat

theorem of_pack {n : ℕ} (f : Fin n → ℕ) :
    (pack f : ℤ) = Packed.vector (fun i => (f i : ℤ)) := by
  simp only [pack, vector_lanes, Int.toNat_natCast]

theorem read_pack {n : ℕ} (f : Fin n → ℕ) (h : ∀ i, f i < Packed.wordBase) (i : Fin n) :
    Packed.digit (pack f) i.val = f i := by
  rw [pack, vector_lanes, Int.toNat_natCast]
  exact digit_lanes _ h i

private theorem repeat_eq (n k : ℕ) :
    lanes base (fun _ : Fin n => k) = k * Packed.ones n := by
  have h := vector_lanes (fun _ : Fin n => k)
  rw [Packed.constant] at h
  exact_mod_cast h.symm

def extract (n w b k : ℕ) := (w >>> b) &&& ((2^k-1)*Packed.ones n)

theorem read_extract {n b k : ℕ} (h : b + k ≤ 32) (w : ℕ) (i : Fin n) :
    Packed.digit (extract n w b k) i.val = ((Packed.digit w i.val) >>> b) % 2^k := by
  have small : 2^k - 1 < base := lt_of_lt_of_le (Nat.sub_lt (Nat.two_pow_pos k) (by decide))
    (Nat.pow_le_pow_right (n:=2) (by decide) (by omega : k ≤ 32))
  rw [extract, digit_and, ← repeat_eq, digit_lanes _ (fun _ => small),
    Nat.and_two_pow_sub_one_eq_mod]
  apply Nat.eq_of_testBit_eq
  intro t
  by_cases ht : t < k
  · simp only [Nat.testBit_mod_two_pow, Lanes.digit_bit, Nat.testBit_shiftRight,
      decide_eq_true ht, decide_eq_true (by omega : t < 32),
      decide_eq_true (by omega : b+t < 32), Bool.true_and, Nat.add_left_comm b (32*i.val)]
  · simp [Nat.testBit_mod_two_pow, ht]

theorem read_bit {n b : ℕ} (h : b < 32) (w : ℕ) (i : Fin n) :
    Packed.digit (extract n w b 1) i.val =
      if (Packed.digit w i.val).testBit b then 1 else 0 := by
  rw [read_extract h, Nat.shiftRight_eq_div_pow, Nat.testBit_eq_decide_div_mod_eq]
  have lim := Nat.mod_lt (Packed.digit w i.val / 2^b) (by decide : 0 < 2)
  simp only [pow_one, decide_eq_true_eq]
  split <;> omega

theorem extract_small (n w b : ℕ) : extract n w b 1 < Packed.wordBase^n := by
  rw [extract, ← repeat_eq]
  exact Nat.and_le_right.trans_lt (lanes_lt _ (fun _ => by decide))

private def records (r k : ℕ) :=
  pack (fun i : Cells r => force (cachedField k i) record)

private theorem read_record {r : ℕ} (k : ℕ) (i : Cells r) :
    Packed.digit (records r k) i.val = MarkedCutTable.record (cachedField k i) := by
  have eq : record = MarkedCutTable.record := by
    funext m
    rw [record, force_eq]
    rfl
  simp only [records, force_eq, eq]
  apply read_pack
  intro j
  exact (Nat.mod_lt _ (by decide : 0 < 524288)).trans (by decide)

def marks (r k : ℕ) (e : Fin 16) :=
  let w := records r k
  extract (2^(r+4)) w 15 4 +
    (if e.val = 0 then 0 else extract (2^(r+4)) w (e.val-1) 1)

theorem read_marks {r : ℕ} (k : ℕ) (e : Fin 16) (i : Cells r) :
    value (.marked e) (cachedField k i) =
      (if e.val=0 then (30:ℤ) else 32) - 5*(Packed.digit (marks r k e) i.val:ℤ) := by
  let w := records r k
  let n := 2^(r+4)
  let v := if e.val=0 then 0 else extract n w (e.val-1) 1
  have high (j : Cells r) :
      Packed.digit (extract n w 15 4) j.val = MarkedCutTable.peak (cachedField k j) := by
    rw [read_extract (by decide), read_record, MarkedCutTable.peak]
    exact Nat.mod_eq_of_lt (by
      rw [Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul (by decide)]
      exact Nat.mod_lt _ (by decide))
  have low (j : Cells r) :
      Packed.digit v j.val = (if e.val=0 then 0 else
        if (MarkedCutTable.winners (cachedField k j)).testBit (e.val-1) then 1 else 0) := by
    unfold v
    split
    · simp [Packed.digit]
    · rw [read_bit (by omega : e.val-1 < 32), read_record]
      change _ = if (MarkedCutTable.record _ % 2^15).testBit (e.val-1) then 1 else 0
      rw [Nat.testBit_mod_two_pow, decide_eq_true (by omega : e.val-1 < 15), Bool.true_and]
  have small (u : ℕ) (hu : u ≤ i.val) :
      Packed.digit (extract n w 15 4) u + Packed.digit v u < Packed.wordBase := by
    let j : Cells r := ⟨u,lt_of_le_of_lt hu i.isLt⟩
    change Packed.digit _ j.val + Packed.digit _ j.val < _
    rw [read_extract (by decide), low]
    have lim := Nat.mod_lt (Packed.digit w j.val >>> 15) (by decide : 0 < 2^4)
    unfold Packed.wordBase
    split_ifs <;> omega
  change _ = _ - 5 * (Packed.digit (extract n w 15 4 + v) i.val : ℤ)
  rw [Lanes.digit_add _ _ _ small, high, low]
  rfl

end Levine.LocalDoubleCut.Spectrum
