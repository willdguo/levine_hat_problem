import Levine.FiveHatJointBlocks.Group15

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_32 : block 32 := by decide +kernel
theorem block_33 : block 33 := by decide +kernel

theorem model_16 : support 16 := by decide +kernel

end Levine.FiveHats.Joint.Checked
