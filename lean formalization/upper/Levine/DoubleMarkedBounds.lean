import Levine.DoubleMarkedCharts

/-! Two normals determine a third by binary addition. Knowing the low
bits of the first two determines the same bits of the third. A lower
bound for each of these three classes can therefore pay for all their
completions at once. An unpaid pair of classes splits into four smaller
pairs until both normals are known. -/
namespace Levine.DoubleMarkedBounds

open PhysicalCutMasks DoubleMarkedCharts
open GraphicMinor.Codes (Code xor)
open SingleCutMasks (normalIndex)

abbrev Tables := List (Fin 16 × ℕ)
abbrev Floors := Fin 16 → ℕ → ℕ

def width (depth : ℕ) := 2^(4+depth)

def column (r : ℕ) (floors : Floors) (t : Fin 16 × ℕ) (depth : ℕ) :=
  if depth < r then floors t.1 depth else t.2

def valid (r : ℕ) (tables : Tables) (floors : Floors) :=
  tables.all fun t => (List.range r).all fun d => (List.finRange (2^(r+4))).all fun i =>
    decide (readBudget (floors t.1 d) (i.val % width d) ≤ readBudget t.2 i.val)

def covered (r : ℕ) (tables : Tables) (floors : Floors) (a b depth : ℕ) :=
  tables.any fun t =>
    let lower := column r floors t depth
    decide (readBudget t.2 0 ≤ readBudget lower a + readBudget lower b + readBudget lower (a ^^^ b))

def visit (r : ℕ) (tables : Tables) (floors : Floors) : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, d, a, b => covered r tables floors a b d
  | fuel+1, d, a, b =>
    covered r tables floors a b d ||
      (visit r tables floors fuel (d+1) a b &&
       visit r tables floors fuel (d+1) (a+width d) b &&
       visit r tables floors fuel (d+1) a (b+width d) &&
       visit r tables floors fuel (d+1) (a+width d) (b+width d))

private theorem digit_le {r : ℕ} {ts : Tables} {floors : Floors}
    (h : valid r ts floors = true) (t : Fin 16 × ℕ) (ht : t ∈ ts)
    (x : Cells r) {d : ℕ} (hd : d ≤ r) :
    readBudget (column r floors t d) (x.val % width d) ≤ readBudget t.2 x.val := by
  by_cases lt : d < r
  · rw [column, if_pos lt]
    exact of_decide_eq_true (List.all_eq_true.mp
        (List.all_eq_true.mp (List.all_eq_true.mp h t ht) d (List.mem_range.mpr lt)) x (List.mem_finRange x))
  · have same : d = r := by omega
    subst d
    have small : x.val < width r := x.isLt.trans_eq (congrArg (2 ^ ·) (Nat.add_comm r 4))
    simp [column, Nat.mod_eq_of_lt small]

private theorem paid_of_cover {r d : ℕ} {ts : Tables} {floors : Floors}
    (h : valid r ts floors = true) (hd : d ≤ r) (x y : Cells r)
    (ok : covered r ts floors (x.val % width d) (y.val % width d) d = true) :
    (ts.any (fun t => pays t.2 (x,y))) = true := by
  obtain ⟨t, ht, good⟩ := List.any_eq_true.mp ok
  apply List.any_eq_true.mpr
  refine ⟨t, ht, ?_⟩
  have xx := digit_le h t ht x hd
  have yy := digit_le h t ht y hd
  have zz := digit_le h t ht (xor x y) hd
  change readBudget _ ((x.val ^^^ y.val) % 2^(4+d)) ≤ _ at zz
  rw [Nat.xor_mod_two_pow] at zz
  change readBudget (column r floors t d) ((x.val % width d) ^^^ (y.val % width d)) ≤ _ at zz
  exact decide_eq_true (le_trans (of_decide_eq_true good) (add_le_add (add_le_add xx yy) zz))

private theorem next_residue (x d : ℕ) :
    x % width (d+1) = x % width d ∨ x % width (d+1) = x % width d + width d := by
  let m := width d
  have pos : 0 < m := Nat.pow_pos (by decide)
  have twice : width (d+1) = m*2 := pow_succ 2 (4+d)
  rw [twice]
  change x % (m*2) = x % m ∨ x % (m*2) = x % m + m
  let z := x % (m*2)
  have below : z < m*2 := Nat.mod_lt x (by omega)
  have mm : z % m = x % m := Nat.mod_mod_of_dvd _ (dvd_mul_right _ _)
  by_cases low : z < m
  · exact Or.inl ((Nat.mod_eq_of_lt low).symm.trans mm)
  · have hi : m ≤ z := by omega
    have after : z-m < m := by omega
    rw [Nat.mod_eq_sub_mod hi, Nat.mod_eq_of_lt after] at mm
    exact Or.inr (show z = x % m + m by omega)

private theorem visit_sound {r : ℕ} {ts : Tables} {floors : Floors}
    (h : valid r ts floors = true) (x y : Cells r) (fuel d : ℕ) (size : d+fuel=r)
    (ok : visit r ts floors fuel d (x.val % width d) (y.val % width d) = true) :
    (ts.any (fun t => pays t.2 (x,y))) = true := by
  induction fuel generalizing d with
  | zero => exact paid_of_cover h (by omega) x y ok
  | succ fuel ih =>
    simp only [visit, Bool.or_eq_true, Bool.and_eq_true] at ok
    rcases ok with done | ⟨⟨⟨a,b⟩,c⟩,e⟩
    · exact paid_of_cover h (by omega) x y done
    · apply ih (d+1) (by omega)
      rcases next_residue x.val d with hx|hx <;> rcases next_residue y.val d with hy|hy
      · rwa [hx,hy]
      · rwa [hx,hy]
      · rwa [hx,hy]
      · rwa [hx,hy]

def row (r : ℕ) (ts : Tables) (fs : Floors) (basis : List Normal) : Bool :=
  match basis with
  | [a,b] => visit r ts fs r 0 a.val b.val
  | others => (DoubleCutMasks.pairs r others).all (fun p => ts.any (fun t => pays t.2 p))

def test (r : ℕ) (ts : Tables) (fs : Floors) :=
  valid r ts fs && (List.finRange 67).all (fun a => row r ts fs (FourSubspaces.basis a))

private theorem initial {r : ℕ} (s : Normal) (u : Code r) : (normalIndex s u).val % width 0=s.val := by
  have small : s.val+16*u.val < 2^(r+4) := by
    rw [pow_add]
    have i := s.isLt
    have j := u.isLt
    change u.val < 2^r at j
    omega
  change ((s.val+16*u.val) % 2^(r+4)) % 16 = s.val
  rw [Nat.mod_eq_of_lt small, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt s.isLt]

theorem implies_allPaid {r : ℕ} {ts : Tables} {fs : Floors} (pass : test r ts fs=true) :
    allPaid r ts=true := by
  obtain ⟨bounds, rows⟩ := Bool.and_eq_true_iff.mp pass
  apply List.all_eq_true.mpr
  intro a ha
  have line := List.all_eq_true.mp rows a ha
  generalize hb : FourSubspaces.basis a = bs at line ⊢
  cases bs with
  | nil => exact line
  | cons s rest =>
    cases rest with
    | nil => exact line
    | cons t tail =>
      cases tail with
      | cons => exact line
      | nil =>
        apply List.all_eq_true.mpr
        intro p hp
        obtain ⟨u, _, inside⟩ := List.mem_flatMap.mp hp
        obtain ⟨v, _, rfl⟩ := List.mem_map.mp inside
        apply visit_sound bounds _ _ r 0 (Nat.zero_add r)
        simpa only [initial] using line

end Levine.DoubleMarkedBounds
