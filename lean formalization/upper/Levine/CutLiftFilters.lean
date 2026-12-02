import Levine.CutLifts
import Levine.CutSpectrum
import Levine.GraphReduction

/-! A physical edge forbids its coordinate functional in the annihilator.
For each still possible lift of a simplex functional, a Fourier coefficient
is bounded above by the largest coefficient over its allowed fiber. Fixing
one lift sharpens that bound, without making any assumption about how the
other compatible lifts are chosen. -/

namespace Levine.CutLiftFilters

open Anchor CutLifts Finset
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped BigOperators Classical

section Fibers

variable {K D E : Type*} [Field K] [AddCommGroup D] [Module K D]
  [AddCommGroup E] [Module K E]

/-- The finite bank can use any verified enumeration of the dual of the
ambient edge space. A fiber retains the entries with the specified simplex
restriction that pass the physical exclusions. -/
def fiber [DecidableEq (Module.Dual K D)] (ι : D →ₗ[K] E)
    (bank : Finset (Module.Dual K E)) (allowed : Module.Dual K E → Bool)
    (p : Module.Dual K D) : Finset (Module.Dual K E) :=
  bank.filter fun f => f.comp ι = p ∧ allowed f = true

def fiberCap [DecidableEq (Module.Dual K D)] (ι : D →ₗ[K] E)
    (bank : Finset (Module.Dual K E)) (allowed : Module.Dual K E → Bool)
    (score : Module.Dual K E → ℤ) (p : Module.Dual K D) : ℤ :=
  let candidates := fiber ι bank allowed p
  if h : candidates.Nonempty then candidates.sup' h score else 0

theorem le_fiberCap [DecidableEq (Module.Dual K D)] (ι : D →ₗ[K] E)
    (bank : Finset (Module.Dual K E)) (allowed : Module.Dual K E → Bool)
    (score : Module.Dual K E → ℤ) {p : Module.Dual K D} {f : Module.Dual K E}
    (member : f ∈ bank) (accepted : allowed f = true) (at_p : f.comp ι = p) :
    score f ≤ fiberCap ι bank allowed score p := by
  have hf : f ∈ fiber ι bank allowed p := Finset.mem_filter.mpr ⟨member, at_p, accepted⟩
  simp only [fiberCap, dif_pos (show (fiber ι bank allowed p).Nonempty from ⟨f, hf⟩)]
  exact Finset.le_sup' _ hf

theorem lift_allowed (S : Submodule K E) (ι : D →ₗ[K] E) (h : S ⊔ LinearMap.range ι = ⊤)
    (allowed : Module.Dual K E → Prop) (necessary : ∀ f ∈ S.dualAnnihilator, allowed f)
    (p : projected S ι) : allowed (lift S ι h p) :=
  necessary _ ((restrictionEquiv S ι h).symm p).property

/-- The restriction indexed by zero contributes the coefficient of zero
exactly. Every other restriction contributes at most its finite fiber cap. -/
theorem zero_and_fiberCaps [DecidableEq (Module.Dual K D)]
    (S : Submodule K E) (ι : D →ₗ[K] E) (h : S ⊔ LinearMap.range ι = ⊤)
    [Fintype S.dualAnnihilator] [Fintype (projected S ι)]
    (bank : Finset (Module.Dual K E)) (allowed : Module.Dual K E → Bool)
    (necessary : ∀ f ∈ S.dualAnnihilator, f ∈ bank ∧ allowed f = true)
    (score : Module.Dual K E → ℤ) :
    (∑ f : S.dualAnnihilator, score f.val) ≤ ∑ p : projected S ι,
      if p = 0 then score 0 else fiberCap ι bank allowed score p.val := by
  rw [← sum_lifts S ι h score]
  apply Finset.sum_le_sum
  intro p _
  by_cases hp : p = 0
  · simp [hp]
  · rw [if_neg hp]
    have hf := lift_allowed S ι h _ necessary p
    exact le_fiberCap ι bank allowed score hf.1 hf.2 (lift_restrict S ι h p)

/-- The fixed restrictions may be any finite part of a proposed section.
The remaining coefficient bounds only need to hold on their individual
fibers. They can therefore be checked independently. -/
theorem partial_sum (S : Submodule K E) (ι : D →ₗ[K] E) (h : S ⊔ LinearMap.range ι = ⊤)
    [Fintype S.dualAnnihilator] [Fintype (projected S ι)]
    (allowed : Module.Dual K E → Prop) (necessary : ∀ f ∈ S.dualAnnihilator, allowed f)
    (score : Module.Dual K E → ℤ) (fixed : Finset (projected S ι))
    (given : projected S ι → Module.Dual K E) (cap : projected S ι → ℤ)
    (agree : ∀ p ∈ fixed, given p = lift S ι h p)
    (upper : ∀ p ∉ fixed, ∀ f, allowed f → f.comp ι = p.val → score f ≤ cap p) :
    (∑ f : S.dualAnnihilator, score f.val) ≤
      ∑ p : projected S ι, if p ∈ fixed then score (given p) else cap p := by
  rw [← sum_lifts S ι h score]
  apply Finset.sum_le_sum
  intro p _
  by_cases hp : p ∈ fixed
  · rw [if_pos hp, agree p hp]
  · rw [if_neg hp]
    exact upper p hp _ (lift_allowed S ι h allowed necessary p) (lift_restrict S ι h p)

/-- The zero functional always lifts to zero. Fixing one further lift and
maximizing independently at every other restriction rejects that proposed
lift whenever the resulting sum misses a necessary strict threshold. -/
theorem reject_one (S : Submodule K E) (ι : D →ₗ[K] E) (h : S ⊔ LinearMap.range ι = ⊤)
    [Fintype S.dualAnnihilator] [Fintype (projected S ι)]
    (allowed : Module.Dual K E → Prop) (necessary : ∀ f ∈ S.dualAnnihilator, allowed f)
    (score : Module.Dual K E → ℤ) (cap : projected S ι → ℤ) (p : projected S ι)
    (candidate : Module.Dual K E) (threshold : ℤ)
    (high : threshold < ∑ f : S.dualAnnihilator, score f.val)
    (upper : ∀ q : projected S ι, q ≠ 0 → q ≠ p →
      ∀ f, allowed f → f.comp ι = q.val → score f ≤ cap q)
    (test : (∑ q : projected S ι, if q = 0 then score 0
        else if q = p then score candidate else cap q) ≤ threshold) :
    lift S ι h p ≠ candidate := by
  intro chosen
  rw [← sum_lifts S ι h score] at high
  have bound : (∑ q : projected S ι, score (lift S ι h q)) ≤
      ∑ q : projected S ι, if q = 0 then score 0 else if q = p then score candidate else cap q := by
    apply Finset.sum_le_sum
    intro q _
    by_cases hz : q = 0
    · simp [hz]
    by_cases he : q = p
    · rw [if_neg hz, if_pos he, he, chosen]
    · rw [if_neg hz, if_neg he]
      exact upper q hz he _ (lift_allowed S ι h allowed necessary q) (lift_restrict S ι h q)
  exact (not_lt_of_ge (bound.trans test)) high

end Fibers

/-- The Fourier test for the mean over a physical cut space can be
evaluated on the projected functionals and their compatible lifts. -/
theorem mean_test {D E : Type*} [AddCommGroup D] [Module Bit D]
    [AddCommGroup E] [Module Bit E] [Fintype E] (S : Submodule Bit E) (ι : D →ₗ[Bit] E)
    (h : S ⊔ LinearMap.range ι = ⊤) [Fintype (projected S ι)] (score : E → ℤ) (a b : ℤ) :
    a * (Fintype.card S : ℤ) < b * ∑ x : S, score x.val ↔
      a * (Fintype.card E : ℤ) < b * ∑ p : projected S ι, CutSpectrum.coefficient score (lift S ι h p) := by
  letI : Finite (Module.Dual Bit E) := Finite.of_injective
    (fun f : Module.Dual Bit E => (f : E → Bit)) DFunLike.coe_injective
  letI : Fintype (Module.Dual Bit E) := Fintype.ofFinite _
  rw [sum_lifts S ι h (CutSpectrum.coefficient score)]
  exact CutSpectrum.mean_test S score a b

/-- Flipping only the first endpoint realizes a cut that is nonzero at
the chosen edge. Its coordinate functional therefore cannot annihilate
the physical cuts, even after restricting to an intermediate ambient space. -/
theorem edge_column {n : ℕ} (i j : Point → Fin n) (v : Point) (distinct : i v ≠ j v)
    (W : Submodule Bit (Point → Bit)) (contains : LinearMap.range (cutMap i j) ≤ W) :
    (LinearMap.proj v : (Point → Bit) →ₗ[Bit] Bit).comp W.subtype ∉
      ((LinearMap.range (cutMap i j)).comap W.subtype).dualAnnihilator := by
  let y := GraphReduction.vertex (i v)
  have hy := LinearMap.mem_range_self (cutMap i j) y
  let x : W := ⟨cutMap i j y, contains hy⟩
  intro hz
  have zero := (((LinearMap.range (cutMap i j)).comap W.subtype).mem_dualAnnihilator _).mp hz x hy
  change cutMap i j (GraphReduction.vertex (i v)) v = 0 at zero
  rw [GraphReduction.star_value, if_pos rfl, if_neg distinct, add_zero] at zero
  exact one_ne_zero zero

end Levine.CutLiftFilters
