import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0160

namespace Levine.RankThreeLowCharts.Chart160
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price12989 : RankThreeLowModel.test 12989 = true := by kernel_check_true

private theorem capChecks12989 :
    let q := RankThreeLowModel.row 12989
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12989 :
    let q := RankThreeLowModel.row 12989
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12989 x (List.mem_finRange x)

private theorem price12990 : RankThreeLowModel.test 12990 = true := by kernel_check_true

private theorem capChecks12990 :
    let q := RankThreeLowModel.row 12990
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12990 :
    let q := RankThreeLowModel.row 12990
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12990 x (List.mem_finRange x)

private theorem price12991 : RankThreeLowModel.test 12991 = true := by kernel_check_true

private theorem capChecks12991 :
    let q := RankThreeLowModel.row 12991
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12991 :
    let q := RankThreeLowModel.row 12991
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12991 x (List.mem_finRange x)

private theorem price12992 : RankThreeLowModel.test 12992 = true := by kernel_check_true

private theorem capChecks12992 :
    let q := RankThreeLowModel.row 12992
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12992 :
    let q := RankThreeLowModel.row 12992
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12992 x (List.mem_finRange x)

private theorem price12993 : RankThreeLowModel.test 12993 = true := by kernel_check_true

private theorem capChecks12993 :
    let q := RankThreeLowModel.row 12993
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12993 :
    let q := RankThreeLowModel.row 12993
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12993 x (List.mem_finRange x)

private theorem price12994 : RankThreeLowModel.test 12994 = true := by kernel_check_true

private theorem capChecks12994 :
    let q := RankThreeLowModel.row 12994
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12994 :
    let q := RankThreeLowModel.row 12994
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12994 x (List.mem_finRange x)

private theorem price12995 : RankThreeLowModel.test 12995 = true := by kernel_check_true

private theorem capChecks12995 :
    let q := RankThreeLowModel.row 12995
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12995 :
    let q := RankThreeLowModel.row 12995
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12995 x (List.mem_finRange x)

private theorem price12996 : RankThreeLowModel.test 12996 = true := by kernel_check_true

private theorem capChecks12996 :
    let q := RankThreeLowModel.row 12996
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12996 :
    let q := RankThreeLowModel.row 12996
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12996 x (List.mem_finRange x)

private theorem price12997 : RankThreeLowModel.test 12997 = true := by kernel_check_true

private theorem capChecks12997 :
    let q := RankThreeLowModel.row 12997
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12997 :
    let q := RankThreeLowModel.row 12997
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12997 x (List.mem_finRange x)

private theorem price12998 : RankThreeLowModel.test 12998 = true := by kernel_check_true

private theorem capChecks12998 :
    let q := RankThreeLowModel.row 12998
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12998 :
    let q := RankThreeLowModel.row 12998
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12998 x (List.mem_finRange x)

private theorem price12999 : RankThreeLowModel.test 12999 = true := by kernel_check_true

private theorem capChecks12999 :
    let q := RankThreeLowModel.row 12999
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12999 :
    let q := RankThreeLowModel.row 12999
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12999 x (List.mem_finRange x)

private theorem price13000 : RankThreeLowModel.test 13000 = true := by kernel_check_true

private theorem capChecks13000 :
    let q := RankThreeLowModel.row 13000
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13000 :
    let q := RankThreeLowModel.row 13000
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13000 x (List.mem_finRange x)

private theorem price13001 : RankThreeLowModel.test 13001 = true := by kernel_check_true

private theorem capChecks13001 :
    let q := RankThreeLowModel.row 13001
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13001 :
    let q := RankThreeLowModel.row 13001
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13001 x (List.mem_finRange x)

private theorem price13002 : RankThreeLowModel.test 13002 = true := by kernel_check_true

private theorem capChecks13002 :
    let q := RankThreeLowModel.row 13002
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13002 :
    let q := RankThreeLowModel.row 13002
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13002 x (List.mem_finRange x)

private theorem price13003 : RankThreeLowModel.test 13003 = true := by kernel_check_true

private theorem capChecks13003 :
    let q := RankThreeLowModel.row 13003
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13003 :
    let q := RankThreeLowModel.row 13003
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13003 x (List.mem_finRange x)

private theorem price13004 : RankThreeLowModel.test 13004 = true := by kernel_check_true

private theorem capChecks13004 :
    let q := RankThreeLowModel.row 13004
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13004 :
    let q := RankThreeLowModel.row 13004
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13004 x (List.mem_finRange x)

private theorem price13005 : RankThreeLowModel.test 13005 = true := by kernel_check_true

private theorem capChecks13005 :
    let q := RankThreeLowModel.row 13005
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13005 :
    let q := RankThreeLowModel.row 13005
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13005 x (List.mem_finRange x)

private theorem price13006 : RankThreeLowModel.test 13006 = true := by kernel_check_true

private theorem capChecks13006 :
    let q := RankThreeLowModel.row 13006
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps13006 :
    let q := RankThreeLowModel.row 13006
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks13006 x (List.mem_finRange x)
private theorem move40208 : moveTest 40208 = true := by kernel_check_true
private theorem target40208 : target (flat 40208) = 12989 := of_decide_eq_true (by kernel_check_true)
private theorem move40209 : moveTest 40209 = true := by kernel_check_true
private theorem target40209 : target (flat 40209) = 12995 := of_decide_eq_true (by kernel_check_true)
private theorem move40210 : moveTest 40210 = true := by kernel_check_true
private theorem target40210 : target (flat 40210) = 12994 := of_decide_eq_true (by kernel_check_true)
private theorem move40211 : moveTest 40211 = true := by kernel_check_true
private theorem target40211 : target (flat 40211) = 12993 := of_decide_eq_true (by kernel_check_true)
private theorem move40212 : moveTest 40212 = true := by kernel_check_true
private theorem target40212 : target (flat 40212) = 12990 := of_decide_eq_true (by kernel_check_true)
private theorem move40213 : moveTest 40213 = true := by kernel_check_true
private theorem target40213 : target (flat 40213) = 13006 := of_decide_eq_true (by kernel_check_true)
private theorem move40214 : moveTest 40214 = true := by kernel_check_true
private theorem target40214 : target (flat 40214) = 13005 := of_decide_eq_true (by kernel_check_true)
private theorem move40215 : moveTest 40215 = true := by kernel_check_true
private theorem target40215 : target (flat 40215) = 13002 := of_decide_eq_true (by kernel_check_true)
private theorem move40216 : moveTest 40216 = true := by kernel_check_true
private theorem target40216 : target (flat 40216) = 12998 := of_decide_eq_true (by kernel_check_true)
private theorem move40217 : moveTest 40217 = true := by kernel_check_true
private theorem target40217 : target (flat 40217) = 12991 := of_decide_eq_true (by kernel_check_true)
private theorem move40218 : moveTest 40218 = true := by kernel_check_true
private theorem target40218 : target (flat 40218) = 13003 := of_decide_eq_true (by kernel_check_true)
private theorem move40219 : moveTest 40219 = true := by kernel_check_true
private theorem target40219 : target (flat 40219) = 13001 := of_decide_eq_true (by kernel_check_true)
private theorem move40220 : moveTest 40220 = true := by kernel_check_true
private theorem target40220 : target (flat 40220) = 12999 := of_decide_eq_true (by kernel_check_true)
private theorem move40221 : moveTest 40221 = true := by kernel_check_true
private theorem target40221 : target (flat 40221) = 12992 := of_decide_eq_true (by kernel_check_true)
private theorem move40222 : moveTest 40222 = true := by kernel_check_true
private theorem target40222 : target (flat 40222) = 13004 := of_decide_eq_true (by kernel_check_true)
private theorem move40223 : moveTest 40223 = true := by kernel_check_true
private theorem target40223 : target (flat 40223) = 13000 := of_decide_eq_true (by kernel_check_true)
private theorem move40224 : moveTest 40224 = true := by kernel_check_true
private theorem target40224 : target (flat 40224) = 12996 := of_decide_eq_true (by kernel_check_true)
private theorem move40225 : moveTest 40225 = true := by kernel_check_true
private theorem target40225 : target (flat 40225) = 12997 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 160 0 = 40208 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 160 = 40226 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 160 id < 116067)
    (h : address 160 id < RankThreeLowData.upper 160) :
    moveTest (address 160 id) = true ∧
    let t := target (flat (address 160 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 160 id = address 160 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 40208 = true ∧ _
    rw [target40208]
    exact ⟨move40208, price12989, caps12989⟩
  · change moveTest 40209 = true ∧ _
    rw [target40209]
    exact ⟨move40209, price12995, caps12995⟩
  · change moveTest 40210 = true ∧ _
    rw [target40210]
    exact ⟨move40210, price12994, caps12994⟩
  · change moveTest 40211 = true ∧ _
    rw [target40211]
    exact ⟨move40211, price12993, caps12993⟩
  · change moveTest 40212 = true ∧ _
    rw [target40212]
    exact ⟨move40212, price12990, caps12990⟩
  · change moveTest 40213 = true ∧ _
    rw [target40213]
    exact ⟨move40213, price13006, caps13006⟩
  · change moveTest 40214 = true ∧ _
    rw [target40214]
    exact ⟨move40214, price13005, caps13005⟩
  · change moveTest 40215 = true ∧ _
    rw [target40215]
    exact ⟨move40215, price13002, caps13002⟩
  · change moveTest 40216 = true ∧ _
    rw [target40216]
    exact ⟨move40216, price12998, caps12998⟩
  · change moveTest 40217 = true ∧ _
    rw [target40217]
    exact ⟨move40217, price12991, caps12991⟩
  · change moveTest 40218 = true ∧ _
    rw [target40218]
    exact ⟨move40218, price13003, caps13003⟩
  · change moveTest 40219 = true ∧ _
    rw [target40219]
    exact ⟨move40219, price13001, caps13001⟩
  · change moveTest 40220 = true ∧ _
    rw [target40220]
    exact ⟨move40220, price12999, caps12999⟩
  · change moveTest 40221 = true ∧ _
    rw [target40221]
    exact ⟨move40221, price12992, caps12992⟩
  · change moveTest 40222 = true ∧ _
    rw [target40222]
    exact ⟨move40222, price13004, caps13004⟩
  · change moveTest 40223 = true ∧ _
    rw [target40223]
    exact ⟨move40223, price13000, caps13000⟩
  · change moveTest 40224 = true ∧ _
    rw [target40224]
    exact ⟨move40224, price12996, caps12996⟩
  · change moveTest 40225 = true ∧ _
    rw [target40225]
    exact ⟨move40225, price12997, caps12997⟩

theorem checked160Local : Checked (Archive.basis 3 160) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row160.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 160 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal160
    (row160.sound (by decide) tags160 terminal160 replay160) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index160.hits (RankThreeLowData.stars 160) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index160.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 160 localChecks id ordered f high


#print axioms checked160Local

end Levine.RankThreeLowCharts.Chart160
