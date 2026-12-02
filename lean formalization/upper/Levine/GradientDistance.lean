import Levine.GradientOrientation

/-! For a fixed support and a choice of negative edges, the signed score
counts agreement with a formal character. Subtracting from the total
active mass gives the weighted Hamming distance. The signed spread is
therefore the maximum distance minus the minimum distance, exactly as
in the native orientation table. -/

namespace Levine.GradientDistance

open Anchor CutSpace GradientScreen GradientSwitch QuotientBridge WeightedCuts Finset
open scoped BigOperators Classical

def signedCut (c : Point → Bool) (negative : Point → Bit) (v : Point) : ℤ :=
  if c v then character (negative v) else 0

def mass (w : Point → ℕ) (c : Point → Bool) : ℤ := ∑ v, edgeWeight w v * indicator (c v)

def distance (w : Point → ℕ) (c : Point → Bool) (negative : Point → Bit) (t : Four) : ℤ :=
  ∑ v, edgeWeight w v * indicator (c v && decide (negative v ≠ dot t v.val))

def ordinary (c : Point → Bool) (negative : Point → Bit) (t : Four) : ℤ :=
  ∑ v, indicator (c v && decide (negative v ≠ dot t v.val))

private theorem hit_distance : ∀ c : Bool, ∀ n f : Bit,
    positive (if c then character n else 0) (decide (f≠0)) = indicator c - indicator (c && decide (n≠f)) := by decide

theorem hits_distance (w : Point → ℕ) (c : Point → Bool) (negative : Point → Bit) (t : Four) :
    GradientScreen.hits w (signedCut c negative) t = mass w c - distance w c negative t := by
  simp only [GradientScreen.hits, signedCut, member, hit_distance, mul_sub, sum_sub_distrib, mass, distance]

private def oscillation (f : Four → ℤ) := univ.sup' univ_nonempty f - univ.inf' univ_nonempty f

private theorem reflect_le (f : Four → ℤ) (C : ℤ) : oscillation (fun t => C - f t) ≤ oscillation f := by
  obtain ⟨a, _, ha⟩ := exists_mem_eq_sup' univ_nonempty (fun t => C - f t)
  obtain ⟨b, _, hb⟩ := exists_mem_eq_inf' univ_nonempty (fun t => C - f t)
  rw [oscillation, ha, hb, show C - f a - (C - f b) = f b - f a by ring]
  exact sub_le_sub (le_sup' f (mem_univ b)) (inf'_le f (mem_univ a))

private theorem reflect_eq (f : Four → ℤ) (C : ℤ) : oscillation (fun t => C-f t) = oscillation f := by
  apply le_antisymm (reflect_le f C)
  have h := reflect_le (fun t => C - f t) C
  have e : (fun t => C - (C - f t)) = f := by funext t; ring
  rwa [e] at h

/-- Evaluate the signed spread as a weighted Hamming-distance range. -/
theorem spread_distance (w : Point → ℕ) (c : Point → Bool) (negative : Point → Bit) :
    spread w (signedCut c negative) =
      univ.sup' univ_nonempty (distance w c negative) - univ.inf' univ_nonempty (distance w c negative) := by
  change oscillation (GradientScreen.hits w (signedCut c negative)) = oscillation (distance w c negative)
  have e := funext (hits_distance w c negative)
  rw [e, reflect_eq]

theorem signedCut_of_support (c : Point → Bool) (g : Point → ℤ) (ok : correctSupport c g) :
    signedCut c (exponent ∘ g) = g := by
  funext v
  cases e : c v with
  | false =>
    have hz : g v = 0 := by simpa [e] using ok v
    simp [signedCut, e, hz]
  | true =>
    have hz : g v = 1 ∨ g v= -1 := by simpa [e] using ok v
    rcases hz with a | a <;> simp [signedCut, e, a, exponent, character]

/-- Uniform exterior weights assign weight eight to each physical edge. -/
theorem uniform_edge (v : Point) : edgeWeight (fun _ => 1) v = 8 := by
  have h (t : Point) : member t.val v = member v.val t := by simp only [member, dot_symm]
  simpa only [edgeWeight, h, Nat.cast_one, indicator] using incidence_eight v

theorem uniform_distance (c : Point → Bool) (negative : Point → Bit) (t : Four) :
    distance (fun _ => 1) c negative t = 8*ordinary c negative t := by
  simp only [distance, ordinary, uniform_edge, Finset.mul_sum]

def single (t : Point) (v : Point) : ℕ := if t=v then 1 else 0

private theorem single_edge (t v : Point) : edgeWeight (single t) v = indicator (member t.val v) := by
  unfold edgeWeight single
  have eq (q : Point) : (if member q.val v then ((if t=q then 1 else 0 : ℕ) : ℤ) else 0) =
      if q=t then indicator (member t.val v) else 0 := by
    by_cases e : q=t
    · subst q
      simp [indicator]
    · simp [e, Ne.symm e]
  simp only [eq, sum_ite_eq', mem_univ, if_true]

theorem single_distance (s : Point) (c : Point → Bool) (negative : Point → Bit) (t : Four) :
    distance (single s) c negative t = ordinary (fun v => c v && member s.val v) negative t := by
  unfold distance ordinary
  apply sum_congr rfl
  intro v _
  rw [single_edge]
  exact (by decide : ∀ a b d : Bool, indicator b * indicator (a && d) = indicator ((a && b) && d)) _ _ _

end Levine.GradientDistance
