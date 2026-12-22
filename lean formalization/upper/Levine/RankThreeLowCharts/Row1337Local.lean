import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1337

namespace Levine.RankThreeLowCharts.Chart1337
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price49495 : RankThreeLowModel.test 49495 = true := by kernel_check_true

private theorem capChecks49495 :
    let q := RankThreeLowModel.row 49495
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps49495 :
    let q := RankThreeLowModel.row 49495
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks49495 x (List.mem_finRange x)

private theorem price49496 : RankThreeLowModel.test 49496 = true := by kernel_check_true

private theorem capChecks49496 :
    let q := RankThreeLowModel.row 49496
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps49496 :
    let q := RankThreeLowModel.row 49496
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks49496 x (List.mem_finRange x)

private theorem price49497 : RankThreeLowModel.test 49497 = true := by kernel_check_true

private theorem capChecks49497 :
    let q := RankThreeLowModel.row 49497
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps49497 :
    let q := RankThreeLowModel.row 49497
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks49497 x (List.mem_finRange x)
private theorem move113847 : moveTest 113847 = true := by kernel_check_true
private theorem target113847 : target (flat 113847) = 49496 := of_decide_eq_true (by kernel_check_true)
private theorem move113848 : moveTest 113848 = true := by kernel_check_true
private theorem target113848 : target (flat 113848) = 49495 := of_decide_eq_true (by kernel_check_true)
private theorem move113849 : moveTest 113849 = true := by kernel_check_true
private theorem target113849 : target (flat 113849) = 49497 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1337 0 = 113847 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1337 = 113850 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1337 id < 116067)
    (h : address 1337 id < RankThreeLowData.upper 1337) :
    moveTest (address 1337 id) = true ∧
    let t := target (flat (address 1337 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1337 id = address 1337 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl
  · change moveTest 113847 = true ∧ _
    rw [target113847]
    exact ⟨move113847, price49496, caps49496⟩
  · change moveTest 113848 = true ∧ _
    rw [target113848]
    exact ⟨move113848, price49495, caps49495⟩
  · change moveTest 113849 = true ∧ _
    rw [target113849]
    exact ⟨move113849, price49497, caps49497⟩

theorem checked1337Local : Checked (Archive.basis 3 1337) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1337.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1337 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1337
    (row1337.sound (by decide) tags1337 terminal1337 replay1337) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1337.hits (RankThreeLowData.stars 1337) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1337.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1337 localChecks id ordered f high


#print axioms checked1337Local

end Levine.RankThreeLowCharts.Chart1337
