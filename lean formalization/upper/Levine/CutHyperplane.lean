import Levine.FullCutMass

/-! A cut space of codimension at most one in its quotient preimage is
the common part of that preimage and the kernel of one linear functional.
This makes it enough to test the two possible values of that functional
on any specified set of cuts. -/

namespace Levine.CutHyperplane

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Finset
open scoped BigOperators Classical

theorem separator (S E : Submodule Bit (Point → Bit)) (sub : S ≤ E)
    (dim : Module.finrank Bit E ≤ Module.finrank Bit S + 1) :
    ∃ l : Module.Dual Bit (Point → Bit), ∀ c ∈ E, l c = 0 → c ∈ S := by
  by_cases all : E ≤ S
  · exact ⟨0,fun c h _ => all h⟩
  obtain ⟨u, uE, uS⟩ := SetLike.not_le_iff_exists.mp all
  obtain ⟨l, outside, vanishes⟩ := Submodule.exists_le_ker_of_notMem uS
  let K := E ⊓ LinearMap.ker l
  have lt : K < E := lt_of_le_of_ne inf_le_left (by
    intro same
    have h : u ∈ K := same ▸ uE
    exact outside h.2)
  have dk := Submodule.finrank_lt_finrank_of_lt lt
  have eq : S = K := Submodule.eq_of_le_of_finrank_le (le_inf sub vanishes) (by omega)
  exact ⟨l,fun c h zero => eq ▸ (show c ∈ K from ⟨h,zero⟩)⟩

theorem physical {n r k : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (large : r+3 ≤ Module.finrank Bit (LinearMap.range (cutMap i j))) :
    ∃ l : Module.Dual Bit (Point → Bit), ∀ c, coordinates c ∈ decode (Archive.basis r k) →
      l c = 0 → c ∈ LinearMap.range (cutMap i j) := by
  let E := LinearMap.range (Ambient.packed r k)
  have sub : LinearMap.range (cutMap i j) ≤ E := by
    rintro _ ⟨x,rfl⟩
    exact (Ambient.packed_range _).mpr (image ▸ LinearMap.mem_range_self (projected i j) x)
  have dim := (Ambient.packed r k).finrank_range_le
  simp only [Quotient.Cube,Module.finrank_pi,Fintype.card_fin] at dim
  obtain ⟨l,h⟩ := separator _ E sub (by change Module.finrank Bit (LinearMap.range _) ≤ _; omega)
  exact ⟨l,fun c hc => h c ((Ambient.packed_range c).mpr hc)⟩

end Levine.CutHyperplane
