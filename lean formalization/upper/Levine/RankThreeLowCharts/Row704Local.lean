import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0704

namespace Levine.RankThreeLowCharts.Chart704
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price37757 : RankThreeLowModel.test 37757 = true := by kernel_check_true

private theorem capChecks37757 :
    let q := RankThreeLowModel.row 37757
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps37757 :
    let q := RankThreeLowModel.row 37757
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks37757 x (List.mem_finRange x)

private theorem price37758 : RankThreeLowModel.test 37758 = true := by kernel_check_true

private theorem capChecks37758 :
    let q := RankThreeLowModel.row 37758
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps37758 :
    let q := RankThreeLowModel.row 37758
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks37758 x (List.mem_finRange x)

private theorem price37759 : RankThreeLowModel.test 37759 = true := by kernel_check_true

private theorem capChecks37759 :
    let q := RankThreeLowModel.row 37759
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps37759 :
    let q := RankThreeLowModel.row 37759
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks37759 x (List.mem_finRange x)

private theorem price37760 : RankThreeLowModel.test 37760 = true := by kernel_check_true

private theorem capChecks37760 :
    let q := RankThreeLowModel.row 37760
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps37760 :
    let q := RankThreeLowModel.row 37760
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks37760 x (List.mem_finRange x)
private theorem move91109 : moveTest 91109 = true := by kernel_check_true
private theorem target91109 : target (flat 91109) = 37760 := of_decide_eq_true (by kernel_check_true)
private theorem move91110 : moveTest 91110 = true := by kernel_check_true
private theorem target91110 : target (flat 91110) = 37759 := of_decide_eq_true (by kernel_check_true)
private theorem move91111 : moveTest 91111 = true := by kernel_check_true
private theorem target91111 : target (flat 91111) = 37757 := of_decide_eq_true (by kernel_check_true)
private theorem move91112 : moveTest 91112 = true := by kernel_check_true
private theorem target91112 : target (flat 91112) = 37758 := of_decide_eq_true (by kernel_check_true)
private theorem move91113 : moveTest 91113 = true := by kernel_check_true
private theorem target91113 : target (flat 91113) = 37757 := of_decide_eq_true (by kernel_check_true)
private theorem move91114 : moveTest 91114 = true := by kernel_check_true
private theorem target91114 : target (flat 91114) = 37759 := of_decide_eq_true (by kernel_check_true)
private theorem move91115 : moveTest 91115 = true := by kernel_check_true
private theorem target91115 : target (flat 91115) = 37759 := of_decide_eq_true (by kernel_check_true)
private theorem move91116 : moveTest 91116 = true := by kernel_check_true
private theorem target91116 : target (flat 91116) = 37757 := of_decide_eq_true (by kernel_check_true)
private theorem move91117 : moveTest 91117 = true := by kernel_check_true
private theorem target91117 : target (flat 91117) = 37758 := of_decide_eq_true (by kernel_check_true)
private theorem move91118 : moveTest 91118 = true := by kernel_check_true
private theorem target91118 : target (flat 91118) = 37757 := of_decide_eq_true (by kernel_check_true)
private theorem move91119 : moveTest 91119 = true := by kernel_check_true
private theorem target91119 : target (flat 91119) = 37759 := of_decide_eq_true (by kernel_check_true)
private theorem move91120 : moveTest 91120 = true := by kernel_check_true
private theorem target91120 : target (flat 91120) = 37760 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 704 0 = 91109 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 704 = 91121 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 704 id < 116067)
    (h : address 704 id < RankThreeLowData.upper 704) :
    moveTest (address 704 id) = true ∧
    let t := target (flat (address 704 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 704 id = address 704 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 91109 = true ∧ _
    rw [target91109]
    exact ⟨move91109, price37760, caps37760⟩
  · change moveTest 91110 = true ∧ _
    rw [target91110]
    exact ⟨move91110, price37759, caps37759⟩
  · change moveTest 91111 = true ∧ _
    rw [target91111]
    exact ⟨move91111, price37757, caps37757⟩
  · change moveTest 91112 = true ∧ _
    rw [target91112]
    exact ⟨move91112, price37758, caps37758⟩
  · change moveTest 91113 = true ∧ _
    rw [target91113]
    exact ⟨move91113, price37757, caps37757⟩
  · change moveTest 91114 = true ∧ _
    rw [target91114]
    exact ⟨move91114, price37759, caps37759⟩
  · change moveTest 91115 = true ∧ _
    rw [target91115]
    exact ⟨move91115, price37759, caps37759⟩
  · change moveTest 91116 = true ∧ _
    rw [target91116]
    exact ⟨move91116, price37757, caps37757⟩
  · change moveTest 91117 = true ∧ _
    rw [target91117]
    exact ⟨move91117, price37758, caps37758⟩
  · change moveTest 91118 = true ∧ _
    rw [target91118]
    exact ⟨move91118, price37757, caps37757⟩
  · change moveTest 91119 = true ∧ _
    rw [target91119]
    exact ⟨move91119, price37759, caps37759⟩
  · change moveTest 91120 = true ∧ _
    rw [target91120]
    exact ⟨move91120, price37760, caps37760⟩

theorem checked704Local : Checked (Archive.basis 3 704) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row704.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 704 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal704
    (row704.sound (by decide) tags704 terminal704 replay704) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index704.hits (RankThreeLowData.stars 704) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index704.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 704 localChecks id ordered f high


#print axioms checked704Local

end Levine.RankThreeLowCharts.Chart704
