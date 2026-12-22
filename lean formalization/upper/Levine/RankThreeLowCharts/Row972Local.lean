import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0972

namespace Levine.RankThreeLowCharts.Chart972
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price43959 : RankThreeLowModel.test 43959 = true := by kernel_check_true

private theorem capChecks43959 :
    let q := RankThreeLowModel.row 43959
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43959 :
    let q := RankThreeLowModel.row 43959
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43959 x (List.mem_finRange x)

private theorem price43960 : RankThreeLowModel.test 43960 = true := by kernel_check_true

private theorem capChecks43960 :
    let q := RankThreeLowModel.row 43960
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43960 :
    let q := RankThreeLowModel.row 43960
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43960 x (List.mem_finRange x)

private theorem price43961 : RankThreeLowModel.test 43961 = true := by kernel_check_true

private theorem capChecks43961 :
    let q := RankThreeLowModel.row 43961
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43961 :
    let q := RankThreeLowModel.row 43961
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43961 x (List.mem_finRange x)
private theorem move101880 : moveTest 101880 = true := by kernel_check_true
private theorem target101880 : target (flat 101880) = 43961 := of_decide_eq_true (by kernel_check_true)
private theorem move101881 : moveTest 101881 = true := by kernel_check_true
private theorem target101881 : target (flat 101881) = 43959 := of_decide_eq_true (by kernel_check_true)
private theorem move101882 : moveTest 101882 = true := by kernel_check_true
private theorem target101882 : target (flat 101882) = 43961 := of_decide_eq_true (by kernel_check_true)
private theorem move101883 : moveTest 101883 = true := by kernel_check_true
private theorem target101883 : target (flat 101883) = 43959 := of_decide_eq_true (by kernel_check_true)
private theorem move101884 : moveTest 101884 = true := by kernel_check_true
private theorem target101884 : target (flat 101884) = 43960 := of_decide_eq_true (by kernel_check_true)
private theorem move101885 : moveTest 101885 = true := by kernel_check_true
private theorem target101885 : target (flat 101885) = 43960 := of_decide_eq_true (by kernel_check_true)
private theorem move101886 : moveTest 101886 = true := by kernel_check_true
private theorem target101886 : target (flat 101886) = 43961 := of_decide_eq_true (by kernel_check_true)
private theorem move101887 : moveTest 101887 = true := by kernel_check_true
private theorem target101887 : target (flat 101887) = 43959 := of_decide_eq_true (by kernel_check_true)
private theorem move101888 : moveTest 101888 = true := by kernel_check_true
private theorem target101888 : target (flat 101888) = 43961 := of_decide_eq_true (by kernel_check_true)
private theorem move101889 : moveTest 101889 = true := by kernel_check_true
private theorem target101889 : target (flat 101889) = 43959 := of_decide_eq_true (by kernel_check_true)
private theorem move101890 : moveTest 101890 = true := by kernel_check_true
private theorem target101890 : target (flat 101890) = 43960 := of_decide_eq_true (by kernel_check_true)
private theorem move101891 : moveTest 101891 = true := by kernel_check_true
private theorem target101891 : target (flat 101891) = 43960 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 972 0 = 101880 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 972 = 101892 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 972 id < 116067)
    (h : address 972 id < RankThreeLowData.upper 972) :
    moveTest (address 972 id) = true ∧
    let t := target (flat (address 972 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 972 id = address 972 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 101880 = true ∧ _
    rw [target101880]
    exact ⟨move101880, price43961, caps43961⟩
  · change moveTest 101881 = true ∧ _
    rw [target101881]
    exact ⟨move101881, price43959, caps43959⟩
  · change moveTest 101882 = true ∧ _
    rw [target101882]
    exact ⟨move101882, price43961, caps43961⟩
  · change moveTest 101883 = true ∧ _
    rw [target101883]
    exact ⟨move101883, price43959, caps43959⟩
  · change moveTest 101884 = true ∧ _
    rw [target101884]
    exact ⟨move101884, price43960, caps43960⟩
  · change moveTest 101885 = true ∧ _
    rw [target101885]
    exact ⟨move101885, price43960, caps43960⟩
  · change moveTest 101886 = true ∧ _
    rw [target101886]
    exact ⟨move101886, price43961, caps43961⟩
  · change moveTest 101887 = true ∧ _
    rw [target101887]
    exact ⟨move101887, price43959, caps43959⟩
  · change moveTest 101888 = true ∧ _
    rw [target101888]
    exact ⟨move101888, price43961, caps43961⟩
  · change moveTest 101889 = true ∧ _
    rw [target101889]
    exact ⟨move101889, price43959, caps43959⟩
  · change moveTest 101890 = true ∧ _
    rw [target101890]
    exact ⟨move101890, price43960, caps43960⟩
  · change moveTest 101891 = true ∧ _
    rw [target101891]
    exact ⟨move101891, price43960, caps43960⟩

theorem checked972Local : Checked (Archive.basis 3 972) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row972.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 972 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal972
    (row972.sound (by decide) tags972 terminal972 replay972) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index972.hits (RankThreeLowData.stars 972) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index972.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 972 localChecks id ordered f high


#print axioms checked972Local

end Levine.RankThreeLowCharts.Chart972
