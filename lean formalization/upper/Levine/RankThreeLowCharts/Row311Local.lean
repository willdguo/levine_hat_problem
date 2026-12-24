import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices010
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices011
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices012
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices013
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices014
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices015
import Levine.RankThreeLowCharts.Chart311PublishedShards.Prices016
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart311PublishedShards.Moves008
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0311

namespace Levine.RankThreeLowCharts.Chart311
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 311 0 = 61427 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 311 = 61479 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 311 id < 116067)
    (h : address 311 id < RankThreeLowData.upper 311) :
    moveTest (address 311 id) = true ∧
    let t := target (flat (address 311 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 311 id = address 311 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 61427 = true ∧ _
    rw [target61427]
    exact ⟨move61427, price20449, caps20449⟩
  · change moveTest 61428 = true ∧ _
    rw [target61428]
    exact ⟨move61428, price20448, caps20448⟩
  · change moveTest 61429 = true ∧ _
    rw [target61429]
    exact ⟨move61429, price20448, caps20448⟩
  · change moveTest 61430 = true ∧ _
    rw [target61430]
    exact ⟨move61430, price20449, caps20449⟩
  · change moveTest 61431 = true ∧ _
    rw [target61431]
    exact ⟨move61431, price20453, caps20453⟩
  · change moveTest 61432 = true ∧ _
    rw [target61432]
    exact ⟨move61432, price20452, caps20452⟩
  · change moveTest 61433 = true ∧ _
    rw [target61433]
    exact ⟨move61433, price20452, caps20452⟩
  · change moveTest 61434 = true ∧ _
    rw [target61434]
    exact ⟨move61434, price20453, caps20453⟩
  · change moveTest 61435 = true ∧ _
    rw [target61435]
    exact ⟨move61435, price20451, caps20451⟩
  · change moveTest 61436 = true ∧ _
    rw [target61436]
    exact ⟨move61436, price20450, caps20450⟩
  · change moveTest 61437 = true ∧ _
    rw [target61437]
    exact ⟨move61437, price20450, caps20450⟩
  · change moveTest 61438 = true ∧ _
    rw [target61438]
    exact ⟨move61438, price20451, caps20451⟩
  · change moveTest 61439 = true ∧ _
    rw [target61439]
    exact ⟨move61439, price20453, caps20453⟩
  · change moveTest 61440 = true ∧ _
    rw [target61440]
    exact ⟨move61440, price20452, caps20452⟩
  · change moveTest 61441 = true ∧ _
    rw [target61441]
    exact ⟨move61441, price20452, caps20452⟩
  · change moveTest 61442 = true ∧ _
    rw [target61442]
    exact ⟨move61442, price20453, caps20453⟩
  · change moveTest 61443 = true ∧ _
    rw [target61443]
    exact ⟨move61443, price20451, caps20451⟩
  · change moveTest 61444 = true ∧ _
    rw [target61444]
    exact ⟨move61444, price20450, caps20450⟩
  · change moveTest 61445 = true ∧ _
    rw [target61445]
    exact ⟨move61445, price20450, caps20450⟩
  · change moveTest 61446 = true ∧ _
    rw [target61446]
    exact ⟨move61446, price20451, caps20451⟩
  · change moveTest 61447 = true ∧ _
    rw [target61447]
    exact ⟨move61447, price20455, caps20455⟩
  · change moveTest 61448 = true ∧ _
    rw [target61448]
    exact ⟨move61448, price20454, caps20454⟩
  · change moveTest 61449 = true ∧ _
    rw [target61449]
    exact ⟨move61449, price20454, caps20454⟩
  · change moveTest 61450 = true ∧ _
    rw [target61450]
    exact ⟨move61450, price20455, caps20455⟩
  · change moveTest 61451 = true ∧ _
    rw [target61451]
    exact ⟨move61451, price20463, caps20463⟩
  · change moveTest 61452 = true ∧ _
    rw [target61452]
    exact ⟨move61452, price20460, caps20460⟩
  · change moveTest 61453 = true ∧ _
    rw [target61453]
    exact ⟨move61453, price20456, caps20456⟩
  · change moveTest 61454 = true ∧ _
    rw [target61454]
    exact ⟨move61454, price20459, caps20459⟩
  · change moveTest 61455 = true ∧ _
    rw [target61455]
    exact ⟨move61455, price20464, caps20464⟩
  · change moveTest 61456 = true ∧ _
    rw [target61456]
    exact ⟨move61456, price20461, caps20461⟩
  · change moveTest 61457 = true ∧ _
    rw [target61457]
    exact ⟨move61457, price20462, caps20462⟩
  · change moveTest 61458 = true ∧ _
    rw [target61458]
    exact ⟨move61458, price20464, caps20464⟩
  · change moveTest 61459 = true ∧ _
    rw [target61459]
    exact ⟨move61459, price20462, caps20462⟩
  · change moveTest 61460 = true ∧ _
    rw [target61460]
    exact ⟨move61460, price20461, caps20461⟩
  · change moveTest 61461 = true ∧ _
    rw [target61461]
    exact ⟨move61461, price20457, caps20457⟩
  · change moveTest 61462 = true ∧ _
    rw [target61462]
    exact ⟨move61462, price20458, caps20458⟩
  · change moveTest 61463 = true ∧ _
    rw [target61463]
    exact ⟨move61463, price20458, caps20458⟩
  · change moveTest 61464 = true ∧ _
    rw [target61464]
    exact ⟨move61464, price20457, caps20457⟩
  · change moveTest 61465 = true ∧ _
    rw [target61465]
    exact ⟨move61465, price20464, caps20464⟩
  · change moveTest 61466 = true ∧ _
    rw [target61466]
    exact ⟨move61466, price20461, caps20461⟩
  · change moveTest 61467 = true ∧ _
    rw [target61467]
    exact ⟨move61467, price20462, caps20462⟩
  · change moveTest 61468 = true ∧ _
    rw [target61468]
    exact ⟨move61468, price20464, caps20464⟩
  · change moveTest 61469 = true ∧ _
    rw [target61469]
    exact ⟨move61469, price20462, caps20462⟩
  · change moveTest 61470 = true ∧ _
    rw [target61470]
    exact ⟨move61470, price20461, caps20461⟩
  · change moveTest 61471 = true ∧ _
    rw [target61471]
    exact ⟨move61471, price20457, caps20457⟩
  · change moveTest 61472 = true ∧ _
    rw [target61472]
    exact ⟨move61472, price20458, caps20458⟩
  · change moveTest 61473 = true ∧ _
    rw [target61473]
    exact ⟨move61473, price20458, caps20458⟩
  · change moveTest 61474 = true ∧ _
    rw [target61474]
    exact ⟨move61474, price20457, caps20457⟩
  · change moveTest 61475 = true ∧ _
    rw [target61475]
    exact ⟨move61475, price20463, caps20463⟩
  · change moveTest 61476 = true ∧ _
    rw [target61476]
    exact ⟨move61476, price20460, caps20460⟩
  · change moveTest 61477 = true ∧ _
    rw [target61477]
    exact ⟨move61477, price20459, caps20459⟩
  · change moveTest 61478 = true ∧ _
    rw [target61478]
    exact ⟨move61478, price20456, caps20456⟩

theorem checked311Local : Checked (Archive.basis 3 311) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row311.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 311 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal311
    (row311.sound (by decide) tags311 terminal311 replay311) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index311.hits (RankThreeLowData.stars 311) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index311.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 311 localChecks id ordered f high


#print axioms checked311Local

end Levine.RankThreeLowCharts.Chart311
