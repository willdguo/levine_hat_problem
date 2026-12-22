import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0350

namespace Levine.RankThreeLowCharts.Chart350
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price21124 : RankThreeLowModel.test 21124 = true := by kernel_check_true

private theorem capChecks21124 :
    let q := RankThreeLowModel.row 21124
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21124 :
    let q := RankThreeLowModel.row 21124
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21124 x (List.mem_finRange x)

private theorem price21125 : RankThreeLowModel.test 21125 = true := by kernel_check_true

private theorem capChecks21125 :
    let q := RankThreeLowModel.row 21125
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21125 :
    let q := RankThreeLowModel.row 21125
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21125 x (List.mem_finRange x)

private theorem price21126 : RankThreeLowModel.test 21126 = true := by kernel_check_true

private theorem capChecks21126 :
    let q := RankThreeLowModel.row 21126
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21126 :
    let q := RankThreeLowModel.row 21126
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21126 x (List.mem_finRange x)
private theorem move62378 : moveTest 62378 = true := by kernel_check_true
private theorem target62378 : target (flat 62378) = 21124 := of_decide_eq_true (by kernel_check_true)
private theorem move62379 : moveTest 62379 = true := by kernel_check_true
private theorem target62379 : target (flat 62379) = 21124 := of_decide_eq_true (by kernel_check_true)
private theorem move62380 : moveTest 62380 = true := by kernel_check_true
private theorem target62380 : target (flat 62380) = 21125 := of_decide_eq_true (by kernel_check_true)
private theorem move62381 : moveTest 62381 = true := by kernel_check_true
private theorem target62381 : target (flat 62381) = 21125 := of_decide_eq_true (by kernel_check_true)
private theorem move62382 : moveTest 62382 = true := by kernel_check_true
private theorem target62382 : target (flat 62382) = 21125 := of_decide_eq_true (by kernel_check_true)
private theorem move62383 : moveTest 62383 = true := by kernel_check_true
private theorem target62383 : target (flat 62383) = 21125 := of_decide_eq_true (by kernel_check_true)
private theorem move62384 : moveTest 62384 = true := by kernel_check_true
private theorem target62384 : target (flat 62384) = 21124 := of_decide_eq_true (by kernel_check_true)
private theorem move62385 : moveTest 62385 = true := by kernel_check_true
private theorem target62385 : target (flat 62385) = 21126 := of_decide_eq_true (by kernel_check_true)
private theorem move62386 : moveTest 62386 = true := by kernel_check_true
private theorem target62386 : target (flat 62386) = 21124 := of_decide_eq_true (by kernel_check_true)
private theorem move62387 : moveTest 62387 = true := by kernel_check_true
private theorem target62387 : target (flat 62387) = 21126 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 350 0 = 62378 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 350 = 62388 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 350 id < 116067)
    (h : address 350 id < RankThreeLowData.upper 350) :
    moveTest (address 350 id) = true ∧
    let t := target (flat (address 350 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 350 id = address 350 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62378 = true ∧ _
    rw [target62378]
    exact ⟨move62378, price21124, caps21124⟩
  · change moveTest 62379 = true ∧ _
    rw [target62379]
    exact ⟨move62379, price21124, caps21124⟩
  · change moveTest 62380 = true ∧ _
    rw [target62380]
    exact ⟨move62380, price21125, caps21125⟩
  · change moveTest 62381 = true ∧ _
    rw [target62381]
    exact ⟨move62381, price21125, caps21125⟩
  · change moveTest 62382 = true ∧ _
    rw [target62382]
    exact ⟨move62382, price21125, caps21125⟩
  · change moveTest 62383 = true ∧ _
    rw [target62383]
    exact ⟨move62383, price21125, caps21125⟩
  · change moveTest 62384 = true ∧ _
    rw [target62384]
    exact ⟨move62384, price21124, caps21124⟩
  · change moveTest 62385 = true ∧ _
    rw [target62385]
    exact ⟨move62385, price21126, caps21126⟩
  · change moveTest 62386 = true ∧ _
    rw [target62386]
    exact ⟨move62386, price21124, caps21124⟩
  · change moveTest 62387 = true ∧ _
    rw [target62387]
    exact ⟨move62387, price21126, caps21126⟩

theorem checked350Local : Checked (Archive.basis 3 350) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row350.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 350 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal350
    (row350.sound (by decide) tags350 terminal350 replay350) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index350.hits (RankThreeLowData.stars 350) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index350.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 350 localChecks id ordered f high


#print axioms checked350Local

end Levine.RankThreeLowCharts.Chart350
