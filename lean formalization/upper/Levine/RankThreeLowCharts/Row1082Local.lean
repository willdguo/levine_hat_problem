import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1082

namespace Levine.RankThreeLowCharts.Chart1082
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price45716 : RankThreeLowModel.test 45716 = true := by kernel_check_true

private theorem capChecks45716 :
    let q := RankThreeLowModel.row 45716
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45716 :
    let q := RankThreeLowModel.row 45716
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45716 x (List.mem_finRange x)

private theorem price45717 : RankThreeLowModel.test 45717 = true := by kernel_check_true

private theorem capChecks45717 :
    let q := RankThreeLowModel.row 45717
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45717 :
    let q := RankThreeLowModel.row 45717
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45717 x (List.mem_finRange x)

private theorem price45718 : RankThreeLowModel.test 45718 = true := by kernel_check_true

private theorem capChecks45718 :
    let q := RankThreeLowModel.row 45718
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45718 :
    let q := RankThreeLowModel.row 45718
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45718 x (List.mem_finRange x)

private theorem price45719 : RankThreeLowModel.test 45719 = true := by kernel_check_true

private theorem capChecks45719 :
    let q := RankThreeLowModel.row 45719
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45719 :
    let q := RankThreeLowModel.row 45719
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45719 x (List.mem_finRange x)

private theorem price45720 : RankThreeLowModel.test 45720 = true := by kernel_check_true

private theorem capChecks45720 :
    let q := RankThreeLowModel.row 45720
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45720 :
    let q := RankThreeLowModel.row 45720
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45720 x (List.mem_finRange x)
private theorem move108749 : moveTest 108749 = true := by kernel_check_true
private theorem target108749 : target (flat 108749) = 45716 := of_decide_eq_true (by kernel_check_true)
private theorem move108750 : moveTest 108750 = true := by kernel_check_true
private theorem target108750 : target (flat 108750) = 45718 := of_decide_eq_true (by kernel_check_true)
private theorem move108751 : moveTest 108751 = true := by kernel_check_true
private theorem target108751 : target (flat 108751) = 45716 := of_decide_eq_true (by kernel_check_true)
private theorem move108752 : moveTest 108752 = true := by kernel_check_true
private theorem target108752 : target (flat 108752) = 45718 := of_decide_eq_true (by kernel_check_true)
private theorem move108753 : moveTest 108753 = true := by kernel_check_true
private theorem target108753 : target (flat 108753) = 45717 := of_decide_eq_true (by kernel_check_true)
private theorem move108754 : moveTest 108754 = true := by kernel_check_true
private theorem target108754 : target (flat 108754) = 45720 := of_decide_eq_true (by kernel_check_true)
private theorem move108755 : moveTest 108755 = true := by kernel_check_true
private theorem target108755 : target (flat 108755) = 45719 := of_decide_eq_true (by kernel_check_true)
private theorem move108756 : moveTest 108756 = true := by kernel_check_true
private theorem target108756 : target (flat 108756) = 45717 := of_decide_eq_true (by kernel_check_true)
private theorem move108757 : moveTest 108757 = true := by kernel_check_true
private theorem target108757 : target (flat 108757) = 45720 := of_decide_eq_true (by kernel_check_true)
private theorem move108758 : moveTest 108758 = true := by kernel_check_true
private theorem target108758 : target (flat 108758) = 45719 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1082 0 = 108749 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1082 = 108759 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1082 id < 116067)
    (h : address 1082 id < RankThreeLowData.upper 1082) :
    moveTest (address 1082 id) = true ∧
    let t := target (flat (address 1082 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1082 id = address 1082 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 108749 = true ∧ _
    rw [target108749]
    exact ⟨move108749, price45716, caps45716⟩
  · change moveTest 108750 = true ∧ _
    rw [target108750]
    exact ⟨move108750, price45718, caps45718⟩
  · change moveTest 108751 = true ∧ _
    rw [target108751]
    exact ⟨move108751, price45716, caps45716⟩
  · change moveTest 108752 = true ∧ _
    rw [target108752]
    exact ⟨move108752, price45718, caps45718⟩
  · change moveTest 108753 = true ∧ _
    rw [target108753]
    exact ⟨move108753, price45717, caps45717⟩
  · change moveTest 108754 = true ∧ _
    rw [target108754]
    exact ⟨move108754, price45720, caps45720⟩
  · change moveTest 108755 = true ∧ _
    rw [target108755]
    exact ⟨move108755, price45719, caps45719⟩
  · change moveTest 108756 = true ∧ _
    rw [target108756]
    exact ⟨move108756, price45717, caps45717⟩
  · change moveTest 108757 = true ∧ _
    rw [target108757]
    exact ⟨move108757, price45720, caps45720⟩
  · change moveTest 108758 = true ∧ _
    rw [target108758]
    exact ⟨move108758, price45719, caps45719⟩

theorem checked1082Local : Checked (Archive.basis 3 1082) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1082.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1082 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1082
    (row1082.sound (by decide) tags1082 terminal1082 replay1082) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1082.hits (RankThreeLowData.stars 1082) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1082.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1082 localChecks id ordered f high


#print axioms checked1082Local

end Levine.RankThreeLowCharts.Chart1082
