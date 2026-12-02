import Levine.TriangleBranch
import Levine.TriangleCommon
import Levine.TriangleOldHeads

namespace Levine.Triangle

open FiniteGame Anchor Finset
open scoped BigOperators Classical

/-- One cyclic ordering is chosen at a high reference observation.
The other records may assign the three hats arbitrary orders and may
reverse the entire input. Their projected prescriptions and the
subgroup discount follow from the physical rows. -/
theorem common_triangle_family {n : ℕ} {K : Type*} (hn : 0<n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (ex : Fin 3 ↪ Fin n) (old : Fin n → K)
    (constant : ∀ t j k, old j=old k → T t j=T t k)
    (y₀ : Observations n) (high₀ : 16/5<exterior (halfRange hn g) T y₀)
    (ref : ProjectedChart ex g old (physicalWord n y₀) (exterior (halfRange hn g) T y₀))
    (order₀ : ∀ t : Word 3, t ∘ ref.order=if ref.reversed then t else reverseWord t)
    (charts : ∀ y : Observations n, 16/5<exterior (halfRange hn g) T y →
      Nonempty (ProjectedChart ex g old (physicalWord n y) (exterior (halfRange hn g) T y))) :
    let B := exterior (halfRange hn g) T
    bestValue hn g ≤ 3/10+upperEnvelope/4 ∨
      ∃ (A : Finset (Observations n)) (J : ℝ), A.Nonempty ∧ 0≤J ∧
        (∑ y∈A, B y) ≤ (A.card:ℝ)*(3+upperEnvelope/2-J) ∧
        (∑ y∈Aᶜ, max (B y-16/5) 0) ≤ (A.card:ℝ)*J := by
  let group := outputClass old ref.classes
  have fixed (t : Three) (i : Fin 3) (j k : Fin n) (hj : group j=some i) (hk : group k=some i) : T t j=T t k :=
    constant t j k (((outputClass_eq ..).mp hj).trans ((outputClass_eq ..).mp hk).symm)
  apply repeated_triangle_branch hn g T ex group (classTargets group) fixed (classTargets_agree group)
  intro y high
  obtain ⟨C⟩ := charts y high
  exact C.physical_prices ref high high₀ order₀

end Levine.Triangle
