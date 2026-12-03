import Levine.RankSevenData.CollapsedProof
import Levine.RankSevenData.FourForced0
import Levine.RankSevenData.FourForced1
import Levine.RankSevenData.FourForced2
import Levine.RankSevenFourCore

/-! Each listed marked graph either forces a frequency in the zero syndrome
or supplies a compatible exterior price. Ordered endpoints are arbitrary. -/

namespace Levine.RankSeven.Data.Collapsed04

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000

abbrev Entry := CollapsedProof.Entry

private def bank : List Entry := [
  ⟨[28,106,130,32593,32677], [⟨21,1038⟩],false,0⟩,
  ⟨[28,106,272,32451,32677], [⟨15,15⟩],false,0⟩,
  ⟨[28,106,402,32321,32677], [⟨26,1025⟩],false,0⟩,
  ⟨[28,106,32677,32723], [⟨15,15⟩,⟨26,1025⟩],false,0⟩,
  ⟨[28,130,232,32551,32593], [⟨21,1038⟩],false,0⟩,
  ⟨[28,130,358,32321,32697], [⟨24,1027⟩],false,3⟩,
  ⟨[28,130,358,32425,32593], [⟨25,1026⟩],false,0⟩,
  ⟨[28,130,378,32321,32677], [⟨24,1027⟩],false,3⟩,
  ⟨[28,130,484,32299,32593], [⟨25,1026⟩],false,0⟩,
  ⟨[28,130,484,32321,32571], [⟨24,1027⟩],false,3⟩,
  ⟨[28,130,504,32321,32551], [⟨24,1027⟩],false,3⟩,
  ⟨[28,232,272,32451,32551], [⟨3,3⟩],false,3⟩,
  ⟨[28,232,402,32321,32551], [⟨22,1037⟩],false,0⟩,
  ⟨[28,232,32551,32723], [⟨3,3⟩,⟨22,1037⟩],false,3⟩,
  ⟨[28,272,358,32425,32451], [⟨15,15⟩],false,0⟩,
  ⟨[28,272,484,32299,32451], [⟨3,3⟩],false,3⟩,
  ⟨[28,358,402,32321,32425], [⟨22,1037⟩],false,0⟩,
  ⟨[28,358,32425,32723], [⟨15,15⟩,⟨25,1026⟩],false,0⟩,
  ⟨[28,358,32451,32697], [⟨15,15⟩,⟨24,1027⟩],false,3⟩,
  ⟨[28,378,32451,32677], [⟨15,15⟩,⟨24,1027⟩],false,3⟩,
  ⟨[28,402,484,32299,32321], [⟨26,1025⟩],false,0⟩,
  ⟨[28,484,32299,32723], [⟨3,3⟩,⟨26,1025⟩],false,3⟩,
  ⟨[28,484,32451,32571], [⟨27,1024⟩],true,0⟩,
  ⟨[28,504,32451,32551], [⟨27,1024⟩],true,0⟩,
  ⟨[106,130,268,32437,32593], [⟨17,1034⟩],false,10⟩,
  ⟨[106,130,272,32349,32677], [⟨5,5⟩],false,5⟩,
  ⟨[106,130,272,32437,32589], [⟨5,5⟩],false,5⟩,
  ⟨[106,158,272,32321,32677], [⟨10,10⟩],false,10⟩,
  ⟨[106,158,32593,32677], [⟨10,10⟩,⟨31,1028⟩],false,10⟩,
  ⟨[106,268,272,32437,32451], [⟨15,15⟩],false,0⟩,
  ⟨[106,268,402,32321,32437], [⟨30,1029⟩],false,5⟩,
  ⟨[106,268,32437,32723], [⟨15,15⟩,⟨30,1029⟩],false,5⟩,
  ⟨[106,272,398,32321,32437], [⟨10,10⟩],false,10⟩,
  ⟨[106,272,32437,32719], [⟨5,5⟩,⟨10,10⟩],false,5⟩,
  ⟨[106,272,32479,32677], [⟨5,5⟩,⟨10,10⟩],false,5⟩,
  ⟨[106,398,32437,32593], [⟨27,1024⟩],true,0⟩,
  ⟨[106,402,32349,32677], [⟨5,5⟩,⟨26,1025⟩],false,5⟩,
  ⟨[106,402,32437,32589], [⟨27,1024⟩],true,0⟩,
  ⟨[118,130,268,32321,32697], [⟨28,1031⟩],false,7⟩,
  ⟨[118,130,268,32425,32593], [⟨29,1030⟩],false,6⟩,
  ⟨[118,130,272,32425,32589], [⟨9,9⟩],false,9⟩,
  ⟨[118,130,32589,32697], [⟨9,9⟩,⟨28,1031⟩],false,7⟩,
  ⟨[118,268,272,32425,32451], [⟨15,15⟩],false,0⟩,
  ⟨[118,268,402,32321,32425], [⟨18,1033⟩],false,9⟩,
  ⟨[118,268,32425,32723], [⟨15,15⟩,⟨29,1030⟩],false,6⟩,
  ⟨[118,268,32451,32697], [⟨15,15⟩,⟨28,1031⟩],false,7⟩,
  ⟨[118,272,398,32321,32425], [⟨6,6⟩],false,6⟩,
  ⟨[118,272,32425,32719], [⟨6,6⟩,⟨9,9⟩],false,6⟩,
  ⟨[118,398,32321,32697], [⟨6,6⟩,⟨26,1025⟩],false,7⟩,
  ⟨[118,398,32425,32593], [⟨27,1024⟩],true,0⟩,
  ⟨[118,402,32425,32589], [⟨27,1024⟩],true,0⟩,
  ⟨[118,32697,32719], [⟨6,6⟩,⟨9,9⟩,⟨26,1025⟩],false,7⟩,
  ⟨[130,232,268,32311,32593], [⟨17,1034⟩],false,10⟩,
  ⟨[130,232,272,32311,32589], [⟨5,5⟩],false,5⟩,
  ⟨[130,232,272,32349,32551], [⟨5,5⟩],false,5⟩,
  ⟨[130,244,268,32299,32593], [⟨29,1030⟩],false,6⟩,
  ⟨[130,244,268,32321,32571], [⟨28,1031⟩],false,7⟩,
  ⟨[130,244,272,32299,32589], [⟨9,9⟩],false,9⟩,
  ⟨[130,244,32571,32589], [⟨9,9⟩,⟨28,1031⟩],false,7⟩,
  ⟨[130,268,378,32321,32437], [⟨28,1031⟩],false,7⟩,
  ⟨[130,268,504,32311,32321], [⟨28,1031⟩],false,7⟩,
  ⟨[130,272,358,32349,32425], [⟨9,9⟩],false,9⟩,
  ⟨[130,272,484,32299,32349], [⟨9,9⟩],false,9⟩,
  ⟨[130,358,32349,32697], [⟨9,9⟩,⟨24,1027⟩],false,3⟩,
  ⟨[130,378,32349,32677], [⟨5,5⟩,⟨24,1027⟩],false,3⟩,
  ⟨[130,378,32437,32589], [⟨5,5⟩,⟨25,1026⟩],false,7⟩,
  ⟨[130,484,32349,32571], [⟨9,9⟩,⟨24,1027⟩],false,3⟩,
  ⟨[130,504,32311,32589], [⟨5,5⟩,⟨25,1026⟩],false,7⟩,
  ⟨[130,504,32349,32551], [⟨5,5⟩,⟨24,1027⟩],false,3⟩,
  ⟨[158,232,272,32321,32551], [⟨6,6⟩],false,6⟩,
  ⟨[158,232,32551,32593], [⟨6,6⟩,⟨19,1032⟩],false,6⟩,
  ⟨[158,272,358,32321,32425], [⟨6,6⟩],false,6⟩,
  ⟨[158,272,484,32299,32321], [⟨10,10⟩],false,10⟩,
  ⟨[158,358,32321,32697], [⟨6,6⟩,⟨24,1027⟩],false,3⟩,
  ⟨[158,358,32425,32593], [⟨6,6⟩,⟨25,1026⟩],false,6⟩,
  ⟨[158,378,32321,32677], [⟨10,10⟩,⟨24,1027⟩],false,3⟩,
  ⟨[158,484,32299,32593], [⟨10,10⟩,⟨25,1026⟩],false,10⟩,
  ⟨[158,484,32321,32571], [⟨10,10⟩,⟨24,1027⟩],false,3⟩,
  ⟨[158,504,32321,32551], [⟨6,6⟩,⟨24,1027⟩],false,3⟩,
  ⟨[232,268,272,32311,32451], [⟨3,3⟩],false,3⟩,
  ⟨[232,268,402,32311,32321], [⟨18,1033⟩],false,9⟩,
  ⟨[232,268,32311,32723], [⟨3,3⟩,⟨18,1033⟩],false,3⟩,
  ⟨[232,272,398,32311,32321], [⟨6,6⟩],false,6⟩,
  ⟨[232,272,32311,32719], [⟨3,3⟩,⟨5,5⟩],false,3⟩,
  ⟨[232,272,32479,32551], [⟨3,3⟩,⟨5,5⟩],false,3⟩,
  ⟨[232,398,32311,32593], [⟨6,6⟩,⟨17,1034⟩],false,6⟩,
  ⟨[232,402,32311,32589], [⟨5,5⟩,⟨18,1033⟩],false,5⟩,
  ⟨[232,402,32349,32551], [⟨5,5⟩,⟨19,1032⟩],false,5⟩,
  ⟨[244,268,272,32299,32451], [⟨3,3⟩],false,3⟩,
  ⟨[244,268,402,32299,32321], [⟨30,1029⟩],false,5⟩,
  ⟨[244,268,32299,32723], [⟨3,3⟩,⟨30,1029⟩],false,3⟩,
  ⟨[244,268,32451,32571], [⟨3,3⟩,⟨31,1028⟩],false,7⟩,
  ⟨[244,272,398,32299,32321], [⟨10,10⟩],false,10⟩,
  ⟨[244,272,32299,32719], [⟨3,3⟩,⟨9,9⟩],false,3⟩,
  ⟨[244,398,32299,32593], [⟨10,10⟩,⟨29,1030⟩],false,10⟩,
  ⟨[244,398,32321,32571], [⟨10,10⟩,⟨28,1031⟩],false,7⟩,
  ⟨[244,402,32299,32589], [⟨9,9⟩,⟨30,1029⟩],false,9⟩,
  ⟨[244,32571,32719], [⟨3,3⟩,⟨9,9⟩,⟨31,1028⟩],false,7⟩,
  ⟨[268,378,32437,32451], [⟨15,15⟩,⟨28,1031⟩],false,7⟩,
  ⟨[268,504,32311,32451], [⟨3,3⟩,⟨31,1028⟩],false,7⟩,
  ⟨[272,358,32425,32479], [⟨6,6⟩,⟨9,9⟩],false,6⟩,
  ⟨[272,484,32299,32479], [⟨3,3⟩,⟨9,9⟩],false,3⟩,
  ⟨[358,402,32349,32425], [⟨9,9⟩,⟨31,1028⟩],false,9⟩,
  ⟨[358,32479,32697], [⟨6,6⟩,⟨9,9⟩,⟨24,1027⟩],false,3⟩,
  ⟨[378,398,32321,32437], [⟨10,10⟩,⟨28,1031⟩],false,7⟩,
  ⟨[378,32437,32719], [⟨5,5⟩,⟨10,10⟩,⟨25,1026⟩],false,7⟩,
  ⟨[378,32479,32677], [⟨5,5⟩,⟨10,10⟩,⟨24,1027⟩],false,3⟩,
  ⟨[398,504,32311,32321], [⟨6,6⟩,⟨26,1025⟩],false,7⟩,
  ⟨[402,484,32299,32349], [⟨9,9⟩,⟨26,1025⟩],false,9⟩,
  ⟨[484,32479,32571], [⟨27,1024⟩],true,0⟩,
  ⟨[504,32311,32719], [⟨3,3⟩,⟨5,5⟩,⟨26,1025⟩],false,7⟩,
  ⟨[504,32479,32551], [⟨27,1024⟩],true,0⟩]

def hard : List (List ℕ) := [[28,106,130,272,32321,32677],
  [28,130,232,272,32321,32551],
  [28,130,272,358,32321,32425],
  [28,130,272,484,32299,32321],
  [106,130,268,272,32321,32437],
  [118,130,268,272,32321,32425],
  [130,232,268,272,32311,32321],
  [130,244,268,272,32299,32321]]

private def accepted : Fin 16→List (List Code) := ![R04M00.forcedBases,[],[],R04M03.forcedBases,[],R04M05.forcedBases,R04M06.forcedBases,R04M07.forcedBases,[],R04M09.forcedBases,R04M10.forcedBases,[],[],[],[],[]]

private theorem coverage : FourCore.graphList.all (fun g=>hard.contains g || bank.any (fun row=>row.graph==g))=true := by decide +kernel
private def columns : Fin 11→ℕ := ![32593,402,484,504,0,0,0,0,0,0,272]
private theorem read (i : Fin 11) : Cores.tagAt FourCore.loc (Ambient.packed 7 4 (coordinate i))=columns i := by fin_cases i <;> rfl

private theorem cycles : bank.all (fun row=>row.cycles.all (fun w=>CycleBits.projected columns w &&
    row.graph.all (fun s=>!(CycleBits.odd (w.selected &&& s)))))=true := by decide +kernel
private theorem payments : bank.all (fun row=> if row.impossible then row.cycles.any
    (fun w=>decide (w.frequency≠0 ∧ FrequencyTree.tag w.frequency=0))
    else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency))=true := by decide +kernel

private theorem pay {n : ℕ} (d : Levine.Catalogue.Diagram n) (m : Fin 16) (zs : List Code)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 4))
    (mem : zs∈accepted m) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d 4)) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  fin_cases m
  · exact R04M00.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact R04M03.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R04M05.forced_price d image zs mem forced
  · exact R04M06.forced_price d image zs mem forced
  · exact R04M07.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact R04M09.forced_price d image zs mem forced
  · exact R04M10.forced_price d image zs mem forced
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim
  · exact (List.not_mem_nil mem).elim

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 4)) :
    (∃ w,VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n),hats.Nodup ∧
      hats.map (fun v=>Cores.tagAt FourCore.loc (cutMap d.first d.second (vertex v)))∈hard := by
  exact CollapsedProof.price_or_hard d 4 image ArchiveCore04.loc columns
    ArchiveCore04.graphList hard bank accepted read
    (ArchiveCore04.physical_graphs d.first d.second d.distinct image)
    coverage cycles payments (fun m zs => pay d m zs image)

end Levine.RankSeven.Data.Collapsed04
