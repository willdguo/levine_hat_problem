import Levine.ChartWalshData.SignedPivot5_114Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 114 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 114 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1250125012501b50155012501f5012500c500550124016701a7016601f60086,
  0x1eb01eb01eb019b017b015b013b013b002b002b01ea01a90169017801280038]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x7900790079017901f9007901f10079007101b101f100da0152007901b10071, fill 0x2a812a812a8140a141812a813e012a8155013e413e0118820c022a813e415501⟩,
  ⟨fill 0xda00da00da00da00da00da009200d200da00da00da01f101f100d200d200da, fill 0x188218821882188218821882674267021882188218823e013e01670267021882⟩,
  ⟨fill 0xec00ec00ec01100190001801d000ec002801a801a801a80064016c01e00018, fill 0x688068806886a246b047f846b4406887f9014901490149078286d886b507f84⟩,
  ⟨fill 0x480048004800a8002800ec00000000016c00000000000001c00000000000ec, fill 0x7fc07fc07fc07eb07f900688000000006d880000000000006b40000000000688⟩], [
  ⟨0, 1, fill 0x12e012e012e009b009b012c40a7c069c11d0149014f014b812d821ac035c119c⟩,
  ⟨0, 2, fill 0xce00ce00ce009b009b0140a06ea2606114a19aa18ea1c691c51237607aa140a⟩,
  ⟨0, 3, fill 0x140a140a140a00ae01ee0cc40000000011d00000000000000e89000000001494⟩,
  ⟨1, 2, fill 0xaf10af10af109b009b000000e89228510891d291c6918ea06d2228506ed13a0⟩,
  ⟨1, 3, fill 0x98d08cd0ad50000000011d0000000000000140a0000000012b5⟩,
  ⟨2, 3, fill 0x923092300000000000001c30000000000001a83000000000483⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 114 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114
