import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1478

namespace Levine.RankThreeLowCharts.Chart1478
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price50251 : RankThreeLowModel.test 50251 = true := by kernel_check_true

private theorem capChecks50251 :
    let q := RankThreeLowModel.row 50251
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50251 :
    let q := RankThreeLowModel.row 50251
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50251 x (List.mem_finRange x)

private theorem price50252 : RankThreeLowModel.test 50252 = true := by kernel_check_true

private theorem capChecks50252 :
    let q := RankThreeLowModel.row 50252
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50252 :
    let q := RankThreeLowModel.row 50252
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50252 x (List.mem_finRange x)

private theorem price50253 : RankThreeLowModel.test 50253 = true := by kernel_check_true

private theorem capChecks50253 :
    let q := RankThreeLowModel.row 50253
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50253 :
    let q := RankThreeLowModel.row 50253
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50253 x (List.mem_finRange x)

private theorem price50254 : RankThreeLowModel.test 50254 = true := by kernel_check_true

private theorem capChecks50254 :
    let q := RankThreeLowModel.row 50254
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50254 :
    let q := RankThreeLowModel.row 50254
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50254 x (List.mem_finRange x)

private theorem price50255 : RankThreeLowModel.test 50255 = true := by kernel_check_true

private theorem capChecks50255 :
    let q := RankThreeLowModel.row 50255
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50255 :
    let q := RankThreeLowModel.row 50255
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50255 x (List.mem_finRange x)

private theorem price50256 : RankThreeLowModel.test 50256 = true := by kernel_check_true

private theorem capChecks50256 :
    let q := RankThreeLowModel.row 50256
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50256 :
    let q := RankThreeLowModel.row 50256
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50256 x (List.mem_finRange x)
private theorem move115157 : moveTest 115157 = true := by kernel_check_true
private theorem target115157 : target (flat 115157) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115158 : moveTest 115158 = true := by kernel_check_true
private theorem target115158 : target (flat 115158) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115159 : moveTest 115159 = true := by kernel_check_true
private theorem target115159 : target (flat 115159) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115160 : moveTest 115160 = true := by kernel_check_true
private theorem target115160 : target (flat 115160) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115161 : moveTest 115161 = true := by kernel_check_true
private theorem target115161 : target (flat 115161) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115162 : moveTest 115162 = true := by kernel_check_true
private theorem target115162 : target (flat 115162) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115163 : moveTest 115163 = true := by kernel_check_true
private theorem target115163 : target (flat 115163) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115164 : moveTest 115164 = true := by kernel_check_true
private theorem target115164 : target (flat 115164) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115165 : moveTest 115165 = true := by kernel_check_true
private theorem target115165 : target (flat 115165) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115166 : moveTest 115166 = true := by kernel_check_true
private theorem target115166 : target (flat 115166) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115167 : moveTest 115167 = true := by kernel_check_true
private theorem target115167 : target (flat 115167) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115168 : moveTest 115168 = true := by kernel_check_true
private theorem target115168 : target (flat 115168) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115169 : moveTest 115169 = true := by kernel_check_true
private theorem target115169 : target (flat 115169) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115170 : moveTest 115170 = true := by kernel_check_true
private theorem target115170 : target (flat 115170) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115171 : moveTest 115171 = true := by kernel_check_true
private theorem target115171 : target (flat 115171) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115172 : moveTest 115172 = true := by kernel_check_true
private theorem target115172 : target (flat 115172) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115173 : moveTest 115173 = true := by kernel_check_true
private theorem target115173 : target (flat 115173) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115174 : moveTest 115174 = true := by kernel_check_true
private theorem target115174 : target (flat 115174) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115175 : moveTest 115175 = true := by kernel_check_true
private theorem target115175 : target (flat 115175) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115176 : moveTest 115176 = true := by kernel_check_true
private theorem target115176 : target (flat 115176) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115177 : moveTest 115177 = true := by kernel_check_true
private theorem target115177 : target (flat 115177) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115178 : moveTest 115178 = true := by kernel_check_true
private theorem target115178 : target (flat 115178) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115179 : moveTest 115179 = true := by kernel_check_true
private theorem target115179 : target (flat 115179) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115180 : moveTest 115180 = true := by kernel_check_true
private theorem target115180 : target (flat 115180) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115181 : moveTest 115181 = true := by kernel_check_true
private theorem target115181 : target (flat 115181) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115182 : moveTest 115182 = true := by kernel_check_true
private theorem target115182 : target (flat 115182) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115183 : moveTest 115183 = true := by kernel_check_true
private theorem target115183 : target (flat 115183) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115184 : moveTest 115184 = true := by kernel_check_true
private theorem target115184 : target (flat 115184) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115185 : moveTest 115185 = true := by kernel_check_true
private theorem target115185 : target (flat 115185) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115186 : moveTest 115186 = true := by kernel_check_true
private theorem target115186 : target (flat 115186) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115187 : moveTest 115187 = true := by kernel_check_true
private theorem target115187 : target (flat 115187) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115188 : moveTest 115188 = true := by kernel_check_true
private theorem target115188 : target (flat 115188) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115189 : moveTest 115189 = true := by kernel_check_true
private theorem target115189 : target (flat 115189) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115190 : moveTest 115190 = true := by kernel_check_true
private theorem target115190 : target (flat 115190) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115191 : moveTest 115191 = true := by kernel_check_true
private theorem target115191 : target (flat 115191) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115192 : moveTest 115192 = true := by kernel_check_true
private theorem target115192 : target (flat 115192) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115193 : moveTest 115193 = true := by kernel_check_true
private theorem target115193 : target (flat 115193) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115194 : moveTest 115194 = true := by kernel_check_true
private theorem target115194 : target (flat 115194) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115195 : moveTest 115195 = true := by kernel_check_true
private theorem target115195 : target (flat 115195) = 50253 := of_decide_eq_true (by kernel_check_true)
private theorem move115196 : moveTest 115196 = true := by kernel_check_true
private theorem target115196 : target (flat 115196) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115197 : moveTest 115197 = true := by kernel_check_true
private theorem target115197 : target (flat 115197) = 50256 := of_decide_eq_true (by kernel_check_true)
private theorem move115198 : moveTest 115198 = true := by kernel_check_true
private theorem target115198 : target (flat 115198) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115199 : moveTest 115199 = true := by kernel_check_true
private theorem target115199 : target (flat 115199) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115200 : moveTest 115200 = true := by kernel_check_true
private theorem target115200 : target (flat 115200) = 50254 := of_decide_eq_true (by kernel_check_true)
private theorem move115201 : moveTest 115201 = true := by kernel_check_true
private theorem target115201 : target (flat 115201) = 50255 := of_decide_eq_true (by kernel_check_true)
private theorem move115202 : moveTest 115202 = true := by kernel_check_true
private theorem target115202 : target (flat 115202) = 50251 := of_decide_eq_true (by kernel_check_true)
private theorem move115203 : moveTest 115203 = true := by kernel_check_true
private theorem target115203 : target (flat 115203) = 50252 := of_decide_eq_true (by kernel_check_true)
private theorem move115204 : moveTest 115204 = true := by kernel_check_true
private theorem target115204 : target (flat 115204) = 50253 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1478 0 = 115157 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1478 = 115205 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1478 id < 116067)
    (h : address 1478 id < RankThreeLowData.upper 1478) :
    moveTest (address 1478 id) = true ∧
    let t := target (flat (address 1478 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1478 id = address 1478 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 115157 = true ∧ _
    rw [target115157]
    exact ⟨move115157, price50252, caps50252⟩
  · change moveTest 115158 = true ∧ _
    rw [target115158]
    exact ⟨move115158, price50252, caps50252⟩
  · change moveTest 115159 = true ∧ _
    rw [target115159]
    exact ⟨move115159, price50254, caps50254⟩
  · change moveTest 115160 = true ∧ _
    rw [target115160]
    exact ⟨move115160, price50254, caps50254⟩
  · change moveTest 115161 = true ∧ _
    rw [target115161]
    exact ⟨move115161, price50256, caps50256⟩
  · change moveTest 115162 = true ∧ _
    rw [target115162]
    exact ⟨move115162, price50256, caps50256⟩
  · change moveTest 115163 = true ∧ _
    rw [target115163]
    exact ⟨move115163, price50251, caps50251⟩
  · change moveTest 115164 = true ∧ _
    rw [target115164]
    exact ⟨move115164, price50251, caps50251⟩
  · change moveTest 115165 = true ∧ _
    rw [target115165]
    exact ⟨move115165, price50253, caps50253⟩
  · change moveTest 115166 = true ∧ _
    rw [target115166]
    exact ⟨move115166, price50253, caps50253⟩
  · change moveTest 115167 = true ∧ _
    rw [target115167]
    exact ⟨move115167, price50255, caps50255⟩
  · change moveTest 115168 = true ∧ _
    rw [target115168]
    exact ⟨move115168, price50255, caps50255⟩
  · change moveTest 115169 = true ∧ _
    rw [target115169]
    exact ⟨move115169, price50256, caps50256⟩
  · change moveTest 115170 = true ∧ _
    rw [target115170]
    exact ⟨move115170, price50256, caps50256⟩
  · change moveTest 115171 = true ∧ _
    rw [target115171]
    exact ⟨move115171, price50253, caps50253⟩
  · change moveTest 115172 = true ∧ _
    rw [target115172]
    exact ⟨move115172, price50253, caps50253⟩
  · change moveTest 115173 = true ∧ _
    rw [target115173]
    exact ⟨move115173, price50251, caps50251⟩
  · change moveTest 115174 = true ∧ _
    rw [target115174]
    exact ⟨move115174, price50251, caps50251⟩
  · change moveTest 115175 = true ∧ _
    rw [target115175]
    exact ⟨move115175, price50255, caps50255⟩
  · change moveTest 115176 = true ∧ _
    rw [target115176]
    exact ⟨move115176, price50255, caps50255⟩
  · change moveTest 115177 = true ∧ _
    rw [target115177]
    exact ⟨move115177, price50252, caps50252⟩
  · change moveTest 115178 = true ∧ _
    rw [target115178]
    exact ⟨move115178, price50252, caps50252⟩
  · change moveTest 115179 = true ∧ _
    rw [target115179]
    exact ⟨move115179, price50254, caps50254⟩
  · change moveTest 115180 = true ∧ _
    rw [target115180]
    exact ⟨move115180, price50254, caps50254⟩
  · change moveTest 115181 = true ∧ _
    rw [target115181]
    exact ⟨move115181, price50253, caps50253⟩
  · change moveTest 115182 = true ∧ _
    rw [target115182]
    exact ⟨move115182, price50252, caps50252⟩
  · change moveTest 115183 = true ∧ _
    rw [target115183]
    exact ⟨move115183, price50251, caps50251⟩
  · change moveTest 115184 = true ∧ _
    rw [target115184]
    exact ⟨move115184, price50256, caps50256⟩
  · change moveTest 115185 = true ∧ _
    rw [target115185]
    exact ⟨move115185, price50256, caps50256⟩
  · change moveTest 115186 = true ∧ _
    rw [target115186]
    exact ⟨move115186, price50255, caps50255⟩
  · change moveTest 115187 = true ∧ _
    rw [target115187]
    exact ⟨move115187, price50254, caps50254⟩
  · change moveTest 115188 = true ∧ _
    rw [target115188]
    exact ⟨move115188, price50255, caps50255⟩
  · change moveTest 115189 = true ∧ _
    rw [target115189]
    exact ⟨move115189, price50254, caps50254⟩
  · change moveTest 115190 = true ∧ _
    rw [target115190]
    exact ⟨move115190, price50253, caps50253⟩
  · change moveTest 115191 = true ∧ _
    rw [target115191]
    exact ⟨move115191, price50252, caps50252⟩
  · change moveTest 115192 = true ∧ _
    rw [target115192]
    exact ⟨move115192, price50251, caps50251⟩
  · change moveTest 115193 = true ∧ _
    rw [target115193]
    exact ⟨move115193, price50251, caps50251⟩
  · change moveTest 115194 = true ∧ _
    rw [target115194]
    exact ⟨move115194, price50252, caps50252⟩
  · change moveTest 115195 = true ∧ _
    rw [target115195]
    exact ⟨move115195, price50253, caps50253⟩
  · change moveTest 115196 = true ∧ _
    rw [target115196]
    exact ⟨move115196, price50256, caps50256⟩
  · change moveTest 115197 = true ∧ _
    rw [target115197]
    exact ⟨move115197, price50256, caps50256⟩
  · change moveTest 115198 = true ∧ _
    rw [target115198]
    exact ⟨move115198, price50254, caps50254⟩
  · change moveTest 115199 = true ∧ _
    rw [target115199]
    exact ⟨move115199, price50255, caps50255⟩
  · change moveTest 115200 = true ∧ _
    rw [target115200]
    exact ⟨move115200, price50254, caps50254⟩
  · change moveTest 115201 = true ∧ _
    rw [target115201]
    exact ⟨move115201, price50255, caps50255⟩
  · change moveTest 115202 = true ∧ _
    rw [target115202]
    exact ⟨move115202, price50251, caps50251⟩
  · change moveTest 115203 = true ∧ _
    rw [target115203]
    exact ⟨move115203, price50252, caps50252⟩
  · change moveTest 115204 = true ∧ _
    rw [target115204]
    exact ⟨move115204, price50253, caps50253⟩

theorem checked1478Local : Checked (Archive.basis 3 1478) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1478.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1478 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1478
    (row1478.sound (by decide) tags1478 terminal1478 replay1478) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1478.hits (RankThreeLowData.stars 1478) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1478.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1478 localChecks id ordered f high


#print axioms checked1478Local

end Levine.RankThreeLowCharts.Chart1478
