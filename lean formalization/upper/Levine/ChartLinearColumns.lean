import Levine.ChartEdgeColumns

/-! An edge is a linear functional on the binary chart. The second half
of a column therefore repeats the first half or complements it. Build
the packed column by one doubling per dimension. Its ordinary bit mask
can be compared directly with the edge mask of the chart. -/
namespace Levine.ChartPackedColumns.Linear
open SevenProduct CutSpace PhysicalCutMasks

def mask (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | d+1 =>
    let l := mask a d
    let base := 2^(2^d)
    let h := if a.testBit d then base - (l+1) else l
    base*h + l

def ones : ℕ → ℤ
  | 0 => 1
  | d+1 =>
    let l := ones d
    l + (Packed.wordBase : ℤ)^(2^d) * l

def packed (a : ℕ) : ℕ → ℤ
  | 0 => 0
  | d+1 =>
    let l := packed a d
    let h := if a.testBit d then ones d - l else l
    l + (Packed.wordBase : ℤ)^(2^d) * h

private theorem split (m n z : ℕ) :
    spread (m+n) z =
      spread m z + (Packed.wordBase : ℤ)^m * spread n (z / 2^m) := by
  induction m generalizing z with
  | zero => simp [spread]
  | succ m ih =>
    rw [Nat.succ_add, spread, ih, spread, Nat.div_div_eq_div_mul, ← pow_succ' 2 m,
      pow_succ' (Packed.wordBase : ℤ)]
    ring

private theorem halves (n x y : ℕ) (lo : x < 2^n) :
    spread (n+n) (2^n*y + x) = spread n x + (Packed.wordBase : ℤ)^n * spread n y := by
  rw [split, Nat.mul_add_div (Nat.two_pow_pos _), Nat.div_eq_of_lt lo, Nat.add_zero]
  congr 1
  rw [spread_eq, spread_eq]
  apply congrArg Packed.vector
  funext i
  rw [Nat.testBit_two_pow_mul_add _ lo, if_pos i.isLt]

private theorem all_ones (d : ℕ) : spread (2^d) (2^(2^d)-1) = ones d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have low := Nat.sub_lt (Nat.two_pow_pos (2^d)) (by decide : 0 < 1)
    have eq : 2^(2^d+2^d)-1 = 2^(2^d)*(2^(2^d)-1) + (2^(2^d)-1 : ℕ) := by
      rw [pow_add, Nat.mul_sub, Nat.mul_one]
      have pos := Nat.two_pow_pos (2^d)
      have le := Nat.le_mul_of_pos_right (2^(2^d)) pos
      omega
    rw [pow_succ, Nat.mul_two, eq, halves _ _ _ low, ih, ones]

private theorem invert (n x : ℕ) (lo : x < 2^n) :
    spread n (2^n-(x+1)) = spread n (2^n-1) - spread n x := by
  rw [spread_eq, spread_eq, spread_eq, ← Packed.vector_sub]
  apply congrArg Packed.vector
  funext i
  simp only [Nat.testBit_two_pow_sub_succ lo, Nat.testBit_two_pow_sub_one, decide_eq_true i.isLt,
    Bool.true_and]
  cases x.testBit i.val <;> simp [indicator]

theorem correct (a d : ℕ) :
    mask a d < 2^(2^d) ∧ spread (2^d) (mask a d) = packed a d := by
  induction d with
  | zero => simp [mask, packed, spread, indicator]
  | succ d ih =>
    let base := 2^(2^d)
    let l := mask a d
    let h := if a.testBit d then base-(l+1) else l
    have lo : l < base := ih.1
    have hi : h < base := by unfold h; split <;> omega
    constructor
    · rw [pow_succ, Nat.mul_two, pow_add]
      calc
        base*h+l < base*(h+1) := by rw [Nat.mul_succ]; omega
        _ ≤ base*base := Nat.mul_le_mul_left _ hi
    · rw [mask, pow_succ, Nat.mul_two, halves _ _ _ ih.1, packed]
      cases a.testBit d <;> simp only [if_false, if_true, Bool.false_eq_true,
        invert _ _ ih.1, all_ones, ih.2]

def column (r k : ℕ) (e : Fin 15) :=
  packed (edgeKey (field (r:=r) k) e).val (r+4)

def matchesChart (r k : ℕ) : Bool :=
  (List.finRange 15).all fun e =>
    mask (edgeKey (field (r:=r) k) e).val (r+4) == edgeColumn (normal r) (field k) e

theorem columns_eq (r k : ℕ) (ok : matchesChart r k = true) :
    column r k = columns r k := by
  funext e
  have same := beq_iff_eq.mp (List.all_eq_true.mp ok e (List.mem_finRange e))
  rw [column, columns, ← same, (correct _ _).2]

end Levine.ChartPackedColumns.Linear
