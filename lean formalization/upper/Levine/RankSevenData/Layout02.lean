import Levine.ArchiveCore02
import Levine.RankSevenData.CoreLayouts

namespace Levine.RankSeven.Data.Layout02

open Anchor CutSpace QuotientBridge SpaceCensus LowSigned GraphReduction
open scoped Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 6000000

def bank : List (List ℕ × Layout) := [
  ([28,42,228,32579,32657],⟨4,0x333333322100013,0x444444443241234⟩),
  ([28,210,32617,32679],⟨3,0x222222211200012,0x333333332312333⟩),
  ([28,228,32579,32699],⟨3,0x222222211100022,0x333333332333133⟩),
  ([28,248,32579,32679],⟨3,0x222222211100022,0x333333332311333⟩),
  ([42,206,32629,32657],⟨3,0x222222211020102,0x333333332231213⟩),
  ([42,210,32629,32653],⟨3,0x222222211010202,0x333333332223313⟩),
  ([42,228,32607,32657],⟨3,0x222222211020102,0x333333332132223⟩),
  ([54,206,32617,32657],⟨3,0x222222211001002,0x333333332232113⟩),
  ([54,210,32617,32653],⟨3,0x222222211002002,0x333333332213313⟩),
  ([54,248,32579,32653],⟨3,0x222222211001002,0x333333332113323⟩),
  ([206,32629,32699],⟨2,0x111111100110001,0x222222221222122⟩),
  ([228,32607,32699],⟨2,0x111111100011011,0x222222221222122⟩),
  ([248,32607,32679],⟨2,0x111111100000111,0x222222221211222⟩)]

private theorem family : bank.map Prod.fst=ArchiveCore02.graphList := by rfl
private theorem matchBank : bank.all (fun p=>decide (Cores.Reads p.2 p.1))=true := by decide +kernel

theorem physical {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 2)) :
    ∃ (g : List ℕ × Layout),g∈bank ∧ ∃ (e : Fin g.2.count ↪ Fin n) (o : Fin 15→Bool),
      Cores.Matches g.2 ArchiveCore02.loc d.first d.second e o := by
  obtain ⟨hats,nd,inside,_⟩ := ArchiveCore02.physical_graphs d.first d.second d.distinct image
  rw [←family] at inside
  obtain ⟨g,hg,eq⟩ := List.mem_map.mp inside
  have read := of_decide_eq_true (List.all_eq_true.mp matchBank g hg)
  rw [eq] at read
  exact ⟨g,hg,Cores.physical_matches d.first d.second ArchiveCore02.loc hats nd g.2 read⟩

end Levine.RankSeven.Data.Layout02
