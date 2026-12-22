import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0337

namespace Levine.RankThreeLowCharts.Chart337
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price21000 : RankThreeLowModel.test 21000 = true := by kernel_check_true

private theorem capChecks21000 :
    let q := RankThreeLowModel.row 21000
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21000 :
    let q := RankThreeLowModel.row 21000
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21000 x (List.mem_finRange x)

private theorem price21001 : RankThreeLowModel.test 21001 = true := by kernel_check_true

private theorem capChecks21001 :
    let q := RankThreeLowModel.row 21001
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21001 :
    let q := RankThreeLowModel.row 21001
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21001 x (List.mem_finRange x)

private theorem price21002 : RankThreeLowModel.test 21002 = true := by kernel_check_true

private theorem capChecks21002 :
    let q := RankThreeLowModel.row 21002
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21002 :
    let q := RankThreeLowModel.row 21002
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21002 x (List.mem_finRange x)

private theorem price21003 : RankThreeLowModel.test 21003 = true := by kernel_check_true

private theorem capChecks21003 :
    let q := RankThreeLowModel.row 21003
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21003 :
    let q := RankThreeLowModel.row 21003
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21003 x (List.mem_finRange x)

private theorem price21004 : RankThreeLowModel.test 21004 = true := by kernel_check_true

private theorem capChecks21004 :
    let q := RankThreeLowModel.row 21004
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21004 :
    let q := RankThreeLowModel.row 21004
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21004 x (List.mem_finRange x)

private theorem price21005 : RankThreeLowModel.test 21005 = true := by kernel_check_true

private theorem capChecks21005 :
    let q := RankThreeLowModel.row 21005
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21005 :
    let q := RankThreeLowModel.row 21005
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21005 x (List.mem_finRange x)

private theorem price21006 : RankThreeLowModel.test 21006 = true := by kernel_check_true

private theorem capChecks21006 :
    let q := RankThreeLowModel.row 21006
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21006 :
    let q := RankThreeLowModel.row 21006
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21006 x (List.mem_finRange x)

private theorem price21007 : RankThreeLowModel.test 21007 = true := by kernel_check_true

private theorem capChecks21007 :
    let q := RankThreeLowModel.row 21007
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21007 :
    let q := RankThreeLowModel.row 21007
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21007 x (List.mem_finRange x)

private theorem price21008 : RankThreeLowModel.test 21008 = true := by kernel_check_true

private theorem capChecks21008 :
    let q := RankThreeLowModel.row 21008
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21008 :
    let q := RankThreeLowModel.row 21008
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21008 x (List.mem_finRange x)

private theorem price21009 : RankThreeLowModel.test 21009 = true := by kernel_check_true

private theorem capChecks21009 :
    let q := RankThreeLowModel.row 21009
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21009 :
    let q := RankThreeLowModel.row 21009
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21009 x (List.mem_finRange x)
private theorem move62074 : moveTest 62074 = true := by kernel_check_true
private theorem target62074 : target (flat 62074) = 21008 := of_decide_eq_true (by kernel_check_true)
private theorem move62075 : moveTest 62075 = true := by kernel_check_true
private theorem target62075 : target (flat 62075) = 21000 := of_decide_eq_true (by kernel_check_true)
private theorem move62076 : moveTest 62076 = true := by kernel_check_true
private theorem target62076 : target (flat 62076) = 21005 := of_decide_eq_true (by kernel_check_true)
private theorem move62077 : moveTest 62077 = true := by kernel_check_true
private theorem target62077 : target (flat 62077) = 21008 := of_decide_eq_true (by kernel_check_true)
private theorem move62078 : moveTest 62078 = true := by kernel_check_true
private theorem target62078 : target (flat 62078) = 21000 := of_decide_eq_true (by kernel_check_true)
private theorem move62079 : moveTest 62079 = true := by kernel_check_true
private theorem target62079 : target (flat 62079) = 21005 := of_decide_eq_true (by kernel_check_true)
private theorem move62080 : moveTest 62080 = true := by kernel_check_true
private theorem target62080 : target (flat 62080) = 21002 := of_decide_eq_true (by kernel_check_true)
private theorem move62081 : moveTest 62081 = true := by kernel_check_true
private theorem target62081 : target (flat 62081) = 21004 := of_decide_eq_true (by kernel_check_true)
private theorem move62082 : moveTest 62082 = true := by kernel_check_true
private theorem target62082 : target (flat 62082) = 21002 := of_decide_eq_true (by kernel_check_true)
private theorem move62083 : moveTest 62083 = true := by kernel_check_true
private theorem target62083 : target (flat 62083) = 21004 := of_decide_eq_true (by kernel_check_true)
private theorem move62084 : moveTest 62084 = true := by kernel_check_true
private theorem target62084 : target (flat 62084) = 21009 := of_decide_eq_true (by kernel_check_true)
private theorem move62085 : moveTest 62085 = true := by kernel_check_true
private theorem target62085 : target (flat 62085) = 21001 := of_decide_eq_true (by kernel_check_true)
private theorem move62086 : moveTest 62086 = true := by kernel_check_true
private theorem target62086 : target (flat 62086) = 21007 := of_decide_eq_true (by kernel_check_true)
private theorem move62087 : moveTest 62087 = true := by kernel_check_true
private theorem target62087 : target (flat 62087) = 21009 := of_decide_eq_true (by kernel_check_true)
private theorem move62088 : moveTest 62088 = true := by kernel_check_true
private theorem target62088 : target (flat 62088) = 21001 := of_decide_eq_true (by kernel_check_true)
private theorem move62089 : moveTest 62089 = true := by kernel_check_true
private theorem target62089 : target (flat 62089) = 21007 := of_decide_eq_true (by kernel_check_true)
private theorem move62090 : moveTest 62090 = true := by kernel_check_true
private theorem target62090 : target (flat 62090) = 21003 := of_decide_eq_true (by kernel_check_true)
private theorem move62091 : moveTest 62091 = true := by kernel_check_true
private theorem target62091 : target (flat 62091) = 21006 := of_decide_eq_true (by kernel_check_true)
private theorem move62092 : moveTest 62092 = true := by kernel_check_true
private theorem target62092 : target (flat 62092) = 21003 := of_decide_eq_true (by kernel_check_true)
private theorem move62093 : moveTest 62093 = true := by kernel_check_true
private theorem target62093 : target (flat 62093) = 21006 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 337 0 = 62074 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 337 = 62094 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 337 id < 116067)
    (h : address 337 id < RankThreeLowData.upper 337) :
    moveTest (address 337 id) = true ∧
    let t := target (flat (address 337 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 337 id = address 337 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62074 = true ∧ _
    rw [target62074]
    exact ⟨move62074, price21008, caps21008⟩
  · change moveTest 62075 = true ∧ _
    rw [target62075]
    exact ⟨move62075, price21000, caps21000⟩
  · change moveTest 62076 = true ∧ _
    rw [target62076]
    exact ⟨move62076, price21005, caps21005⟩
  · change moveTest 62077 = true ∧ _
    rw [target62077]
    exact ⟨move62077, price21008, caps21008⟩
  · change moveTest 62078 = true ∧ _
    rw [target62078]
    exact ⟨move62078, price21000, caps21000⟩
  · change moveTest 62079 = true ∧ _
    rw [target62079]
    exact ⟨move62079, price21005, caps21005⟩
  · change moveTest 62080 = true ∧ _
    rw [target62080]
    exact ⟨move62080, price21002, caps21002⟩
  · change moveTest 62081 = true ∧ _
    rw [target62081]
    exact ⟨move62081, price21004, caps21004⟩
  · change moveTest 62082 = true ∧ _
    rw [target62082]
    exact ⟨move62082, price21002, caps21002⟩
  · change moveTest 62083 = true ∧ _
    rw [target62083]
    exact ⟨move62083, price21004, caps21004⟩
  · change moveTest 62084 = true ∧ _
    rw [target62084]
    exact ⟨move62084, price21009, caps21009⟩
  · change moveTest 62085 = true ∧ _
    rw [target62085]
    exact ⟨move62085, price21001, caps21001⟩
  · change moveTest 62086 = true ∧ _
    rw [target62086]
    exact ⟨move62086, price21007, caps21007⟩
  · change moveTest 62087 = true ∧ _
    rw [target62087]
    exact ⟨move62087, price21009, caps21009⟩
  · change moveTest 62088 = true ∧ _
    rw [target62088]
    exact ⟨move62088, price21001, caps21001⟩
  · change moveTest 62089 = true ∧ _
    rw [target62089]
    exact ⟨move62089, price21007, caps21007⟩
  · change moveTest 62090 = true ∧ _
    rw [target62090]
    exact ⟨move62090, price21003, caps21003⟩
  · change moveTest 62091 = true ∧ _
    rw [target62091]
    exact ⟨move62091, price21006, caps21006⟩
  · change moveTest 62092 = true ∧ _
    rw [target62092]
    exact ⟨move62092, price21003, caps21003⟩
  · change moveTest 62093 = true ∧ _
    rw [target62093]
    exact ⟨move62093, price21006, caps21006⟩

theorem checked337Local : Checked (Archive.basis 3 337) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row337.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 337 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal337
    (row337.sound (by decide) tags337 terminal337 replay337) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index337.hits (RankThreeLowData.stars 337) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index337.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 337 localChecks id ordered f high


#print axioms checked337Local

end Levine.RankThreeLowCharts.Chart337
