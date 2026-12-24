import Levine.ChartWalshData.SignedPivot4_1139Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1139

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

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2a2a0000a2a200000000000000000002000000200000828aaaaaaaaa, 0xccccccccc8c8, 0x9090000919000000000000000000002000000200000464600006060, 0xb0b000000000000000000000000000000000d0d0e0e0e0e0, 0x2121000012120000000000000000000000001000000000004a4a4a4a, 0x282800008380000000000000000000000000000000001c142c282828, 0x2020000212000000000000000000000000010000000000080868280, 0x6b000100000000000000000000000000000010000200d700eb006b00, 0x402a0100a21400000000000000000000000000000002458205aa41aa, 0x4823000100000000000000000000000000001000020013c4014821c8, 0x62080001912600000000000000000000000000000002894689260960, 0x600b0001b0040000000000000000000000000020020007d003e00be0, 0x4a20000112a4000000000000000000020000000000028558a54a210a, 0x43280100833400000000000000000000000000200200c21cc02c4208, 0x68020100219600000000000000000002000000000002489461026980]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1139 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1139 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139
