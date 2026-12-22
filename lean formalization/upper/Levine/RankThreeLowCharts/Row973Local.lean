import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0973

namespace Levine.RankThreeLowCharts.Chart973
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price43962 : RankThreeLowModel.test 43962 = true := by kernel_check_true

private theorem capChecks43962 :
    let q := RankThreeLowModel.row 43962
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43962 :
    let q := RankThreeLowModel.row 43962
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43962 x (List.mem_finRange x)

private theorem price43963 : RankThreeLowModel.test 43963 = true := by kernel_check_true

private theorem capChecks43963 :
    let q := RankThreeLowModel.row 43963
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43963 :
    let q := RankThreeLowModel.row 43963
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43963 x (List.mem_finRange x)

private theorem price43964 : RankThreeLowModel.test 43964 = true := by kernel_check_true

private theorem capChecks43964 :
    let q := RankThreeLowModel.row 43964
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43964 :
    let q := RankThreeLowModel.row 43964
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43964 x (List.mem_finRange x)

private theorem price43965 : RankThreeLowModel.test 43965 = true := by kernel_check_true

private theorem capChecks43965 :
    let q := RankThreeLowModel.row 43965
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43965 :
    let q := RankThreeLowModel.row 43965
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43965 x (List.mem_finRange x)

private theorem price43966 : RankThreeLowModel.test 43966 = true := by kernel_check_true

private theorem capChecks43966 :
    let q := RankThreeLowModel.row 43966
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43966 :
    let q := RankThreeLowModel.row 43966
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43966 x (List.mem_finRange x)

private theorem price43967 : RankThreeLowModel.test 43967 = true := by kernel_check_true

private theorem capChecks43967 :
    let q := RankThreeLowModel.row 43967
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43967 :
    let q := RankThreeLowModel.row 43967
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43967 x (List.mem_finRange x)

private theorem price43968 : RankThreeLowModel.test 43968 = true := by kernel_check_true

private theorem capChecks43968 :
    let q := RankThreeLowModel.row 43968
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps43968 :
    let q := RankThreeLowModel.row 43968
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks43968 x (List.mem_finRange x)
private theorem move101892 : moveTest 101892 = true := by kernel_check_true
private theorem target101892 : target (flat 101892) = 43966 := of_decide_eq_true (by kernel_check_true)
private theorem move101893 : moveTest 101893 = true := by kernel_check_true
private theorem target101893 : target (flat 101893) = 43968 := of_decide_eq_true (by kernel_check_true)
private theorem move101894 : moveTest 101894 = true := by kernel_check_true
private theorem target101894 : target (flat 101894) = 43964 := of_decide_eq_true (by kernel_check_true)
private theorem move101895 : moveTest 101895 = true := by kernel_check_true
private theorem target101895 : target (flat 101895) = 43962 := of_decide_eq_true (by kernel_check_true)
private theorem move101896 : moveTest 101896 = true := by kernel_check_true
private theorem target101896 : target (flat 101896) = 43968 := of_decide_eq_true (by kernel_check_true)
private theorem move101897 : moveTest 101897 = true := by kernel_check_true
private theorem target101897 : target (flat 101897) = 43964 := of_decide_eq_true (by kernel_check_true)
private theorem move101898 : moveTest 101898 = true := by kernel_check_true
private theorem target101898 : target (flat 101898) = 43962 := of_decide_eq_true (by kernel_check_true)
private theorem move101899 : moveTest 101899 = true := by kernel_check_true
private theorem target101899 : target (flat 101899) = 43966 := of_decide_eq_true (by kernel_check_true)
private theorem move101900 : moveTest 101900 = true := by kernel_check_true
private theorem target101900 : target (flat 101900) = 43965 := of_decide_eq_true (by kernel_check_true)
private theorem move101901 : moveTest 101901 = true := by kernel_check_true
private theorem target101901 : target (flat 101901) = 43963 := of_decide_eq_true (by kernel_check_true)
private theorem move101902 : moveTest 101902 = true := by kernel_check_true
private theorem target101902 : target (flat 101902) = 43967 := of_decide_eq_true (by kernel_check_true)
private theorem move101903 : moveTest 101903 = true := by kernel_check_true
private theorem target101903 : target (flat 101903) = 43967 := of_decide_eq_true (by kernel_check_true)
private theorem move101904 : moveTest 101904 = true := by kernel_check_true
private theorem target101904 : target (flat 101904) = 43965 := of_decide_eq_true (by kernel_check_true)
private theorem move101905 : moveTest 101905 = true := by kernel_check_true
private theorem target101905 : target (flat 101905) = 43963 := of_decide_eq_true (by kernel_check_true)
private theorem move101906 : moveTest 101906 = true := by kernel_check_true
private theorem target101906 : target (flat 101906) = 43966 := of_decide_eq_true (by kernel_check_true)
private theorem move101907 : moveTest 101907 = true := by kernel_check_true
private theorem target101907 : target (flat 101907) = 43964 := of_decide_eq_true (by kernel_check_true)
private theorem move101908 : moveTest 101908 = true := by kernel_check_true
private theorem target101908 : target (flat 101908) = 43962 := of_decide_eq_true (by kernel_check_true)
private theorem move101909 : moveTest 101909 = true := by kernel_check_true
private theorem target101909 : target (flat 101909) = 43968 := of_decide_eq_true (by kernel_check_true)
private theorem move101910 : moveTest 101910 = true := by kernel_check_true
private theorem target101910 : target (flat 101910) = 43968 := of_decide_eq_true (by kernel_check_true)
private theorem move101911 : moveTest 101911 = true := by kernel_check_true
private theorem target101911 : target (flat 101911) = 43964 := of_decide_eq_true (by kernel_check_true)
private theorem move101912 : moveTest 101912 = true := by kernel_check_true
private theorem target101912 : target (flat 101912) = 43962 := of_decide_eq_true (by kernel_check_true)
private theorem move101913 : moveTest 101913 = true := by kernel_check_true
private theorem target101913 : target (flat 101913) = 43966 := of_decide_eq_true (by kernel_check_true)
private theorem move101914 : moveTest 101914 = true := by kernel_check_true
private theorem target101914 : target (flat 101914) = 43967 := of_decide_eq_true (by kernel_check_true)
private theorem move101915 : moveTest 101915 = true := by kernel_check_true
private theorem target101915 : target (flat 101915) = 43965 := of_decide_eq_true (by kernel_check_true)
private theorem move101916 : moveTest 101916 = true := by kernel_check_true
private theorem target101916 : target (flat 101916) = 43963 := of_decide_eq_true (by kernel_check_true)
private theorem move101917 : moveTest 101917 = true := by kernel_check_true
private theorem target101917 : target (flat 101917) = 43967 := of_decide_eq_true (by kernel_check_true)
private theorem move101918 : moveTest 101918 = true := by kernel_check_true
private theorem target101918 : target (flat 101918) = 43965 := of_decide_eq_true (by kernel_check_true)
private theorem move101919 : moveTest 101919 = true := by kernel_check_true
private theorem target101919 : target (flat 101919) = 43963 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 973 0 = 101892 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 973 = 101920 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 973 id < 116067)
    (h : address 973 id < RankThreeLowData.upper 973) :
    moveTest (address 973 id) = true ∧
    let t := target (flat (address 973 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 973 id = address 973 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 101892 = true ∧ _
    rw [target101892]
    exact ⟨move101892, price43966, caps43966⟩
  · change moveTest 101893 = true ∧ _
    rw [target101893]
    exact ⟨move101893, price43968, caps43968⟩
  · change moveTest 101894 = true ∧ _
    rw [target101894]
    exact ⟨move101894, price43964, caps43964⟩
  · change moveTest 101895 = true ∧ _
    rw [target101895]
    exact ⟨move101895, price43962, caps43962⟩
  · change moveTest 101896 = true ∧ _
    rw [target101896]
    exact ⟨move101896, price43968, caps43968⟩
  · change moveTest 101897 = true ∧ _
    rw [target101897]
    exact ⟨move101897, price43964, caps43964⟩
  · change moveTest 101898 = true ∧ _
    rw [target101898]
    exact ⟨move101898, price43962, caps43962⟩
  · change moveTest 101899 = true ∧ _
    rw [target101899]
    exact ⟨move101899, price43966, caps43966⟩
  · change moveTest 101900 = true ∧ _
    rw [target101900]
    exact ⟨move101900, price43965, caps43965⟩
  · change moveTest 101901 = true ∧ _
    rw [target101901]
    exact ⟨move101901, price43963, caps43963⟩
  · change moveTest 101902 = true ∧ _
    rw [target101902]
    exact ⟨move101902, price43967, caps43967⟩
  · change moveTest 101903 = true ∧ _
    rw [target101903]
    exact ⟨move101903, price43967, caps43967⟩
  · change moveTest 101904 = true ∧ _
    rw [target101904]
    exact ⟨move101904, price43965, caps43965⟩
  · change moveTest 101905 = true ∧ _
    rw [target101905]
    exact ⟨move101905, price43963, caps43963⟩
  · change moveTest 101906 = true ∧ _
    rw [target101906]
    exact ⟨move101906, price43966, caps43966⟩
  · change moveTest 101907 = true ∧ _
    rw [target101907]
    exact ⟨move101907, price43964, caps43964⟩
  · change moveTest 101908 = true ∧ _
    rw [target101908]
    exact ⟨move101908, price43962, caps43962⟩
  · change moveTest 101909 = true ∧ _
    rw [target101909]
    exact ⟨move101909, price43968, caps43968⟩
  · change moveTest 101910 = true ∧ _
    rw [target101910]
    exact ⟨move101910, price43968, caps43968⟩
  · change moveTest 101911 = true ∧ _
    rw [target101911]
    exact ⟨move101911, price43964, caps43964⟩
  · change moveTest 101912 = true ∧ _
    rw [target101912]
    exact ⟨move101912, price43962, caps43962⟩
  · change moveTest 101913 = true ∧ _
    rw [target101913]
    exact ⟨move101913, price43966, caps43966⟩
  · change moveTest 101914 = true ∧ _
    rw [target101914]
    exact ⟨move101914, price43967, caps43967⟩
  · change moveTest 101915 = true ∧ _
    rw [target101915]
    exact ⟨move101915, price43965, caps43965⟩
  · change moveTest 101916 = true ∧ _
    rw [target101916]
    exact ⟨move101916, price43963, caps43963⟩
  · change moveTest 101917 = true ∧ _
    rw [target101917]
    exact ⟨move101917, price43967, caps43967⟩
  · change moveTest 101918 = true ∧ _
    rw [target101918]
    exact ⟨move101918, price43965, caps43965⟩
  · change moveTest 101919 = true ∧ _
    rw [target101919]
    exact ⟨move101919, price43963, caps43963⟩

theorem checked973Local : Checked (Archive.basis 3 973) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row973.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 973 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal973
    (row973.sound (by decide) tags973 terminal973 replay973) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index973.hits (RankThreeLowData.stars 973) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index973.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 973 localChecks id ordered f high


#print axioms checked973Local

end Levine.RankThreeLowCharts.Chart973
