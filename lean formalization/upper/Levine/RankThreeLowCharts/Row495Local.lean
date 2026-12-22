import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0495

namespace Levine.RankThreeLowCharts.Chart495
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price30138 : RankThreeLowModel.test 30138 = true := by kernel_check_true

private theorem capChecks30138 :
    let q := RankThreeLowModel.row 30138
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30138 :
    let q := RankThreeLowModel.row 30138
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30138 x (List.mem_finRange x)

private theorem price30139 : RankThreeLowModel.test 30139 = true := by kernel_check_true

private theorem capChecks30139 :
    let q := RankThreeLowModel.row 30139
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30139 :
    let q := RankThreeLowModel.row 30139
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30139 x (List.mem_finRange x)

private theorem price30140 : RankThreeLowModel.test 30140 = true := by kernel_check_true

private theorem capChecks30140 :
    let q := RankThreeLowModel.row 30140
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30140 :
    let q := RankThreeLowModel.row 30140
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30140 x (List.mem_finRange x)

private theorem price30141 : RankThreeLowModel.test 30141 = true := by kernel_check_true

private theorem capChecks30141 :
    let q := RankThreeLowModel.row 30141
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30141 :
    let q := RankThreeLowModel.row 30141
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30141 x (List.mem_finRange x)

private theorem price30142 : RankThreeLowModel.test 30142 = true := by kernel_check_true

private theorem capChecks30142 :
    let q := RankThreeLowModel.row 30142
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30142 :
    let q := RankThreeLowModel.row 30142
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30142 x (List.mem_finRange x)

private theorem price30143 : RankThreeLowModel.test 30143 = true := by kernel_check_true

private theorem capChecks30143 :
    let q := RankThreeLowModel.row 30143
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30143 :
    let q := RankThreeLowModel.row 30143
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30143 x (List.mem_finRange x)

private theorem price30144 : RankThreeLowModel.test 30144 = true := by kernel_check_true

private theorem capChecks30144 :
    let q := RankThreeLowModel.row 30144
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30144 :
    let q := RankThreeLowModel.row 30144
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30144 x (List.mem_finRange x)

private theorem price30145 : RankThreeLowModel.test 30145 = true := by kernel_check_true

private theorem capChecks30145 :
    let q := RankThreeLowModel.row 30145
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30145 :
    let q := RankThreeLowModel.row 30145
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30145 x (List.mem_finRange x)

private theorem price30146 : RankThreeLowModel.test 30146 = true := by kernel_check_true

private theorem capChecks30146 :
    let q := RankThreeLowModel.row 30146
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30146 :
    let q := RankThreeLowModel.row 30146
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30146 x (List.mem_finRange x)

private theorem price30147 : RankThreeLowModel.test 30147 = true := by kernel_check_true

private theorem capChecks30147 :
    let q := RankThreeLowModel.row 30147
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30147 :
    let q := RankThreeLowModel.row 30147
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30147 x (List.mem_finRange x)

private theorem price30148 : RankThreeLowModel.test 30148 = true := by kernel_check_true

private theorem capChecks30148 :
    let q := RankThreeLowModel.row 30148
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30148 :
    let q := RankThreeLowModel.row 30148
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30148 x (List.mem_finRange x)

private theorem price30149 : RankThreeLowModel.test 30149 = true := by kernel_check_true

private theorem capChecks30149 :
    let q := RankThreeLowModel.row 30149
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30149 :
    let q := RankThreeLowModel.row 30149
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30149 x (List.mem_finRange x)

private theorem price30150 : RankThreeLowModel.test 30150 = true := by kernel_check_true

private theorem capChecks30150 :
    let q := RankThreeLowModel.row 30150
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30150 :
    let q := RankThreeLowModel.row 30150
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30150 x (List.mem_finRange x)

private theorem price30151 : RankThreeLowModel.test 30151 = true := by kernel_check_true

private theorem capChecks30151 :
    let q := RankThreeLowModel.row 30151
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30151 :
    let q := RankThreeLowModel.row 30151
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30151 x (List.mem_finRange x)
private theorem move78794 : moveTest 78794 = true := by kernel_check_true
private theorem target78794 : target (flat 78794) = 30144 := of_decide_eq_true (by kernel_check_true)
private theorem move78795 : moveTest 78795 = true := by kernel_check_true
private theorem target78795 : target (flat 78795) = 30145 := of_decide_eq_true (by kernel_check_true)
private theorem move78796 : moveTest 78796 = true := by kernel_check_true
private theorem target78796 : target (flat 78796) = 30151 := of_decide_eq_true (by kernel_check_true)
private theorem move78797 : moveTest 78797 = true := by kernel_check_true
private theorem target78797 : target (flat 78797) = 30142 := of_decide_eq_true (by kernel_check_true)
private theorem move78798 : moveTest 78798 = true := by kernel_check_true
private theorem target78798 : target (flat 78798) = 30149 := of_decide_eq_true (by kernel_check_true)
private theorem move78799 : moveTest 78799 = true := by kernel_check_true
private theorem target78799 : target (flat 78799) = 30143 := of_decide_eq_true (by kernel_check_true)
private theorem move78800 : moveTest 78800 = true := by kernel_check_true
private theorem target78800 : target (flat 78800) = 30150 := of_decide_eq_true (by kernel_check_true)
private theorem move78801 : moveTest 78801 = true := by kernel_check_true
private theorem target78801 : target (flat 78801) = 30140 := of_decide_eq_true (by kernel_check_true)
private theorem move78802 : moveTest 78802 = true := by kernel_check_true
private theorem target78802 : target (flat 78802) = 30141 := of_decide_eq_true (by kernel_check_true)
private theorem move78803 : moveTest 78803 = true := by kernel_check_true
private theorem target78803 : target (flat 78803) = 30147 := of_decide_eq_true (by kernel_check_true)
private theorem move78804 : moveTest 78804 = true := by kernel_check_true
private theorem target78804 : target (flat 78804) = 30148 := of_decide_eq_true (by kernel_check_true)
private theorem move78805 : moveTest 78805 = true := by kernel_check_true
private theorem target78805 : target (flat 78805) = 30138 := of_decide_eq_true (by kernel_check_true)
private theorem move78806 : moveTest 78806 = true := by kernel_check_true
private theorem target78806 : target (flat 78806) = 30146 := of_decide_eq_true (by kernel_check_true)
private theorem move78807 : moveTest 78807 = true := by kernel_check_true
private theorem target78807 : target (flat 78807) = 30139 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 495 0 = 78794 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 495 = 78808 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 495 id < 116067)
    (h : address 495 id < RankThreeLowData.upper 495) :
    moveTest (address 495 id) = true ∧
    let t := target (flat (address 495 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 495 id = address 495 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 78794 = true ∧ _
    rw [target78794]
    exact ⟨move78794, price30144, caps30144⟩
  · change moveTest 78795 = true ∧ _
    rw [target78795]
    exact ⟨move78795, price30145, caps30145⟩
  · change moveTest 78796 = true ∧ _
    rw [target78796]
    exact ⟨move78796, price30151, caps30151⟩
  · change moveTest 78797 = true ∧ _
    rw [target78797]
    exact ⟨move78797, price30142, caps30142⟩
  · change moveTest 78798 = true ∧ _
    rw [target78798]
    exact ⟨move78798, price30149, caps30149⟩
  · change moveTest 78799 = true ∧ _
    rw [target78799]
    exact ⟨move78799, price30143, caps30143⟩
  · change moveTest 78800 = true ∧ _
    rw [target78800]
    exact ⟨move78800, price30150, caps30150⟩
  · change moveTest 78801 = true ∧ _
    rw [target78801]
    exact ⟨move78801, price30140, caps30140⟩
  · change moveTest 78802 = true ∧ _
    rw [target78802]
    exact ⟨move78802, price30141, caps30141⟩
  · change moveTest 78803 = true ∧ _
    rw [target78803]
    exact ⟨move78803, price30147, caps30147⟩
  · change moveTest 78804 = true ∧ _
    rw [target78804]
    exact ⟨move78804, price30148, caps30148⟩
  · change moveTest 78805 = true ∧ _
    rw [target78805]
    exact ⟨move78805, price30138, caps30138⟩
  · change moveTest 78806 = true ∧ _
    rw [target78806]
    exact ⟨move78806, price30146, caps30146⟩
  · change moveTest 78807 = true ∧ _
    rw [target78807]
    exact ⟨move78807, price30139, caps30139⟩

theorem checked495Local : Checked (Archive.basis 3 495) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row495.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 495 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal495
    (row495.sound (by decide) tags495 terminal495 replay495) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index495.hits (RankThreeLowData.stars 495) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index495.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 495 localChecks id ordered f high


#print axioms checked495Local

end Levine.RankThreeLowCharts.Chart495
