import Levine.GraphicMinorPhysical
import Levine.GraphicMinorForbidden

/-! In three systematic dual rows, a column with at least two nonzero
entries has to be a primal pivot. If the patterns 111, 011, 101 and 110
all occurred, their four primal rows would contain the four units and
the additional columns 7, 11 and 13. No five four-bit labels realize
these seven pairwise differences. -/

namespace Levine.GraphicMinor.Dual

open Anchor Codes Forbidden
open Quotient (Cube)
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped Classical

def vertices (b : Fin 4 → Code 4) (i : Fin 5) : Code 4 := Fin.cases 0 b i

private theorem marks_pair (b : Fin 4 → Code 4) (s t : Fin 5) :
    (mask (b 0) (b 1) (b 2) (b 3)).testBit (xor (vertices b s) (vertices b t)).val = true := by
  have v0 : vertices b 0 = 0 := rfl
  have v1 : vertices b 1 = b 0 := rfl
  have v2 : vertices b 2 = b 1 := rfl
  have v3 : vertices b 3 = b 2 := rfl
  have v4 : vertices b 4 = b 3 := rfl
  fin_cases s <;> fin_cases t <;>
    simp [mask, Codes.xor, v0, v1, v2, v3, v4, Nat.testBit_or, Nat.testBit_two_pow, Nat.xor_comm]

theorem mask_pair (b : Fin 4 → Cube 4) (z : Cube 4) (fits : pair b z) :
    (mask (word (b 0)) (word (b 1)) (word (b 2)) (word (b 3))).testBit (word z).val = true := by
  let c (j : Fin 4) := word (b j)
  have select (x : Cube 4) (hx : atom b x) : ∃ i : Fin 5, word x = vertices c i := by
    rcases hx with rfl | ⟨j, rfl⟩
    · exact ⟨0, by change word (0 : Cube 4) = (0 : Code 4); decide⟩
    · exact ⟨j.succ, rfl⟩
  obtain ⟨x, y, hx, hy, rfl⟩ := fits
  obtain ⟨s, hxs⟩ := select _ hx
  obtain ⟨t, hyt⟩ := select _ hy
  rw [word_add, hxs, hyt]
  exact marks_pair c s t

def transposed : Fin 3 → Code 4 := ![7, 11, 13]
def patterns : Fin 4 → Code 3 := ![7, 3, 5, 6]

private theorem patterns_exhaust : ∀ w : Code 3,
    w = 0 ∨ (∃ t : Fin 3, w = unit t) ∨ ∃ a : Fin 4, w = patterns a := by decide

/-- On three systematic primal rows, at least one of the four nonunit
patterns tested by the native Fano screen is absent. -/
theorem primal_missing_pattern {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin 3 ↪ Fin m) :
    ∃ a : Fin 4, ∀ v, (fun t => (b (select t)).val v) ≠ vector (patterns a) := by
  obtain ⟨z, nz, miss⟩ := primal_fano i j piv b sys select
  rcases patterns_exhaust (word z) with zero | ⟨t, single⟩ | ⟨a, four⟩
  · have eq := congrArg vector zero
    have zeroWord : vector (0 : Code 3) = 0 := by decide
    exact (nz (by simpa only [vector_word, zeroWord] using eq)).elim
  · have eq := congrArg vector single
    rw [vector_word, vector_unit] at eq
    exfalso
    apply miss (piv (select t))
    rw [eq]
    funext u
    simp [sys, coordinate, Pi.single_apply, eq_comm]
  · have eq := congrArg vector four
    rw [vector_word] at eq
    exact ⟨a, fun v => eq ▸ miss v⟩

private theorem transpose_entry : ∀ a : Fin 4, ∀ t : Fin 3,
    vector (patterns a) t = vector (transposed t) a := by decide

private theorem distinct_patterns : Function.Injective patterns := by decide

private theorem neither_unit_nor_zero : ∀ a : Fin 4,
    vector (patterns a) ≠ 0 ∧ ∀ t : Fin 3, vector (patterns a) ≠ coordinate t := by decide

/-- All columns of any four systematic physical rows lie in one of the
25 maximal masks. The four pivot columns give the coordinate units. -/
theorem masks_of_pivots {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (determines : Determines i j piv) (select : Fin 4 ↪ Fin m) (row : Fin 4 → Point → Bit)
    (physical : ∀ t, row t ∈ LinearMap.range (cutMap i j))
    (sys : ∀ t a, row t (piv a) = if select t = a then 1 else 0) :
    ∃ M ∈ roster, Forbidden.units M = true ∧
      ∀ v, M.testBit (word (fun t => row t v)).val = true := by
  obtain ⟨c, edges⟩ := physical_minor i j piv determines select row physical sys all_placements
  let M := mask (word (c 0)) (word (c 1)) (word (c 2)) (word (c 3))
  have units (a : Fin 4) : M.testBit (unit a).val = true := by
    have h := mask_pair c _ (edges (piv (select a)))
    have he : (fun t => row t (piv (select a))) = coordinate a := by
      funext t
      simp [sys, coordinate, Pi.single_apply, eq_comm]
    simpa only [he, word_coordinate, M] using h
  have hu : Forbidden.units M = true := by
    simp only [Forbidden.units, Bool.and_eq_true]
    exact ⟨⟨⟨units 0, units 1⟩, units 2⟩, units 3⟩
  exact ⟨M, Forbidden.covers _ _ _ _ hu, hu, fun v => mask_pair c _ (edges v)⟩

/-- All columns of any four systematic physical rows lie in one of the
25 maximal masks. The four pivot columns give the coordinate units. -/
theorem physical_masks {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin 4 ↪ Fin m) :
    ∃ M ∈ roster, Forbidden.units M = true ∧
      ∀ v, M.testBit (word (fun t => (b (select t)).val v)).val = true :=
  masks_of_pivots i j piv (determines_of_systematic i j piv b sys) select
    (fun t => (b (select t)).val) (fun t => (b (select t)).property) (fun t a => sys (select t) a)

theorem forbidden_chords {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (select : Fin 4 ↪ Fin m)
    (chord : Fin 3 → Point)
    (columns : ∀ t, (fun a => (b (select a)).val (chord t)) = vector (transposed t)) : False := by
  obtain ⟨M, hm, hu, edges⟩ := physical_masks i j piv b sys select
  have extra (t : Fin 3) : M.testBit (transposed t).val = true := by
    have h := edges (chord t)
    simpa only [columns t, word_vector] using h
  have present : seven M = true := by
    simp only [seven, Bool.and_eq_true]
    exact ⟨⟨⟨hu, extra 0⟩, extra 1⟩, extra 2⟩
  have absent := roster_no_seven hm
  simp [present] at absent

/-- A systematic dual row is identified by its nonpivot column. At a
primal pivot, read the transposed primal entry. At any other column, read
the corresponding entry of the identity matrix. -/
noncomputable def dualValue {m : ℕ} (piv : Fin m ↪ Point) (row : Fin m → Point → Bit)
    (chord v : Point) : Bit :=
  if h : ∃ t, piv t = v then row (Classical.choose h) chord else if chord = v then 1 else 0

theorem dual_pivot {m : ℕ} (piv : Fin m ↪ Point) (row : Fin m → Point → Bit)
    (chord : Point) (t : Fin m) : dualValue piv row chord (piv t) = row t chord := by
  have ht : ∃ s, piv s = piv t := ⟨t, rfl⟩
  rw [dualValue, dif_pos ht, piv.injective (Classical.choose_spec ht)]

/-- The systematic dual of a physical cut basis misses at least one of
the four multi-entry patterns required by the Fano minor test. -/
theorem dual_fano {n m : ℕ} (i j : Point → Fin n) (piv : Fin m ↪ Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) (chord : Fin 3 ↪ Point) :
    ∃ a : Fin 4, ∀ v, (fun t => dualValue piv (fun q => (b q).val) (chord t) v) ≠ vector (patterns a) := by
  classical
  let rows := fun q : Fin m => (b q).val
  let F (v : Point) : Cube 3 := fun t => dualValue piv rows (chord t) v
  change ∃ a : Fin 4, ∀ v, F v ≠ vector (patterns a)
  by_contra hn
  push_neg at hn
  choose v hv using hn
  have on_pivot (a : Fin 4) : ∃ t, piv t = v a := by
    by_contra hp
    have simple : F (v a) = 0 ∨ ∃ t, F (v a) = coordinate t := by
      by_cases hc : ∃ t, chord t = v a
      · obtain ⟨t, ht⟩ := hc
        right
        refine ⟨t, ?_⟩
        funext s
        simp only [F, dualValue, dif_neg hp]
        rw [← ht]
        simp [coordinate, Pi.single_apply, eq_comm]
      · left
        funext s
        simp only [F, dualValue, dif_neg hp, Pi.zero_apply]
        exact if_neg (fun eq => hc ⟨s, eq⟩)
    rcases simple with hz | ⟨t, ht⟩
    · exact (neither_unit_nor_zero a).1 ((hv a).symm.trans hz)
    · exact (neither_unit_nor_zero a).2 t ((hv a).symm.trans ht)
  choose pos hpos using on_pivot
  have hi : Function.Injective pos := by
    intro a a' e
    have ve := (hpos a).symm.trans ((congrArg piv e).trans (hpos a'))
    exact distinct_patterns (vector_injective ((hv a).symm.trans ((congrArg F ve).trans (hv a'))))
  let select : Fin 4 ↪ Fin m := ⟨pos, hi⟩
  apply forbidden_chords i j piv b sys select chord
  intro t
  funext a
  have hh := congrFun (hv a) t
  change dualValue piv rows (chord t) (v a) = vector (patterns a) t at hh
  rw [← hpos a, dual_pivot] at hh
  exact hh.trans (transpose_entry a t)

end Levine.GraphicMinor.Dual
