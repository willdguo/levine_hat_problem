import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1326

namespace Levine.RankThreeLowCharts.Chart1326
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price49344 : RankThreeLowModel.test 49344 = true := by kernel_check_true

private theorem capChecks49344 :
    let q := RankThreeLowModel.row 49344
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps49344 :
    let q := RankThreeLowModel.row 49344
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks49344 x (List.mem_finRange x)

private theorem price49345 : RankThreeLowModel.test 49345 = true := by kernel_check_true

private theorem capChecks49345 :
    let q := RankThreeLowModel.row 49345
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps49345 :
    let q := RankThreeLowModel.row 49345
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks49345 x (List.mem_finRange x)
private theorem move113696 : moveTest 113696 = true := by kernel_check_true
private theorem target113696 : target (flat 113696) = 49344 := of_decide_eq_true (by kernel_check_true)
private theorem move113697 : moveTest 113697 = true := by kernel_check_true
private theorem target113697 : target (flat 113697) = 49345 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1326 0 = 113696 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1326 = 113698 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1326 id < 116067)
    (h : address 1326 id < RankThreeLowData.upper 1326) :
    moveTest (address 1326 id) = true ∧
    let t := target (flat (address 1326 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1326 id = address 1326 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl
  · change moveTest 113696 = true ∧ _
    rw [target113696]
    exact ⟨move113696, price49344, caps49344⟩
  · change moveTest 113697 = true ∧ _
    rw [target113697]
    exact ⟨move113697, price49345, caps49345⟩

theorem checked1326Local : Checked (Archive.basis 3 1326) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1326.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1326 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1326
    (row1326.sound (by decide) tags1326 terminal1326 replay1326) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1326.hits (RankThreeLowData.stars 1326) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1326.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1326 localChecks id ordered f high


#print axioms checked1326Local

end Levine.RankThreeLowCharts.Chart1326
