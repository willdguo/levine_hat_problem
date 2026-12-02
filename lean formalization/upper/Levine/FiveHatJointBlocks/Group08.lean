import Levine.FiveHatJointBlocks.Group07

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_16 : block 16 := by decide +kernel
theorem block_17 : block 17 := by decide +kernel

theorem model_8 : support 8 := by decide +kernel

end Levine.FiveHats.Joint.Checked
