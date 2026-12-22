import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0301

namespace Levine.RankThreeLowCharts.Chart301
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price19291 : RankThreeLowModel.test 19291 = true := by kernel_check_true

private theorem capChecks19291 :
    let q := RankThreeLowModel.row 19291
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19291 :
    let q := RankThreeLowModel.row 19291
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19291 x (List.mem_finRange x)

private theorem price19292 : RankThreeLowModel.test 19292 = true := by kernel_check_true

private theorem capChecks19292 :
    let q := RankThreeLowModel.row 19292
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19292 :
    let q := RankThreeLowModel.row 19292
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19292 x (List.mem_finRange x)

private theorem price19293 : RankThreeLowModel.test 19293 = true := by kernel_check_true

private theorem capChecks19293 :
    let q := RankThreeLowModel.row 19293
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19293 :
    let q := RankThreeLowModel.row 19293
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19293 x (List.mem_finRange x)

private theorem price19294 : RankThreeLowModel.test 19294 = true := by kernel_check_true

private theorem capChecks19294 :
    let q := RankThreeLowModel.row 19294
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19294 :
    let q := RankThreeLowModel.row 19294
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19294 x (List.mem_finRange x)

private theorem price19295 : RankThreeLowModel.test 19295 = true := by kernel_check_true

private theorem capChecks19295 :
    let q := RankThreeLowModel.row 19295
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19295 :
    let q := RankThreeLowModel.row 19295
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19295 x (List.mem_finRange x)

private theorem price19296 : RankThreeLowModel.test 19296 = true := by kernel_check_true

private theorem capChecks19296 :
    let q := RankThreeLowModel.row 19296
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19296 :
    let q := RankThreeLowModel.row 19296
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19296 x (List.mem_finRange x)

private theorem price19297 : RankThreeLowModel.test 19297 = true := by kernel_check_true

private theorem capChecks19297 :
    let q := RankThreeLowModel.row 19297
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19297 :
    let q := RankThreeLowModel.row 19297
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19297 x (List.mem_finRange x)

private theorem price19298 : RankThreeLowModel.test 19298 = true := by kernel_check_true

private theorem capChecks19298 :
    let q := RankThreeLowModel.row 19298
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps19298 :
    let q := RankThreeLowModel.row 19298
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks19298 x (List.mem_finRange x)
private theorem move58914 : moveTest 58914 = true := by kernel_check_true
private theorem target58914 : target (flat 58914) = 19291 := of_decide_eq_true (by kernel_check_true)
private theorem move58915 : moveTest 58915 = true := by kernel_check_true
private theorem target58915 : target (flat 58915) = 19293 := of_decide_eq_true (by kernel_check_true)
private theorem move58916 : moveTest 58916 = true := by kernel_check_true
private theorem target58916 : target (flat 58916) = 19294 := of_decide_eq_true (by kernel_check_true)
private theorem move58917 : moveTest 58917 = true := by kernel_check_true
private theorem target58917 : target (flat 58917) = 19296 := of_decide_eq_true (by kernel_check_true)
private theorem move58918 : moveTest 58918 = true := by kernel_check_true
private theorem target58918 : target (flat 58918) = 19293 := of_decide_eq_true (by kernel_check_true)
private theorem move58919 : moveTest 58919 = true := by kernel_check_true
private theorem target58919 : target (flat 58919) = 19291 := of_decide_eq_true (by kernel_check_true)
private theorem move58920 : moveTest 58920 = true := by kernel_check_true
private theorem target58920 : target (flat 58920) = 19292 := of_decide_eq_true (by kernel_check_true)
private theorem move58921 : moveTest 58921 = true := by kernel_check_true
private theorem target58921 : target (flat 58921) = 19295 := of_decide_eq_true (by kernel_check_true)
private theorem move58922 : moveTest 58922 = true := by kernel_check_true
private theorem target58922 : target (flat 58922) = 19292 := of_decide_eq_true (by kernel_check_true)
private theorem move58923 : moveTest 58923 = true := by kernel_check_true
private theorem target58923 : target (flat 58923) = 19297 := of_decide_eq_true (by kernel_check_true)
private theorem move58924 : moveTest 58924 = true := by kernel_check_true
private theorem target58924 : target (flat 58924) = 19295 := of_decide_eq_true (by kernel_check_true)
private theorem move58925 : moveTest 58925 = true := by kernel_check_true
private theorem target58925 : target (flat 58925) = 19298 := of_decide_eq_true (by kernel_check_true)
private theorem move58926 : moveTest 58926 = true := by kernel_check_true
private theorem target58926 : target (flat 58926) = 19294 := of_decide_eq_true (by kernel_check_true)
private theorem move58927 : moveTest 58927 = true := by kernel_check_true
private theorem target58927 : target (flat 58927) = 19298 := of_decide_eq_true (by kernel_check_true)
private theorem move58928 : moveTest 58928 = true := by kernel_check_true
private theorem target58928 : target (flat 58928) = 19296 := of_decide_eq_true (by kernel_check_true)
private theorem move58929 : moveTest 58929 = true := by kernel_check_true
private theorem target58929 : target (flat 58929) = 19297 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 301 0 = 58914 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 301 = 58930 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 301 id < 116067)
    (h : address 301 id < RankThreeLowData.upper 301) :
    moveTest (address 301 id) = true ∧
    let t := target (flat (address 301 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 301 id = address 301 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 58914 = true ∧ _
    rw [target58914]
    exact ⟨move58914, price19291, caps19291⟩
  · change moveTest 58915 = true ∧ _
    rw [target58915]
    exact ⟨move58915, price19293, caps19293⟩
  · change moveTest 58916 = true ∧ _
    rw [target58916]
    exact ⟨move58916, price19294, caps19294⟩
  · change moveTest 58917 = true ∧ _
    rw [target58917]
    exact ⟨move58917, price19296, caps19296⟩
  · change moveTest 58918 = true ∧ _
    rw [target58918]
    exact ⟨move58918, price19293, caps19293⟩
  · change moveTest 58919 = true ∧ _
    rw [target58919]
    exact ⟨move58919, price19291, caps19291⟩
  · change moveTest 58920 = true ∧ _
    rw [target58920]
    exact ⟨move58920, price19292, caps19292⟩
  · change moveTest 58921 = true ∧ _
    rw [target58921]
    exact ⟨move58921, price19295, caps19295⟩
  · change moveTest 58922 = true ∧ _
    rw [target58922]
    exact ⟨move58922, price19292, caps19292⟩
  · change moveTest 58923 = true ∧ _
    rw [target58923]
    exact ⟨move58923, price19297, caps19297⟩
  · change moveTest 58924 = true ∧ _
    rw [target58924]
    exact ⟨move58924, price19295, caps19295⟩
  · change moveTest 58925 = true ∧ _
    rw [target58925]
    exact ⟨move58925, price19298, caps19298⟩
  · change moveTest 58926 = true ∧ _
    rw [target58926]
    exact ⟨move58926, price19294, caps19294⟩
  · change moveTest 58927 = true ∧ _
    rw [target58927]
    exact ⟨move58927, price19298, caps19298⟩
  · change moveTest 58928 = true ∧ _
    rw [target58928]
    exact ⟨move58928, price19296, caps19296⟩
  · change moveTest 58929 = true ∧ _
    rw [target58929]
    exact ⟨move58929, price19297, caps19297⟩

theorem checked301Local : Checked (Archive.basis 3 301) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row301.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 301 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal301
    (row301.sound (by decide) tags301 terminal301 replay301) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index301.hits (RankThreeLowData.stars 301) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index301.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 301 localChecks id ordered f high


#print axioms checked301Local

end Levine.RankThreeLowCharts.Chart301
