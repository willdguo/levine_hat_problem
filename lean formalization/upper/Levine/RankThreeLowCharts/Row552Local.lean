import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0552

namespace Levine.RankThreeLowCharts.Chart552
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price32987 : RankThreeLowModel.test 32987 = true := by kernel_check_true

private theorem capChecks32987 :
    let q := RankThreeLowModel.row 32987
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32987 :
    let q := RankThreeLowModel.row 32987
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32987 x (List.mem_finRange x)

private theorem price32988 : RankThreeLowModel.test 32988 = true := by kernel_check_true

private theorem capChecks32988 :
    let q := RankThreeLowModel.row 32988
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32988 :
    let q := RankThreeLowModel.row 32988
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32988 x (List.mem_finRange x)

private theorem price32989 : RankThreeLowModel.test 32989 = true := by kernel_check_true

private theorem capChecks32989 :
    let q := RankThreeLowModel.row 32989
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32989 :
    let q := RankThreeLowModel.row 32989
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32989 x (List.mem_finRange x)

private theorem price32990 : RankThreeLowModel.test 32990 = true := by kernel_check_true

private theorem capChecks32990 :
    let q := RankThreeLowModel.row 32990
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32990 :
    let q := RankThreeLowModel.row 32990
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32990 x (List.mem_finRange x)

private theorem price32991 : RankThreeLowModel.test 32991 = true := by kernel_check_true

private theorem capChecks32991 :
    let q := RankThreeLowModel.row 32991
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32991 :
    let q := RankThreeLowModel.row 32991
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32991 x (List.mem_finRange x)

private theorem price32992 : RankThreeLowModel.test 32992 = true := by kernel_check_true

private theorem capChecks32992 :
    let q := RankThreeLowModel.row 32992
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32992 :
    let q := RankThreeLowModel.row 32992
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32992 x (List.mem_finRange x)

private theorem price32993 : RankThreeLowModel.test 32993 = true := by kernel_check_true

private theorem capChecks32993 :
    let q := RankThreeLowModel.row 32993
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32993 :
    let q := RankThreeLowModel.row 32993
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32993 x (List.mem_finRange x)

private theorem price32994 : RankThreeLowModel.test 32994 = true := by kernel_check_true

private theorem capChecks32994 :
    let q := RankThreeLowModel.row 32994
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32994 :
    let q := RankThreeLowModel.row 32994
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32994 x (List.mem_finRange x)

private theorem price32995 : RankThreeLowModel.test 32995 = true := by kernel_check_true

private theorem capChecks32995 :
    let q := RankThreeLowModel.row 32995
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32995 :
    let q := RankThreeLowModel.row 32995
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32995 x (List.mem_finRange x)

private theorem price32996 : RankThreeLowModel.test 32996 = true := by kernel_check_true

private theorem capChecks32996 :
    let q := RankThreeLowModel.row 32996
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32996 :
    let q := RankThreeLowModel.row 32996
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32996 x (List.mem_finRange x)

private theorem price32997 : RankThreeLowModel.test 32997 = true := by kernel_check_true

private theorem capChecks32997 :
    let q := RankThreeLowModel.row 32997
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32997 :
    let q := RankThreeLowModel.row 32997
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32997 x (List.mem_finRange x)

private theorem price32998 : RankThreeLowModel.test 32998 = true := by kernel_check_true

private theorem capChecks32998 :
    let q := RankThreeLowModel.row 32998
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32998 :
    let q := RankThreeLowModel.row 32998
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32998 x (List.mem_finRange x)

private theorem price32999 : RankThreeLowModel.test 32999 = true := by kernel_check_true

private theorem capChecks32999 :
    let q := RankThreeLowModel.row 32999
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32999 :
    let q := RankThreeLowModel.row 32999
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32999 x (List.mem_finRange x)

private theorem price33000 : RankThreeLowModel.test 33000 = true := by kernel_check_true

private theorem capChecks33000 :
    let q := RankThreeLowModel.row 33000
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps33000 :
    let q := RankThreeLowModel.row 33000
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks33000 x (List.mem_finRange x)

private theorem price33001 : RankThreeLowModel.test 33001 = true := by kernel_check_true

private theorem capChecks33001 :
    let q := RankThreeLowModel.row 33001
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps33001 :
    let q := RankThreeLowModel.row 33001
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks33001 x (List.mem_finRange x)

private theorem price33002 : RankThreeLowModel.test 33002 = true := by kernel_check_true

private theorem capChecks33002 :
    let q := RankThreeLowModel.row 33002
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps33002 :
    let q := RankThreeLowModel.row 33002
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks33002 x (List.mem_finRange x)

private theorem price33003 : RankThreeLowModel.test 33003 = true := by kernel_check_true

private theorem capChecks33003 :
    let q := RankThreeLowModel.row 33003
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps33003 :
    let q := RankThreeLowModel.row 33003
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks33003 x (List.mem_finRange x)
private theorem move83874 : moveTest 83874 = true := by kernel_check_true
private theorem target83874 : target (flat 83874) = 32998 := of_decide_eq_true (by kernel_check_true)
private theorem move83875 : moveTest 83875 = true := by kernel_check_true
private theorem target83875 : target (flat 83875) = 32993 := of_decide_eq_true (by kernel_check_true)
private theorem move83876 : moveTest 83876 = true := by kernel_check_true
private theorem target83876 : target (flat 83876) = 32987 := of_decide_eq_true (by kernel_check_true)
private theorem move83877 : moveTest 83877 = true := by kernel_check_true
private theorem target83877 : target (flat 83877) = 32999 := of_decide_eq_true (by kernel_check_true)
private theorem move83878 : moveTest 83878 = true := by kernel_check_true
private theorem target83878 : target (flat 83878) = 32995 := of_decide_eq_true (by kernel_check_true)
private theorem move83879 : moveTest 83879 = true := by kernel_check_true
private theorem target83879 : target (flat 83879) = 32991 := of_decide_eq_true (by kernel_check_true)
private theorem move83880 : moveTest 83880 = true := by kernel_check_true
private theorem target83880 : target (flat 83880) = 33002 := of_decide_eq_true (by kernel_check_true)
private theorem move83881 : moveTest 83881 = true := by kernel_check_true
private theorem target83881 : target (flat 83881) = 32994 := of_decide_eq_true (by kernel_check_true)
private theorem move83882 : moveTest 83882 = true := by kernel_check_true
private theorem target83882 : target (flat 83882) = 32988 := of_decide_eq_true (by kernel_check_true)
private theorem move83883 : moveTest 83883 = true := by kernel_check_true
private theorem target83883 : target (flat 83883) = 33003 := of_decide_eq_true (by kernel_check_true)
private theorem move83884 : moveTest 83884 = true := by kernel_check_true
private theorem target83884 : target (flat 83884) = 33000 := of_decide_eq_true (by kernel_check_true)
private theorem move83885 : moveTest 83885 = true := by kernel_check_true
private theorem target83885 : target (flat 83885) = 32992 := of_decide_eq_true (by kernel_check_true)
private theorem move83886 : moveTest 83886 = true := by kernel_check_true
private theorem target83886 : target (flat 83886) = 32990 := of_decide_eq_true (by kernel_check_true)
private theorem move83887 : moveTest 83887 = true := by kernel_check_true
private theorem target83887 : target (flat 83887) = 33001 := of_decide_eq_true (by kernel_check_true)
private theorem move83888 : moveTest 83888 = true := by kernel_check_true
private theorem target83888 : target (flat 83888) = 32997 := of_decide_eq_true (by kernel_check_true)
private theorem move83889 : moveTest 83889 = true := by kernel_check_true
private theorem target83889 : target (flat 83889) = 32989 := of_decide_eq_true (by kernel_check_true)
private theorem move83890 : moveTest 83890 = true := by kernel_check_true
private theorem target83890 : target (flat 83890) = 32996 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 552 0 = 83874 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 552 = 83891 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 552 id < 116067)
    (h : address 552 id < RankThreeLowData.upper 552) :
    moveTest (address 552 id) = true ∧
    let t := target (flat (address 552 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 552 id = address 552 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 83874 = true ∧ _
    rw [target83874]
    exact ⟨move83874, price32998, caps32998⟩
  · change moveTest 83875 = true ∧ _
    rw [target83875]
    exact ⟨move83875, price32993, caps32993⟩
  · change moveTest 83876 = true ∧ _
    rw [target83876]
    exact ⟨move83876, price32987, caps32987⟩
  · change moveTest 83877 = true ∧ _
    rw [target83877]
    exact ⟨move83877, price32999, caps32999⟩
  · change moveTest 83878 = true ∧ _
    rw [target83878]
    exact ⟨move83878, price32995, caps32995⟩
  · change moveTest 83879 = true ∧ _
    rw [target83879]
    exact ⟨move83879, price32991, caps32991⟩
  · change moveTest 83880 = true ∧ _
    rw [target83880]
    exact ⟨move83880, price33002, caps33002⟩
  · change moveTest 83881 = true ∧ _
    rw [target83881]
    exact ⟨move83881, price32994, caps32994⟩
  · change moveTest 83882 = true ∧ _
    rw [target83882]
    exact ⟨move83882, price32988, caps32988⟩
  · change moveTest 83883 = true ∧ _
    rw [target83883]
    exact ⟨move83883, price33003, caps33003⟩
  · change moveTest 83884 = true ∧ _
    rw [target83884]
    exact ⟨move83884, price33000, caps33000⟩
  · change moveTest 83885 = true ∧ _
    rw [target83885]
    exact ⟨move83885, price32992, caps32992⟩
  · change moveTest 83886 = true ∧ _
    rw [target83886]
    exact ⟨move83886, price32990, caps32990⟩
  · change moveTest 83887 = true ∧ _
    rw [target83887]
    exact ⟨move83887, price33001, caps33001⟩
  · change moveTest 83888 = true ∧ _
    rw [target83888]
    exact ⟨move83888, price32997, caps32997⟩
  · change moveTest 83889 = true ∧ _
    rw [target83889]
    exact ⟨move83889, price32989, caps32989⟩
  · change moveTest 83890 = true ∧ _
    rw [target83890]
    exact ⟨move83890, price32996, caps32996⟩

theorem checked552Local : Checked (Archive.basis 3 552) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row552.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 552 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal552
    (row552.sound (by decide) tags552 terminal552 replay552) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index552.hits (RankThreeLowData.stars 552) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index552.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 552 localChecks id ordered f high


#print axioms checked552Local

end Levine.RankThreeLowCharts.Chart552
