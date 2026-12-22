import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1040

namespace Levine.RankThreeLowCharts.Chart1040
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price45357 : RankThreeLowModel.test 45357 = true := by kernel_check_true

private theorem capChecks45357 :
    let q := RankThreeLowModel.row 45357
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45357 :
    let q := RankThreeLowModel.row 45357
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45357 x (List.mem_finRange x)

private theorem price45358 : RankThreeLowModel.test 45358 = true := by kernel_check_true

private theorem capChecks45358 :
    let q := RankThreeLowModel.row 45358
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45358 :
    let q := RankThreeLowModel.row 45358
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45358 x (List.mem_finRange x)

private theorem price45359 : RankThreeLowModel.test 45359 = true := by kernel_check_true

private theorem capChecks45359 :
    let q := RankThreeLowModel.row 45359
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45359 :
    let q := RankThreeLowModel.row 45359
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45359 x (List.mem_finRange x)

private theorem price45360 : RankThreeLowModel.test 45360 = true := by kernel_check_true

private theorem capChecks45360 :
    let q := RankThreeLowModel.row 45360
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45360 :
    let q := RankThreeLowModel.row 45360
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45360 x (List.mem_finRange x)

private theorem price45361 : RankThreeLowModel.test 45361 = true := by kernel_check_true

private theorem capChecks45361 :
    let q := RankThreeLowModel.row 45361
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45361 :
    let q := RankThreeLowModel.row 45361
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45361 x (List.mem_finRange x)
private theorem move107003 : moveTest 107003 = true := by kernel_check_true
private theorem target107003 : target (flat 107003) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107004 : moveTest 107004 = true := by kernel_check_true
private theorem target107004 : target (flat 107004) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107005 : moveTest 107005 = true := by kernel_check_true
private theorem target107005 : target (flat 107005) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107006 : moveTest 107006 = true := by kernel_check_true
private theorem target107006 : target (flat 107006) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107007 : moveTest 107007 = true := by kernel_check_true
private theorem target107007 : target (flat 107007) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107008 : moveTest 107008 = true := by kernel_check_true
private theorem target107008 : target (flat 107008) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107009 : moveTest 107009 = true := by kernel_check_true
private theorem target107009 : target (flat 107009) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107010 : moveTest 107010 = true := by kernel_check_true
private theorem target107010 : target (flat 107010) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107011 : moveTest 107011 = true := by kernel_check_true
private theorem target107011 : target (flat 107011) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107012 : moveTest 107012 = true := by kernel_check_true
private theorem target107012 : target (flat 107012) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107013 : moveTest 107013 = true := by kernel_check_true
private theorem target107013 : target (flat 107013) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107014 : moveTest 107014 = true := by kernel_check_true
private theorem target107014 : target (flat 107014) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107015 : moveTest 107015 = true := by kernel_check_true
private theorem target107015 : target (flat 107015) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107016 : moveTest 107016 = true := by kernel_check_true
private theorem target107016 : target (flat 107016) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107017 : moveTest 107017 = true := by kernel_check_true
private theorem target107017 : target (flat 107017) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107018 : moveTest 107018 = true := by kernel_check_true
private theorem target107018 : target (flat 107018) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107019 : moveTest 107019 = true := by kernel_check_true
private theorem target107019 : target (flat 107019) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107020 : moveTest 107020 = true := by kernel_check_true
private theorem target107020 : target (flat 107020) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107021 : moveTest 107021 = true := by kernel_check_true
private theorem target107021 : target (flat 107021) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107022 : moveTest 107022 = true := by kernel_check_true
private theorem target107022 : target (flat 107022) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107023 : moveTest 107023 = true := by kernel_check_true
private theorem target107023 : target (flat 107023) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107024 : moveTest 107024 = true := by kernel_check_true
private theorem target107024 : target (flat 107024) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107025 : moveTest 107025 = true := by kernel_check_true
private theorem target107025 : target (flat 107025) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107026 : moveTest 107026 = true := by kernel_check_true
private theorem target107026 : target (flat 107026) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107027 : moveTest 107027 = true := by kernel_check_true
private theorem target107027 : target (flat 107027) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107028 : moveTest 107028 = true := by kernel_check_true
private theorem target107028 : target (flat 107028) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107029 : moveTest 107029 = true := by kernel_check_true
private theorem target107029 : target (flat 107029) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107030 : moveTest 107030 = true := by kernel_check_true
private theorem target107030 : target (flat 107030) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107031 : moveTest 107031 = true := by kernel_check_true
private theorem target107031 : target (flat 107031) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107032 : moveTest 107032 = true := by kernel_check_true
private theorem target107032 : target (flat 107032) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107033 : moveTest 107033 = true := by kernel_check_true
private theorem target107033 : target (flat 107033) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107034 : moveTest 107034 = true := by kernel_check_true
private theorem target107034 : target (flat 107034) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107035 : moveTest 107035 = true := by kernel_check_true
private theorem target107035 : target (flat 107035) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107036 : moveTest 107036 = true := by kernel_check_true
private theorem target107036 : target (flat 107036) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107037 : moveTest 107037 = true := by kernel_check_true
private theorem target107037 : target (flat 107037) = 45360 := of_decide_eq_true (by kernel_check_true)
private theorem move107038 : moveTest 107038 = true := by kernel_check_true
private theorem target107038 : target (flat 107038) = 45359 := of_decide_eq_true (by kernel_check_true)
private theorem move107039 : moveTest 107039 = true := by kernel_check_true
private theorem target107039 : target (flat 107039) = 45361 := of_decide_eq_true (by kernel_check_true)
private theorem move107040 : moveTest 107040 = true := by kernel_check_true
private theorem target107040 : target (flat 107040) = 45358 := of_decide_eq_true (by kernel_check_true)
private theorem move107041 : moveTest 107041 = true := by kernel_check_true
private theorem target107041 : target (flat 107041) = 45357 := of_decide_eq_true (by kernel_check_true)
private theorem move107042 : moveTest 107042 = true := by kernel_check_true
private theorem target107042 : target (flat 107042) = 45360 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1040 0 = 107003 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1040 = 107043 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1040 id < 116067)
    (h : address 1040 id < RankThreeLowData.upper 1040) :
    moveTest (address 1040 id) = true ∧
    let t := target (flat (address 1040 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1040 id = address 1040 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 107003 = true ∧ _
    rw [target107003]
    exact ⟨move107003, price45361, caps45361⟩
  · change moveTest 107004 = true ∧ _
    rw [target107004]
    exact ⟨move107004, price45359, caps45359⟩
  · change moveTest 107005 = true ∧ _
    rw [target107005]
    exact ⟨move107005, price45358, caps45358⟩
  · change moveTest 107006 = true ∧ _
    rw [target107006]
    exact ⟨move107006, price45357, caps45357⟩
  · change moveTest 107007 = true ∧ _
    rw [target107007]
    exact ⟨move107007, price45360, caps45360⟩
  · change moveTest 107008 = true ∧ _
    rw [target107008]
    exact ⟨move107008, price45359, caps45359⟩
  · change moveTest 107009 = true ∧ _
    rw [target107009]
    exact ⟨move107009, price45361, caps45361⟩
  · change moveTest 107010 = true ∧ _
    rw [target107010]
    exact ⟨move107010, price45358, caps45358⟩
  · change moveTest 107011 = true ∧ _
    rw [target107011]
    exact ⟨move107011, price45357, caps45357⟩
  · change moveTest 107012 = true ∧ _
    rw [target107012]
    exact ⟨move107012, price45360, caps45360⟩
  · change moveTest 107013 = true ∧ _
    rw [target107013]
    exact ⟨move107013, price45361, caps45361⟩
  · change moveTest 107014 = true ∧ _
    rw [target107014]
    exact ⟨move107014, price45359, caps45359⟩
  · change moveTest 107015 = true ∧ _
    rw [target107015]
    exact ⟨move107015, price45358, caps45358⟩
  · change moveTest 107016 = true ∧ _
    rw [target107016]
    exact ⟨move107016, price45357, caps45357⟩
  · change moveTest 107017 = true ∧ _
    rw [target107017]
    exact ⟨move107017, price45360, caps45360⟩
  · change moveTest 107018 = true ∧ _
    rw [target107018]
    exact ⟨move107018, price45359, caps45359⟩
  · change moveTest 107019 = true ∧ _
    rw [target107019]
    exact ⟨move107019, price45361, caps45361⟩
  · change moveTest 107020 = true ∧ _
    rw [target107020]
    exact ⟨move107020, price45358, caps45358⟩
  · change moveTest 107021 = true ∧ _
    rw [target107021]
    exact ⟨move107021, price45357, caps45357⟩
  · change moveTest 107022 = true ∧ _
    rw [target107022]
    exact ⟨move107022, price45360, caps45360⟩
  · change moveTest 107023 = true ∧ _
    rw [target107023]
    exact ⟨move107023, price45361, caps45361⟩
  · change moveTest 107024 = true ∧ _
    rw [target107024]
    exact ⟨move107024, price45359, caps45359⟩
  · change moveTest 107025 = true ∧ _
    rw [target107025]
    exact ⟨move107025, price45358, caps45358⟩
  · change moveTest 107026 = true ∧ _
    rw [target107026]
    exact ⟨move107026, price45357, caps45357⟩
  · change moveTest 107027 = true ∧ _
    rw [target107027]
    exact ⟨move107027, price45360, caps45360⟩
  · change moveTest 107028 = true ∧ _
    rw [target107028]
    exact ⟨move107028, price45359, caps45359⟩
  · change moveTest 107029 = true ∧ _
    rw [target107029]
    exact ⟨move107029, price45361, caps45361⟩
  · change moveTest 107030 = true ∧ _
    rw [target107030]
    exact ⟨move107030, price45358, caps45358⟩
  · change moveTest 107031 = true ∧ _
    rw [target107031]
    exact ⟨move107031, price45357, caps45357⟩
  · change moveTest 107032 = true ∧ _
    rw [target107032]
    exact ⟨move107032, price45360, caps45360⟩
  · change moveTest 107033 = true ∧ _
    rw [target107033]
    exact ⟨move107033, price45361, caps45361⟩
  · change moveTest 107034 = true ∧ _
    rw [target107034]
    exact ⟨move107034, price45359, caps45359⟩
  · change moveTest 107035 = true ∧ _
    rw [target107035]
    exact ⟨move107035, price45358, caps45358⟩
  · change moveTest 107036 = true ∧ _
    rw [target107036]
    exact ⟨move107036, price45357, caps45357⟩
  · change moveTest 107037 = true ∧ _
    rw [target107037]
    exact ⟨move107037, price45360, caps45360⟩
  · change moveTest 107038 = true ∧ _
    rw [target107038]
    exact ⟨move107038, price45359, caps45359⟩
  · change moveTest 107039 = true ∧ _
    rw [target107039]
    exact ⟨move107039, price45361, caps45361⟩
  · change moveTest 107040 = true ∧ _
    rw [target107040]
    exact ⟨move107040, price45358, caps45358⟩
  · change moveTest 107041 = true ∧ _
    rw [target107041]
    exact ⟨move107041, price45357, caps45357⟩
  · change moveTest 107042 = true ∧ _
    rw [target107042]
    exact ⟨move107042, price45360, caps45360⟩

theorem checked1040Local : Checked (Archive.basis 3 1040) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1040.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1040 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1040
    (row1040.sound (by decide) tags1040 terminal1040 replay1040) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1040.hits (RankThreeLowData.stars 1040) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1040.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1040 localChecks id ordered f high


#print axioms checked1040Local

end Levine.RankThreeLowCharts.Chart1040
