import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0906

namespace Levine.RankThreeLowCharts.Chart906
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price43663 : RankThreeLowModel.test 43663 = true := by kernel_check_true

private theorem capChecks43663 :
    let q := RankThreeLowModel.row 43663
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43663 :
    let q := RankThreeLowModel.row 43663
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43663 x (List.mem_finRange x)

private theorem price43664 : RankThreeLowModel.test 43664 = true := by kernel_check_true

private theorem capChecks43664 :
    let q := RankThreeLowModel.row 43664
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43664 :
    let q := RankThreeLowModel.row 43664
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43664 x (List.mem_finRange x)

private theorem price43665 : RankThreeLowModel.test 43665 = true := by kernel_check_true

private theorem capChecks43665 :
    let q := RankThreeLowModel.row 43665
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43665 :
    let q := RankThreeLowModel.row 43665
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43665 x (List.mem_finRange x)

private theorem price43666 : RankThreeLowModel.test 43666 = true := by kernel_check_true

private theorem capChecks43666 :
    let q := RankThreeLowModel.row 43666
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43666 :
    let q := RankThreeLowModel.row 43666
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43666 x (List.mem_finRange x)

private theorem price43667 : RankThreeLowModel.test 43667 = true := by kernel_check_true

private theorem capChecks43667 :
    let q := RankThreeLowModel.row 43667
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43667 :
    let q := RankThreeLowModel.row 43667
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43667 x (List.mem_finRange x)

private theorem price43668 : RankThreeLowModel.test 43668 = true := by kernel_check_true

private theorem capChecks43668 :
    let q := RankThreeLowModel.row 43668
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43668 :
    let q := RankThreeLowModel.row 43668
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43668 x (List.mem_finRange x)

private theorem price43669 : RankThreeLowModel.test 43669 = true := by kernel_check_true

private theorem capChecks43669 :
    let q := RankThreeLowModel.row 43669
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43669 :
    let q := RankThreeLowModel.row 43669
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43669 x (List.mem_finRange x)

private theorem price43670 : RankThreeLowModel.test 43670 = true := by kernel_check_true

private theorem capChecks43670 :
    let q := RankThreeLowModel.row 43670
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43670 :
    let q := RankThreeLowModel.row 43670
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43670 x (List.mem_finRange x)

private theorem price43671 : RankThreeLowModel.test 43671 = true := by kernel_check_true

private theorem capChecks43671 :
    let q := RankThreeLowModel.row 43671
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43671 :
    let q := RankThreeLowModel.row 43671
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43671 x (List.mem_finRange x)

private theorem price43672 : RankThreeLowModel.test 43672 = true := by kernel_check_true

private theorem capChecks43672 :
    let q := RankThreeLowModel.row 43672
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43672 :
    let q := RankThreeLowModel.row 43672
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43672 x (List.mem_finRange x)

private theorem price43673 : RankThreeLowModel.test 43673 = true := by kernel_check_true

private theorem capChecks43673 :
    let q := RankThreeLowModel.row 43673
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43673 :
    let q := RankThreeLowModel.row 43673
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43673 x (List.mem_finRange x)

private theorem price43674 : RankThreeLowModel.test 43674 = true := by kernel_check_true

private theorem capChecks43674 :
    let q := RankThreeLowModel.row 43674
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43674 :
    let q := RankThreeLowModel.row 43674
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43674 x (List.mem_finRange x)
private theorem move101334 : moveTest 101334 = true := by kernel_check_true
private theorem target101334 : target (flat 101334) = 43665 := of_decide_eq_true (by kernel_check_true)
private theorem move101335 : moveTest 101335 = true := by kernel_check_true
private theorem target101335 : target (flat 101335) = 43673 := of_decide_eq_true (by kernel_check_true)
private theorem move101336 : moveTest 101336 = true := by kernel_check_true
private theorem target101336 : target (flat 101336) = 43669 := of_decide_eq_true (by kernel_check_true)
private theorem move101337 : moveTest 101337 = true := by kernel_check_true
private theorem target101337 : target (flat 101337) = 43666 := of_decide_eq_true (by kernel_check_true)
private theorem move101338 : moveTest 101338 = true := by kernel_check_true
private theorem target101338 : target (flat 101338) = 43674 := of_decide_eq_true (by kernel_check_true)
private theorem move101339 : moveTest 101339 = true := by kernel_check_true
private theorem target101339 : target (flat 101339) = 43670 := of_decide_eq_true (by kernel_check_true)
private theorem move101340 : moveTest 101340 = true := by kernel_check_true
private theorem target101340 : target (flat 101340) = 43663 := of_decide_eq_true (by kernel_check_true)
private theorem move101341 : moveTest 101341 = true := by kernel_check_true
private theorem target101341 : target (flat 101341) = 43671 := of_decide_eq_true (by kernel_check_true)
private theorem move101342 : moveTest 101342 = true := by kernel_check_true
private theorem target101342 : target (flat 101342) = 43667 := of_decide_eq_true (by kernel_check_true)
private theorem move101343 : moveTest 101343 = true := by kernel_check_true
private theorem target101343 : target (flat 101343) = 43664 := of_decide_eq_true (by kernel_check_true)
private theorem move101344 : moveTest 101344 = true := by kernel_check_true
private theorem target101344 : target (flat 101344) = 43672 := of_decide_eq_true (by kernel_check_true)
private theorem move101345 : moveTest 101345 = true := by kernel_check_true
private theorem target101345 : target (flat 101345) = 43668 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 906 0 = 101334 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 906 = 101346 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 906 id < 116067)
    (h : address 906 id < RankThreeLowData.upper 906) :
    moveTest (address 906 id) = true ∧
    let t := target (flat (address 906 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 906 id = address 906 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 101334 = true ∧ _
    rw [target101334]
    exact ⟨move101334, price43665, caps43665⟩
  · change moveTest 101335 = true ∧ _
    rw [target101335]
    exact ⟨move101335, price43673, caps43673⟩
  · change moveTest 101336 = true ∧ _
    rw [target101336]
    exact ⟨move101336, price43669, caps43669⟩
  · change moveTest 101337 = true ∧ _
    rw [target101337]
    exact ⟨move101337, price43666, caps43666⟩
  · change moveTest 101338 = true ∧ _
    rw [target101338]
    exact ⟨move101338, price43674, caps43674⟩
  · change moveTest 101339 = true ∧ _
    rw [target101339]
    exact ⟨move101339, price43670, caps43670⟩
  · change moveTest 101340 = true ∧ _
    rw [target101340]
    exact ⟨move101340, price43663, caps43663⟩
  · change moveTest 101341 = true ∧ _
    rw [target101341]
    exact ⟨move101341, price43671, caps43671⟩
  · change moveTest 101342 = true ∧ _
    rw [target101342]
    exact ⟨move101342, price43667, caps43667⟩
  · change moveTest 101343 = true ∧ _
    rw [target101343]
    exact ⟨move101343, price43664, caps43664⟩
  · change moveTest 101344 = true ∧ _
    rw [target101344]
    exact ⟨move101344, price43672, caps43672⟩
  · change moveTest 101345 = true ∧ _
    rw [target101345]
    exact ⟨move101345, price43668, caps43668⟩

theorem checked906Local : Checked (Archive.basis 3 906) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row906.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 906 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal906
    (row906.sound (by decide) tags906 terminal906 replay906) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index906.hits (RankThreeLowData.stars 906) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index906.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 906 localChecks id ordered f high


#print axioms checked906Local

end Levine.RankThreeLowCharts.Chart906
