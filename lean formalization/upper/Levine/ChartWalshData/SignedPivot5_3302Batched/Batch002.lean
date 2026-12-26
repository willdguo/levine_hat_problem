import Levine.ChartWalshData.SignedPivot5_3302Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3302 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3302 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x220000000000000000000000000000000000000000000000000000000000082808, 0xc40000000000000000000000000000000000000000000000000c0000000008484c, 0x260000000000000000000000000000000000000000000000000000000000006464, 0x600000000000000000000000000000000000000000000000000000000000307060, 0x8020000000000000000000000000000000000000000000000000000000000005848, 0x8240000000000000000000000000000000000000000000000000c00000000302c0c, 0x860000000000000000000000000000000000000000000000000000000000000004, 0x9000000000000000000000000000000000000000000000000000c00000000007c00, 0x1a0000000000000000000000000000000000000000000000000040000000020142a, 0x1400000000000000000000000000000000000000000000000000000000001040048, 0x9600000000000000000000000000000000000000000000000000800000001240062, 0xe00000000000000000000000000000000000000000000000000c00000001000c60, 0x40000000000000000000000000000000000000000000000000040000000118244a, 0xc0028, 0x800000000146802]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 3302 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3302 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3302 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302

namespace Levine.ChartWalshPrice.SignedPivot5_3302

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3302 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0x1ba000001bb015b01ea0169016801a7006701b3016300e20191006b01970162], 3, ![
    ⟨extendPacket0 0x1000100030003000100020001000300030003000300010002000300030001, extendPacket0 0x5555555533333333555566665555333333333333333355556666333333335555⟩,
    ⟨extendPacket0 0xa000200d0010600da01070002000500050106008001930004000400050193, extendPacket0 0x19e6666615147e1e0cf22b4b66662d2d2d2d7e1e14204707787878782d2d4707⟩,
    ⟨extendPacket0 0x12000401d800fa001500fb00040008000800fa010101a900080009000801a9, extendPacket0 0x667278780a940cb62d3959e378787f807f800cb635555eb17f802ad57f805eb1⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb000300030003000100020003000b000b0003000300010006000a000d003a, extendPacket0 0x3000300010001000100010003000500050001000100010003000500060006, extendPacket0 0x480321120330030355000066121200334092122100335500181810a4408c08a2⟩,
      ⟨extendPacket0 0x12000501080106001501070005000d000d01060101003a000a000d000e003b, extendPacket0 0x4000500060002000400020005000600060002000400060005000600070007, extendPacket0 0x6600210c07800a0a052809420c0c002d408c1e0000551980198010a4408c08a2⟩,
      ⟨extendPacket0 0x130006010b0105001401050006000e000e01050102003b000c000a000d003a, extendPacket0 0x5000600070003000500030006000700070003000500070006000500060006, extendPacket0 0x3003001e04b00909502809241e1e001e001e0c2100664c800198000000000000⟩,
      ⟨extendPacket0 0x18000300030003000100020003000b000b0003000300010006000a000d003a, extendPacket0 0x6000300010001000100010003000500050001000100010003000500060006, extendPacket0 0x1e00000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7e017176052807ff052850b7463e553f6a5e1e55554865292c991a3438cc140a⟩,
      ⟨0, 2, extendPacket0 0x6001657c13a07e54514a2949583e052868896054145f7c8329b10cbc68890da0⟩,
      ⟨1, 2, extendPacket0 0xa0a745e32503231454060544b9e112262832170112211413dbb06b630113548⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3302
