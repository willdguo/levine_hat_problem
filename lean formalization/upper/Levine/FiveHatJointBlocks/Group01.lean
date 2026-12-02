import Levine.FiveHatJointBlocks.Group00

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_2 : block 2 := by decide +kernel
theorem block_3 : block 3 := by decide +kernel

theorem model_1 : support 1 := by decide +kernel

end Levine.FiveHats.Joint.Checked
