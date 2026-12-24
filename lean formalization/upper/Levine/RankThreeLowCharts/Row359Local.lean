import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices010
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices011
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices012
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices013
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices014
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices015
import Levine.RankThreeLowCharts.Chart359PublishedShards.Prices016
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart359PublishedShards.Moves009
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0359

namespace Levine.RankThreeLowCharts.Chart359
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 359 0 = 62467 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 359 = 62525 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 359 id < 116067)
    (h : address 359 id < RankThreeLowData.upper 359) :
    moveTest (address 359 id) = true ∧
    let t := target (flat (address 359 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 359 id = address 359 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62467 = true ∧ _
    rw [target62467]
    exact ⟨move62467, price21185, caps21185⟩
  · change moveTest 62468 = true ∧ _
    rw [target62468]
    exact ⟨move62468, price21185, caps21185⟩
  · change moveTest 62469 = true ∧ _
    rw [target62469]
    exact ⟨move62469, price21183, caps21183⟩
  · change moveTest 62470 = true ∧ _
    rw [target62470]
    exact ⟨move62470, price21172, caps21172⟩
  · change moveTest 62471 = true ∧ _
    rw [target62471]
    exact ⟨move62471, price21182, caps21182⟩
  · change moveTest 62472 = true ∧ _
    rw [target62472]
    exact ⟨move62472, price21183, caps21183⟩
  · change moveTest 62473 = true ∧ _
    rw [target62473]
    exact ⟨move62473, price21172, caps21172⟩
  · change moveTest 62474 = true ∧ _
    rw [target62474]
    exact ⟨move62474, price21182, caps21182⟩
  · change moveTest 62475 = true ∧ _
    rw [target62475]
    exact ⟨move62475, price21184, caps21184⟩
  · change moveTest 62476 = true ∧ _
    rw [target62476]
    exact ⟨move62476, price21184, caps21184⟩
  · change moveTest 62477 = true ∧ _
    rw [target62477]
    exact ⟨move62477, price21181, caps21181⟩
  · change moveTest 62478 = true ∧ _
    rw [target62478]
    exact ⟨move62478, price21180, caps21180⟩
  · change moveTest 62479 = true ∧ _
    rw [target62479]
    exact ⟨move62479, price21171, caps21171⟩
  · change moveTest 62480 = true ∧ _
    rw [target62480]
    exact ⟨move62480, price21179, caps21179⟩
  · change moveTest 62481 = true ∧ _
    rw [target62481]
    exact ⟨move62481, price21179, caps21179⟩
  · change moveTest 62482 = true ∧ _
    rw [target62482]
    exact ⟨move62482, price21180, caps21180⟩
  · change moveTest 62483 = true ∧ _
    rw [target62483]
    exact ⟨move62483, price21181, caps21181⟩
  · change moveTest 62484 = true ∧ _
    rw [target62484]
    exact ⟨move62484, price21171, caps21171⟩
  · change moveTest 62485 = true ∧ _
    rw [target62485]
    exact ⟨move62485, price21179, caps21179⟩
  · change moveTest 62486 = true ∧ _
    rw [target62486]
    exact ⟨move62486, price21179, caps21179⟩
  · change moveTest 62487 = true ∧ _
    rw [target62487]
    exact ⟨move62487, price21183, caps21183⟩
  · change moveTest 62488 = true ∧ _
    rw [target62488]
    exact ⟨move62488, price21183, caps21183⟩
  · change moveTest 62489 = true ∧ _
    rw [target62489]
    exact ⟨move62489, price21185, caps21185⟩
  · change moveTest 62490 = true ∧ _
    rw [target62490]
    exact ⟨move62490, price21172, caps21172⟩
  · change moveTest 62491 = true ∧ _
    rw [target62491]
    exact ⟨move62491, price21184, caps21184⟩
  · change moveTest 62492 = true ∧ _
    rw [target62492]
    exact ⟨move62492, price21185, caps21185⟩
  · change moveTest 62493 = true ∧ _
    rw [target62493]
    exact ⟨move62493, price21172, caps21172⟩
  · change moveTest 62494 = true ∧ _
    rw [target62494]
    exact ⟨move62494, price21184, caps21184⟩
  · change moveTest 62495 = true ∧ _
    rw [target62495]
    exact ⟨move62495, price21182, caps21182⟩
  · change moveTest 62496 = true ∧ _
    rw [target62496]
    exact ⟨move62496, price21182, caps21182⟩
  · change moveTest 62497 = true ∧ _
    rw [target62497]
    exact ⟨move62497, price21178, caps21178⟩
  · change moveTest 62498 = true ∧ _
    rw [target62498]
    exact ⟨move62498, price21178, caps21178⟩
  · change moveTest 62499 = true ∧ _
    rw [target62499]
    exact ⟨move62499, price21176, caps21176⟩
  · change moveTest 62500 = true ∧ _
    rw [target62500]
    exact ⟨move62500, price21170, caps21170⟩
  · change moveTest 62501 = true ∧ _
    rw [target62501]
    exact ⟨move62501, price21175, caps21175⟩
  · change moveTest 62502 = true ∧ _
    rw [target62502]
    exact ⟨move62502, price21176, caps21176⟩
  · change moveTest 62503 = true ∧ _
    rw [target62503]
    exact ⟨move62503, price21170, caps21170⟩
  · change moveTest 62504 = true ∧ _
    rw [target62504]
    exact ⟨move62504, price21175, caps21175⟩
  · change moveTest 62505 = true ∧ _
    rw [target62505]
    exact ⟨move62505, price21177, caps21177⟩
  · change moveTest 62506 = true ∧ _
    rw [target62506]
    exact ⟨move62506, price21177, caps21177⟩
  · change moveTest 62507 = true ∧ _
    rw [target62507]
    exact ⟨move62507, price21174, caps21174⟩
  · change moveTest 62508 = true ∧ _
    rw [target62508]
    exact ⟨move62508, price21169, caps21169⟩
  · change moveTest 62509 = true ∧ _
    rw [target62509]
    exact ⟨move62509, price21173, caps21173⟩
  · change moveTest 62510 = true ∧ _
    rw [target62510]
    exact ⟨move62510, price21173, caps21173⟩
  · change moveTest 62511 = true ∧ _
    rw [target62511]
    exact ⟨move62511, price21174, caps21174⟩
  · change moveTest 62512 = true ∧ _
    rw [target62512]
    exact ⟨move62512, price21169, caps21169⟩
  · change moveTest 62513 = true ∧ _
    rw [target62513]
    exact ⟨move62513, price21173, caps21173⟩
  · change moveTest 62514 = true ∧ _
    rw [target62514]
    exact ⟨move62514, price21173, caps21173⟩
  · change moveTest 62515 = true ∧ _
    rw [target62515]
    exact ⟨move62515, price21176, caps21176⟩
  · change moveTest 62516 = true ∧ _
    rw [target62516]
    exact ⟨move62516, price21176, caps21176⟩
  · change moveTest 62517 = true ∧ _
    rw [target62517]
    exact ⟨move62517, price21178, caps21178⟩
  · change moveTest 62518 = true ∧ _
    rw [target62518]
    exact ⟨move62518, price21170, caps21170⟩
  · change moveTest 62519 = true ∧ _
    rw [target62519]
    exact ⟨move62519, price21177, caps21177⟩
  · change moveTest 62520 = true ∧ _
    rw [target62520]
    exact ⟨move62520, price21178, caps21178⟩
  · change moveTest 62521 = true ∧ _
    rw [target62521]
    exact ⟨move62521, price21170, caps21170⟩
  · change moveTest 62522 = true ∧ _
    rw [target62522]
    exact ⟨move62522, price21177, caps21177⟩
  · change moveTest 62523 = true ∧ _
    rw [target62523]
    exact ⟨move62523, price21175, caps21175⟩
  · change moveTest 62524 = true ∧ _
    rw [target62524]
    exact ⟨move62524, price21175, caps21175⟩

theorem checked359Local : Checked (Archive.basis 3 359) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row359.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 359 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal359
    (row359.sound (by decide) tags359 terminal359 replay359) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index359.hits (RankThreeLowData.stars 359) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index359.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 359 localChecks id ordered f high


#print axioms checked359Local

end Levine.RankThreeLowCharts.Chart359
