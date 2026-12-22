import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0815

namespace Levine.RankThreeLowCharts.Chart815
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price41830 : RankThreeLowModel.test 41830 = true := by kernel_check_true

private theorem capChecks41830 :
    let q := RankThreeLowModel.row 41830
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41830 :
    let q := RankThreeLowModel.row 41830
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41830 x (List.mem_finRange x)

private theorem price41831 : RankThreeLowModel.test 41831 = true := by kernel_check_true

private theorem capChecks41831 :
    let q := RankThreeLowModel.row 41831
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41831 :
    let q := RankThreeLowModel.row 41831
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41831 x (List.mem_finRange x)

private theorem price41832 : RankThreeLowModel.test 41832 = true := by kernel_check_true

private theorem capChecks41832 :
    let q := RankThreeLowModel.row 41832
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41832 :
    let q := RankThreeLowModel.row 41832
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41832 x (List.mem_finRange x)

private theorem price41833 : RankThreeLowModel.test 41833 = true := by kernel_check_true

private theorem capChecks41833 :
    let q := RankThreeLowModel.row 41833
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41833 :
    let q := RankThreeLowModel.row 41833
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41833 x (List.mem_finRange x)

private theorem price41834 : RankThreeLowModel.test 41834 = true := by kernel_check_true

private theorem capChecks41834 :
    let q := RankThreeLowModel.row 41834
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41834 :
    let q := RankThreeLowModel.row 41834
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41834 x (List.mem_finRange x)

private theorem price41835 : RankThreeLowModel.test 41835 = true := by kernel_check_true

private theorem capChecks41835 :
    let q := RankThreeLowModel.row 41835
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41835 :
    let q := RankThreeLowModel.row 41835
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41835 x (List.mem_finRange x)

private theorem price41836 : RankThreeLowModel.test 41836 = true := by kernel_check_true

private theorem capChecks41836 :
    let q := RankThreeLowModel.row 41836
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41836 :
    let q := RankThreeLowModel.row 41836
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41836 x (List.mem_finRange x)

private theorem price41837 : RankThreeLowModel.test 41837 = true := by kernel_check_true

private theorem capChecks41837 :
    let q := RankThreeLowModel.row 41837
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps41837 :
    let q := RankThreeLowModel.row 41837
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks41837 x (List.mem_finRange x)
private theorem move98297 : moveTest 98297 = true := by kernel_check_true
private theorem target98297 : target (flat 98297) = 41836 := of_decide_eq_true (by kernel_check_true)
private theorem move98298 : moveTest 98298 = true := by kernel_check_true
private theorem target98298 : target (flat 98298) = 41837 := of_decide_eq_true (by kernel_check_true)
private theorem move98299 : moveTest 98299 = true := by kernel_check_true
private theorem target98299 : target (flat 98299) = 41836 := of_decide_eq_true (by kernel_check_true)
private theorem move98300 : moveTest 98300 = true := by kernel_check_true
private theorem target98300 : target (flat 98300) = 41837 := of_decide_eq_true (by kernel_check_true)
private theorem move98301 : moveTest 98301 = true := by kernel_check_true
private theorem target98301 : target (flat 98301) = 41831 := of_decide_eq_true (by kernel_check_true)
private theorem move98302 : moveTest 98302 = true := by kernel_check_true
private theorem target98302 : target (flat 98302) = 41833 := of_decide_eq_true (by kernel_check_true)
private theorem move98303 : moveTest 98303 = true := by kernel_check_true
private theorem target98303 : target (flat 98303) = 41831 := of_decide_eq_true (by kernel_check_true)
private theorem move98304 : moveTest 98304 = true := by kernel_check_true
private theorem target98304 : target (flat 98304) = 41833 := of_decide_eq_true (by kernel_check_true)
private theorem move98305 : moveTest 98305 = true := by kernel_check_true
private theorem target98305 : target (flat 98305) = 41830 := of_decide_eq_true (by kernel_check_true)
private theorem move98306 : moveTest 98306 = true := by kernel_check_true
private theorem target98306 : target (flat 98306) = 41830 := of_decide_eq_true (by kernel_check_true)
private theorem move98307 : moveTest 98307 = true := by kernel_check_true
private theorem target98307 : target (flat 98307) = 41832 := of_decide_eq_true (by kernel_check_true)
private theorem move98308 : moveTest 98308 = true := by kernel_check_true
private theorem target98308 : target (flat 98308) = 41832 := of_decide_eq_true (by kernel_check_true)
private theorem move98309 : moveTest 98309 = true := by kernel_check_true
private theorem target98309 : target (flat 98309) = 41835 := of_decide_eq_true (by kernel_check_true)
private theorem move98310 : moveTest 98310 = true := by kernel_check_true
private theorem target98310 : target (flat 98310) = 41835 := of_decide_eq_true (by kernel_check_true)
private theorem move98311 : moveTest 98311 = true := by kernel_check_true
private theorem target98311 : target (flat 98311) = 41834 := of_decide_eq_true (by kernel_check_true)
private theorem move98312 : moveTest 98312 = true := by kernel_check_true
private theorem target98312 : target (flat 98312) = 41834 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 815 0 = 98297 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 815 = 98313 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 815 id < 116067)
    (h : address 815 id < RankThreeLowData.upper 815) :
    moveTest (address 815 id) = true ∧
    let t := target (flat (address 815 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 815 id = address 815 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 98297 = true ∧ _
    rw [target98297]
    exact ⟨move98297, price41836, caps41836⟩
  · change moveTest 98298 = true ∧ _
    rw [target98298]
    exact ⟨move98298, price41837, caps41837⟩
  · change moveTest 98299 = true ∧ _
    rw [target98299]
    exact ⟨move98299, price41836, caps41836⟩
  · change moveTest 98300 = true ∧ _
    rw [target98300]
    exact ⟨move98300, price41837, caps41837⟩
  · change moveTest 98301 = true ∧ _
    rw [target98301]
    exact ⟨move98301, price41831, caps41831⟩
  · change moveTest 98302 = true ∧ _
    rw [target98302]
    exact ⟨move98302, price41833, caps41833⟩
  · change moveTest 98303 = true ∧ _
    rw [target98303]
    exact ⟨move98303, price41831, caps41831⟩
  · change moveTest 98304 = true ∧ _
    rw [target98304]
    exact ⟨move98304, price41833, caps41833⟩
  · change moveTest 98305 = true ∧ _
    rw [target98305]
    exact ⟨move98305, price41830, caps41830⟩
  · change moveTest 98306 = true ∧ _
    rw [target98306]
    exact ⟨move98306, price41830, caps41830⟩
  · change moveTest 98307 = true ∧ _
    rw [target98307]
    exact ⟨move98307, price41832, caps41832⟩
  · change moveTest 98308 = true ∧ _
    rw [target98308]
    exact ⟨move98308, price41832, caps41832⟩
  · change moveTest 98309 = true ∧ _
    rw [target98309]
    exact ⟨move98309, price41835, caps41835⟩
  · change moveTest 98310 = true ∧ _
    rw [target98310]
    exact ⟨move98310, price41835, caps41835⟩
  · change moveTest 98311 = true ∧ _
    rw [target98311]
    exact ⟨move98311, price41834, caps41834⟩
  · change moveTest 98312 = true ∧ _
    rw [target98312]
    exact ⟨move98312, price41834, caps41834⟩

theorem checked815Local : Checked (Archive.basis 3 815) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row815.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 815 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal815
    (row815.sound (by decide) tags815 terminal815 replay815) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index815.hits (RankThreeLowData.stars 815) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index815.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 815 localChecks id ordered f high


#print axioms checked815Local

end Levine.RankThreeLowCharts.Chart815
