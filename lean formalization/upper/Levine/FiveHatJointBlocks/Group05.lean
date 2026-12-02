import Levine.FiveHatJointBlocks.Group04

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_10 : block 10 := by decide +kernel
theorem block_11 : block 11 := by decide +kernel

theorem model_5 : support 5 := by decide +kernel

end Levine.FiveHats.Joint.Checked
