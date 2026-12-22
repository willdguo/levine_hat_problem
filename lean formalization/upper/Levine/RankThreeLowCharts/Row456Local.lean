import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0456

namespace Levine.RankThreeLowCharts.Chart456
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price27625 : RankThreeLowModel.test 27625 = true := by kernel_check_true

private theorem capChecks27625 :
    let q := RankThreeLowModel.row 27625
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps27625 :
    let q := RankThreeLowModel.row 27625
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks27625 x (List.mem_finRange x)

private theorem price27626 : RankThreeLowModel.test 27626 = true := by kernel_check_true

private theorem capChecks27626 :
    let q := RankThreeLowModel.row 27626
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps27626 :
    let q := RankThreeLowModel.row 27626
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks27626 x (List.mem_finRange x)

private theorem price27627 : RankThreeLowModel.test 27627 = true := by kernel_check_true

private theorem capChecks27627 :
    let q := RankThreeLowModel.row 27627
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps27627 :
    let q := RankThreeLowModel.row 27627
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks27627 x (List.mem_finRange x)

private theorem price27628 : RankThreeLowModel.test 27628 = true := by kernel_check_true

private theorem capChecks27628 :
    let q := RankThreeLowModel.row 27628
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps27628 :
    let q := RankThreeLowModel.row 27628
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks27628 x (List.mem_finRange x)

private theorem price27629 : RankThreeLowModel.test 27629 = true := by kernel_check_true

private theorem capChecks27629 :
    let q := RankThreeLowModel.row 27629
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps27629 :
    let q := RankThreeLowModel.row 27629
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks27629 x (List.mem_finRange x)
private theorem move74013 : moveTest 74013 = true := by kernel_check_true
private theorem target74013 : target (flat 74013) = 27627 := of_decide_eq_true (by kernel_check_true)
private theorem move74014 : moveTest 74014 = true := by kernel_check_true
private theorem target74014 : target (flat 74014) = 27629 := of_decide_eq_true (by kernel_check_true)
private theorem move74015 : moveTest 74015 = true := by kernel_check_true
private theorem target74015 : target (flat 74015) = 27625 := of_decide_eq_true (by kernel_check_true)
private theorem move74016 : moveTest 74016 = true := by kernel_check_true
private theorem target74016 : target (flat 74016) = 27628 := of_decide_eq_true (by kernel_check_true)
private theorem move74017 : moveTest 74017 = true := by kernel_check_true
private theorem target74017 : target (flat 74017) = 27626 := of_decide_eq_true (by kernel_check_true)
private theorem move74018 : moveTest 74018 = true := by kernel_check_true
private theorem target74018 : target (flat 74018) = 27626 := of_decide_eq_true (by kernel_check_true)
private theorem move74019 : moveTest 74019 = true := by kernel_check_true
private theorem target74019 : target (flat 74019) = 27628 := of_decide_eq_true (by kernel_check_true)
private theorem move74020 : moveTest 74020 = true := by kernel_check_true
private theorem target74020 : target (flat 74020) = 27625 := of_decide_eq_true (by kernel_check_true)
private theorem move74021 : moveTest 74021 = true := by kernel_check_true
private theorem target74021 : target (flat 74021) = 27627 := of_decide_eq_true (by kernel_check_true)
private theorem move74022 : moveTest 74022 = true := by kernel_check_true
private theorem target74022 : target (flat 74022) = 27629 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 456 0 = 74013 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 456 = 74023 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 456 id < 116067)
    (h : address 456 id < RankThreeLowData.upper 456) :
    moveTest (address 456 id) = true ∧
    let t := target (flat (address 456 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 456 id = address 456 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 74013 = true ∧ _
    rw [target74013]
    exact ⟨move74013, price27627, caps27627⟩
  · change moveTest 74014 = true ∧ _
    rw [target74014]
    exact ⟨move74014, price27629, caps27629⟩
  · change moveTest 74015 = true ∧ _
    rw [target74015]
    exact ⟨move74015, price27625, caps27625⟩
  · change moveTest 74016 = true ∧ _
    rw [target74016]
    exact ⟨move74016, price27628, caps27628⟩
  · change moveTest 74017 = true ∧ _
    rw [target74017]
    exact ⟨move74017, price27626, caps27626⟩
  · change moveTest 74018 = true ∧ _
    rw [target74018]
    exact ⟨move74018, price27626, caps27626⟩
  · change moveTest 74019 = true ∧ _
    rw [target74019]
    exact ⟨move74019, price27628, caps27628⟩
  · change moveTest 74020 = true ∧ _
    rw [target74020]
    exact ⟨move74020, price27625, caps27625⟩
  · change moveTest 74021 = true ∧ _
    rw [target74021]
    exact ⟨move74021, price27627, caps27627⟩
  · change moveTest 74022 = true ∧ _
    rw [target74022]
    exact ⟨move74022, price27629, caps27629⟩

theorem checked456Local : Checked (Archive.basis 3 456) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row456.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 456 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal456
    (row456.sound (by decide) tags456 terminal456 replay456) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index456.hits (RankThreeLowData.stars 456) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index456.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 456 localChecks id ordered f high


#print axioms checked456Local

end Levine.RankThreeLowCharts.Chart456
