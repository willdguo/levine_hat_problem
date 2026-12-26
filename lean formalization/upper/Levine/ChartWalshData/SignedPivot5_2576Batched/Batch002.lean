import Levine.ChartWalshData.SignedPivot5_2576Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2576 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2576 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2576

namespace Levine.ChartWalshPrice.SignedPivot5_2576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0xa0aaa88, 0x4000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000004008c88ccc, 0x100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004400000066, 0x100000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000e0d070, 0x40000000000000000000000000000000000000000000000000000000000a4a5a58, 0x2000000000000000000000000000000000000000000000000000000004082c3c38, 0x4000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000049692, 0x400000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000c00ee00, 0x1200000000000000000004000000000000000000000000000000000000004a8502a, 0x400000000000000000000000000000000000000000000000000000004002cc02cc, 0x100000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000004408669866, 0x10000000000000000000000000000000000000000000000000000000000100000000000000000000400000000000000000000000000000000000000c800cf0, 0x400000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000448845a, 0x4020c822c, 0x8862886]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2576

namespace Levine.ChartWalshPrice.SignedPivot5_2576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2576 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2576 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2576

namespace Levine.ChartWalshPrice.SignedPivot5_2576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2576

namespace Levine.ChartWalshPrice.SignedPivot5_2576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2576 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2576

namespace Levine.ChartWalshPrice.SignedPivot5_2576

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2576 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x9d009d009d01b1019100be00140193], 3, ![
    ⟨extendPacket0 0x20002000200b700b6004c01770003, extendPacket0 0x6666666666665e1f0b4a04d8283f3333⟩,
    ⟨extendPacket0 0x810081008100e000e100a00023012d, extendPacket0 0x405540554055167043251550336332fd⟩,
    ⟨extendPacket0 0x1000100010000a200a3003601cb01cb, extendPacket0 0x600060006000733626631e4a3a933a93⟩], [
    ⟨8, [
      ⟨extendPacket0 0x20002000200b700b6003601540003, extendPacket0 0x10001000100010001000400030001, extendPacket0 0x660066006600061803480a0a120c2211⟩,
      ⟨extendPacket0 0x830083008300a200a3009600bc01cb, extendPacket0 0x30003000300040004000600050004, extendPacket0 0x222222222222033006600a0a120c2211⟩,
      ⟨extendPacket0 0x1830183018300150015003601540003, extendPacket0 0x70007000700050005000400030001, extendPacket0 0x44224422442205280528000000000000⟩], [
      ⟨0, 1, extendPacket0 0x78007800780112216a2104f1c8d1c82⟩,
      ⟨0, 2, extendPacket0 0x152f152f152f13d814581170112d32fd⟩,
      ⟨1, 2, extendPacket0 0x612461246124140a138a0a721e251122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2576
