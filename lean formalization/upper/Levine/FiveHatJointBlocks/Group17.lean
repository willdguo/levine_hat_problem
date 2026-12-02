import Levine.FiveHatJointBlocks.Group16

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_34 : block 34 := by decide +kernel
theorem block_35 : block 35 := by decide +kernel

theorem model_17 : support 17 := by decide +kernel

end Levine.FiveHats.Joint.Checked
