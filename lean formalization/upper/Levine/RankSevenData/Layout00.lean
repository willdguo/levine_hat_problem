import Levine.ArchiveCore00
import Levine.RankSevenData.CoreLayouts

namespace Levine.RankSeven.Data.Layout00

open Anchor CutSpace QuotientBridge SpaceCensus LowSigned GraphReduction
open scoped Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 6000000

def bank : List (List ℕ × Layout) := [
  ([12,54,194,32601,32673],⟨4,0x333333322110013,0x444444443433124⟩),
  ([12,58,194,32597,32673],⟨4,0x333333322110013,0x444444443431324⟩),
  ([12,244,32611,32667],⟨3,0x222222211110022,0x333333332233133⟩),
  ([12,248,32611,32663],⟨3,0x222222211110022,0x333333332231333⟩),
  ([54,194,32601,32685],⟨3,0x222222211002002,0x333333332323313⟩),
  ([54,206,32601,32673],⟨3,0x222222211001002,0x333333332322113⟩),
  ([58,194,32597,32685],⟨3,0x222222211000202,0x333333332323313⟩),
  ([58,206,32597,32673],⟨3,0x222222211000102,0x333333332321213⟩),
  ([244,32623,32667],⟨2,0x111111100001011,0x222222221122122⟩),
  ([248,32623,32663],⟨2,0x111111100000111,0x222222221121222⟩)]

private theorem family : bank.map Prod.fst=ArchiveCore00.graphList := by rfl
private theorem matchBank : bank.all (fun p=>decide (Cores.Reads p.2 p.1))=true := by decide +kernel

theorem physical {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 0)) :
    ∃ (g : List ℕ × Layout),g∈bank ∧ ∃ (e : Fin g.2.count ↪ Fin n) (o : Fin 15→Bool),
      Cores.Matches g.2 ArchiveCore00.loc d.first d.second e o := by
  obtain ⟨hats,nd,inside,_⟩ := ArchiveCore00.physical_graphs d.first d.second d.distinct image
  rw [←family] at inside
  obtain ⟨g,hg,eq⟩ := List.mem_map.mp inside
  have read := of_decide_eq_true (List.all_eq_true.mp matchBank g hg)
  rw [eq] at read
  exact ⟨g,hg,Cores.physical_matches d.first d.second ArchiveCore00.loc hats nd g.2 read⟩

end Levine.RankSeven.Data.Layout00
