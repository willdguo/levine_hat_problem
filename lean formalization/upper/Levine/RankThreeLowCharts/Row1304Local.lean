import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1304

namespace Levine.RankThreeLowCharts.Chart1304
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price48837 : RankThreeLowModel.test 48837 = true := by kernel_check_true

private theorem capChecks48837 :
    let q := RankThreeLowModel.row 48837
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48837 :
    let q := RankThreeLowModel.row 48837
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48837 x (List.mem_finRange x)

private theorem price48838 : RankThreeLowModel.test 48838 = true := by kernel_check_true

private theorem capChecks48838 :
    let q := RankThreeLowModel.row 48838
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48838 :
    let q := RankThreeLowModel.row 48838
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48838 x (List.mem_finRange x)

private theorem price48839 : RankThreeLowModel.test 48839 = true := by kernel_check_true

private theorem capChecks48839 :
    let q := RankThreeLowModel.row 48839
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48839 :
    let q := RankThreeLowModel.row 48839
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48839 x (List.mem_finRange x)

private theorem price48840 : RankThreeLowModel.test 48840 = true := by kernel_check_true

private theorem capChecks48840 :
    let q := RankThreeLowModel.row 48840
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48840 :
    let q := RankThreeLowModel.row 48840
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48840 x (List.mem_finRange x)

private theorem price48841 : RankThreeLowModel.test 48841 = true := by kernel_check_true

private theorem capChecks48841 :
    let q := RankThreeLowModel.row 48841
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48841 :
    let q := RankThreeLowModel.row 48841
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48841 x (List.mem_finRange x)

private theorem price48842 : RankThreeLowModel.test 48842 = true := by kernel_check_true

private theorem capChecks48842 :
    let q := RankThreeLowModel.row 48842
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48842 :
    let q := RankThreeLowModel.row 48842
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48842 x (List.mem_finRange x)

private theorem price48843 : RankThreeLowModel.test 48843 = true := by kernel_check_true

private theorem capChecks48843 :
    let q := RankThreeLowModel.row 48843
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48843 :
    let q := RankThreeLowModel.row 48843
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48843 x (List.mem_finRange x)

private theorem price48844 : RankThreeLowModel.test 48844 = true := by kernel_check_true

private theorem capChecks48844 :
    let q := RankThreeLowModel.row 48844
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps48844 :
    let q := RankThreeLowModel.row 48844
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks48844 x (List.mem_finRange x)
private theorem move113021 : moveTest 113021 = true := by kernel_check_true
private theorem target113021 : target (flat 113021) = 48844 := of_decide_eq_true (by kernel_check_true)
private theorem move113022 : moveTest 113022 = true := by kernel_check_true
private theorem target113022 : target (flat 113022) = 48838 := of_decide_eq_true (by kernel_check_true)
private theorem move113023 : moveTest 113023 = true := by kernel_check_true
private theorem target113023 : target (flat 113023) = 48838 := of_decide_eq_true (by kernel_check_true)
private theorem move113024 : moveTest 113024 = true := by kernel_check_true
private theorem target113024 : target (flat 113024) = 48837 := of_decide_eq_true (by kernel_check_true)
private theorem move113025 : moveTest 113025 = true := by kernel_check_true
private theorem target113025 : target (flat 113025) = 48840 := of_decide_eq_true (by kernel_check_true)
private theorem move113026 : moveTest 113026 = true := by kernel_check_true
private theorem target113026 : target (flat 113026) = 48839 := of_decide_eq_true (by kernel_check_true)
private theorem move113027 : moveTest 113027 = true := by kernel_check_true
private theorem target113027 : target (flat 113027) = 48839 := of_decide_eq_true (by kernel_check_true)
private theorem move113028 : moveTest 113028 = true := by kernel_check_true
private theorem target113028 : target (flat 113028) = 48839 := of_decide_eq_true (by kernel_check_true)
private theorem move113029 : moveTest 113029 = true := by kernel_check_true
private theorem target113029 : target (flat 113029) = 48837 := of_decide_eq_true (by kernel_check_true)
private theorem move113030 : moveTest 113030 = true := by kernel_check_true
private theorem target113030 : target (flat 113030) = 48840 := of_decide_eq_true (by kernel_check_true)
private theorem move113031 : moveTest 113031 = true := by kernel_check_true
private theorem target113031 : target (flat 113031) = 48838 := of_decide_eq_true (by kernel_check_true)
private theorem move113032 : moveTest 113032 = true := by kernel_check_true
private theorem target113032 : target (flat 113032) = 48838 := of_decide_eq_true (by kernel_check_true)
private theorem move113033 : moveTest 113033 = true := by kernel_check_true
private theorem target113033 : target (flat 113033) = 48840 := of_decide_eq_true (by kernel_check_true)
private theorem move113034 : moveTest 113034 = true := by kernel_check_true
private theorem target113034 : target (flat 113034) = 48837 := of_decide_eq_true (by kernel_check_true)
private theorem move113035 : moveTest 113035 = true := by kernel_check_true
private theorem target113035 : target (flat 113035) = 48839 := of_decide_eq_true (by kernel_check_true)
private theorem move113036 : moveTest 113036 = true := by kernel_check_true
private theorem target113036 : target (flat 113036) = 48840 := of_decide_eq_true (by kernel_check_true)
private theorem move113037 : moveTest 113037 = true := by kernel_check_true
private theorem target113037 : target (flat 113037) = 48837 := of_decide_eq_true (by kernel_check_true)
private theorem move113038 : moveTest 113038 = true := by kernel_check_true
private theorem target113038 : target (flat 113038) = 48841 := of_decide_eq_true (by kernel_check_true)
private theorem move113039 : moveTest 113039 = true := by kernel_check_true
private theorem target113039 : target (flat 113039) = 48843 := of_decide_eq_true (by kernel_check_true)
private theorem move113040 : moveTest 113040 = true := by kernel_check_true
private theorem target113040 : target (flat 113040) = 48842 := of_decide_eq_true (by kernel_check_true)
private theorem move113041 : moveTest 113041 = true := by kernel_check_true
private theorem target113041 : target (flat 113041) = 48842 := of_decide_eq_true (by kernel_check_true)
private theorem move113042 : moveTest 113042 = true := by kernel_check_true
private theorem target113042 : target (flat 113042) = 48841 := of_decide_eq_true (by kernel_check_true)
private theorem move113043 : moveTest 113043 = true := by kernel_check_true
private theorem target113043 : target (flat 113043) = 48843 := of_decide_eq_true (by kernel_check_true)
private theorem move113044 : moveTest 113044 = true := by kernel_check_true
private theorem target113044 : target (flat 113044) = 48844 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1304 0 = 113021 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1304 = 113045 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1304 id < 116067)
    (h : address 1304 id < RankThreeLowData.upper 1304) :
    moveTest (address 1304 id) = true ∧
    let t := target (flat (address 1304 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1304 id = address 1304 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 113021 = true ∧ _
    rw [target113021]
    exact ⟨move113021, price48844, caps48844⟩
  · change moveTest 113022 = true ∧ _
    rw [target113022]
    exact ⟨move113022, price48838, caps48838⟩
  · change moveTest 113023 = true ∧ _
    rw [target113023]
    exact ⟨move113023, price48838, caps48838⟩
  · change moveTest 113024 = true ∧ _
    rw [target113024]
    exact ⟨move113024, price48837, caps48837⟩
  · change moveTest 113025 = true ∧ _
    rw [target113025]
    exact ⟨move113025, price48840, caps48840⟩
  · change moveTest 113026 = true ∧ _
    rw [target113026]
    exact ⟨move113026, price48839, caps48839⟩
  · change moveTest 113027 = true ∧ _
    rw [target113027]
    exact ⟨move113027, price48839, caps48839⟩
  · change moveTest 113028 = true ∧ _
    rw [target113028]
    exact ⟨move113028, price48839, caps48839⟩
  · change moveTest 113029 = true ∧ _
    rw [target113029]
    exact ⟨move113029, price48837, caps48837⟩
  · change moveTest 113030 = true ∧ _
    rw [target113030]
    exact ⟨move113030, price48840, caps48840⟩
  · change moveTest 113031 = true ∧ _
    rw [target113031]
    exact ⟨move113031, price48838, caps48838⟩
  · change moveTest 113032 = true ∧ _
    rw [target113032]
    exact ⟨move113032, price48838, caps48838⟩
  · change moveTest 113033 = true ∧ _
    rw [target113033]
    exact ⟨move113033, price48840, caps48840⟩
  · change moveTest 113034 = true ∧ _
    rw [target113034]
    exact ⟨move113034, price48837, caps48837⟩
  · change moveTest 113035 = true ∧ _
    rw [target113035]
    exact ⟨move113035, price48839, caps48839⟩
  · change moveTest 113036 = true ∧ _
    rw [target113036]
    exact ⟨move113036, price48840, caps48840⟩
  · change moveTest 113037 = true ∧ _
    rw [target113037]
    exact ⟨move113037, price48837, caps48837⟩
  · change moveTest 113038 = true ∧ _
    rw [target113038]
    exact ⟨move113038, price48841, caps48841⟩
  · change moveTest 113039 = true ∧ _
    rw [target113039]
    exact ⟨move113039, price48843, caps48843⟩
  · change moveTest 113040 = true ∧ _
    rw [target113040]
    exact ⟨move113040, price48842, caps48842⟩
  · change moveTest 113041 = true ∧ _
    rw [target113041]
    exact ⟨move113041, price48842, caps48842⟩
  · change moveTest 113042 = true ∧ _
    rw [target113042]
    exact ⟨move113042, price48841, caps48841⟩
  · change moveTest 113043 = true ∧ _
    rw [target113043]
    exact ⟨move113043, price48843, caps48843⟩
  · change moveTest 113044 = true ∧ _
    rw [target113044]
    exact ⟨move113044, price48844, caps48844⟩

theorem checked1304Local : Checked (Archive.basis 3 1304) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1304.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1304 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1304
    (row1304.sound (by decide) tags1304 terminal1304 replay1304) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1304.hits (RankThreeLowData.stars 1304) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1304.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1304 localChecks id ordered f high


#print axioms checked1304Local

end Levine.RankThreeLowCharts.Chart1304
