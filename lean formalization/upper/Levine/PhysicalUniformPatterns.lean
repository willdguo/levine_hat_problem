import Levine.PhysicalUniformRows
import Levine.LowUnsignedGeometry
import Levine.LowStarChart

/-! An incidence list gives an orientation after an actual pattern
has located its hats. Each change of orientation acts on a selector
whose input is the entire ambient word. -/
namespace Levine.LowSigned
open Anchor CutSpace FiniteGame GraphRankOne

structure UniformPattern (bank : ℕ → Profile) where
  row : UniformRow bank
  incidence : LowUnsigned.ShapeFacts row.layout row.stars

private def sameTransport (s : List ℕ) : Transport s s where
  basis := basisWord []
  vertex := Function.Embedding.refl _
  incidence a v hit := by
    rw [←slot_word,Equiv.symm_apply_apply]
    exact hit

theorem UniformPattern.rejects {bank : ℕ → Profile} (v : UniformPattern bank)
    {n : ℕ} {i j : Point → Fin n} (p : LowStarChart.Pattern i j v.row.stars)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  intro high
  obtain ⟨z,c,placed⟩ := LowUnsigned.normalize_of_transport
    (sameTransport v.row.stars) v.row.layout v.incidence i j p.carries
  exact v.row.rejects z placed (c.selector f) (GraphRelabel.high_change c i j f high)

end Levine.LowSigned
