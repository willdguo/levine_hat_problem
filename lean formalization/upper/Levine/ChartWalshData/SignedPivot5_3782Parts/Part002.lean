import Levine.ChartWalshData.SignedPivot5_3782Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3782 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3782 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1e901e901e901e901e901e901e901e901a90199005900c601250032011301d2,
  0x1a901f80199016901f8]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x62006200620062006200620062006201ea00220022006a01e2007c01a20139, fill 0x6322632263226322632263226322632244a2662266221ca23b2202a83e226381⟩,
  ⟨fill 0x1f401f401f401f401f401f401f401f4007c007c01f400f9003401790048007c, fill 0x2528252825282528252825282528252802a802a825283e81782866817a8002a8⟩,
  ⟨fill 0xc000c000c000c000c000c000c000c0017901790080007c0048002201500062, fill 0x1404140414041404140414041404140466816681110402a87a8066224c106322⟩,
  ⟨fill 0xa000a000a000a000a000a000a000a00000000000d000000000000000000000, fill 0x1140114011401140114011401140114000000000141000000000000000000000⟩,
  ⟨fill 0x180018001800180018001800180018000000000018000000000000000000000, fill 0x5800580058005800580058005800580000000000580000000000000000000000⟩], [
  ⟨0, 1, fill 0x4d544d544d544d544d544d544d544d5407d507d54d5402a84a8107324c500332⟩,
  ⟨0, 2, fill 0x1c481c481c481c481c481c481c481c4802a802a8191807d5482907854a8102a8⟩,
  ⟨0, 3, fill 0x19351935193519351935193519351935000000001c6500000000000000000000⟩,
  ⟨1, 2, fill 0x5e20732000005e20a6202a80e4303d1⟩,
  ⟨1, 3, fill 0x19351935193519351935193519351935000000001c6500000000000000000000⟩,
  ⟨1, 4, fill 0x5057505750575057505750575057505700000000505700000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3782 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3782
