import Levine.LocalDoublePruned

/-! The order of a basis for the lift coordinates has no mathematical
significance. Change it to find stronger lower bounds earlier. Checking
that every lift lies in the supplied span is enough. -/
namespace Levine.LocalDoubleCut.Fast.Directions

open LocalStarPrice PhysicalCutMasks
open GraphicMinor.Codes (fromNat xor)
open private force force_eq end_paid from Levine.LocalDoublePruned
open private pointed from Levine.LocalDoubleFast
open private index from Levine.LocalDoubleRouting

private def spans : List ℕ → ℕ → ℕ → Bool
  | [], x, i => x == i
  | d::ds, x, i => spans ds x i || spans ds (x ^^^ d) i

private theorem together (ds : List ℕ) (x y i j : ℕ)
    (hi : spans ds x i = true) (hj : spans ds y j = true) :
    spans ds (x ^^^ y) (i ^^^ j) = true := by
  induction ds generalizing x y with
  | nil =>
    simp only [spans, beq_iff_eq] at hi hj ⊢
    rw [hi,hj]
  | cons d ds ih =>
    simp only [spans, Bool.or_eq_true] at hi hj ⊢
    rcases hi with l|l <;> rcases hj with u|u
    · exact Or.inl (ih _ _ l u)
    · exact Or.inr (by rw [Nat.xor_assoc]; exact ih _ _ l u)
    · exact Or.inr (by rw [Nat.xor_assoc,Nat.xor_comm y d,←Nat.xor_assoc]; exact ih _ _ l u)
    · have z := ih _ _ l u
      have e : (x ^^^ d) ^^^ (y ^^^ d) = (x ^^^ y) ^^^ (d ^^^ d) := by ac_rfl
      rw [e,Nat.xor_self,Nat.xor_zero] at z
      exact Or.inl z

def generates (r : ℕ) (ds : List ℕ) :=
  (List.range (2^r)).all fun i => spans ds 0 (16*i)

private theorem start {r : ℕ} (ds : List ℕ) (ok : generates r ds = true)
    (s : Fin 16) (u : GraphicMinor.Codes.Code r) :
    spans ds s.val (SingleCutMasks.normalIndex s u).val = true := by
  have fix (xs : List ℕ) : spans xs s.val s.val = true := by
    induction xs with
    | nil => simp [spans]
    | cons t ts ih => exact Bool.or_eq_true_iff.mpr (Or.inl ih)
  have good := together ds _ _ _ _ (List.all_eq_true.mp ok u.val (List.mem_range.mpr u.isLt)) (fix ds)
  have e : (16*u.val) ^^^ s.val = s.val + 16*u.val := by
    rw [Nat.add_comm]
    apply Nat.eq_of_testBit_eq
    intro j
    change ((2^4*u.val) ^^^ s.val).testBit j = (2^4*u.val + s.val).testBit j
    rw [Nat.testBit_xor, Nat.testBit_two_pow_mul_add _ (show s.val < 2^4 from s.isLt),
      ←Nat.add_zero (2^4*u.val), Nat.testBit_two_pow_mul_add _ (Nat.two_pow_pos 4)]
    split
    · simp
    · rename_i ge
      rw [Nat.testBit_lt_two_pow (show s.val < 2^j from lt_of_lt_of_le s.isLt
        (Nat.pow_le_pow_right (by decide : 0 < 2) (show 4 ≤ j by omega))), Bool.xor_false]
  have small : s.val + 16*u.val < 2^(r+4) := by
    rw [pow_add]
    have := s.isLt
    have hu : u.val < 2^r := u.isLt
    omega
  rw [Nat.zero_xor, e] at good
  change spans ds s.val ((s.val + 16*u.val) % 2^(r+4)) = true
  rwa [Nat.mod_eq_of_lt small]

private def bound (table : ℕ) : List ℕ → ℕ → ℤ
  | [], x => readBudget table x
  | d::ds, x => min (bound table ds x) (force (x ^^^ d) (bound table ds))

private theorem below (table : ℕ) (ds : List ℕ) (x i : ℕ) (h : spans ds x i = true) :
    bound table ds x ≤ readBudget table i := by
  induction ds generalizing x with
  | nil =>
    simp only [spans, beq_iff_eq] at h
    rw [h,bound]
  | cons d ds ih =>
    rw [bound, force_eq]
    rcases Bool.or_eq_true_iff.mp h with l|u
    · exact min_le_of_left_le (ih _ l)
    · exact min_le_of_right_le (ih _ u)

variable {r : ℕ} (w : Receipt r) (t : Routing) (a : FourSubspaces.Index)
    (early : List ℕ) (p q : ℕ)

private def prefixPaid (ds : List ℕ) (x y : ℕ) :=
  early.any fun j => (w.prices[j]?).any fun z =>
    let lo := fun i => force i (bound z.2 ds)
    decide (2 * fee p q z.1 + readBudget z.2 0 ≤ lo x + lo y + lo (x ^^^ y))

private def visit : List ℕ → ℕ → ℕ → Bool
  | [], x, y =>
    let v := (fromNat (r+4) x, fromNat (r+4) y)
    pointed w (index t a v) p q v
  | d::ds, x, y =>
    prefixPaid w early p q (d::ds) x y ||
      (visit ds x y && visit ds (x ^^^ d) y &&
       visit ds x (y ^^^ d) && visit ds (x ^^^ d) (y ^^^ d))

def test (L : ℕ) (w : Receipt r) (t : Routing) (early ds : List ℕ) (a : FourSubspaces.Index) :=
  match FourSubspaces.basis a with
  | [s,u] =>
    !PhysicalMaskRanks.allowed r L (r+2) ||
      visit w t a early (r+2) (credit r L (r+2)) ds s.val u.val
  | _ => routed L w t a

variable {g : Geometry r}

private theorem paid_of_prefix (g : Geometry r)
    (i j : Cells r) (ds : List ℕ) (x y : ℕ)
    (hi : spans ds x i.val = true) (hj : spans ds y j.val = true)
    (ok : prefixPaid w early p q ds x y = true) :
    paid g w p q (i,j) = true := by
  obtain ⟨l,_,hl⟩ := List.any_eq_true.mp ok
  cases eq : w.prices[l]? with
  | none => simp [eq] at hl
  | some z =>
    simp only [eq, Option.any_some, force_eq, decide_eq_true_eq] at hl
    have xx := below z.2 _ _ _ hi
    have yy := below z.2 _ _ _ hj
    have zz := below z.2 _ _ _ (together ds x y _ _ hi hj)
    have pay := hl.trans (add_le_add (add_le_add xx yy) zz)
    exact Bool.or_eq_true_iff.mpr (.inl (List.any_eq_true.mpr
      ⟨z, List.mem_of_getElem? eq, decide_eq_true pay⟩))

private theorem visit_paid (agree : Agrees g)
    (i j : Cells r) (ds : List ℕ) (x y : ℕ)
    (hi : spans ds x i.val = true) (hj : spans ds y j.val = true)
    (ok : visit w t a early p q ds x y = true) : paid g w p q (i,j) = true := by
  induction ds generalizing x y with
  | nil =>
    have eq (v : Cells r) : fromNat (r+4) v.val = v := Fin.ext (Nat.mod_eq_of_lt v.isLt)
    simp only [spans, beq_iff_eq] at hi hj
    simp only [hi,hj,visit,eq] at ok
    exact end_paid w t a p q agree (i,j) ok
  | cons d ds ih =>
    simp only [visit,Bool.or_eq_true,Bool.and_eq_true] at ok
    rcases ok with paidNow | ⟨⟨⟨l,h⟩,u⟩,v⟩
    · exact paid_of_prefix w early p q g i j _ _ _ hi hj paidNow
    simp only [spans,Bool.or_eq_true] at hi hj
    rcases hi with l₁|l₁ <;> rcases hj with r₁|r₁
    · exact ih _ _ l₁ r₁ l
    · exact ih _ _ l₁ r₁ u
    · exact ih _ _ l₁ r₁ h
    · exact ih _ _ l₁ r₁ v

theorem row_of_test (agree : Agrees g) (L : ℕ) (ds : List ℕ)
    (full : generates r ds = true) (ok : test L w t early ds a = true) : row g L w a = true := by
  unfold test at ok
  split at ok
  · rename_i s u eq
    simp only [Bool.or_eq_true] at ok
    simp only [row,eq,List.length_cons,List.length_nil,Bool.or_eq_true]
    refine ok.imp_right ?_
    intro result
    apply List.all_eq_true.mpr
    intro pair member
    obtain ⟨i,_,inside⟩ := List.mem_flatMap.mp member
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp inside
    exact visit_paid w t a early _ _ agree _ _ _ _ _ (start ds full s i) (start ds full u j) result
  · exact row_of_routed g L w t a ((routed_eq agree L w t a).symm.trans ok)

open SpaceCensus

theorem checked_of_test {k L : ℕ} (agree : Agrees g) (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (ok : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (t : Routing) (early ds : List ℕ) (full : generates r ds = true)
    (valid : data L k w = true) (rows : ∀ a, test L w t early ds a = true) :
    PhysicalChartRanks.Checked (Archive.basis r k) := by
  apply checked g rk fits ok words w ((data_eq agree L k w).symm.trans valid)
  intro a
  exact row_of_test w t a early agree L ds full (rows a)

end Levine.LocalDoubleCut.Fast.Directions
