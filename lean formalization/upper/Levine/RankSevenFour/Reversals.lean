import Levine.RankSevenFour.Restrictions

/-! Twelve groups of ten incidence lists, including all their colorings.
Each bit comparison handles all 512 orientations at once. -/
namespace Levine.RankSeven.Fourth
open SignedCorePrice RemainingCores
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def group (q : Fin 12) := (List.range 10).all fun j =>
  (graphList 2)[10*q.val+j]?.all (passes codes prices)

private theorem groups0 : group 0 = true := by kernel_check_true
private theorem groups1 : group 1 = true := by kernel_check_true
private theorem groups2 : group 2 = true := by kernel_check_true
private theorem groups3 : group 3 = true := by kernel_check_true
private theorem groups4 : group 4 = true := by kernel_check_true
private theorem groups5 : group 5 = true := by kernel_check_true
private theorem groups6 : group 6 = true := by kernel_check_true
private theorem groups7 : group 7 = true := by kernel_check_true
private theorem groups8 : group 8 = true := by kernel_check_true
private theorem groups9 : group 9 = true := by kernel_check_true
private theorem groups10 : group 10 = true := by kernel_check_true
private theorem groups11 : group 11 = true := by kernel_check_true

private theorem groups : ∀ q, group q = true := by
  intro q
  fin_cases q
  · exact groups0
  · exact groups1
  · exact groups2
  · exact groups3
  · exact groups4
  · exact groups5
  · exact groups6
  · exact groups7
  · exact groups8
  · exact groups9
  · exact groups10
  · exact groups11

theorem reversals : (graphList 2).all (passes codes prices) = true := by
  apply List.all_eq_true.mpr
  intro stars mem
  obtain ⟨j,lt,rfl⟩ := List.mem_iff_getElem.mp mem
  have len : (graphList 2).length = 120 := by decide +kernel
  let q : Fin 12 := ⟨j/10,by omega⟩
  have h := groups q
  unfold group at h
  have ok := List.all_eq_true.mp h (j%10) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have e : 10*q.val+j%10 = j := Nat.div_add_mod j 10
  rw [e,List.getElem?_eq_getElem lt,Option.all_some] at ok
  exact ok

end Levine.RankSeven.Fourth
