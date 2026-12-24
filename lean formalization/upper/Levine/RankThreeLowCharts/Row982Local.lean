import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices010
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices011
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices012
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices013
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices014
import Levine.RankThreeLowCharts.Chart982PublishedShards.Prices015
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart982PublishedShards.Moves010
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0982

namespace Levine.RankThreeLowCharts.Chart982
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 982 0 = 102568 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 982 = 102630 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 982 id < 116067)
    (h : address 982 id < RankThreeLowData.upper 982) :
    moveTest (address 982 id) = true ∧
    let t := target (flat (address 982 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 982 id = address 982 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 102568 = true ∧ _
    rw [target102568]
    exact ⟨move102568, price44318, caps44318⟩
  · change moveTest 102569 = true ∧ _
    rw [target102569]
    exact ⟨move102569, price44314, caps44314⟩
  · change moveTest 102570 = true ∧ _
    rw [target102570]
    exact ⟨move102570, price44314, caps44314⟩
  · change moveTest 102571 = true ∧ _
    rw [target102571]
    exact ⟨move102571, price44318, caps44318⟩
  · change moveTest 102572 = true ∧ _
    rw [target102572]
    exact ⟨move102572, price44319, caps44319⟩
  · change moveTest 102573 = true ∧ _
    rw [target102573]
    exact ⟨move102573, price44315, caps44315⟩
  · change moveTest 102574 = true ∧ _
    rw [target102574]
    exact ⟨move102574, price44315, caps44315⟩
  · change moveTest 102575 = true ∧ _
    rw [target102575]
    exact ⟨move102575, price44319, caps44319⟩
  · change moveTest 102576 = true ∧ _
    rw [target102576]
    exact ⟨move102576, price44313, caps44313⟩
  · change moveTest 102577 = true ∧ _
    rw [target102577]
    exact ⟨move102577, price44312, caps44312⟩
  · change moveTest 102578 = true ∧ _
    rw [target102578]
    exact ⟨move102578, price44325, caps44325⟩
  · change moveTest 102579 = true ∧ _
    rw [target102579]
    exact ⟨move102579, price44317, caps44317⟩
  · change moveTest 102580 = true ∧ _
    rw [target102580]
    exact ⟨move102580, price44325, caps44325⟩
  · change moveTest 102581 = true ∧ _
    rw [target102581]
    exact ⟨move102581, price44316, caps44316⟩
  · change moveTest 102582 = true ∧ _
    rw [target102582]
    exact ⟨move102582, price44312, caps44312⟩
  · change moveTest 102583 = true ∧ _
    rw [target102583]
    exact ⟨move102583, price44313, caps44313⟩
  · change moveTest 102584 = true ∧ _
    rw [target102584]
    exact ⟨move102584, price44325, caps44325⟩
  · change moveTest 102585 = true ∧ _
    rw [target102585]
    exact ⟨move102585, price44316, caps44316⟩
  · change moveTest 102586 = true ∧ _
    rw [target102586]
    exact ⟨move102586, price44325, caps44325⟩
  · change moveTest 102587 = true ∧ _
    rw [target102587]
    exact ⟨move102587, price44317, caps44317⟩
  · change moveTest 102588 = true ∧ _
    rw [target102588]
    exact ⟨move102588, price44322, caps44322⟩
  · change moveTest 102589 = true ∧ _
    rw [target102589]
    exact ⟨move102589, price44322, caps44322⟩
  · change moveTest 102590 = true ∧ _
    rw [target102590]
    exact ⟨move102590, price44312, caps44312⟩
  · change moveTest 102591 = true ∧ _
    rw [target102591]
    exact ⟨move102591, price44310, caps44310⟩
  · change moveTest 102592 = true ∧ _
    rw [target102592]
    exact ⟨move102592, price44311, caps44311⟩
  · change moveTest 102593 = true ∧ _
    rw [target102593]
    exact ⟨move102593, price44313, caps44313⟩
  · change moveTest 102594 = true ∧ _
    rw [target102594]
    exact ⟨move102594, price44311, caps44311⟩
  · change moveTest 102595 = true ∧ _
    rw [target102595]
    exact ⟨move102595, price44321, caps44321⟩
  · change moveTest 102596 = true ∧ _
    rw [target102596]
    exact ⟨move102596, price44324, caps44324⟩
  · change moveTest 102597 = true ∧ _
    rw [target102597]
    exact ⟨move102597, price44321, caps44321⟩
  · change moveTest 102598 = true ∧ _
    rw [target102598]
    exact ⟨move102598, price44324, caps44324⟩
  · change moveTest 102599 = true ∧ _
    rw [target102599]
    exact ⟨move102599, price44316, caps44316⟩
  · change moveTest 102600 = true ∧ _
    rw [target102600]
    exact ⟨move102600, price44317, caps44317⟩
  · change moveTest 102601 = true ∧ _
    rw [target102601]
    exact ⟨move102601, price44322, caps44322⟩
  · change moveTest 102602 = true ∧ _
    rw [target102602]
    exact ⟨move102602, price44322, caps44322⟩
  · change moveTest 102603 = true ∧ _
    rw [target102603]
    exact ⟨move102603, price44313, caps44313⟩
  · change moveTest 102604 = true ∧ _
    rw [target102604]
    exact ⟨move102604, price44311, caps44311⟩
  · change moveTest 102605 = true ∧ _
    rw [target102605]
    exact ⟨move102605, price44312, caps44312⟩
  · change moveTest 102606 = true ∧ _
    rw [target102606]
    exact ⟨move102606, price44311, caps44311⟩
  · change moveTest 102607 = true ∧ _
    rw [target102607]
    exact ⟨move102607, price44310, caps44310⟩
  · change moveTest 102608 = true ∧ _
    rw [target102608]
    exact ⟨move102608, price44321, caps44321⟩
  · change moveTest 102609 = true ∧ _
    rw [target102609]
    exact ⟨move102609, price44324, caps44324⟩
  · change moveTest 102610 = true ∧ _
    rw [target102610]
    exact ⟨move102610, price44321, caps44321⟩
  · change moveTest 102611 = true ∧ _
    rw [target102611]
    exact ⟨move102611, price44324, caps44324⟩
  · change moveTest 102612 = true ∧ _
    rw [target102612]
    exact ⟨move102612, price44317, caps44317⟩
  · change moveTest 102613 = true ∧ _
    rw [target102613]
    exact ⟨move102613, price44316, caps44316⟩
  · change moveTest 102614 = true ∧ _
    rw [target102614]
    exact ⟨move102614, price44319, caps44319⟩
  · change moveTest 102615 = true ∧ _
    rw [target102615]
    exact ⟨move102615, price44320, caps44320⟩
  · change moveTest 102616 = true ∧ _
    rw [target102616]
    exact ⟨move102616, price44315, caps44315⟩
  · change moveTest 102617 = true ∧ _
    rw [target102617]
    exact ⟨move102617, price44323, caps44323⟩
  · change moveTest 102618 = true ∧ _
    rw [target102618]
    exact ⟨move102618, price44315, caps44315⟩
  · change moveTest 102619 = true ∧ _
    rw [target102619]
    exact ⟨move102619, price44319, caps44319⟩
  · change moveTest 102620 = true ∧ _
    rw [target102620]
    exact ⟨move102620, price44323, caps44323⟩
  · change moveTest 102621 = true ∧ _
    rw [target102621]
    exact ⟨move102621, price44320, caps44320⟩
  · change moveTest 102622 = true ∧ _
    rw [target102622]
    exact ⟨move102622, price44318, caps44318⟩
  · change moveTest 102623 = true ∧ _
    rw [target102623]
    exact ⟨move102623, price44320, caps44320⟩
  · change moveTest 102624 = true ∧ _
    rw [target102624]
    exact ⟨move102624, price44314, caps44314⟩
  · change moveTest 102625 = true ∧ _
    rw [target102625]
    exact ⟨move102625, price44323, caps44323⟩
  · change moveTest 102626 = true ∧ _
    rw [target102626]
    exact ⟨move102626, price44314, caps44314⟩
  · change moveTest 102627 = true ∧ _
    rw [target102627]
    exact ⟨move102627, price44318, caps44318⟩
  · change moveTest 102628 = true ∧ _
    rw [target102628]
    exact ⟨move102628, price44323, caps44323⟩
  · change moveTest 102629 = true ∧ _
    rw [target102629]
    exact ⟨move102629, price44320, caps44320⟩

theorem checked982Local : Checked (Archive.basis 3 982) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row982.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 982 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal982
    (row982.sound (by decide) tags982 terminal982 replay982) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index982.hits (RankThreeLowData.stars 982) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index982.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 982 localChecks id ordered f high


#print axioms checked982Local

end Levine.RankThreeLowCharts.Chart982
