import Levine.ChartWalshData.SignedPivot5_3025Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3025 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3025 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x8080000000000000000000200000000000000000000000000000000000000000000000000000000000200000000080200028a2a8802, 0x4000400000800008488808, 0x800000000000000000001000000000000000000000000000000000000000000000000000000000002004000000002000000000002, 0x1000000000000000000000000000000000000000000000000000000000000000000000000000000010000000400000800080609000, 0xa180000000000000000000100000000000000000000000000000000000000000000000000000000000000000040000000020000180a, 0x3000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000080000000404180c, 0x10800000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000006069006, 0xf000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000830002000700d900, 0x50000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000080000205224008, 0x10000000000000000000000000000000000000000000000000000000000014000400380020001400008, 0x20000000000000000000002010000000000000000000000000000000000000000000000000000000000004000008800800281629900, 0x81000000000000000000000010000000000000000000000000000000000000000000000000000000010010000400a80020009600100, 0x10000000000000000000020100000000000000000000000000000000000000000000000000000000020000004081028002014a8108, 0x400000000000000000000000000000000000000000000000000000000000000000000000000000000100100000082000200832cc10c, 0x40000000000000000000001000000000000000000000000000000000000000000000000000000000002000000000182000209064104]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 3025 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3025 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3025 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3025 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0xeb00eb00eb00eb00eb00eb00eb00eb00b3013300e3015500d5013700e300b3, 0x1d400d50000013b00bb016b01d40155], 3, ![
    ⟨extendPacket0 0x3000300030003000300030003000300860034008200f70086006a006f00f5, extendPacket0 0x333333333333333333333333333333331a3a782862424e3b1a3a18a6358b285d⟩,
    ⟨extendPacket0 0x12c012c012c012c012c012c012c012c01fa014101fa012301fc01f101f10121, extendPacket0 0x67b867b867b867b867b867b867b867b87c9234557c925373628c302130213515⟩,
    ⟨extendPacket0 0x1ca01ca01ca01ca01ca01ca01ca01ca01d3019f01d3003401d4011b011b0034, extendPacket0 0x7cc27cc27cc27cc27cc27cc27cc27cc2560350ff560378281d482ca32ca37828⟩], [
    ⟨8, [
      ⟨extendPacket0 0x3000300030003000300030003000301fa0034002901230028006a006f0121, extendPacket0 0x1000100010001000100010001000100020001000600020006000100010002, extendPacket0 0x330033003300330033003300330033004c80780008910303618008a204830505⟩,
      ⟨extendPacket0 0x12c012c012c012c012c012c012c012c0155019f00ab011700ae011b011b0115, extendPacket0 0x2000200020002000200020002000200050004000700060007000400040006, extendPacket0 0x78007800780078007800780078007804411500508910303618008a204830505⟩,
      ⟨extendPacket0 0x1ca01ca01ca01ca01ca01ca01ca01ca002901ab002901230028006a006f0121, extendPacket0 0x4000400040004000400040004000400060005000600020006000100010002, extendPacket0 0x3480348034803480348034803480348008912805000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x77c077c077c077c077c077c077c077c0061450474a9c70886889062b0ea37088⟩,
      ⟨0, 2, extendPacket0 0x56b456b456b456b456b456b456b456b460014d4060015251230d1a8316a23186⟩,
      ⟨1, 2, extendPacket0 0x36b536b536b536b536b536b536b536b54fad78006360411a0a0a103e158725c9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025
