import Levine.Physical
import Levine.Certificates

/-!
# The cut-space test used before enumerating ordered graphs

For an input word, a slot is active when its two endpoint hats have
different colors. Pairing the input with its sign reversal bounds the
total signed score by the largest intersection of its active set with a
formal exterior. This yields the strict mean-distance cutoff of 7/2.
-/

namespace Levine.CutSpace

open Finset Levine.Anchor Levine.FiniteGame
open scoped BigOperators

abbrev Point := {v : Four // v ≠ 0}

instance : Nonempty Point := ⟨⟨(0, 1), by decide⟩⟩

def dot (t v : Four) : Bit := (∑ i, t.1 i * v.1 i) + t.2 * v.2
def member (t : Four) (v : Point) : Bool := decide (dot t v.1 ≠ 0)

def linear (t : Four) : Four →ₗ[Bit] Bit :=
  (∑ i : Fin 3, t.1 i • ((LinearMap.proj i : Three →ₗ[Bit] Bit).comp
    (LinearMap.fst Bit Three Bit))) + t.2 • LinearMap.snd Bit Three Bit

@[simp] theorem linear_apply (t v : Four) : linear t v = dot t v := by
  simp [linear, dot, smul_eq_mul]

def axis (i : Fin 3) : Four := (Pi.single i 1, 0)

theorem axes_span : ∀ v : Four, (∑ i, v.1 i • axis i) + v.2 • ((0, 1) : Four) = v := by decide

theorem represent (f : Four →ₗ[Bit] Bit) : ∃ t : Four, ∀ v, dot t v = f v := by
  refine ⟨(fun i ↦ f (axis i), f (0, 1)), ?_⟩
  intro v
  calc
    _ = f ((∑ i, v.1 i • axis i) + v.2 • (0, 1)) := by
      simp only [dot, map_add, map_sum, map_smul, smul_eq_mul]
      simp only [mul_comm]
    _ = f v := congrArg f (axes_span v)

def indicator (b : Bool) : ℤ := if b then 1 else 0

theorem point_count : Fintype.card Point = 15 := by decide
theorem incidence_eight : ∀ v : Point, ∑ t : Point, indicator (member t.1 v) = 8 := by decide
theorem exterior_at_most_eight : ∀ t : Four, ∑ v : Point, indicator (member t v) ≤ 8 := by decide

theorem exterior_sum (s : Point → ℤ) :
    (∑ t : Point, ∑ v, if member t.1 v then s v else 0) = 8 * ∑ v, s v := by
  have h := Certificate.sum_exterior_weights (fun _ : Point ↦ (1 : ℤ))
    (fun t v ↦ member t.1 v) s
  have hs := incidence_eight
  unfold indicator at hs
  simpa only [one_mul, hs, mul_sum] using h

theorem total_gt_six_of_exteriors (s : Point → ℤ) (N : ℤ)
    (hh : ∀ t : Point, 16 * N < 5 * ∑ v, if member t.1 v then s v else 0) :
    6 * N < ∑ v, s v := by
  have h := Finset.sum_lt_sum_of_nonempty (s := (univ : Finset Point)) univ_nonempty
    (fun t _ ↦ hh t)
  rw [← Finset.mul_sum _ _ (5 : ℤ), exterior_sum s] at h
  simp only [sum_const, card_univ, point_count, nsmul_eq_mul, Nat.cast_ofNat] at h
  linarith

def size (c : Point → Bool) : ℤ := ∑ v, indicator (c v)
def hits (c : Point → Bool) (t : Four) : ℤ := ∑ v, indicator (c v && member t v)
def distance (c : Point → Bool) (t : Four) : ℤ := ∑ v, indicator (c v != member t v)
def maxHits (c : Point → Bool) : ℤ := univ.sup' univ_nonempty (hits c)
def leader (c : Point → Bool) : ℤ := univ.inf' univ_nonempty (distance c)

theorem leader_le (c : Point → Bool) : leader c ≤ size c + 8 - 2 * maxHits c := by
  obtain ⟨t, _, ht⟩ := Finset.exists_mem_eq_sup' univ_nonempty (hits c)
  have hbool : ∀ p q : Bool, indicator (p != q) =
      indicator p + indicator q - 2 * indicator (p && q) := by decide
  have heq : distance c t = size c + (∑ v, indicator (member t v)) - 2 * hits c t := by
    simp only [distance, size, hits, hbool, sum_sub_distrib, sum_add_distrib, Finset.mul_sum]
  have hd : leader c ≤ distance c t := Finset.inf'_le _ (Finset.mem_univ t)
  have hm : maxHits c = hits c t := ht
  linarith [exterior_at_most_eight t]

def active {n : ℕ} (i j : Point → Fin n) (x : Word n) (v : Point) : Bool := x (i v) != x (j v)

def value {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (x : Word n) (v : Point) : ℤ :=
  (indicator (x (i v)) - indicator (x (j v))) * hatCharacter (f x v.1)

theorem paired_le {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (x : Word n) :
    (∑ v, value i j f x v) + (∑ v, value i j f (flip x) v) ≤ 2 * maxHits (active i j x) := by
  obtain ⟨t, ht⟩ := represent (f x + f (flip x))
  have hb : ∀ p q : Bool, ∀ a b : Bit,
      (indicator p - indicator q) * hatCharacter a +
      (indicator (!p) - indicator (!q)) * hatCharacter b ≤
        2 * indicator ((p != q) && decide (a + b ≠ 0)) := by decide
  have hmax : hits (active i j x) t ≤ maxHits (active i j x) :=
    Finset.le_sup' _ (Finset.mem_univ t)
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hmax (by decide : (0 : ℤ) ≤ 2))
  rw [← sum_add_distrib, hits, Finset.mul_sum]
  apply sum_le_sum
  intro v _
  simpa only [value, active, member, ht, LinearMap.add_apply, FiniteGame.flip] using
    hb (x (i v)) (x (j v)) (f x v.1) (f (flip x) v.1)

theorem total_le_hits {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) :
    (∑ x, ∑ v, value i j f x v) ≤ ∑ x, maxHits (active i j x) := by
  have h := sum_le_sum (s := (univ : Finset (Word n))) (fun x _ ↦ paired_le i j f x)
  rw [sum_add_distrib, sum_flip (fun x ↦ ∑ v, value i j f x v), ← Finset.mul_sum] at h
  linarith

def toggle {n : ℕ} (i : Fin n) (x : Word n) : Word n :=
  fun j ↦ if j = i then !(x j) else x j

def toggleEquiv {n : ℕ} (i : Fin n) : Word n ≃ Word n where
  toFun := toggle i
  invFun := toggle i
  left_inv x := by funext j; by_cases h : j = i <;> simp [toggle, h]
  right_inv x := by funext j; by_cases h : j = i <;> simp [toggle, h]

/-- A loop never crosses. A nonloop crosses on precisely half of the words. -/
theorem crossings_le_half {n : ℕ} (i j : Fin n) :
    2 * ∑ x : Word n, indicator (x i != x j) ≤ Fintype.card (Word n) := by
  by_cases h : i = j
  · subst j
    simp [indicator]
  · let f := fun x : Word n ↦ indicator (x i != x j)
    have heq (x : Word n) : f x + f (toggle i x) = 1 := by
      have hb : ∀ a b : Bool, indicator (a != b) + indicator ((!a) != b) = 1 := by decide
      simpa only [f, toggle, if_pos rfl, if_neg (Ne.symm h)] using hb (x i) (x j)
    have hu : (∑ x, f (toggle i x)) = ∑ x, f x := Equiv.sum_comp (toggleEquiv i) f
    have ht : (∑ x, f x) + (∑ x, f (toggle i x)) = Fintype.card (Word n) := by
      rw [← sum_add_distrib]
      simp [heq]
    change 2 * (∑ x, f x) ≤ _
    linarith

theorem active_size_le {n : ℕ} (i j : Point → Fin n) :
    2 * (∑ x, size (active i j x)) ≤ 15 * (Fintype.card (Word n) : ℤ) := by
  simp only [size, active]
  rw [sum_comm, Finset.mul_sum]
  have h := sum_le_sum (s := (univ : Finset Point)) fun v _ ↦ crossings_le_half (i v) (j v)
  simpa only [sum_const, card_univ, point_count, nsmul_eq_mul, Nat.cast_ofNat] using h

/-- Every above-cutoff chart must pass the average Hamming-distance screen.
The inequalities are cleared of all denominators. Repeated endpoints and
arbitrary dependence of the selected linear functional on the word are allowed. -/
theorem distance_screen {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hh : ∀ t : Point, 16 * (Fintype.card (Word n) : ℤ) <
      5 * ∑ v, if member t.1 v then ∑ x, value i j f x v else 0) :
    2 * (∑ x, leader (active i j x)) < 7 * (Fintype.card (Word n) : ℤ) := by
  have h6 := total_gt_six_of_exteriors _ _ hh
  rw [Finset.sum_comm] at h6
  have hl := sum_le_sum (s := (univ : Finset (Word n)))
    (fun x _ ↦ leader_le (active i j x))
  simp only [sum_sub_distrib, sum_add_distrib, sum_const, card_univ, nsmul_eq_mul,
    ← Finset.mul_sum] at hl
  linarith [total_le_hits i j f, active_size_le i j]

noncomputable def head {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Point) : Fin n :=
  bestResponse hn g (physicalWord n (S v.1))

noncomputable def tail {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Point) : Fin n :=
  bestResponse hn g (FiniteGame.flip (physicalWord n (S v.1)))

theorem range_eq_value {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Point) :
    halfRange hn g (S v.1) =
      (↑(∑ x, value (head hn g S) (tail hn g S) (fun x ↦ selectedLabel S (g x)) x v) : ℝ) /
        (wordCount n : ℝ) := by
  have hsign : ∀ a b : Bool,
      signed a - signed b = 2 * (indicator a - indicator b) := by decide
  rw [halfRange_eq_shared_label]
  have heq : (∑ x : Word n,
      (signed (x (head hn g S v)) - signed (x (tail hn g S v))) *
        hatCharacter (selectedLabel S (g x) v.1)) =
      2 * ∑ x, value (head hn g S) (tail hn g S) (fun x ↦ selectedLabel S (g x)) x v := by
    rw [Finset.mul_sum]
    apply sum_congr rfl
    intro x _
    simp only [value, hsign, mul_assoc]
  change (↑(∑ x : Word n, (signed (x (head hn g S v)) - signed (x (tail hn g S v))) *
    hatCharacter (selectedLabel S (g x) v.1)) : ℝ) / _ = _
  rw [heq, Int.cast_mul]
  push_cast
  field_simp [ne_of_gt (wordCount_pos n)]

private theorem linear_ne_zero (t : Point) : linear t.1 ≠ 0 := by
  have hfull : ∀ s : Point, ∃ v : Four, dot s.1 v ≠ 0 := by decide
  obtain ⟨v, hv⟩ := hfull t
  intro h
  exact hv (by simpa using DFunLike.congr_fun h v)

theorem cut_eq_sum {A : Type*} [AddCommGroup A] [Module Bit A]
    (R : A → ℝ) (S : Four →ₗ[Bit] A) (t : Point) :
    cut R S (linear t.1) = ∑ v : Point, if member t.1 v then R (S v.1) else 0 := by
  classical
  let e : {v : Four // linear t.1 v ≠ 0} ≃ {v : Point // member t.1 v} :=
    { toFun := fun v ↦ ⟨⟨v.1, fun h ↦ v.2 (by rw [h, map_zero])⟩, by
        simpa [member] using v.2⟩
      invFun := fun v ↦ ⟨v.1.1, by simpa [member] using v.2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  unfold cut
  rw [← Finset.sum_filter]
  rw [Finset.sum_subtype (p := fun v : Point ↦ member t.1 v = true) _
    (fun v ↦ by simp) (fun v : Point ↦ R (S v.1))]
  exact Fintype.sum_equiv e _ _ (fun _ ↦ rfl)

/-- A high exterior puts a strict lower bound on all fifteen cut sums.
The same physical selector occurs in every sum. -/
theorem exterior_budget_of_range_eq {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ v : Point, halfRange hn g ((extend T y) v.1) =
      (↑(∑ x, value i j f x v) : ℝ) / (wordCount n : ℝ)) :
    ∀ t : Point, 16 * (wordCount n : ℤ) < 5 * ∑ v, if member t.1 v
      then ∑ x, value i j f x v else 0 := by
  intro t
  have hcut := hh.trans_le (exterior_le_cut (halfRange hn g) hT y (linear t.1) (linear_ne_zero t))
  rw [cut_eq_sum] at hcut
  have heq : (∑ v : Point, if member t.1 v then halfRange hn g ((extend T y) v.1) else 0) =
      (↑(∑ v : Point, if member t.1 v then ∑ x, value i j f x v else 0) : ℝ) / (wordCount n : ℝ) := by
    simp only [Int.cast_sum, Finset.sum_div]
    apply sum_congr rfl
    intro v _
    split <;> simp_all only [Int.cast_zero, zero_div, Int.cast_sum]
  rw [heq] at hcut
  have h' := (lt_div_iff₀ (wordCount_pos n)).mp hcut
  have hreal : (16 : ℝ) * wordCount n <
      5 * (↑(∑ v : Point, if member t.1 v then ∑ x, value i j f x v else 0) : ℝ) := by linarith
  exact_mod_cast hreal

theorem physical_exterior_budget {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y) :
    let S := extend T y
    ∀ t : Point, 16 * (wordCount n : ℤ) < 5 * ∑ v, if member t.1 v
      then ∑ x, value (head hn g S) (tail hn g S) (fun x ↦ selectedLabel S (g x)) x v
      else 0 :=
  exterior_budget_of_range_eq hn g hT y hh _ _ _ (range_eq_value hn g (extend T y))

/-- Every high observation of any finite strategy has an actual graph of
maximizing/minimizing hat pairs passing the strict 7/2 quotient-distance test. -/
theorem physical_distance_screen {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y) :
    let S := extend T y
    2 * (∑ x, leader (active (head hn g S) (tail hn g S) x)) <
      7 * (wordCount n : ℤ) :=
  distance_screen _ _ _ (physical_exterior_budget hn g hT y hh)

end Levine.CutSpace
