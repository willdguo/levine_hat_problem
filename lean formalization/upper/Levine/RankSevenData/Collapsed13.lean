import Levine.RankSevenData.CollapsedProof
import Levine.RankSevenData.Core13Force00
import Levine.RankSevenData.Core13Force01
import Levine.RankSevenData.Core13Force03
import Levine.RankSevenData.Core13Force04
import Levine.RankSevenData.Core13Force05
import Levine.RankSevenData.Core13Force06
import Levine.RankSevenData.Core13Force07
import Levine.ArchiveCore13

/-! Each listed marked graph either forces a frequency in the zero syndrome
or supplies a compatible exterior price. Ordered endpoints are arbitrary. -/

namespace Levine.RankSeven.Data.Collapsed13

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000

abbrev Entry := CollapsedProof.Entry

private def bank : List Entry := [
  ⟨[10,20,480,32359,32665], [⟨96,1537⟩],false,1⟩,
  ⟨[10,20,480,32365,32659], [⟨96,1537⟩],false,1⟩,
  ⟨[10,20,480,32371,32653], [⟨96,1537⟩],false,1⟩,
  ⟨[10,20,480,32377,32647], [⟨96,1537⟩],false,1⟩,
  ⟨[10,20,480,32455,32569], [⟨97,1539⟩],false,3⟩,
  ⟨[10,20,480,32461,32563], [⟨97,1539⟩],false,3⟩,
  ⟨[10,20,480,32467,32557], [⟨97,1539⟩],false,3⟩,
  ⟨[10,20,480,32473,32551], [⟨97,1539⟩],false,3⟩,
  ⟨[10,160,340,32359,32665], [⟨68,1284⟩],false,4⟩,
  ⟨[10,160,340,32365,32659], [⟨68,1284⟩],false,4⟩,
  ⟨[10,160,340,32371,32653], [⟨69,1286⟩],false,6⟩,
  ⟨[10,160,340,32377,32647], [⟨69,1286⟩],false,6⟩,
  ⟨[10,160,340,32455,32569], [⟨68,1284⟩],false,4⟩,
  ⟨[10,160,340,32461,32563], [⟨68,1284⟩],false,4⟩,
  ⟨[10,160,340,32467,32557], [⟨69,1286⟩],false,6⟩,
  ⟨[10,160,340,32473,32551], [⟨69,1286⟩],false,6⟩,
  ⟨[10,180,320,32359,32665], [⟨36,773⟩],false,5⟩,
  ⟨[10,180,320,32365,32659], [⟨36,773⟩],false,5⟩,
  ⟨[10,180,320,32371,32653], [⟨37,775⟩],false,7⟩,
  ⟨[10,180,320,32377,32647], [⟨37,775⟩],false,7⟩,
  ⟨[10,180,320,32455,32569], [⟨37,775⟩],false,7⟩,
  ⟨[10,180,320,32461,32563], [⟨37,775⟩],false,7⟩,
  ⟨[10,180,320,32467,32557], [⟨36,773⟩],false,5⟩,
  ⟨[10,180,320,32473,32551], [⟨36,773⟩],false,5⟩,
  ⟨[10,500,32359,32665], [⟨36,773⟩, ⟨68,1284⟩],false,0⟩,
  ⟨[10,500,32365,32659], [⟨36,773⟩, ⟨68,1284⟩],false,0⟩,
  ⟨[10,500,32371,32653], [⟨37,775⟩, ⟨69,1286⟩],false,0⟩,
  ⟨[10,500,32377,32647], [⟨37,775⟩, ⟨69,1286⟩],false,0⟩,
  ⟨[10,500,32455,32569], [⟨37,775⟩, ⟨68,1284⟩],false,0⟩,
  ⟨[10,500,32461,32563], [⟨37,775⟩, ⟨68,1284⟩],false,0⟩,
  ⟨[10,500,32467,32557], [⟨36,773⟩, ⟨69,1286⟩],false,0⟩,
  ⟨[10,500,32473,32551], [⟨36,773⟩, ⟨69,1286⟩],false,0⟩,
  ⟨[20,160,330,32359,32665], [⟨66,1029⟩],false,5⟩,
  ⟨[20,160,330,32365,32659], [⟨67,1031⟩],false,7⟩,
  ⟨[20,160,330,32371,32653], [⟨66,1029⟩],false,5⟩,
  ⟨[20,160,330,32377,32647], [⟨67,1031⟩],false,7⟩,
  ⟨[20,160,330,32455,32569], [⟨66,1029⟩],false,5⟩,
  ⟨[20,160,330,32461,32563], [⟨67,1031⟩],false,7⟩,
  ⟨[20,160,330,32467,32557], [⟨66,1029⟩],false,5⟩,
  ⟨[20,160,330,32473,32551], [⟨67,1031⟩],false,7⟩,
  ⟨[20,170,320,32359,32665], [⟨34,516⟩],false,4⟩,
  ⟨[20,170,320,32365,32659], [⟨35,518⟩],false,6⟩,
  ⟨[20,170,320,32371,32653], [⟨34,516⟩],false,4⟩,
  ⟨[20,170,320,32377,32647], [⟨35,518⟩],false,6⟩,
  ⟨[20,170,320,32455,32569], [⟨35,518⟩],false,6⟩,
  ⟨[20,170,320,32461,32563], [⟨34,516⟩],false,4⟩,
  ⟨[20,170,320,32467,32557], [⟨35,518⟩],false,6⟩,
  ⟨[20,170,320,32473,32551], [⟨34,516⟩],false,4⟩,
  ⟨[20,490,32359,32665], [⟨34,516⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[20,490,32365,32659], [⟨35,518⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[20,490,32371,32653], [⟨34,516⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[20,490,32377,32647], [⟨35,518⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[20,490,32455,32569], [⟨35,518⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[20,490,32461,32563], [⟨34,516⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[20,490,32467,32557], [⟨35,518⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[20,490,32473,32551], [⟨34,516⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[30,160,320,32359,32665], [⟨6,257⟩],false,1⟩,
  ⟨[30,160,320,32365,32659], [⟨7,259⟩],false,3⟩,
  ⟨[30,160,320,32371,32653], [⟨7,259⟩],false,3⟩,
  ⟨[30,160,320,32377,32647], [⟨6,257⟩],false,1⟩,
  ⟨[30,160,320,32455,32569], [⟨6,257⟩],false,1⟩,
  ⟨[30,160,320,32461,32563], [⟨7,259⟩],false,3⟩,
  ⟨[30,160,320,32467,32557], [⟨7,259⟩],false,3⟩,
  ⟨[30,160,320,32473,32551], [⟨6,257⟩],false,1⟩,
  ⟨[30,480,32359,32665], [⟨102,1792⟩],true,0⟩,
  ⟨[30,480,32365,32659], [⟨7,259⟩, ⟨96,1537⟩],false,0⟩,
  ⟨[30,480,32371,32653], [⟨7,259⟩, ⟨96,1537⟩],false,0⟩,
  ⟨[30,480,32377,32647], [⟨102,1792⟩],true,0⟩,
  ⟨[30,480,32455,32569], [⟨6,257⟩, ⟨97,1539⟩],false,0⟩,
  ⟨[30,480,32461,32563], [⟨102,1792⟩],true,0⟩,
  ⟨[30,480,32467,32557], [⟨102,1792⟩],true,0⟩,
  ⟨[30,480,32473,32551], [⟨6,257⟩, ⟨97,1539⟩],false,0⟩,
  ⟨[160,350,32359,32665], [⟨6,257⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[160,350,32365,32659], [⟨7,259⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[160,350,32371,32653], [⟨7,259⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[160,350,32377,32647], [⟨6,257⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[160,350,32455,32569], [⟨6,257⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[160,350,32461,32563], [⟨7,259⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[160,350,32467,32557], [⟨7,259⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[160,350,32473,32551], [⟨6,257⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[170,340,32359,32665], [⟨102,1792⟩],true,0⟩,
  ⟨[170,340,32365,32659], [⟨35,518⟩, ⟨68,1284⟩],false,0⟩,
  ⟨[170,340,32371,32653], [⟨34,516⟩, ⟨69,1286⟩],false,0⟩,
  ⟨[170,340,32377,32647], [⟨102,1792⟩],true,0⟩,
  ⟨[170,340,32455,32569], [⟨35,518⟩, ⟨68,1284⟩],false,0⟩,
  ⟨[170,340,32461,32563], [⟨102,1792⟩],true,0⟩,
  ⟨[170,340,32467,32557], [⟨102,1792⟩],true,0⟩,
  ⟨[170,340,32473,32551], [⟨34,516⟩, ⟨69,1286⟩],false,0⟩,
  ⟨[180,330,32359,32665], [⟨102,1792⟩],true,0⟩,
  ⟨[180,330,32365,32659], [⟨36,773⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[180,330,32371,32653], [⟨37,775⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[180,330,32377,32647], [⟨102,1792⟩],true,0⟩,
  ⟨[180,330,32455,32569], [⟨37,775⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[180,330,32461,32563], [⟨102,1792⟩],true,0⟩,
  ⟨[180,330,32467,32557], [⟨102,1792⟩],true,0⟩,
  ⟨[180,330,32473,32551], [⟨36,773⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[190,320,32359,32665], [⟨6,257⟩, ⟨34,516⟩],false,0⟩,
  ⟨[190,320,32365,32659], [⟨7,259⟩, ⟨35,518⟩],false,0⟩,
  ⟨[190,320,32371,32653], [⟨7,259⟩, ⟨34,516⟩],false,0⟩,
  ⟨[190,320,32377,32647], [⟨6,257⟩, ⟨35,518⟩],false,0⟩,
  ⟨[190,320,32455,32569], [⟨6,257⟩, ⟨35,518⟩],false,0⟩,
  ⟨[190,320,32461,32563], [⟨7,259⟩, ⟨34,516⟩],false,0⟩,
  ⟨[190,320,32467,32557], [⟨7,259⟩, ⟨35,518⟩],false,0⟩,
  ⟨[190,320,32473,32551], [⟨6,257⟩, ⟨34,516⟩],false,0⟩,
  ⟨[510,32359,32665], [⟨102,1792⟩],true,0⟩,
  ⟨[510,32365,32659], [⟨7,259⟩, ⟨35,518⟩, ⟨67,1031⟩],false,0⟩,
  ⟨[510,32371,32653], [⟨7,259⟩, ⟨34,516⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[510,32377,32647], [⟨102,1792⟩],true,0⟩,
  ⟨[510,32455,32569], [⟨6,257⟩, ⟨35,518⟩, ⟨66,1029⟩],false,0⟩,
  ⟨[510,32461,32563], [⟨102,1792⟩],true,0⟩,
  ⟨[510,32467,32557], [⟨102,1792⟩],true,0⟩,
  ⟨[510,32473,32551], [⟨6,257⟩, ⟨34,516⟩, ⟨67,1031⟩],false,0⟩]

def hard : List (List ℕ) := [
  [10,20,160,320,32359,32665],
  [10,20,160,320,32365,32659],
  [10,20,160,320,32371,32653],
  [10,20,160,320,32377,32647],
  [10,20,160,320,32455,32569],
  [10,20,160,320,32461,32563],
  [10,20,160,320,32467,32557],
  [10,20,160,320,32473,32551]]

private def accepted : Fin 16→List (List Code) := ![R13M00.forcedBases,R13M01.forcedBases,[],R13M03.forcedBases,R13M04.forcedBases,R13M05.forcedBases,R13M06.forcedBases,R13M07.forcedBases,[],[],[],[],[],[],[],[]]

private theorem coverage : ArchiveCore13.graphList.all (fun g=>hard.contains g || bank.any (fun row=>row.graph==g))=true := by decide +kernel
private def columns : Fin 11→ℕ := ![340,32665,480,510,0,0,0,0,20,160,320]
private theorem read (i : Fin 11) : Cores.tagAt ArchiveCore13.loc (Ambient.packed 7 13 (coordinate i))=columns i := by fin_cases i <;> rfl

private theorem cycles : bank.all (fun row=>row.cycles.all (fun w=>CycleBits.projected columns w &&
    row.graph.all (fun s=>!(CycleBits.odd (w.selected &&& s)))))=true := by decide +kernel
private theorem payments : bank.all (fun row=> if row.impossible then row.cycles.any
    (fun w=>decide (w.frequency≠0 ∧ FrequencyTree.tag w.frequency=0))
    else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency))=true := by decide +kernel

private theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (m : Fin 16) (zs : List Code)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 13))
    (mem : zs∈accepted m) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d 13)) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  fin_cases m
  · exact R13M00.forced_price d image zs mem forced
  · exact R13M01.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R13M03.forced_price d image zs mem forced
  · exact R13M04.forced_price d image zs mem forced
  · exact R13M05.forced_price d image zs mem forced
  · exact R13M06.forced_price d image zs mem forced
  · exact R13M07.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 13)) :
    (∃ w,VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n),hats.Nodup ∧
      hats.map (fun v=>Cores.tagAt ArchiveCore13.loc (cutMap d.first d.second (vertex v)))∈hard := by
  exact CollapsedProof.price_or_hard d 13 image ArchiveCore13.loc columns
    ArchiveCore13.graphList hard bank accepted read
    (ArchiveCore13.physical_graphs d.first d.second d.distinct image)
    coverage cycles payments (fun m zs => pay d m zs image)

end Levine.RankSeven.Data.Collapsed13
