import Levine.FiveHatJointTables

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_0 : block 0 := by decide +kernel
theorem block_1 : block 1 := by decide +kernel

theorem model_0 : support 0 := by decide +kernel

end Levine.FiveHats.Joint.Checked
