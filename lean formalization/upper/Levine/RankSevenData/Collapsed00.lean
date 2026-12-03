import Levine.RankSevenData.CollapsedProof
import Levine.RankSevenData.Core00Forced0
import Levine.RankSevenData.Core00Forced1
import Levine.ArchiveCore00

/-! Each listed marked graph either forces a frequency in the zero syndrome
or supplies a compatible exterior price. Ordered endpoints are arbitrary. -/

namespace Levine.RankSeven.Data.Collapsed00

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000

abbrev Entry := CollapsedProof.Entry

private def bank : List Entry := [
  ⟨[12,244,32611,32667], [⟨3,3⟩],false,3⟩,
  ⟨[12,248,32611,32663], [⟨3,3⟩],false,3⟩,
  ⟨[54,194,32601,32685], [⟨9,9⟩],false,9⟩,
  ⟨[54,206,32601,32673], [⟨6,6⟩],false,6⟩,
  ⟨[58,194,32597,32685], [⟨5,5⟩],false,5⟩,
  ⟨[58,206,32597,32673], [⟨10,10⟩],false,10⟩,
  ⟨[244,32623,32667], [⟨3,3⟩,⟨9,9⟩],false,3⟩,
  ⟨[248,32623,32663], [⟨3,3⟩,⟨5,5⟩],false,3⟩]

def hard : List (List ℕ) := [[12,54,194,32601,32673],
  [12,58,194,32597,32673]]

private def accepted : Fin 16→List (List Code) := ![[],[],[],R00M03.forcedBases,[],R00M05.forcedBases,R00M06.forcedBases,[],[],R00M09.forcedBases,R00M10.forcedBases,[],[],[],[],[]]

private theorem coverage : ArchiveCore00.graphList.all (fun g=>hard.contains g || bank.any (fun row=>row.graph==g))=true := by decide +kernel
private def columns : Fin 11→ℕ := ![32673,194,244,248,0,0,0,0,0,0,0]
private theorem read (i : Fin 11) : Cores.tagAt ArchiveCore00.loc (Ambient.packed 7 0 (coordinate i))=columns i := by fin_cases i <;> rfl

private theorem cycles : bank.all (fun row=>row.cycles.all (fun w=>CycleBits.projected columns w &&
    row.graph.all (fun s=>!(CycleBits.odd (w.selected &&& s)))))=true := by decide +kernel
private theorem payments : bank.all (fun row=> if row.impossible then row.cycles.any
    (fun w=>decide (w.frequency≠0 ∧ FrequencyTree.tag w.frequency=0))
    else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency))=true := by decide +kernel

private theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (m : Fin 16) (zs : List Code)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 0))
    (mem : zs∈accepted m) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d 0)) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  fin_cases m
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R00M03.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R00M05.forced_price d image zs mem forced
  · exact R00M06.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R00M09.forced_price d image zs mem forced
  · exact R00M10.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 0)) :
    (∃ w,VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n),hats.Nodup ∧
      hats.map (fun v=>Cores.tagAt ArchiveCore00.loc (cutMap d.first d.second (vertex v)))∈hard := by
  exact CollapsedProof.price_or_hard d 0 image ArchiveCore00.loc columns
    ArchiveCore00.graphList hard bank accepted read
    (ArchiveCore00.physical_graphs d.first d.second d.distinct image)
    coverage cycles payments (fun m zs => pay d m zs image)

end Levine.RankSeven.Data.Collapsed00
