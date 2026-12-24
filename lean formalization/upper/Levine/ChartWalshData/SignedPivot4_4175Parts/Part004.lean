import Levine.ChartWalshData.SignedPivot4_4175Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000008a2a20200020000008280aaaaa2a2, 0x4000008c4c4000000040000c4c4c8c8c4c4, 0x1000000000040000000000020000000000464600006666, 0x100010000000101000e0e0100000000000c0c0e0f0e0e0, 0x100000001000004242000002000000524200004242, 0x200000000000000002404100000040000140400182424, 0x10008682000000000000000082928686, 0x4001000e700000002000000d700eb00e700, 0x1000000000040000000000100000000000000041aa45a2, 0x38403c823c4, 0x200000000000010008166100000040000914689428166, 0x2000000000000000007c002000200000007c00bf003e0, 0x8a5420000000000008542a14a8542, 0x100010000000100008c320020000000000c304c318c204, 0x100000001000006186000000040000418449924186]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4175 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4175 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175
