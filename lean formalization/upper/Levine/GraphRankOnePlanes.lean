import Mathlib.Data.Nat.Bitwise
import Lean.Elab.Tactic.Omega
import Mathlib.Tactic.NormNum

/-! Boolean circuits evaluated simultaneously on every orientation. A natural
number stores one truth value per orientation in its binary expansion. A
list of such numbers stores a nonnegative integer at each orientation.
Every arithmetic operation below is verified at an arbitrary bit index. -/

namespace Levine.GraphPlanes

abbrev Planes := List ℕ

def low (a : Planes) := a.headD 0
def tail (a : Planes) := a.drop 1

def read (o : ℕ) : Planes → ℕ
  | [] => 0
  | x::xs => (x.testBit o).toNat + 2 * read o xs

theorem split (o : ℕ) (xs : Planes) :
    read o xs = ((low xs).testBit o).toNat + 2 * read o (tail xs) := by
  cases xs <;> simp [read,low,tail]

def trim : Planes → Planes
  | [] => []
  | p::xs => let t := trim xs; if p = 0 ∧ t = [] then [] else p::t

theorem read_trim (o : ℕ) (xs : Planes) : read o (trim xs) = read o xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    simp only [trim]
    by_cases h : p = 0 ∧ trim xs = []
    · have hz : read o xs = 0 := by simpa only [h.2,read] using ih.symm
      rw [if_pos h]
      simp [read,h.1,hz]
    · rw [if_neg h]
      change (p.testBit o).toNat + 2 * read o (trim xs) = _
      rw [ih]
      rfl

def addWith : ℕ → Planes → Planes → ℕ → Planes
  | 0,_,_,carry => [carry]
  | n+1,a,b,carry =>
    let u := low a ^^^ low b
    (u ^^^ carry) :: addWith n (tail a) (tail b) ((low a &&& low b) ||| (u &&& carry))

theorem read_addWith (o n : ℕ) (a b : Planes) (carry : ℕ)
    (ha : a.length ≤ n) (hb : b.length ≤ n) :
    read o (addWith n a b carry) = read o a + read o b + (carry.testBit o).toNat := by
  induction n generalizing a b carry with
  | zero =>
    have ea : a = [] := List.length_eq_zero_iff.mp (by omega)
    have eb : b = [] := List.length_eq_zero_iff.mp (by omega)
    simp [ea,eb,addWith,read]
  | succ n ih =>
    rw [addWith,read,ih (tail a) (tail b) _ (by simp [tail]; omega) (by simp [tail]; omega),
      split o a,split o b]
    simp only [Nat.testBit_or,Nat.testBit_xor,Nat.testBit_and]
    cases (low a).testBit o <;> cases (low b).testBit o <;> cases carry.testBit o <;> simp <;> omega

def plus (a b : Planes) : Planes := trim (addWith (max a.length b.length) a b 0)

theorem read_plus (o : ℕ) (a b : Planes) : read o (plus a b) = read o a + read o b := by
  simp [plus,read_trim,read_addWith o _ a b 0 (le_max_left ..) (le_max_right ..)]

/-- The low-order comparison breaks ties when the remaining digits agree. -/
def cmp (ones : ℕ) : ℕ → Planes → Planes → ℕ → ℕ
  | 0,_,_,e => e
  | n+1,a,b,e =>
    let d := low a ^^^ low b
    cmp ones n (tail a) (tail b) (((ones ^^^ d) &&& e) ||| (d &&& low b))

theorem cmp_bit (o ones n : ℕ) (ho : ones.testBit o = true) (a b : Planes) (p : ℕ)
    (ha : a.length ≤ n) (hb : b.length ≤ n) :
    (cmp ones n a b p).testBit o = true ↔
    read o a < read o b ∨ (read o a = read o b ∧ p.testBit o = true) := by
  induction n generalizing a b p with
  | zero =>
    have ea : a = [] := List.length_eq_zero_iff.mp (by omega)
    have eb : b = [] := List.length_eq_zero_iff.mp (by omega)
    simp [cmp,ea,eb,read]
  | succ n ih =>
    rw [cmp,ih (tail a) (tail b) _ (by simp [tail]; omega) (by simp [tail]; omega),
      split o a,split o b]
    simp only [Nat.testBit_or,Nat.testBit_xor,Nat.testBit_and,ho]
    cases (low a).testBit o <;> cases (low b).testBit o <;> cases p.testBit o <;> simp <;> omega

def leMask (ones : ℕ) (a b : Planes) := cmp ones (max a.length b.length) a b ones

theorem leMask_bit (o ones : ℕ) (ho : ones.testBit o = true) (a b : Planes) :
    (leMask ones a b).testBit o = true ↔ read o a ≤ read o b := by
  rw [leMask,cmp_bit _ _ _ ho _ _ _ (le_max_left ..) (le_max_right ..),ho]
  constructor
  · rintro (h | ⟨h,_⟩) <;> omega
  · intro h
    by_cases he : read o a = read o b
    · exact Or.inr ⟨he,rfl⟩
    · exact Or.inl (by omega)

/-- The truth table of coordinate `j` on a `d`-dimensional cube.
The lower and upper halves have equal old coordinates. -/
def column : ℕ → ℕ → ℕ
  | 0,_ => 0
  | d+1,j =>
    let B := 1 <<< (2^d)
    if j=d then B*(B-1) else B*column d j + column d j % B

theorem column_bit {d j o : ℕ} (hj : j<d) (ho : o<2^d) :
    (column d j).testBit o = o.testBit j := by
  induction d generalizing j o with
  | zero => omega
  | succ d ih =>
    have h2 : 0 < 2^d := Nat.two_pow_pos _
    have hB : 0 < 2^(2^d) := Nat.two_pow_pos _
    have hlim : o < 2^d*2 := by simpa [pow_succ] using ho
    by_cases hl : o < 2^d
    · by_cases he : j=d
      · subst j
        rw [column,if_pos rfl,Nat.one_shiftLeft,← Nat.add_zero (2^(2^d)*(2^(2^d)-1)),
          Nat.testBit_two_pow_mul_add _ hB,if_pos hl,Nat.zero_testBit,Nat.testBit_lt_two_pow hl]
      · rw [column,if_neg he,Nat.one_shiftLeft,Nat.testBit_two_pow_mul_add _ (Nat.mod_lt _ hB),if_pos hl,
          Nat.testBit_mod_two_pow,decide_eq_true hl,Bool.true_and,ih (by omega) hl]
    · have hs : o-2^d < 2^d := by omega
      have heq : o = 2^d*1+(o-2^d) := by omega
      by_cases he : j=d
      · subst j
        rw [column,if_pos rfl,Nat.one_shiftLeft,← Nat.add_zero (2^(2^d)*(2^(2^d)-1)),
          Nat.testBit_two_pow_mul_add _ hB,if_neg hl,Nat.testBit_two_pow_sub_one,decide_eq_true hs]
        conv_rhs => rw [heq,Nat.testBit_two_pow_mul_add _ hs,if_neg (by omega : ¬d<d)]
        simp
      · rw [column,if_neg he,Nat.one_shiftLeft,Nat.testBit_two_pow_mul_add _ (Nat.mod_lt _ hB),if_neg hl,
          ih (by omega) hs]
        conv_rhs => rw [heq,Nat.testBit_two_pow_mul_add _ hs,if_pos (by omega : j<d)]

end Levine.GraphPlanes
