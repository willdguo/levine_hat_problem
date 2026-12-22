import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1233

namespace Levine.RankThreeLowCharts.Chart1233
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price46923 : RankThreeLowModel.test 46923 = true := by kernel_check_true

private theorem capChecks46923 :
    let q := RankThreeLowModel.row 46923
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46923 :
    let q := RankThreeLowModel.row 46923
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46923 x (List.mem_finRange x)

private theorem price46924 : RankThreeLowModel.test 46924 = true := by kernel_check_true

private theorem capChecks46924 :
    let q := RankThreeLowModel.row 46924
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46924 :
    let q := RankThreeLowModel.row 46924
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46924 x (List.mem_finRange x)
private theorem move110774 : moveTest 110774 = true := by kernel_check_true
private theorem target110774 : target (flat 110774) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110775 : moveTest 110775 = true := by kernel_check_true
private theorem target110775 : target (flat 110775) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110776 : moveTest 110776 = true := by kernel_check_true
private theorem target110776 : target (flat 110776) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110777 : moveTest 110777 = true := by kernel_check_true
private theorem target110777 : target (flat 110777) = 46924 := of_decide_eq_true (by kernel_check_true)
private theorem move110778 : moveTest 110778 = true := by kernel_check_true
private theorem target110778 : target (flat 110778) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110779 : moveTest 110779 = true := by kernel_check_true
private theorem target110779 : target (flat 110779) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110780 : moveTest 110780 = true := by kernel_check_true
private theorem target110780 : target (flat 110780) = 46924 := of_decide_eq_true (by kernel_check_true)
private theorem move110781 : moveTest 110781 = true := by kernel_check_true
private theorem target110781 : target (flat 110781) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110782 : moveTest 110782 = true := by kernel_check_true
private theorem target110782 : target (flat 110782) = 46923 := of_decide_eq_true (by kernel_check_true)
private theorem move110783 : moveTest 110783 = true := by kernel_check_true
private theorem target110783 : target (flat 110783) = 46923 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1233 0 = 110774 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1233 = 110784 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1233 id < 116067)
    (h : address 1233 id < RankThreeLowData.upper 1233) :
    moveTest (address 1233 id) = true ∧
    let t := target (flat (address 1233 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1233 id = address 1233 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 110774 = true ∧ _
    rw [target110774]
    exact ⟨move110774, price46923, caps46923⟩
  · change moveTest 110775 = true ∧ _
    rw [target110775]
    exact ⟨move110775, price46923, caps46923⟩
  · change moveTest 110776 = true ∧ _
    rw [target110776]
    exact ⟨move110776, price46923, caps46923⟩
  · change moveTest 110777 = true ∧ _
    rw [target110777]
    exact ⟨move110777, price46924, caps46924⟩
  · change moveTest 110778 = true ∧ _
    rw [target110778]
    exact ⟨move110778, price46923, caps46923⟩
  · change moveTest 110779 = true ∧ _
    rw [target110779]
    exact ⟨move110779, price46923, caps46923⟩
  · change moveTest 110780 = true ∧ _
    rw [target110780]
    exact ⟨move110780, price46924, caps46924⟩
  · change moveTest 110781 = true ∧ _
    rw [target110781]
    exact ⟨move110781, price46923, caps46923⟩
  · change moveTest 110782 = true ∧ _
    rw [target110782]
    exact ⟨move110782, price46923, caps46923⟩
  · change moveTest 110783 = true ∧ _
    rw [target110783]
    exact ⟨move110783, price46923, caps46923⟩

theorem checked1233Local : Checked (Archive.basis 3 1233) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1233.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1233 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1233
    (row1233.sound (by decide) tags1233 terminal1233 replay1233) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1233.hits (RankThreeLowData.stars 1233) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1233.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1233 localChecks id ordered f high


#print axioms checked1233Local

end Levine.RankThreeLowCharts.Chart1233
