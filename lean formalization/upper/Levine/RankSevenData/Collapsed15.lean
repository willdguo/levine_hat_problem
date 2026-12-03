import Levine.RankSevenData.CollapsedProof
import Levine.RankSevenData.Core15Force00
import Levine.RankSevenData.Core15Force03
import Levine.RankSevenData.Core15Force04
import Levine.RankSevenData.Core15Force05
import Levine.RankSevenData.Core15Force06
import Levine.RankSevenData.Core15Force07
import Levine.RankSevenData.Core15Force08
import Levine.RankSevenData.Core15Force09
import Levine.RankSevenData.Core15Force10
import Levine.RankSevenData.Core15Force11
import Levine.RankSevenData.Core15Force13
import Levine.ArchiveCore15

/-! Each listed marked graph either forces a frequency in the zero syndrome
or supplies a compatible exterior price. Ordered endpoints are arbitrary. -/

namespace Levine.RankSeven.Data.Collapsed15

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000

abbrev Entry := CollapsedProof.Entry

private def bank : List Entry := [
  ⟨[20,40,386,32461,32627], [⟨21,13⟩],false,13⟩,
  ⟨[20,40,386,32473,32615], [⟨21,13⟩],false,13⟩,
  ⟨[20,40,386,32485,32603], [⟨21,13⟩],false,13⟩,
  ⟨[20,40,386,32497,32591], [⟨21,13⟩],false,13⟩,
  ⟨[20,40,460,32387,32627], [⟨3,3⟩],false,3⟩,
  ⟨[20,40,472,32387,32615], [⟨3,3⟩],false,3⟩,
  ⟨[20,40,484,32387,32603], [⟨3,3⟩],false,3⟩,
  ⟨[20,40,496,32387,32591], [⟨3,3⟩],false,3⟩,
  ⟨[20,78,386,32497,32553], [⟨29,267⟩],false,11⟩,
  ⟨[20,78,426,32497,32513], [⟨10,260⟩],false,4⟩,
  ⟨[20,78,496,32387,32553], [⟨11,261⟩],false,5⟩,
  ⟨[20,78,496,32427,32513], [⟨10,260⟩],false,4⟩,
  ⟨[20,90,386,32485,32553], [⟨29,267⟩],false,11⟩,
  ⟨[20,90,426,32485,32513], [⟨10,260⟩],false,4⟩,
  ⟨[20,90,484,32387,32553], [⟨11,261⟩],false,5⟩,
  ⟨[20,90,484,32427,32513], [⟨10,260⟩],false,4⟩,
  ⟨[20,102,386,32473,32553], [⟨9,263⟩],false,7⟩,
  ⟨[20,102,426,32473,32513], [⟨30,264⟩],false,8⟩,
  ⟨[20,102,472,32387,32553], [⟨31,265⟩],false,9⟩,
  ⟨[20,102,472,32427,32513], [⟨30,264⟩],false,8⟩,
  ⟨[20,114,386,32461,32553], [⟨9,263⟩],false,7⟩,
  ⟨[20,114,426,32461,32513], [⟨30,264⟩],false,8⟩,
  ⟨[20,114,460,32387,32553], [⟨31,265⟩],false,9⟩,
  ⟨[20,114,460,32427,32513], [⟨30,264⟩],false,8⟩,
  ⟨[20,426,32461,32627], [⟨11,261⟩, ⟨21,13⟩],false,0⟩,
  ⟨[20,426,32473,32615], [⟨11,261⟩, ⟨21,13⟩],false,0⟩,
  ⟨[20,426,32485,32603], [⟨10,260⟩, ⟨21,13⟩],false,0⟩,
  ⟨[20,426,32497,32591], [⟨10,260⟩, ⟨21,13⟩],false,0⟩,
  ⟨[20,460,32427,32627], [⟨3,3⟩, ⟨29,267⟩],false,0⟩,
  ⟨[20,472,32427,32615], [⟨3,3⟩, ⟨29,267⟩],false,0⟩,
  ⟨[20,484,32427,32603], [⟨3,3⟩, ⟨9,263⟩],false,0⟩,
  ⟨[20,496,32427,32591], [⟨3,3⟩, ⟨9,263⟩],false,0⟩,
  ⟨[40,78,386,32497,32533], [⟨17,9⟩],false,9⟩,
  ⟨[40,78,406,32497,32513], [⟨6,6⟩],false,6⟩,
  ⟨[40,78,496,32387,32533], [⟨7,7⟩],false,7⟩,
  ⟨[40,78,496,32407,32513], [⟨6,6⟩],false,6⟩,
  ⟨[40,90,386,32485,32533], [⟨5,5⟩],false,5⟩,
  ⟨[40,90,406,32485,32513], [⟨18,10⟩],false,10⟩,
  ⟨[40,90,484,32387,32533], [⟨19,11⟩],false,11⟩,
  ⟨[40,90,484,32407,32513], [⟨18,10⟩],false,10⟩,
  ⟨[40,102,386,32473,32533], [⟨17,9⟩],false,9⟩,
  ⟨[40,102,406,32473,32513], [⟨6,6⟩],false,6⟩,
  ⟨[40,102,472,32387,32533], [⟨7,7⟩],false,7⟩,
  ⟨[40,102,472,32407,32513], [⟨6,6⟩],false,6⟩,
  ⟨[40,114,386,32461,32533], [⟨5,5⟩],false,5⟩,
  ⟨[40,114,406,32461,32513], [⟨18,10⟩],false,10⟩,
  ⟨[40,114,460,32387,32533], [⟨19,11⟩],false,11⟩,
  ⟨[40,114,460,32407,32513], [⟨18,10⟩],false,10⟩,
  ⟨[40,406,32461,32627], [⟨7,7⟩, ⟨18,10⟩],false,0⟩,
  ⟨[40,406,32473,32615], [⟨6,6⟩, ⟨19,11⟩],false,0⟩,
  ⟨[40,406,32485,32603], [⟨7,7⟩, ⟨18,10⟩],false,0⟩,
  ⟨[40,406,32497,32591], [⟨6,6⟩, ⟨19,11⟩],false,0⟩,
  ⟨[40,460,32407,32627], [⟨3,3⟩, ⟨17,9⟩],false,0⟩,
  ⟨[40,472,32407,32615], [⟨3,3⟩, ⟨5,5⟩],false,0⟩,
  ⟨[40,484,32407,32603], [⟨3,3⟩, ⟨17,9⟩],false,0⟩,
  ⟨[40,496,32407,32591], [⟨3,3⟩, ⟨5,5⟩],false,0⟩,
  ⟨[60,78,386,32497,32513], [⟨12,258⟩],false,0⟩,
  ⟨[60,78,496,32387,32513], [⟨12,258⟩],false,0⟩,
  ⟨[60,90,386,32485,32513], [⟨24,270⟩],false,0⟩,
  ⟨[60,90,484,32387,32513], [⟨24,270⟩],false,0⟩,
  ⟨[60,102,386,32473,32513], [⟨24,270⟩],false,0⟩,
  ⟨[60,102,472,32387,32513], [⟨24,270⟩],false,0⟩,
  ⟨[60,114,386,32461,32513], [⟨12,258⟩],false,0⟩,
  ⟨[60,114,460,32387,32513], [⟨12,258⟩],false,0⟩,
  ⟨[60,386,32461,32627], [⟨12,258⟩, ⟨21,13⟩],false,0⟩,
  ⟨[60,386,32473,32615], [⟨13,259⟩, ⟨21,13⟩],false,0⟩,
  ⟨[60,386,32485,32603], [⟨13,259⟩, ⟨21,13⟩],false,0⟩,
  ⟨[60,386,32497,32591], [⟨12,258⟩, ⟨21,13⟩],false,0⟩,
  ⟨[60,460,32387,32627], [⟨3,3⟩, ⟨12,258⟩],false,0⟩,
  ⟨[60,472,32387,32615], [⟨3,3⟩, ⟨24,270⟩],false,0⟩,
  ⟨[60,484,32387,32603], [⟨3,3⟩, ⟨24,270⟩],false,0⟩,
  ⟨[60,496,32387,32591], [⟨3,3⟩, ⟨12,258⟩],false,0⟩,
  ⟨[78,386,32497,32573], [⟨12,258⟩, ⟨17,9⟩],false,0⟩,
  ⟨[78,406,32497,32553], [⟨6,6⟩, ⟨27,269⟩],false,0⟩,
  ⟨[78,426,32497,32533], [⟨10,260⟩, ⟨17,9⟩],false,0⟩,
  ⟨[78,446,32497,32513], [⟨6,6⟩, ⟨10,260⟩],false,0⟩,
  ⟨[78,496,32387,32573], [⟨7,7⟩, ⟨11,261⟩],false,0⟩,
  ⟨[78,496,32407,32553], [⟨6,6⟩, ⟨11,261⟩],false,0⟩,
  ⟨[78,496,32427,32533], [⟨7,7⟩, ⟨10,260⟩],false,0⟩,
  ⟨[78,496,32447,32513], [⟨6,6⟩, ⟨10,260⟩],false,0⟩,
  ⟨[90,386,32485,32573], [⟨5,5⟩, ⟨24,270⟩],false,0⟩,
  ⟨[90,406,32485,32553], [⟨15,257⟩, ⟨18,10⟩],false,0⟩,
  ⟨[90,426,32485,32533], [⟨5,5⟩, ⟨10,260⟩],false,0⟩,
  ⟨[90,446,32485,32513], [⟨10,260⟩, ⟨18,10⟩],false,0⟩,
  ⟨[90,484,32387,32573], [⟨11,261⟩, ⟨19,11⟩],false,0⟩,
  ⟨[90,484,32407,32553], [⟨11,261⟩, ⟨18,10⟩],false,0⟩,
  ⟨[90,484,32427,32533], [⟨10,260⟩, ⟨19,11⟩],false,0⟩,
  ⟨[90,484,32447,32513], [⟨10,260⟩, ⟨18,10⟩],false,0⟩,
  ⟨[102,386,32473,32573], [⟨9,263⟩, ⟨17,9⟩],false,0⟩,
  ⟨[102,406,32473,32553], [⟨6,6⟩, ⟨9,263⟩],false,0⟩,
  ⟨[102,426,32473,32533], [⟨15,257⟩, ⟨17,9⟩],false,0⟩,
  ⟨[102,446,32473,32513], [⟨6,6⟩, ⟨24,270⟩],false,0⟩,
  ⟨[102,472,32387,32573], [⟨7,7⟩, ⟨24,270⟩],false,0⟩,
  ⟨[102,472,32407,32553], [⟨6,6⟩, ⟨25,271⟩],false,0⟩,
  ⟨[102,472,32427,32533], [⟨7,7⟩, ⟨25,271⟩],false,0⟩,
  ⟨[102,472,32447,32513], [⟨6,6⟩, ⟨24,270⟩],false,0⟩,
  ⟨[114,386,32461,32573], [⟨5,5⟩, ⟨9,263⟩],false,0⟩,
  ⟨[114,406,32461,32553], [⟨9,263⟩, ⟨18,10⟩],false,0⟩,
  ⟨[114,426,32461,32533], [⟨5,5⟩, ⟨27,269⟩],false,0⟩,
  ⟨[114,446,32461,32513], [⟨12,258⟩, ⟨18,10⟩],false,0⟩,
  ⟨[114,460,32387,32573], [⟨12,258⟩, ⟨19,11⟩],false,0⟩,
  ⟨[114,460,32407,32553], [⟨13,259⟩, ⟨18,10⟩],false,0⟩,
  ⟨[114,460,32427,32533], [⟨13,259⟩, ⟨19,11⟩],false,0⟩,
  ⟨[114,460,32447,32513], [⟨12,258⟩, ⟨18,10⟩],false,0⟩,
  ⟨[446,32461,32627], [⟨7,7⟩, ⟨11,261⟩, ⟨18,10⟩],false,0⟩,
  ⟨[446,32473,32615], [⟨6,6⟩, ⟨11,261⟩, ⟨19,11⟩],false,0⟩,
  ⟨[446,32485,32603], [⟨7,7⟩, ⟨10,260⟩, ⟨18,10⟩],false,0⟩,
  ⟨[446,32497,32591], [⟨6,6⟩, ⟨10,260⟩, ⟨19,11⟩],false,0⟩,
  ⟨[460,32447,32627], [⟨3,3⟩, ⟨12,258⟩, ⟨17,9⟩],false,0⟩,
  ⟨[472,32447,32615], [⟨3,3⟩, ⟨5,5⟩, ⟨24,270⟩],false,0⟩,
  ⟨[484,32447,32603], [⟨3,3⟩, ⟨9,263⟩, ⟨17,9⟩],false,0⟩,
  ⟨[496,32447,32591], [⟨3,3⟩, ⟨5,5⟩, ⟨9,263⟩],false,0⟩]

def hard : List (List ℕ) := [
  [20,40,78,386,32497,32513],
  [20,40,78,496,32387,32513],
  [20,40,90,386,32485,32513],
  [20,40,90,484,32387,32513],
  [20,40,102,386,32473,32513],
  [20,40,102,472,32387,32513],
  [20,40,114,386,32461,32513],
  [20,40,114,460,32387,32513]]

private def accepted : Fin 16→List (List Code) := ![R15M00.forcedBases,[],[],R15M03.forcedBases,R15M04.forcedBases,R15M05.forcedBases,R15M06.forcedBases,R15M07.forcedBases,R15M08.forcedBases,R15M09.forcedBases,R15M10.forcedBases,R15M11.forcedBases,[],R15M13.forcedBases,[],[]]

private theorem coverage : ArchiveCore15.graphList.all (fun g=>hard.contains g || bank.any (fun row=>row.graph==g))=true := by decide +kernel
private def columns : Fin 11→ℕ := ![32513,426,460,496,0,0,0,0,40,0,0]
private theorem read (i : Fin 11) : Cores.tagAt ArchiveCore15.loc (Ambient.packed 7 15 (coordinate i))=columns i := by fin_cases i <;> rfl

private theorem cycles : bank.all (fun row=>row.cycles.all (fun w=>CycleBits.projected columns w &&
    row.graph.all (fun s=>!(CycleBits.odd (w.selected &&& s)))))=true := by decide +kernel
private theorem payments : bank.all (fun row=> if row.impossible then row.cycles.any
    (fun w=>decide (w.frequency≠0 ∧ FrequencyTree.tag w.frequency=0))
    else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency))=true := by decide +kernel

private theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (m : Fin 16) (zs : List Code)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 15))
    (mem : zs∈accepted m) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d 15)) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  fin_cases m
  · exact R15M00.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R15M03.forced_price d image zs mem forced
  · exact R15M04.forced_price d image zs mem forced
  · exact R15M05.forced_price d image zs mem forced
  · exact R15M06.forced_price d image zs mem forced
  · exact R15M07.forced_price d image zs mem forced
  · exact R15M08.forced_price d image zs mem forced
  · exact R15M09.forced_price d image zs mem forced
  · exact R15M10.forced_price d image zs mem forced
  · exact R15M11.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R15M13.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 15)) :
    (∃ w,VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n),hats.Nodup ∧
      hats.map (fun v=>Cores.tagAt ArchiveCore15.loc (cutMap d.first d.second (vertex v)))∈hard := by
  exact CollapsedProof.price_or_hard d 15 image ArchiveCore15.loc columns
    ArchiveCore15.graphList hard bank accepted read
    (ArchiveCore15.physical_graphs d.first d.second d.distinct image)
    coverage cycles payments (fun m zs => pay d m zs image)

end Levine.RankSeven.Data.Collapsed15
