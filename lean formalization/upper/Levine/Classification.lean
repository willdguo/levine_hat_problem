import Levine.TriangleSeparation
import Levine.CoreGeometry
import Levine.EndpointChange
import Levine.AnchorPriceCases
import Levine.GraphRankOne
import Levine.Chart

/-! The remaining obligations in the finite part of the upper bound.
The rank screen, all nine competing anchors, and every occurrence of a
repeated triangle are discharged before the four family tests below. -/

namespace Levine.Classification

open FiniteGame Anchor CutSpace QuotientBridge Terminal OldProfile CoreGeometry
open scoped BigOperators Classical

/-- Every loopless, nonbipartite signed chart of quotient rank two
through eight whose fifteen exterior scores exceed the cutoff occurs
in the list of 477 terminal records. This is the census obligation. -/
def TerminalCoverage : Prop :=
  ∀ (n : ℕ) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit),
    (∀ v, i v≠j v) → (¬∃ side : Fin n → Bool, ∀ v, side (i v)≠side (j v)) →
    let k := Module.finrank Bit (LinearMap.range (projected i j))
    2≤k → k≤8 → GraphRelabel.High i j f →
      ∃ s ∈ Catalogue.published, ∃ d : GraphRelabel.Change, s.Realizes (d.head i j) (d.head j i)

theorem listed_of_coverage (coverage : TerminalCoverage) {n : ℕ} (hn : 0<n) (g : Strategy n)
    (hg : 2/5 < bestValue hn g) (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hy : 16/5 < exterior (halfRange hn g) T y) :
    ∃ s ∈ Catalogue.published, OccursOnChart hn g T y s := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  let h₂ := Ordered.two_of_high hn g hg
  have ei : i = fun v : Point => Ordered.firstHat h₂ g (S v.val) :=
    funext fun v => congrArg Prod.fst (OrderedChart.ordered h₂ g (S v.val))
  have ej : j = fun v : Point => Ordered.secondHat h₂ g (S v.val) :=
    funext fun v => congrArg Prod.snd (OrderedChart.ordered h₂ g (S v.val))
  have screen := high_chart_screen hn g hg hT y hy
  have distinct : ∀ v, i v ≠ j v := by rw [ei,ej]; exact screen.1
  have nonbipartite : ¬∃ side : Fin n → Bool, ∀ v, side (i v)≠side (j v) := by
    rw [ei,ej]
    exact screen.2.1
  have upper : Module.finrank Bit (LinearMap.range (projected i j)) ≤ 8 := by
    rw [ei,ej]
    exact screen.2.2.2
  have high := exterior_budget_of_range_eq hn g hT y hy i j f (OrderedChart.range_eq hn g S)
  exact coverage n i j f distinct nonbipartite (GraphRankOne.two_le_rank i j f distinct high) upper high

private theorem other_competitors : ∀ s ∈ Catalogue.competing,
    s = FiveHatAnchor.signature ∨ s ∈ AnchorPrice.signatures := by
  intro s hs
  simp only [Catalogue.competing,List.mem_cons,List.not_mem_nil,or_false] at hs
  rcases hs with h|h|h|h|h|h|h|h|h <;> subst s <;>
    simp [AnchorPrice.signatures,FiveHatAnchor.signature]

theorem triangle_or_core {n : ℕ} (hn : 0<n) (g : Strategy n) (hg : 2/5 < bestValue hn g)
    (T : Three →ₗ[Bit] Observations n) (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (hy : 16/5 < exterior (halfRange hn g) T y)
    (listed : ∃ s ∈ Catalogue.published, OccursOnChart hn g T y s) :
    (∃ t ∈ Triangle.Roster.records, OccursOnChart hn g T y (Catalogue.triangleSignature t)) ∨
      ∃ k : Fin 10, OccursOnChart hn g T y (coreScreen k).row := by
  obtain ⟨s,hs,occ⟩ := listed
  rcases remaining_record_of_published hn g hT y hy hs occ with ht | comp | core
  · obtain ⟨t,ht,rfl⟩ := ht
    exact Or.inl ⟨t,ht,occ⟩
  · obtain ⟨d,hd⟩ := occ
    rcases other_competitors s comp with rfl|hs
    · exact (hy.not_ge (FiveHatAnchor.excludes_after_change hn g T hT y d hd)).elim
    · exact (hy.not_ge (AnchorPrice.excludes_of_mem hs hn g hg T hT y d hd)).elim
  · rw [←core_rows] at core
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp core
    exact Or.inr ⟨k,occ⟩

abbrev IsHigh {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) := 16/5 < exterior (halfRange hn g) T y

def AtCore {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (d : GraphRelabel.Change) (k : Fin 10) : Prop :=
  let i := OrderedChart.head hn g (extend T y)
  let j := OrderedChart.tail hn g (extend T y)
  (coreScreen k).row.Realizes (d.head i j) (d.head j i)

/-- The 131 possible mixed normal triples require an incompatibility
price on each actual joint placement. -/
def MixedSevenExclusion : Prop :=
  ∀ n (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n),
    Maximizes (halfRange hn g) T → ∀ y z d c (k : Fin 10),
    (k,Triangle.oldSlot d,Triangle.oldSlot c)∈possible →
    AtCore hn g T y d 0 → AtCore hn g T z c k → IsHigh hn g T y → IsHigh hn g T z → False

def ProductPrices (allowed : Fin 10 → Prop) : Prop :=
  ∀ n (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n),
    Maximizes (halfRange hn g) T → ∀ y z, IsHigh hn g T y → IsHigh hn g T z →
    (∃ k, allowed k ∧ OccursOnChart hn g T y (coreScreen k).row) →
    (∃ k, allowed k ∧ OccursOnChart hn g T z (coreScreen k).row) →
    Nonempty (JointCertificate hn g T y z)

def FiveHatAverages : Prop :=
  ∀ n (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n),
    Maximizes (halfRange hn g) T → 2/5 < bestValue hn g →
    (∀ y, IsHigh hn g T y → ∃ k : Fin 10, 0<k.val ∧ k.val≤3 ∧
      OccursOnChart hn g T y (coreScreen k).row) →
    ∃ K : AddSubgroup (Observations n), (∀ u, T u∈K) ∧ ∀ y, IsHigh hn g T y →
      (∑ k : K, halfRange hn g (y+k.1)) ≤ (Fintype.card K : ℝ)*(2/5)

theorem atlas_of_checks (coverage : TerminalCoverage) (mixed : MixedSevenExclusion)
    (books : ProductPrices (fun k => 4≤k.val)) (seven : ProductPrices (fun k => k=0))
    (five : FiveHatAverages) : AtlasClassification := by
  intro n hn g hg
  obtain ⟨T,hT⟩ := exists_maximizer (halfRange hn g)
  refine ⟨T,hT,?_⟩
  let B := IsHigh hn g T
  let occurs (y) (k : Fin 10) := OccursOnChart hn g T y (coreScreen k).row
  have listed := listed_of_coverage coverage hn g hg T hT
  by_cases triangle : ∃ y, B y ∧ Nonempty (Triangle.RepeatedRealization hn g T y)
  · obtain ⟨y,hy,⟨R⟩⟩ := triangle
    exact Or.inr (Or.inr (Collision.all_triangles_of_one hn g T hT listed hy R))
  have allCore (y : Observations n) (hy : B y) : ∃ k, occurs y k := by
    rcases triangle_or_core hn g hg T hT y hy (listed y hy) with ht | core
    · obtain ⟨r,hr,occ⟩ := ht
      exact (triangle ⟨y,hy,triangle_realization_of_record hn g T y hr occ⟩).elim
    · exact core
  by_cases hasSeven : ∃ y, B y ∧ occurs y 0
  · obtain ⟨y,hy,⟨d,hd⟩⟩ := hasSeven
    have alone (z : Observations n) (hz : B z) : ∃ k : Fin 10, k=0 ∧ occurs z k := by
      obtain ⟨k,occ⟩ := allCore z hz
      by_cases h : k=0
      · exact ⟨k,h,occ⟩
      obtain ⟨c,hc⟩ := occ
      exact (mixed n hn g T hT y z d c k (seven_mixed_placement hn g T y z d c k h hd hc)
        hd hc hy hz).elim
    exact Or.inl (fun y z hy hz => seven n hn g T hT y z hy hz (alone y hy) (alone z hz))
  by_cases hasFive : ∃ y, B y ∧ ∃ k : Fin 10, 0<k.val ∧ k.val≤3 ∧ occurs y k
  · obtain ⟨y,_,k,hk,h₃,hy⟩ := hasFive
    apply Or.inr
    apply Or.inl
    apply five n hn g T hT hg
    intro z hz
    obtain ⟨j,hj⟩ := allCore z hz
    have pos : 0<j.val := by
      by_contra! h
      have eq : j=0 := Fin.ext (by omega)
      exact hasSeven ⟨z,hz,eq ▸ hj⟩
    by_cases small : j.val≤3
    · exact ⟨j,pos,small,hj⟩
    exact (five_book_disjoint hn g T y z k j hk h₃ (by omega) hy hj).elim
  · have onlyBooks (y : Observations n) (hy : B y) : ∃ k : Fin 10, 4≤k.val ∧ occurs y k := by
      obtain ⟨k,h⟩ := allCore y hy
      have pos : 0<k.val := by
        by_contra! zero
        exact hasSeven ⟨y,hy,(show k=0 from Fin.ext (by omega)) ▸ h⟩
      by_cases large : 4≤k.val
      · exact ⟨k,large,h⟩
      exact (hasFive ⟨y,hy,k,pos,by omega,h⟩).elim
    exact Or.inl (fun y z hy hz => books n hn g T hT y z hy hz (onlyBooks y hy) (onlyBooks z hz))

end Levine.Classification
