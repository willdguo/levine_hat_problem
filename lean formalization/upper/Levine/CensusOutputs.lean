import Levine.CensusOrientation

namespace Levine.CensusStars

open Anchor CutSpace QuotientBridge FiniteGame SpaceCensus Terminal

/-- Every ordering of the allowed vertex stars emitted by the search is
tested with all 1,024 orientation words in the catalogue convention. -/
def signedLeaves (b : Basis) : List Signature :=
  (graphs b).flatMap fun stars =>
    (List.finRange 1024).map (fun w => ⟨w.val,stars⟩)

theorem reaches_signed_leaf {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v≠j v) (hh : GraphRelabel.High i j f) (roster : List Basis)
    (complete : Covers (Module.finrank Bit (LinearMap.range (projected i j))) (roster.map decode)) :
    ∃ b∈roster, ∃ s∈signedLeaves b, ∃ d : GraphRelabel.Change,
      s.Realizes (d.head i j) (d.head j i) := by
  obtain ⟨b,hb,E,hats,tag,nd,inc,bits,all⟩ := graph_of_roster i j f hd hh roster complete
  obtain ⟨w,c,_,realized⟩ := CensusOrientation.signed_record i j E hd hats nd tag bits all
  refine ⟨b,hb,⟨w.val,hats.map tag⟩,?_,c,realized⟩
  exact List.mem_flatMap.mpr ⟨hats.map tag,inc,List.mem_map_of_mem (List.mem_finRange w)⟩

/-- The unpruned executable census covers every physical high diagram.
To obtain the published upper bound, its surviving leaves must still
be reduced to the published terminal records. -/
theorem exhaustive {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v≠j v) (hh : GraphRelabel.High i j f) :
    let r := Module.finrank Bit (LinearMap.range (projected i j))
    ∃ b∈allLayers r, ∃ s∈signedLeaves b, ∃ d : GraphRelabel.Change,
      s.Realizes (d.head i j) (d.head j i) :=
  reaches_signed_leaf i j f hd hh _ (allLayers_cover _)

end Levine.CensusStars
