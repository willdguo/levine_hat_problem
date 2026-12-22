import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0518

namespace Levine.RankThreeLowCharts.Chart518
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price31060 : RankThreeLowModel.test 31060 = true := by kernel_check_true

private theorem capChecks31060 :
    let q := RankThreeLowModel.row 31060
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31060 :
    let q := RankThreeLowModel.row 31060
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31060 x (List.mem_finRange x)

private theorem price31061 : RankThreeLowModel.test 31061 = true := by kernel_check_true

private theorem capChecks31061 :
    let q := RankThreeLowModel.row 31061
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31061 :
    let q := RankThreeLowModel.row 31061
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31061 x (List.mem_finRange x)

private theorem price31062 : RankThreeLowModel.test 31062 = true := by kernel_check_true

private theorem capChecks31062 :
    let q := RankThreeLowModel.row 31062
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31062 :
    let q := RankThreeLowModel.row 31062
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31062 x (List.mem_finRange x)

private theorem price31063 : RankThreeLowModel.test 31063 = true := by kernel_check_true

private theorem capChecks31063 :
    let q := RankThreeLowModel.row 31063
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31063 :
    let q := RankThreeLowModel.row 31063
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31063 x (List.mem_finRange x)

private theorem price31064 : RankThreeLowModel.test 31064 = true := by kernel_check_true

private theorem capChecks31064 :
    let q := RankThreeLowModel.row 31064
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31064 :
    let q := RankThreeLowModel.row 31064
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31064 x (List.mem_finRange x)

private theorem price31065 : RankThreeLowModel.test 31065 = true := by kernel_check_true

private theorem capChecks31065 :
    let q := RankThreeLowModel.row 31065
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31065 :
    let q := RankThreeLowModel.row 31065
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31065 x (List.mem_finRange x)

private theorem price31066 : RankThreeLowModel.test 31066 = true := by kernel_check_true

private theorem capChecks31066 :
    let q := RankThreeLowModel.row 31066
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31066 :
    let q := RankThreeLowModel.row 31066
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31066 x (List.mem_finRange x)

private theorem price31067 : RankThreeLowModel.test 31067 = true := by kernel_check_true

private theorem capChecks31067 :
    let q := RankThreeLowModel.row 31067
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31067 :
    let q := RankThreeLowModel.row 31067
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31067 x (List.mem_finRange x)

private theorem price31068 : RankThreeLowModel.test 31068 = true := by kernel_check_true

private theorem capChecks31068 :
    let q := RankThreeLowModel.row 31068
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31068 :
    let q := RankThreeLowModel.row 31068
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31068 x (List.mem_finRange x)

private theorem price31069 : RankThreeLowModel.test 31069 = true := by kernel_check_true

private theorem capChecks31069 :
    let q := RankThreeLowModel.row 31069
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31069 :
    let q := RankThreeLowModel.row 31069
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31069 x (List.mem_finRange x)

private theorem price31070 : RankThreeLowModel.test 31070 = true := by kernel_check_true

private theorem capChecks31070 :
    let q := RankThreeLowModel.row 31070
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31070 :
    let q := RankThreeLowModel.row 31070
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31070 x (List.mem_finRange x)

private theorem price31071 : RankThreeLowModel.test 31071 = true := by kernel_check_true

private theorem capChecks31071 :
    let q := RankThreeLowModel.row 31071
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31071 :
    let q := RankThreeLowModel.row 31071
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31071 x (List.mem_finRange x)

private theorem price31072 : RankThreeLowModel.test 31072 = true := by kernel_check_true

private theorem capChecks31072 :
    let q := RankThreeLowModel.row 31072
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31072 :
    let q := RankThreeLowModel.row 31072
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31072 x (List.mem_finRange x)

private theorem price31073 : RankThreeLowModel.test 31073 = true := by kernel_check_true

private theorem capChecks31073 :
    let q := RankThreeLowModel.row 31073
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps31073 :
    let q := RankThreeLowModel.row 31073
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks31073 x (List.mem_finRange x)
private theorem move81831 : moveTest 81831 = true := by kernel_check_true
private theorem target81831 : target (flat 81831) = 31061 := of_decide_eq_true (by kernel_check_true)
private theorem move81832 : moveTest 81832 = true := by kernel_check_true
private theorem target81832 : target (flat 81832) = 31069 := of_decide_eq_true (by kernel_check_true)
private theorem move81833 : moveTest 81833 = true := by kernel_check_true
private theorem target81833 : target (flat 81833) = 31073 := of_decide_eq_true (by kernel_check_true)
private theorem move81834 : moveTest 81834 = true := by kernel_check_true
private theorem target81834 : target (flat 81834) = 31068 := of_decide_eq_true (by kernel_check_true)
private theorem move81835 : moveTest 81835 = true := by kernel_check_true
private theorem target81835 : target (flat 81835) = 31064 := of_decide_eq_true (by kernel_check_true)
private theorem move81836 : moveTest 81836 = true := by kernel_check_true
private theorem target81836 : target (flat 81836) = 31072 := of_decide_eq_true (by kernel_check_true)
private theorem move81837 : moveTest 81837 = true := by kernel_check_true
private theorem target81837 : target (flat 81837) = 31067 := of_decide_eq_true (by kernel_check_true)
private theorem move81838 : moveTest 81838 = true := by kernel_check_true
private theorem target81838 : target (flat 81838) = 31062 := of_decide_eq_true (by kernel_check_true)
private theorem move81839 : moveTest 81839 = true := by kernel_check_true
private theorem target81839 : target (flat 81839) = 31070 := of_decide_eq_true (by kernel_check_true)
private theorem move81840 : moveTest 81840 = true := by kernel_check_true
private theorem target81840 : target (flat 81840) = 31060 := of_decide_eq_true (by kernel_check_true)
private theorem move81841 : moveTest 81841 = true := by kernel_check_true
private theorem target81841 : target (flat 81841) = 31066 := of_decide_eq_true (by kernel_check_true)
private theorem move81842 : moveTest 81842 = true := by kernel_check_true
private theorem target81842 : target (flat 81842) = 31063 := of_decide_eq_true (by kernel_check_true)
private theorem move81843 : moveTest 81843 = true := by kernel_check_true
private theorem target81843 : target (flat 81843) = 31071 := of_decide_eq_true (by kernel_check_true)
private theorem move81844 : moveTest 81844 = true := by kernel_check_true
private theorem target81844 : target (flat 81844) = 31065 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 518 0 = 81831 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 518 = 81845 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 518 id < 116067)
    (h : address 518 id < RankThreeLowData.upper 518) :
    moveTest (address 518 id) = true ∧
    let t := target (flat (address 518 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 518 id = address 518 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 81831 = true ∧ _
    rw [target81831]
    exact ⟨move81831, price31061, caps31061⟩
  · change moveTest 81832 = true ∧ _
    rw [target81832]
    exact ⟨move81832, price31069, caps31069⟩
  · change moveTest 81833 = true ∧ _
    rw [target81833]
    exact ⟨move81833, price31073, caps31073⟩
  · change moveTest 81834 = true ∧ _
    rw [target81834]
    exact ⟨move81834, price31068, caps31068⟩
  · change moveTest 81835 = true ∧ _
    rw [target81835]
    exact ⟨move81835, price31064, caps31064⟩
  · change moveTest 81836 = true ∧ _
    rw [target81836]
    exact ⟨move81836, price31072, caps31072⟩
  · change moveTest 81837 = true ∧ _
    rw [target81837]
    exact ⟨move81837, price31067, caps31067⟩
  · change moveTest 81838 = true ∧ _
    rw [target81838]
    exact ⟨move81838, price31062, caps31062⟩
  · change moveTest 81839 = true ∧ _
    rw [target81839]
    exact ⟨move81839, price31070, caps31070⟩
  · change moveTest 81840 = true ∧ _
    rw [target81840]
    exact ⟨move81840, price31060, caps31060⟩
  · change moveTest 81841 = true ∧ _
    rw [target81841]
    exact ⟨move81841, price31066, caps31066⟩
  · change moveTest 81842 = true ∧ _
    rw [target81842]
    exact ⟨move81842, price31063, caps31063⟩
  · change moveTest 81843 = true ∧ _
    rw [target81843]
    exact ⟨move81843, price31071, caps31071⟩
  · change moveTest 81844 = true ∧ _
    rw [target81844]
    exact ⟨move81844, price31065, caps31065⟩

theorem checked518Local : Checked (Archive.basis 3 518) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row518.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 518 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal518
    (row518.sound (by decide) tags518 terminal518 replay518) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index518.hits (RankThreeLowData.stars 518) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index518.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 518 localChecks id ordered f high


#print axioms checked518Local

end Levine.RankThreeLowCharts.Chart518
