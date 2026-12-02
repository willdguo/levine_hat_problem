import Levine.FiveHatJointBlocks.Group19

/-! All 400 placements and 21 support tables are checked. The imported groups run in sequence so each kernel verification releases its temporary memory. -/

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

private theorem all_blocks (b : Fin 40) : block b := by
  fin_cases b
  · exact block_0
  · exact block_1
  · exact block_2
  · exact block_3
  · exact block_4
  · exact block_5
  · exact block_6
  · exact block_7
  · exact block_8
  · exact block_9
  · exact block_10
  · exact block_11
  · exact block_12
  · exact block_13
  · exact block_14
  · exact block_15
  · exact block_16
  · exact block_17
  · exact block_18
  · exact block_19
  · exact block_20
  · exact block_21
  · exact block_22
  · exact block_23
  · exact block_24
  · exact block_25
  · exact block_26
  · exact block_27
  · exact block_28
  · exact block_29
  · exact block_30
  · exact block_31
  · exact block_32
  · exact block_33
  · exact block_34
  · exact block_35
  · exact block_36
  · exact block_37
  · exact block_38
  · exact block_39

theorem case_facts (k : Case) : facts k := by
  let b : Fin 40 := ⟨k.val/10, by omega⟩
  let i : Fin 10 := ⟨k.val%10, Nat.mod_lt _ (by decide)⟩
  have e : index b i = k := Fin.ext (Nat.div_add_mod _ _)
  exact e ▸ all_blocks b i

theorem model_support (k : Model) : support k := by
  fin_cases k
  · exact model_0
  · exact model_1
  · exact model_2
  · exact model_3
  · exact model_4
  · exact model_5
  · exact model_6
  · exact model_7
  · exact model_8
  · exact model_9
  · exact model_10
  · exact model_11
  · exact model_12
  · exact model_13
  · exact model_14
  · exact model_15
  · exact model_16
  · exact model_17
  · exact model_18
  · exact model_19
  · exact model_20

end Levine.FiveHats.Joint.Checked
