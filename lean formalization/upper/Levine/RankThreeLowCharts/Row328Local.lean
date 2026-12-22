import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0328

namespace Levine.RankThreeLowCharts.Chart328
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price20928 : RankThreeLowModel.test 20928 = true := by kernel_check_true

private theorem capChecks20928 :
    let q := RankThreeLowModel.row 20928
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20928 :
    let q := RankThreeLowModel.row 20928
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20928 x (List.mem_finRange x)

private theorem price20929 : RankThreeLowModel.test 20929 = true := by kernel_check_true

private theorem capChecks20929 :
    let q := RankThreeLowModel.row 20929
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20929 :
    let q := RankThreeLowModel.row 20929
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20929 x (List.mem_finRange x)

private theorem price20930 : RankThreeLowModel.test 20930 = true := by kernel_check_true

private theorem capChecks20930 :
    let q := RankThreeLowModel.row 20930
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20930 :
    let q := RankThreeLowModel.row 20930
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20930 x (List.mem_finRange x)

private theorem price20931 : RankThreeLowModel.test 20931 = true := by kernel_check_true

private theorem capChecks20931 :
    let q := RankThreeLowModel.row 20931
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20931 :
    let q := RankThreeLowModel.row 20931
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20931 x (List.mem_finRange x)

private theorem price20932 : RankThreeLowModel.test 20932 = true := by kernel_check_true

private theorem capChecks20932 :
    let q := RankThreeLowModel.row 20932
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20932 :
    let q := RankThreeLowModel.row 20932
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20932 x (List.mem_finRange x)

private theorem price20933 : RankThreeLowModel.test 20933 = true := by kernel_check_true

private theorem capChecks20933 :
    let q := RankThreeLowModel.row 20933
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20933 :
    let q := RankThreeLowModel.row 20933
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20933 x (List.mem_finRange x)

private theorem price20934 : RankThreeLowModel.test 20934 = true := by kernel_check_true

private theorem capChecks20934 :
    let q := RankThreeLowModel.row 20934
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20934 :
    let q := RankThreeLowModel.row 20934
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20934 x (List.mem_finRange x)

private theorem price20935 : RankThreeLowModel.test 20935 = true := by kernel_check_true

private theorem capChecks20935 :
    let q := RankThreeLowModel.row 20935
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20935 :
    let q := RankThreeLowModel.row 20935
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20935 x (List.mem_finRange x)

private theorem price20936 : RankThreeLowModel.test 20936 = true := by kernel_check_true

private theorem capChecks20936 :
    let q := RankThreeLowModel.row 20936
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20936 :
    let q := RankThreeLowModel.row 20936
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20936 x (List.mem_finRange x)

private theorem price20937 : RankThreeLowModel.test 20937 = true := by kernel_check_true

private theorem capChecks20937 :
    let q := RankThreeLowModel.row 20937
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20937 :
    let q := RankThreeLowModel.row 20937
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20937 x (List.mem_finRange x)

private theorem price20938 : RankThreeLowModel.test 20938 = true := by kernel_check_true

private theorem capChecks20938 :
    let q := RankThreeLowModel.row 20938
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20938 :
    let q := RankThreeLowModel.row 20938
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20938 x (List.mem_finRange x)

private theorem price20939 : RankThreeLowModel.test 20939 = true := by kernel_check_true

private theorem capChecks20939 :
    let q := RankThreeLowModel.row 20939
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20939 :
    let q := RankThreeLowModel.row 20939
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20939 x (List.mem_finRange x)
private theorem move61942 : moveTest 61942 = true := by kernel_check_true
private theorem target61942 : target (flat 61942) = 20932 := of_decide_eq_true (by kernel_check_true)
private theorem move61943 : moveTest 61943 = true := by kernel_check_true
private theorem target61943 : target (flat 61943) = 20928 := of_decide_eq_true (by kernel_check_true)
private theorem move61944 : moveTest 61944 = true := by kernel_check_true
private theorem target61944 : target (flat 61944) = 20936 := of_decide_eq_true (by kernel_check_true)
private theorem move61945 : moveTest 61945 = true := by kernel_check_true
private theorem target61945 : target (flat 61945) = 20934 := of_decide_eq_true (by kernel_check_true)
private theorem move61946 : moveTest 61946 = true := by kernel_check_true
private theorem target61946 : target (flat 61946) = 20930 := of_decide_eq_true (by kernel_check_true)
private theorem move61947 : moveTest 61947 = true := by kernel_check_true
private theorem target61947 : target (flat 61947) = 20938 := of_decide_eq_true (by kernel_check_true)
private theorem move61948 : moveTest 61948 = true := by kernel_check_true
private theorem target61948 : target (flat 61948) = 20933 := of_decide_eq_true (by kernel_check_true)
private theorem move61949 : moveTest 61949 = true := by kernel_check_true
private theorem target61949 : target (flat 61949) = 20929 := of_decide_eq_true (by kernel_check_true)
private theorem move61950 : moveTest 61950 = true := by kernel_check_true
private theorem target61950 : target (flat 61950) = 20937 := of_decide_eq_true (by kernel_check_true)
private theorem move61951 : moveTest 61951 = true := by kernel_check_true
private theorem target61951 : target (flat 61951) = 20935 := of_decide_eq_true (by kernel_check_true)
private theorem move61952 : moveTest 61952 = true := by kernel_check_true
private theorem target61952 : target (flat 61952) = 20931 := of_decide_eq_true (by kernel_check_true)
private theorem move61953 : moveTest 61953 = true := by kernel_check_true
private theorem target61953 : target (flat 61953) = 20939 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 328 0 = 61942 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 328 = 61954 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 328 id < 116067)
    (h : address 328 id < RankThreeLowData.upper 328) :
    moveTest (address 328 id) = true ∧
    let t := target (flat (address 328 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 328 id = address 328 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 61942 = true ∧ _
    rw [target61942]
    exact ⟨move61942, price20932, caps20932⟩
  · change moveTest 61943 = true ∧ _
    rw [target61943]
    exact ⟨move61943, price20928, caps20928⟩
  · change moveTest 61944 = true ∧ _
    rw [target61944]
    exact ⟨move61944, price20936, caps20936⟩
  · change moveTest 61945 = true ∧ _
    rw [target61945]
    exact ⟨move61945, price20934, caps20934⟩
  · change moveTest 61946 = true ∧ _
    rw [target61946]
    exact ⟨move61946, price20930, caps20930⟩
  · change moveTest 61947 = true ∧ _
    rw [target61947]
    exact ⟨move61947, price20938, caps20938⟩
  · change moveTest 61948 = true ∧ _
    rw [target61948]
    exact ⟨move61948, price20933, caps20933⟩
  · change moveTest 61949 = true ∧ _
    rw [target61949]
    exact ⟨move61949, price20929, caps20929⟩
  · change moveTest 61950 = true ∧ _
    rw [target61950]
    exact ⟨move61950, price20937, caps20937⟩
  · change moveTest 61951 = true ∧ _
    rw [target61951]
    exact ⟨move61951, price20935, caps20935⟩
  · change moveTest 61952 = true ∧ _
    rw [target61952]
    exact ⟨move61952, price20931, caps20931⟩
  · change moveTest 61953 = true ∧ _
    rw [target61953]
    exact ⟨move61953, price20939, caps20939⟩

theorem checked328Local : Checked (Archive.basis 3 328) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row328.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 328 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal328
    (row328.sound (by decide) tags328 terminal328 replay328) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index328.hits (RankThreeLowData.stars 328) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index328.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 328 localChecks id ordered f high


#print axioms checked328Local

end Levine.RankThreeLowCharts.Chart328
