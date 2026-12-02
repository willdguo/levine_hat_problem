import Levine.Prefix

namespace Levine

abbrev HatWord (N : Nat) := Fin N → Bool

def appendHat {N : Nat} (w : HatWord N) (b : Bool) : HatWord (N+1) :=
  Fin.lastCases b w

def dropLast {N : Nat} (w : HatWord (N+1)) : HatWord N :=
  fun i => w i.castSucc

@[simp] theorem appendHat_last {N : Nat} (w : HatWord N) (b : Bool) :
    appendHat w b (Fin.last N) = b := Fin.lastCases_last

@[simp] theorem appendHat_castSucc {N : Nat} (w : HatWord N) (b : Bool) (i : Fin N) :
    appendHat w b i.castSucc = w i := Fin.lastCases_castSucc i

@[simp] theorem dropLast_appendHat {N : Nat} (w : HatWord N) (b : Bool) :
    dropLast (appendHat w b) = w := by
  funext i
  exact appendHat_castSucc w b i

theorem appendHat_dropLast {N : Nat} (w : HatWord (N+1)) :
    appendHat (dropLast w) (w (Fin.last N)) = w := by
  funext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp
  · simp [dropLast]

private def bitPairs : List (Bool × Bool) :=
  [(false,false), (false,true), (true,false), (true,true)]

private theorem bitPairs_nodup : bitPairs.Nodup := by decide

private theorem mem_bitPairs (p : Bool × Bool) : p ∈ bitPairs := by
  rcases p with ⟨a,b⟩
  cases a <;> cases b <;> decide

private def extendPair {N : Nat} (p : HatWord N × HatWord N) (b : Bool × Bool) :
    HatWord (N+1) × HatWord (N+1) :=
  (appendHat p.1 b.1, appendHat p.2 b.2)

/-- All ordered pairs of words, with the last two hats varying innermost. -/
def allHatPairs : (N : Nat) → List (HatWord N × HatWord N)
  | 0 => [(Fin.elim0, Fin.elim0)]
  | N+1 => (allHatPairs N).flatMap fun p => bitPairs.map (extendPair p)

theorem mem_allHatPairs (N : Nat) (x y : HatWord N) : (x,y) ∈ allHatPairs N := by
  induction N with
  | zero =>
    have h (w : HatWord 0) : w = Fin.elim0 := by
      funext i
      exact i.elim0
    simp [allHatPairs, h x, h y]
  | succ N ih =>
    rw [allHatPairs, List.mem_flatMap]
    refine ⟨(dropLast x, dropLast y), ih _ _, List.mem_map.mpr
      ⟨(x (Fin.last N), y (Fin.last N)), mem_bitPairs _, ?_⟩⟩
    simp [extendPair, appendHat_dropLast]

theorem allHatPairs_nodup (N : Nat) : (allHatPairs N).Nodup := by
  induction N with
  | zero => simp [allHatPairs]
  | succ N ih =>
    rw [allHatPairs, List.Nodup, List.pairwise_flatMap]
    constructor
    · intro p _
      apply List.Pairwise.map _ _ bitPairs_nodup
      intro a b h he
      apply h
      simpa only [extendPair, appendHat_last, dropLast_appendHat] using congrArg (fun xy : HatWord (N+1) × HatWord (N+1) =>
        (xy.1 (Fin.last N), xy.2 (Fin.last N))) he
    · apply ih.imp
      intro a b h x hx y hy he
      rcases List.mem_map.mp hx with ⟨_, _, rfl⟩
      rcases List.mem_map.mp hy with ⟨_, _, rfl⟩
      apply h
      simpa only [extendPair, appendHat_last, dropLast_appendHat] using congrArg (fun xy : HatWord (N+1) × HatWord (N+1) =>
        (dropLast xy.1, dropLast xy.2)) he

private theorem extend_length {N : Nat} (l : List (HatWord N × HatWord N)) :
    (l.flatMap fun p => bitPairs.map (extendPair p)).length = 4 * l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.flatMap_cons, List.length_append, List.length_map, ih]
    change 4 + 4 * l.length = 4 * (l.length + 1)
    omega

theorem allHatPairs_length (N : Nat) : (allHatPairs N).length = 4^N := by
  induction N with
  | zero => rfl
  | succ N ih => rw [allHatPairs, extend_length, ih, Nat.pow_succ, Nat.mul_comm]

/-- Appending a hat while ignoring it preserves the selected old position. -/
def padRule {N : Nat} (f : FiniteRule N) : FiniteRule (N+1) :=
  fun w => (f (dropLast w)).castSucc

@[simp] theorem finiteWin_padRule {N : Nat} (f g : FiniteRule N)
    (x y : HatWord N) (a b : Bool) :
    finiteWin (padRule f) (padRule g) (appendHat x a) (appendHat y b) =
      finiteWin f g x y := by
  simp [finiteWin, padRule]

private theorem sum_append_int (xs ys : List Int) :
    (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.add_assoc]

private theorem finiteWinCount_extend {N : Nat} (f g : FiniteRule N)
    (l : List (HatWord N × HatWord N)) :
    finiteWinCount (padRule f) (padRule g) (l.flatMap fun p => bitPairs.map (extendPair p)) =
      4 * finiteWinCount f g l := by
  induction l with
  | nil => simp [finiteWinCount]
  | cons a l ih =>
    change (((bitPairs.map (extendPair a) ++
        l.flatMap fun p => bitPairs.map (extendPair p)).map _).sum) = _
    rw [List.map_append, sum_append_int]
    change _ + finiteWinCount (padRule f) (padRule g)
      (l.flatMap fun p => bitPairs.map (extendPair p)) = _
    rw [ih]
    simp only [bitPairs, extendPair, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, finiteWin_padRule]
    change _ + 4 * finiteWinCount f g l = 4 *
      ((if finiteWin f g a.1 a.2 then 1 else 0) + finiteWinCount f g l)
    omega

theorem finiteWinCount_padRule {N : Nat} (f g : FiniteRule N) :
    finiteWinCount (padRule f) (padRule g) (allHatPairs (N+1)) =
      4 * finiteWinCount f g (allHatPairs N) :=
  finiteWinCount_extend f g (allHatPairs N)

/-- The desired finite-game upper bound, without division. -/
def FiniteUpperBound (N : Nat) : Prop :=
  ∀ f g : FiniteRule N, 20 * finiteWinCount f g (allHatPairs N) ≤
    7 * ((allHatPairs N).length : Int)

theorem finiteUpperBound_of_succ {N : Nat} (h : FiniteUpperBound (N+1)) :
    FiniteUpperBound N := by
  intro f g
  have h' := h (padRule f) (padRule g)
  rw [finiteWinCount_padRule, allHatPairs, extend_length, Int.natCast_mul] at h'
  omega


theorem finiteUpperBound_of_le {N M : Nat} (hNM : N ≤ M) (h : FiniteUpperBound M) :
    FiniteUpperBound N := by
  induction M with
  | zero =>
    have he : N = 0 := by omega
    simpa [he] using h
  | succ M ih =>
    by_cases he : N = M+1
    · simpa [he] using h
    · exact ih (by omega) (finiteUpperBound_of_succ h)

private theorem nodup_count {α : Type} [BEq α] [LawfulBEq α] {l : List α}
    (h : l.Nodup) (a : α) : l.count a = if a ∈ l then 1 else 0 := by
  classical
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    by_cases he : x = a
    · subst x
      simp [List.count_eq_zero_of_not_mem h.1]
    · rw [List.count_cons_of_ne he, ih h.2]
      simp [Ne.symm he]

private theorem completePerm {α : Type} {l r : List α}
    (hl : l.Nodup) (hr : r.Nodup) (h : ∀ x, x ∈ l ↔ x ∈ r) : l.Perm r := by
  classical
  letI : BEq α := instBEqOfDecidableEq
  letI : LawfulBEq α := inferInstance
  apply List.perm_iff_count.mpr
  intro a
  simp only [nodup_count hl, nodup_count hr, h]

private theorem sum_perm_int {l r : List Int} (h : l.Perm r) : l.sum = r.sum := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap _ _ _ => simp [Int.add_left_comm]
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem finiteWinCount_perm {N : Nat} (f g : FiniteRule N)
    {l r : List (HatWord N × HatWord N)} (h : l.Perm r) :
    finiteWinCount f g l = finiteWinCount f g r :=
  sum_perm_int (h.map _)

theorem prefixPairs_perm_all (m : Nat) : (prefixPairs m).Perm (allHatPairs (3*m+1)) := by
  apply completePerm (prefixPairs_nodup m) (allHatPairs_nodup _)
  rintro ⟨x,y⟩
  exact ⟨fun _ => mem_allHatPairs _ _ _, fun _ => mem_prefixPairs m x y⟩

/-- The cyclic lower witnesses now use the same enumeration as the upper bound. -/
theorem finite_arbitraryAccuracy (q : Nat) :
    (7 : Int) * q * (allHatPairs (3*q+1)).length <
      20 * q * finiteWinCount (cyclicRule true q) (cyclicRule false q) (allHatPairs (3*q+1))
        + 2 * (allHatPairs (3*q+1)).length := by
  have h := cyclicPrefix_arbitraryAccuracy q
  have hp := prefixPairs_perm_all q
  rw [hp.length_eq, finiteWinCount_perm _ _ hp] at h
  exact h

end Levine
