import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1169

namespace Levine.RankThreeLowCharts.Chart1169
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price46663 : RankThreeLowModel.test 46663 = true := by kernel_check_true

private theorem capChecks46663 :
    let q := RankThreeLowModel.row 46663
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46663 :
    let q := RankThreeLowModel.row 46663
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46663 x (List.mem_finRange x)

private theorem price46664 : RankThreeLowModel.test 46664 = true := by kernel_check_true

private theorem capChecks46664 :
    let q := RankThreeLowModel.row 46664
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46664 :
    let q := RankThreeLowModel.row 46664
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46664 x (List.mem_finRange x)

private theorem price46665 : RankThreeLowModel.test 46665 = true := by kernel_check_true

private theorem capChecks46665 :
    let q := RankThreeLowModel.row 46665
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46665 :
    let q := RankThreeLowModel.row 46665
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46665 x (List.mem_finRange x)

private theorem price46666 : RankThreeLowModel.test 46666 = true := by kernel_check_true

private theorem capChecks46666 :
    let q := RankThreeLowModel.row 46666
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46666 :
    let q := RankThreeLowModel.row 46666
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46666 x (List.mem_finRange x)

private theorem price46667 : RankThreeLowModel.test 46667 = true := by kernel_check_true

private theorem capChecks46667 :
    let q := RankThreeLowModel.row 46667
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46667 :
    let q := RankThreeLowModel.row 46667
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46667 x (List.mem_finRange x)

private theorem price46668 : RankThreeLowModel.test 46668 = true := by kernel_check_true

private theorem capChecks46668 :
    let q := RankThreeLowModel.row 46668
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46668 :
    let q := RankThreeLowModel.row 46668
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46668 x (List.mem_finRange x)

private theorem price46669 : RankThreeLowModel.test 46669 = true := by kernel_check_true

private theorem capChecks46669 :
    let q := RankThreeLowModel.row 46669
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46669 :
    let q := RankThreeLowModel.row 46669
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46669 x (List.mem_finRange x)

private theorem price46670 : RankThreeLowModel.test 46670 = true := by kernel_check_true

private theorem capChecks46670 :
    let q := RankThreeLowModel.row 46670
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46670 :
    let q := RankThreeLowModel.row 46670
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46670 x (List.mem_finRange x)

private theorem price46671 : RankThreeLowModel.test 46671 = true := by kernel_check_true

private theorem capChecks46671 :
    let q := RankThreeLowModel.row 46671
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps46671 :
    let q := RankThreeLowModel.row 46671
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks46671 x (List.mem_finRange x)
private theorem move110252 : moveTest 110252 = true := by kernel_check_true
private theorem target110252 : target (flat 110252) = 46666 := of_decide_eq_true (by kernel_check_true)
private theorem move110253 : moveTest 110253 = true := by kernel_check_true
private theorem target110253 : target (flat 110253) = 46670 := of_decide_eq_true (by kernel_check_true)
private theorem move110254 : moveTest 110254 = true := by kernel_check_true
private theorem target110254 : target (flat 110254) = 46663 := of_decide_eq_true (by kernel_check_true)
private theorem move110255 : moveTest 110255 = true := by kernel_check_true
private theorem target110255 : target (flat 110255) = 46664 := of_decide_eq_true (by kernel_check_true)
private theorem move110256 : moveTest 110256 = true := by kernel_check_true
private theorem target110256 : target (flat 110256) = 46668 := of_decide_eq_true (by kernel_check_true)
private theorem move110257 : moveTest 110257 = true := by kernel_check_true
private theorem target110257 : target (flat 110257) = 46667 := of_decide_eq_true (by kernel_check_true)
private theorem move110258 : moveTest 110258 = true := by kernel_check_true
private theorem target110258 : target (flat 110258) = 46671 := of_decide_eq_true (by kernel_check_true)
private theorem move110259 : moveTest 110259 = true := by kernel_check_true
private theorem target110259 : target (flat 110259) = 46665 := of_decide_eq_true (by kernel_check_true)
private theorem move110260 : moveTest 110260 = true := by kernel_check_true
private theorem target110260 : target (flat 110260) = 46669 := of_decide_eq_true (by kernel_check_true)
private theorem move110261 : moveTest 110261 = true := by kernel_check_true
private theorem target110261 : target (flat 110261) = 46666 := of_decide_eq_true (by kernel_check_true)
private theorem move110262 : moveTest 110262 = true := by kernel_check_true
private theorem target110262 : target (flat 110262) = 46670 := of_decide_eq_true (by kernel_check_true)
private theorem move110263 : moveTest 110263 = true := by kernel_check_true
private theorem target110263 : target (flat 110263) = 46665 := of_decide_eq_true (by kernel_check_true)
private theorem move110264 : moveTest 110264 = true := by kernel_check_true
private theorem target110264 : target (flat 110264) = 46669 := of_decide_eq_true (by kernel_check_true)
private theorem move110265 : moveTest 110265 = true := by kernel_check_true
private theorem target110265 : target (flat 110265) = 46663 := of_decide_eq_true (by kernel_check_true)
private theorem move110266 : moveTest 110266 = true := by kernel_check_true
private theorem target110266 : target (flat 110266) = 46664 := of_decide_eq_true (by kernel_check_true)
private theorem move110267 : moveTest 110267 = true := by kernel_check_true
private theorem target110267 : target (flat 110267) = 46668 := of_decide_eq_true (by kernel_check_true)
private theorem move110268 : moveTest 110268 = true := by kernel_check_true
private theorem target110268 : target (flat 110268) = 46667 := of_decide_eq_true (by kernel_check_true)
private theorem move110269 : moveTest 110269 = true := by kernel_check_true
private theorem target110269 : target (flat 110269) = 46671 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1169 0 = 110252 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1169 = 110270 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1169 id < 116067)
    (h : address 1169 id < RankThreeLowData.upper 1169) :
    moveTest (address 1169 id) = true ∧
    let t := target (flat (address 1169 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1169 id = address 1169 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 110252 = true ∧ _
    rw [target110252]
    exact ⟨move110252, price46666, caps46666⟩
  · change moveTest 110253 = true ∧ _
    rw [target110253]
    exact ⟨move110253, price46670, caps46670⟩
  · change moveTest 110254 = true ∧ _
    rw [target110254]
    exact ⟨move110254, price46663, caps46663⟩
  · change moveTest 110255 = true ∧ _
    rw [target110255]
    exact ⟨move110255, price46664, caps46664⟩
  · change moveTest 110256 = true ∧ _
    rw [target110256]
    exact ⟨move110256, price46668, caps46668⟩
  · change moveTest 110257 = true ∧ _
    rw [target110257]
    exact ⟨move110257, price46667, caps46667⟩
  · change moveTest 110258 = true ∧ _
    rw [target110258]
    exact ⟨move110258, price46671, caps46671⟩
  · change moveTest 110259 = true ∧ _
    rw [target110259]
    exact ⟨move110259, price46665, caps46665⟩
  · change moveTest 110260 = true ∧ _
    rw [target110260]
    exact ⟨move110260, price46669, caps46669⟩
  · change moveTest 110261 = true ∧ _
    rw [target110261]
    exact ⟨move110261, price46666, caps46666⟩
  · change moveTest 110262 = true ∧ _
    rw [target110262]
    exact ⟨move110262, price46670, caps46670⟩
  · change moveTest 110263 = true ∧ _
    rw [target110263]
    exact ⟨move110263, price46665, caps46665⟩
  · change moveTest 110264 = true ∧ _
    rw [target110264]
    exact ⟨move110264, price46669, caps46669⟩
  · change moveTest 110265 = true ∧ _
    rw [target110265]
    exact ⟨move110265, price46663, caps46663⟩
  · change moveTest 110266 = true ∧ _
    rw [target110266]
    exact ⟨move110266, price46664, caps46664⟩
  · change moveTest 110267 = true ∧ _
    rw [target110267]
    exact ⟨move110267, price46668, caps46668⟩
  · change moveTest 110268 = true ∧ _
    rw [target110268]
    exact ⟨move110268, price46667, caps46667⟩
  · change moveTest 110269 = true ∧ _
    rw [target110269]
    exact ⟨move110269, price46671, caps46671⟩

theorem checked1169Local : Checked (Archive.basis 3 1169) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1169.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1169 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1169
    (row1169.sound (by decide) tags1169 terminal1169 replay1169) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1169.hits (RankThreeLowData.stars 1169) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1169.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1169 localChecks id ordered f high


#print axioms checked1169Local

end Levine.RankThreeLowCharts.Chart1169
