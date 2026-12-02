import Levine.TerminalCatalogue
import Levine.TrianglePriceCases
import Levine.TrianglePhysicalFamily
import Levine.ProductPhysical

/-! The geometric form of the remaining finite classification. The
repeated-triangle alternative only asks for the labeled graph in the
published list. Its two analytic estimates are consequences. -/

namespace Levine

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

/-- A partition of the eight product slots and a price for the common
labels on each part. The inequalities are pointwise on the physical
input word. -/
structure JointCertificate {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n) where
  groups : ℕ
  part : Three → Fin groups
  p : Word n → Product.Label → ℝ
  q : Word n → Product.Label → ℝ
  pMax : Word n → ℝ
  qMax : Word n → ℝ
  price : Fin groups → ℝ
  cap : Fin groups → Word n → ℝ
  rowY : exterior (halfRange hn g) T y ≤ Product.mean (Word n)
    (fun x => p x (selectedLabel (extend T y) (g x)))
  rowZ : exterior (halfRange hn g) T z ≤ Product.mean (Word n)
    (fun x => q x (selectedLabel (extend T z) (g x)))
  pointwise : ∀ k x a b, Product.Compatible a b →
    Product.groupScore part hn g T y z k x a b - price k * Product.loss p q pMax qMax x a b ≤ cap k x
  weight : (1/2 : ℝ) ≤ ∑ k, price k
  total : (∑ k, (Product.mean (Word n) (cap k) + price k * ((7/4) *
    (Product.mean (Word n) pMax + Product.mean (Word n) qMax - 2*(16/5))))) ≤ 16/5

def OccursOnChart {n : ℕ} (hn : 0 < n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (s : Terminal.Signature) : Prop :=
  let i := OrderedChart.head hn g (extend T y)
  let j := OrderedChart.tail hn g (extend T y)
  ∃ d : GraphRelabel.Change, s.Realizes (d.head i j) (d.head j i)

/-- The 356 rejected records have already been removed in this theorem.
Its membership hypothesis is exactly the missing census step for this chart. -/
theorem remaining_record_of_published {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hy : 16/5 < exterior (halfRange hn g) T y)
    {s : Terminal.Signature} (hs : s ∈ Terminal.Catalogue.published) (occ : OccursOnChart hn g T y s) :
    (∃ t ∈ Triangle.Roster.records, Terminal.Catalogue.triangleSignature t = s) ∨
      s ∈ Terminal.Catalogue.competing ∨ s ∈ Terminal.Catalogue.cores := by
  obtain ⟨d,hd⟩ := occ
  exact Terminal.Catalogue.high_after_change _ _ _
    (exterior_budget_of_range_eq hn g hT y hy _ _ _ (OrderedChart.range_eq hn g _))
    d hs hd

theorem triangle_realization_of_record {n : ℕ} (hn : 0 < n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y : Observations n)
    {t : Triangle.Roster.Record} (ht : t ∈ Triangle.Roster.records)
    (occ : OccursOnChart hn g T y (Terminal.Catalogue.triangleSignature t)) :
    Nonempty (Triangle.RepeatedRealization hn g T y) := by
  obtain ⟨c,_,rfl⟩ := Triangle.Price.for_roster ht
  obtain ⟨d,hd⟩ := occ
  obtain ⟨e,he⟩ := c.graph.of_realization hd
  exact ⟨⟨c,ht,d,e,he⟩⟩

/-- Every possible counterexample must have a maximizing anchor with one
of these three geometric descriptions. Establishing this classification
for arbitrary strategies is the remaining obligation. -/
def AtlasClassification : Prop :=
  ∀ n (hn : 0 < n) (g : Strategy n), 2/5 < bestValue hn g →
    ∃ T : Three →ₗ[Bit] Observations n, Maximizes (halfRange hn g) T ∧
      let B := exterior (halfRange hn g) T
      ((∀ y z, 16/5 < B y → 16/5 < B z → Nonempty (JointCertificate hn g T y z)) ∨
       (∃ K : AddSubgroup (Observations n), (∀ u, T u ∈ K) ∧ ∀ y, 16/5 < B y →
         (∑ k : K, halfRange hn g (y+k.1)) ≤ (Fintype.card K : ℝ)*(2/5)) ∨
       ∀ y, 16/5 < B y → ∃ t ∈ Triangle.Roster.records,
         OccursOnChart hn g T y (Terminal.Catalogue.triangleSignature t))

theorem highFamilyCover_of_atlas (atlas : AtlasClassification) : HighFamilyCover := by
  intro n hn g hg
  obtain ⟨T,hT,h⟩ := atlas n hn g hg
  refine ⟨T,hT,?_⟩
  rcases h with products | five | triangles
  · left
    intro y z hy hz
    obtain ⟨p⟩ := products y z hy hz
    exact Product.physical_deficit p.part hn g T y z p.p p.q p.pMax p.qMax p.price p.cap
      hy hz p.rowY p.rowZ p.pointwise p.weight p.total
  · exact Or.inr (Or.inl five)
  · apply Or.inr
    apply Or.inr
    apply Triangle.physical_triangle_family hn g T hT
    intro y hy
    obtain ⟨t,ht,occ⟩ := triangles y hy
    exact triangle_realization_of_record hn g T y ht occ

end Levine
