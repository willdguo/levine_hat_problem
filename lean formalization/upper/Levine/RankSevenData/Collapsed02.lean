import Levine.RankSevenData.CollapsedProof
import Levine.RankSevenData.Core02Force00
import Levine.RankSevenData.Core02Force03
import Levine.RankSevenData.Core02Force05
import Levine.RankSevenData.Core02Force06
import Levine.RankSevenData.Core02Force07
import Levine.RankSevenData.Core02Force09
import Levine.RankSevenData.Core02Force10
import Levine.RankSevenData.Core02Force13
import Levine.ArchiveCore02

/-! Each listed marked graph either forces a frequency in the zero syndrome
or supplies a compatible exterior price. Ordered endpoints are arbitrary. -/

namespace Levine.RankSeven.Data.Collapsed02

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000

abbrev Entry := CollapsedProof.Entry

private def bank : List Entry := [
  ⟨[28,210,32617,32679], [⟨13,13⟩],false,13⟩,
  ⟨[28,228,32579,32699], [⟨3,3⟩],false,3⟩,
  ⟨[28,248,32579,32679], [⟨3,3⟩],false,3⟩,
  ⟨[42,206,32629,32657], [⟨10,10⟩],false,10⟩,
  ⟨[42,210,32629,32653], [⟨5,5⟩],false,5⟩,
  ⟨[42,228,32607,32657], [⟨10,10⟩],false,10⟩,
  ⟨[54,206,32617,32657], [⟨6,6⟩],false,6⟩,
  ⟨[54,210,32617,32653], [⟨9,9⟩],false,9⟩,
  ⟨[54,248,32579,32653], [⟨7,7⟩],false,7⟩,
  ⟨[206,32629,32699], [⟨7,7⟩, ⟨10,10⟩],false,0⟩,
  ⟨[228,32607,32699], [⟨3,3⟩, ⟨9,9⟩],false,0⟩,
  ⟨[248,32607,32679], [⟨3,3⟩, ⟨5,5⟩],false,0⟩]

def hard : List (List ℕ) := [
  [28,42,228,32579,32657]]

private def accepted : Fin 16→List (List Code) := ![R02M00.forcedBases,[],[],R02M03.forcedBases,[],R02M05.forcedBases,R02M06.forcedBases,R02M07.forcedBases,[],R02M09.forcedBases,R02M10.forcedBases,[],[],R02M13.forcedBases,[],[]]

private theorem coverage : ArchiveCore02.graphList.all (fun g=>hard.contains g || bank.any (fun row=>row.graph==g))=true := by decide +kernel
private def columns : Fin 11→ℕ := ![32657,210,228,248,0,0,0,0,0,0,0]
private theorem read (i : Fin 11) : Cores.tagAt ArchiveCore02.loc (Ambient.packed 7 2 (coordinate i))=columns i := by fin_cases i <;> rfl

private theorem cycles : bank.all (fun row=>row.cycles.all (fun w=>CycleBits.projected columns w &&
    row.graph.all (fun s=>!(CycleBits.odd (w.selected &&& s)))))=true := by decide +kernel
private theorem payments : bank.all (fun row=> if row.impossible then row.cycles.any
    (fun w=>decide (w.frequency≠0 ∧ FrequencyTree.tag w.frequency=0))
    else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency))=true := by decide +kernel

private theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (m : Fin 16) (zs : List Code)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 2))
    (mem : zs∈accepted m) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d 2)) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  fin_cases m
  · exact R02M00.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R02M03.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R02M05.forced_price d image zs mem forced
  · exact R02M06.forced_price d image zs mem forced
  · exact R02M07.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R02M09.forced_price d image zs mem forced
  · exact R02M10.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R02M13.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 2)) :
    (∃ w,VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n),hats.Nodup ∧
      hats.map (fun v=>Cores.tagAt ArchiveCore02.loc (cutMap d.first d.second (vertex v)))∈hard := by
  exact CollapsedProof.price_or_hard d 2 image ArchiveCore02.loc columns
    ArchiveCore02.graphList hard bank accepted read
    (ArchiveCore02.physical_graphs d.first d.second d.distinct image)
    coverage cycles payments (fun m zs => pay d m zs image)

end Levine.RankSeven.Data.Collapsed02
