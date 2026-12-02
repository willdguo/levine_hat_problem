import Levine.TrianglePriceCases
import Levine.TriangleOldNormal

namespace Levine.Triangle.Price

open Terminal FiniteGame Anchor CutSpace QuotientBridge GraphRelabel
open scoped BigOperators Classical

/-- Both local prices for a high physical chart in any admissible
catalogue coordinates. The unchanged old hyperplane is tracked through
the change of basis and is shown to have an admissible normal. -/
theorem Record.chart_price (c : Record) (hc : c ∈ records)
    {n : ℕ} (hn : 0 < n) (g : Strategy n) {T : Three →ₗ[Bit] Observations n}
    (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ w : Point, halfRange hn g ((extend T y) w.1) =
      (↑(∑ x, value i j f x w) : ℝ) / wordCount n)
    (d : Change) (hgraph : (⟨c.row.orientation,c.row.stars⟩ : Signature).Realizes (d.head i j) (d.head j i))
    (hh : 16/5 < exterior (halfRange hn g) T y) :
    let B := exterior (halfRange hn g) T y
    let I := d.head i j
    let J := d.head j i
    let F := d.selector f
    ∃ (e : Fin c.graph.n ↪ Fin n) (s : Terminal.Slot),
      c.graph.placement e I J ∧ GraphRelabel.rowMean I J F (numbered s) = B ∧ normal s ∈ shifts ∧
      let h := hats (e ∘ c.graph.heads)
      let r := fun x => SevenPhysical.label (F x)
      let q := bitErrors h r (normal s)
      let η := groupErrors h r (normal s)
      q + η ≤ (3/4)*(13/4-B) ∧ q + η/4 ≤ (13/32)*(13/4-B) ∧
        q < errorThreshold η ∧ B-16/5 ≤ (32/13)*(errorThreshold η-q) := by
  have hrow : c.row ∈ Roster.records := by
    rw [← same_records]
    exact List.mem_map_of_mem hc
  obtain ⟨hb,u,hu⟩ := physical_bounds hn g hT y i j f hr
  have hb' := bounds_change d i j f hb
  obtain ⟨e,he⟩ := c.graph.of_realization hgraph
  obtain ⟨v,hv⟩ := same_row_after_change d i j f u
  obtain ⟨s,rfl⟩ := numbered.surjective v
  have hs := hv.trans hu
  have ha := c.admissible hrow _ _ _ _ hb' e he s hs hh
  obtain ⟨hp,hq⟩ := c.local_errors_of_rows _ _ _ _ hb' e he (normal s) ha hh
  exact ⟨e,s,he,hs,ha,hp,hq,high_excess hh hp hq⟩

end Levine.Triangle.Price
