import Levine.RankSevenData.CollapsedProof
import Levine.RankSevenData.Core16Force00
import Levine.RankSevenData.Core16Force03
import Levine.RankSevenData.Core16Force05
import Levine.RankSevenData.Core16Force07
import Levine.RankSevenData.Core16Force09
import Levine.RankSevenData.Core16Force11
import Levine.RankSevenData.Core16Force15
import Levine.ArchiveCore16

/-! Each listed marked graph either forces a frequency in the zero syndrome
or supplies a compatible exterior price. Ordered endpoints are arbitrary. -/

namespace Levine.RankSeven.Data.Collapsed16

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000

abbrev Entry := CollapsedProof.Entry

private def bank : List Entry := [
  ⟨[20,40,206,32625,32643], [⟨23,15⟩],false,15⟩,
  ⟨[20,40,218,32613,32643], [⟨23,15⟩],false,15⟩,
  ⟨[20,40,230,32601,32643], [⟨23,15⟩],false,15⟩,
  ⟨[20,40,242,32589,32643], [⟨23,15⟩],false,15⟩,
  ⟨[20,40,460,32371,32643], [⟨3,3⟩],false,3⟩,
  ⟨[20,40,472,32359,32643], [⟨3,3⟩],false,3⟩,
  ⟨[20,40,484,32347,32643], [⟨3,3⟩],false,3⟩,
  ⟨[20,40,496,32335,32643], [⟨3,3⟩],false,3⟩,
  ⟨[20,206,258,32425,32625], [⟨29,267⟩],false,11⟩,
  ⟨[20,206,32625,32683], [⟨10,260⟩, ⟨23,15⟩],false,0⟩,
  ⟨[20,218,258,32425,32613], [⟨29,267⟩],false,11⟩,
  ⟨[20,218,32613,32683], [⟨10,260⟩, ⟨23,15⟩],false,0⟩,
  ⟨[20,230,258,32425,32601], [⟨9,263⟩],false,7⟩,
  ⟨[20,230,32601,32683], [⟨9,263⟩, ⟨23,15⟩],false,0⟩,
  ⟨[20,242,258,32425,32589], [⟨9,263⟩],false,7⟩,
  ⟨[20,242,32589,32683], [⟨9,263⟩, ⟨23,15⟩],false,0⟩,
  ⟨[20,258,460,32371,32425], [⟨29,267⟩],false,11⟩,
  ⟨[20,258,472,32359,32425], [⟨29,267⟩],false,11⟩,
  ⟨[20,258,484,32347,32425], [⟨9,263⟩],false,7⟩,
  ⟨[20,258,496,32335,32425], [⟨9,263⟩],false,7⟩,
  ⟨[20,460,32371,32683], [⟨3,3⟩, ⟨29,267⟩],false,0⟩,
  ⟨[20,472,32359,32683], [⟨3,3⟩, ⟨29,267⟩],false,0⟩,
  ⟨[20,484,32347,32683], [⟨3,3⟩, ⟨9,263⟩],false,0⟩,
  ⟨[20,496,32335,32683], [⟨3,3⟩, ⟨9,263⟩],false,0⟩,
  ⟨[40,206,258,32405,32625], [⟨17,9⟩],false,9⟩,
  ⟨[40,206,32625,32663], [⟨6,6⟩, ⟨17,9⟩],false,0⟩,
  ⟨[40,218,258,32405,32613], [⟨5,5⟩],false,5⟩,
  ⟨[40,218,32613,32663], [⟨5,5⟩, ⟨18,10⟩],false,0⟩,
  ⟨[40,230,258,32405,32601], [⟨17,9⟩],false,9⟩,
  ⟨[40,230,32601,32663], [⟨6,6⟩, ⟨17,9⟩],false,0⟩,
  ⟨[40,242,258,32405,32589], [⟨5,5⟩],false,5⟩,
  ⟨[40,242,32589,32663], [⟨5,5⟩, ⟨18,10⟩],false,0⟩,
  ⟨[40,258,460,32371,32405], [⟨17,9⟩],false,9⟩,
  ⟨[40,258,472,32359,32405], [⟨5,5⟩],false,5⟩,
  ⟨[40,258,484,32347,32405], [⟨17,9⟩],false,9⟩,
  ⟨[40,258,496,32335,32405], [⟨5,5⟩],false,5⟩,
  ⟨[40,460,32371,32663], [⟨3,3⟩, ⟨17,9⟩],false,0⟩,
  ⟨[40,472,32359,32663], [⟨3,3⟩, ⟨5,5⟩],false,0⟩,
  ⟨[40,484,32347,32663], [⟨3,3⟩, ⟨17,9⟩],false,0⟩,
  ⟨[40,496,32335,32663], [⟨3,3⟩, ⟨5,5⟩],false,0⟩,
  ⟨[60,206,32625,32643], [⟨12,258⟩, ⟨23,15⟩],false,0⟩,
  ⟨[60,218,32613,32643], [⟨15,257⟩, ⟨23,15⟩],false,0⟩,
  ⟨[60,230,32601,32643], [⟨15,257⟩, ⟨23,15⟩],false,0⟩,
  ⟨[60,242,32589,32643], [⟨12,258⟩, ⟨23,15⟩],false,0⟩,
  ⟨[60,460,32371,32643], [⟨3,3⟩, ⟨12,258⟩],false,0⟩,
  ⟨[60,472,32359,32643], [⟨3,3⟩, ⟨24,270⟩],false,0⟩,
  ⟨[60,484,32347,32643], [⟨3,3⟩, ⟨24,270⟩],false,0⟩,
  ⟨[60,496,32335,32643], [⟨3,3⟩, ⟨12,258⟩],false,0⟩,
  ⟨[206,258,32445,32625], [⟨12,258⟩, ⟨17,9⟩],false,0⟩,
  ⟨[206,278,32425,32625], [⟨6,6⟩, ⟨27,269⟩],false,0⟩,
  ⟨[206,298,32405,32625], [⟨10,260⟩, ⟨17,9⟩],false,0⟩,
  ⟨[206,318,32385,32625], [⟨6,6⟩, ⟨10,260⟩],false,0⟩,
  ⟨[206,32625,32703], [⟨6,6⟩, ⟨10,260⟩, ⟨17,9⟩],false,0⟩,
  ⟨[218,258,32445,32613], [⟨5,5⟩, ⟨24,270⟩],false,0⟩,
  ⟨[218,278,32425,32613], [⟨15,257⟩, ⟨18,10⟩],false,0⟩,
  ⟨[218,298,32405,32613], [⟨5,5⟩, ⟨10,260⟩],false,0⟩,
  ⟨[218,318,32385,32613], [⟨10,260⟩, ⟨18,10⟩],false,0⟩,
  ⟨[218,32613,32703], [⟨5,5⟩, ⟨10,260⟩, ⟨18,10⟩],false,0⟩,
  ⟨[230,258,32445,32601], [⟨9,263⟩, ⟨17,9⟩],false,0⟩,
  ⟨[230,278,32425,32601], [⟨6,6⟩, ⟨9,263⟩],false,0⟩,
  ⟨[230,298,32405,32601], [⟨15,257⟩, ⟨17,9⟩],false,0⟩,
  ⟨[230,318,32385,32601], [⟨6,6⟩, ⟨24,270⟩],false,0⟩,
  ⟨[230,32601,32703], [⟨6,6⟩, ⟨9,263⟩, ⟨17,9⟩],false,0⟩,
  ⟨[242,258,32445,32589], [⟨5,5⟩, ⟨9,263⟩],false,0⟩,
  ⟨[242,278,32425,32589], [⟨9,263⟩, ⟨18,10⟩],false,0⟩,
  ⟨[242,298,32405,32589], [⟨5,5⟩, ⟨27,269⟩],false,0⟩,
  ⟨[242,318,32385,32589], [⟨12,258⟩, ⟨18,10⟩],false,0⟩,
  ⟨[242,32589,32703], [⟨5,5⟩, ⟨9,263⟩, ⟨18,10⟩],false,0⟩,
  ⟨[258,460,32371,32445], [⟨12,258⟩, ⟨17,9⟩],false,0⟩,
  ⟨[258,472,32359,32445], [⟨5,5⟩, ⟨24,270⟩],false,0⟩,
  ⟨[258,484,32347,32445], [⟨9,263⟩, ⟨17,9⟩],false,0⟩,
  ⟨[258,496,32335,32445], [⟨5,5⟩, ⟨9,263⟩],false,0⟩,
  ⟨[278,460,32371,32425], [⟨15,257⟩, ⟨18,10⟩],false,0⟩,
  ⟨[278,472,32359,32425], [⟨6,6⟩, ⟨27,269⟩],false,0⟩,
  ⟨[278,484,32347,32425], [⟨9,263⟩, ⟨18,10⟩],false,0⟩,
  ⟨[278,496,32335,32425], [⟨6,6⟩, ⟨9,263⟩],false,0⟩,
  ⟨[298,460,32371,32405], [⟨15,257⟩, ⟨17,9⟩],false,0⟩,
  ⟨[298,472,32359,32405], [⟨5,5⟩, ⟨27,269⟩],false,0⟩,
  ⟨[298,484,32347,32405], [⟨10,260⟩, ⟨17,9⟩],false,0⟩,
  ⟨[298,496,32335,32405], [⟨5,5⟩, ⟨10,260⟩],false,0⟩,
  ⟨[318,460,32371,32385], [⟨12,258⟩, ⟨18,10⟩],false,0⟩,
  ⟨[318,472,32359,32385], [⟨6,6⟩, ⟨24,270⟩],false,0⟩,
  ⟨[318,484,32347,32385], [⟨10,260⟩, ⟨18,10⟩],false,0⟩,
  ⟨[318,496,32335,32385], [⟨6,6⟩, ⟨10,260⟩],false,0⟩,
  ⟨[460,32371,32703], [⟨3,3⟩, ⟨12,258⟩, ⟨17,9⟩],false,0⟩,
  ⟨[472,32359,32703], [⟨3,3⟩, ⟨5,5⟩, ⟨24,270⟩],false,0⟩,
  ⟨[484,32347,32703], [⟨3,3⟩, ⟨9,263⟩, ⟨17,9⟩],false,0⟩,
  ⟨[496,32335,32703], [⟨3,3⟩, ⟨5,5⟩, ⟨9,263⟩],false,0⟩]

def hard : List (List ℕ) := [
  [20,40,206,258,32385,32625],
  [20,40,218,258,32385,32613],
  [20,40,230,258,32385,32601],
  [20,40,242,258,32385,32589],
  [20,40,258,460,32371,32385],
  [20,40,258,472,32359,32385],
  [20,40,258,484,32347,32385],
  [20,40,258,496,32335,32385],
  [20,206,298,32385,32625],
  [20,218,298,32385,32613],
  [20,230,298,32385,32601],
  [20,242,298,32385,32589],
  [20,298,460,32371,32385],
  [20,298,472,32359,32385],
  [20,298,484,32347,32385],
  [20,298,496,32335,32385],
  [40,206,278,32385,32625],
  [40,218,278,32385,32613],
  [40,230,278,32385,32601],
  [40,242,278,32385,32589],
  [40,278,460,32371,32385],
  [40,278,472,32359,32385],
  [40,278,484,32347,32385],
  [40,278,496,32335,32385],
  [60,206,258,32385,32625],
  [60,218,258,32385,32613],
  [60,230,258,32385,32601],
  [60,242,258,32385,32589],
  [60,258,460,32371,32385],
  [60,258,472,32359,32385],
  [60,258,484,32347,32385],
  [60,258,496,32335,32385]]

private def accepted : Fin 16→List (List Code) := ![R16M00.forcedBases,[],[],R16M03.forcedBases,[],R16M05.forcedBases,[],R16M07.forcedBases,[],R16M09.forcedBases,[],R16M11.forcedBases,[],[],[],R16M15.forcedBases]

private theorem coverage : ArchiveCore16.graphList.all (fun g=>hard.contains g || bank.any (fun row=>row.graph==g))=true := by decide +kernel
private def columns : Fin 11→ℕ := ![32385,298,460,496,0,0,0,0,40,0,0]
private theorem read (i : Fin 11) : Cores.tagAt ArchiveCore16.loc (Ambient.packed 7 16 (coordinate i))=columns i := by fin_cases i <;> rfl

private theorem cycles : bank.all (fun row=>row.cycles.all (fun w=>CycleBits.projected columns w &&
    row.graph.all (fun s=>!(CycleBits.odd (w.selected &&& s)))))=true := by decide +kernel
private theorem payments : bank.all (fun row=> if row.impossible then row.cycles.any
    (fun w=>decide (w.frequency≠0 ∧ FrequencyTree.tag w.frequency=0))
    else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency))=true := by decide +kernel

private theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (m : Fin 16) (zs : List Code)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 16))
    (mem : zs∈accepted m) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d 16)) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  fin_cases m
  · exact R16M00.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R16M03.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R16M05.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R16M07.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R16M09.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R16M11.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R16M15.forced_price d image zs mem forced

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 16)) :
    (∃ w,VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n),hats.Nodup ∧
      hats.map (fun v=>Cores.tagAt ArchiveCore16.loc (cutMap d.first d.second (vertex v)))∈hard := by
  exact CollapsedProof.price_or_hard d 16 image ArchiveCore16.loc columns
    ArchiveCore16.graphList hard bank accepted read
    (ArchiveCore16.physical_graphs d.first d.second d.distinct image)
    coverage cycles payments (fun m zs => pay d m zs image)

end Levine.RankSeven.Data.Collapsed16
