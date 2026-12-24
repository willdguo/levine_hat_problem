import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices010
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices011
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices012
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices013
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices014
import Levine.RankThreeLowCharts.Chart274PublishedShards.Prices015
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart274PublishedShards.Moves008
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0274

namespace Levine.RankThreeLowCharts.Chart274
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 274 0 = 56459 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 274 = 56513 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 274 id < 116067)
    (h : address 274 id < RankThreeLowData.upper 274) :
    moveTest (address 274 id) = true ∧
    let t := target (flat (address 274 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 274 id = address 274 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 56459 = true ∧ _
    rw [target56459]
    exact ⟨move56459, price18694, caps18694⟩
  · change moveTest 56460 = true ∧ _
    rw [target56460]
    exact ⟨move56460, price18694, caps18694⟩
  · change moveTest 56461 = true ∧ _
    rw [target56461]
    exact ⟨move56461, price18695, caps18695⟩
  · change moveTest 56462 = true ∧ _
    rw [target56462]
    exact ⟨move56462, price18693, caps18693⟩
  · change moveTest 56463 = true ∧ _
    rw [target56463]
    exact ⟨move56463, price18685, caps18685⟩
  · change moveTest 56464 = true ∧ _
    rw [target56464]
    exact ⟨move56464, price18688, caps18688⟩
  · change moveTest 56465 = true ∧ _
    rw [target56465]
    exact ⟨move56465, price18698, caps18698⟩
  · change moveTest 56466 = true ∧ _
    rw [target56466]
    exact ⟨move56466, price18686, caps18686⟩
  · change moveTest 56467 = true ∧ _
    rw [target56467]
    exact ⟨move56467, price18687, caps18687⟩
  · change moveTest 56468 = true ∧ _
    rw [target56468]
    exact ⟨move56468, price18695, caps18695⟩
  · change moveTest 56469 = true ∧ _
    rw [target56469]
    exact ⟨move56469, price18693, caps18693⟩
  · change moveTest 56470 = true ∧ _
    rw [target56470]
    exact ⟨move56470, price18685, caps18685⟩
  · change moveTest 56471 = true ∧ _
    rw [target56471]
    exact ⟨move56471, price18688, caps18688⟩
  · change moveTest 56472 = true ∧ _
    rw [target56472]
    exact ⟨move56472, price18698, caps18698⟩
  · change moveTest 56473 = true ∧ _
    rw [target56473]
    exact ⟨move56473, price18686, caps18686⟩
  · change moveTest 56474 = true ∧ _
    rw [target56474]
    exact ⟨move56474, price18687, caps18687⟩
  · change moveTest 56475 = true ∧ _
    rw [target56475]
    exact ⟨move56475, price18694, caps18694⟩
  · change moveTest 56476 = true ∧ _
    rw [target56476]
    exact ⟨move56476, price18695, caps18695⟩
  · change moveTest 56477 = true ∧ _
    rw [target56477]
    exact ⟨move56477, price18693, caps18693⟩
  · change moveTest 56478 = true ∧ _
    rw [target56478]
    exact ⟨move56478, price18685, caps18685⟩
  · change moveTest 56479 = true ∧ _
    rw [target56479]
    exact ⟨move56479, price18688, caps18688⟩
  · change moveTest 56480 = true ∧ _
    rw [target56480]
    exact ⟨move56480, price18698, caps18698⟩
  · change moveTest 56481 = true ∧ _
    rw [target56481]
    exact ⟨move56481, price18686, caps18686⟩
  · change moveTest 56482 = true ∧ _
    rw [target56482]
    exact ⟨move56482, price18687, caps18687⟩
  · change moveTest 56483 = true ∧ _
    rw [target56483]
    exact ⟨move56483, price18689, caps18689⟩
  · change moveTest 56484 = true ∧ _
    rw [target56484]
    exact ⟨move56484, price18699, caps18699⟩
  · change moveTest 56485 = true ∧ _
    rw [target56485]
    exact ⟨move56485, price18692, caps18692⟩
  · change moveTest 56486 = true ∧ _
    rw [target56486]
    exact ⟨move56486, price18696, caps18696⟩
  · change moveTest 56487 = true ∧ _
    rw [target56487]
    exact ⟨move56487, price18690, caps18690⟩
  · change moveTest 56488 = true ∧ _
    rw [target56488]
    exact ⟨move56488, price18700, caps18700⟩
  · change moveTest 56489 = true ∧ _
    rw [target56489]
    exact ⟨move56489, price18700, caps18700⟩
  · change moveTest 56490 = true ∧ _
    rw [target56490]
    exact ⟨move56490, price18691, caps18691⟩
  · change moveTest 56491 = true ∧ _
    rw [target56491]
    exact ⟨move56491, price18691, caps18691⟩
  · change moveTest 56492 = true ∧ _
    rw [target56492]
    exact ⟨move56492, price18697, caps18697⟩
  · change moveTest 56493 = true ∧ _
    rw [target56493]
    exact ⟨move56493, price18697, caps18697⟩
  · change moveTest 56494 = true ∧ _
    rw [target56494]
    exact ⟨move56494, price18694, caps18694⟩
  · change moveTest 56495 = true ∧ _
    rw [target56495]
    exact ⟨move56495, price18695, caps18695⟩
  · change moveTest 56496 = true ∧ _
    rw [target56496]
    exact ⟨move56496, price18693, caps18693⟩
  · change moveTest 56497 = true ∧ _
    rw [target56497]
    exact ⟨move56497, price18685, caps18685⟩
  · change moveTest 56498 = true ∧ _
    rw [target56498]
    exact ⟨move56498, price18688, caps18688⟩
  · change moveTest 56499 = true ∧ _
    rw [target56499]
    exact ⟨move56499, price18698, caps18698⟩
  · change moveTest 56500 = true ∧ _
    rw [target56500]
    exact ⟨move56500, price18686, caps18686⟩
  · change moveTest 56501 = true ∧ _
    rw [target56501]
    exact ⟨move56501, price18687, caps18687⟩
  · change moveTest 56502 = true ∧ _
    rw [target56502]
    exact ⟨move56502, price18690, caps18690⟩
  · change moveTest 56503 = true ∧ _
    rw [target56503]
    exact ⟨move56503, price18700, caps18700⟩
  · change moveTest 56504 = true ∧ _
    rw [target56504]
    exact ⟨move56504, price18700, caps18700⟩
  · change moveTest 56505 = true ∧ _
    rw [target56505]
    exact ⟨move56505, price18691, caps18691⟩
  · change moveTest 56506 = true ∧ _
    rw [target56506]
    exact ⟨move56506, price18691, caps18691⟩
  · change moveTest 56507 = true ∧ _
    rw [target56507]
    exact ⟨move56507, price18697, caps18697⟩
  · change moveTest 56508 = true ∧ _
    rw [target56508]
    exact ⟨move56508, price18697, caps18697⟩
  · change moveTest 56509 = true ∧ _
    rw [target56509]
    exact ⟨move56509, price18689, caps18689⟩
  · change moveTest 56510 = true ∧ _
    rw [target56510]
    exact ⟨move56510, price18699, caps18699⟩
  · change moveTest 56511 = true ∧ _
    rw [target56511]
    exact ⟨move56511, price18692, caps18692⟩
  · change moveTest 56512 = true ∧ _
    rw [target56512]
    exact ⟨move56512, price18696, caps18696⟩

theorem checked274Local : Checked (Archive.basis 3 274) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row274.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 274 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal274
    (row274.sound (by decide) tags274 terminal274 replay274) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index274.hits (RankThreeLowData.stars 274) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index274.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 274 localChecks id ordered f high


#print axioms checked274Local

end Levine.RankThreeLowCharts.Chart274
