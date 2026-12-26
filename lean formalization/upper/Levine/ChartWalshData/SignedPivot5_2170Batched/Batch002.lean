import Levine.ChartWalshData.SignedPivot5_2170Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2170 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2170 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2170

namespace Levine.ChartWalshPrice.SignedPivot5_2170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x2008080000000a00aa8008, 0x400400000000000000000000000000000004000040000000000000000000000000000000000000000000800000400040000000000000084c0000008c40c08008, 0x100000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000440000000600000000, 0x401000100000000000000000000000000000000040000000000000000000000000000000000000000000800000400040000000000020004000000090d0600060, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000048000000000a580048, 0x140010000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000001c18300028, 0x82820000, 0x42000000000001000000000000000000000000004000000000000000000000000000000000000000000080000000000000000000000009000200020059008100, 0x2140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a41a20082, 0x2040000000001000000000000000000000400000000000000000000000000000000000000000000000000000040004000000000000001080200028c11c80080, 0x1000000000000002008000000000609408102, 0x21000100000010000000000000000000000000000000000000000000000000000000000000000000000000000400040000000000000010002000290027000e0, 0x2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000080000000a80400142, 0x421400100000010000000000000000000004000040000000000000000000000000000000000000000000800000000000000000000020010c02000214c3280120, 0x40000000241920082]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2170

namespace Levine.ChartWalshPrice.SignedPivot5_2170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2170 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2170 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2170

namespace Levine.ChartWalshPrice.SignedPivot5_2170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2170

namespace Levine.ChartWalshPrice.SignedPivot5_2170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2170 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2170

namespace Levine.ChartWalshPrice.SignedPivot5_2170

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2170 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0x1a601a601a601a601a601a601a60136005100f500c100d700b700c700c70076, 0x1d801d801d801d801d801d801d801a8009e009b009e0179011900b9005901d8], 3, ![
    ⟨extendPacket0 0x100010001000100010001000100010006000700060006000600060006017c, extendPacket0 0x555555555555555555555555555555551e1e4b4b1e1e1e1e1e1e1e1e1e1e42bc⟩,
    ⟨extendPacket0 0x18001800180018001800180018000600da000a000a00110011000b000b0024, extendPacket0 0x7f847f847f847f847f847f847f841e1e0cd219e619e6555155514cb34cb37828⟩,
    ⟨extendPacket0 0x220022002200220022002200220012001900110012002300220013001301d0, extendPacket0 0x663666366636663666366636663666622ad15551666233636636333733375104⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1000100010001000100010001000700060016001800170011001800180024, extendPacket0 0x1000100010001000100010001000300010005000600030002000600060002, extendPacket0 0x55005500550055005500550055004b0018180618618003034141618061802828⟩,
      ⟨extendPacket0 0x1800180018001800180018001800130019001b001e00230017001e001e01f4, extendPacket0 0x2000200020002000200020002000500040006000700040003000700070006, extendPacket0 0x66006600660066006600660066002211285004b0618003034141618061802828⟩,
      ⟨extendPacket0 0x220022002200220022002200220014001f001c001800170011001800180024, extendPacket0 0x4000400040004000400040004000600050007000600030002000600060002, extendPacket0 0x22222222222222222222222222224830304802a8000000000000000000000000⟩,
      ⟨extendPacket0 0x23002300230023002300230023001500060016001800170011001800180024, extendPacket0 0x5000500050005000500050005000700010005000600030002000600060002, extendPacket0 0x1122112211221122112211221122212100000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x463446344634463446344634463408112a8036e943a2136125e543a243a25104⟩,
      ⟨0, 2, extendPacket0 0x12a612a612a612a612a612a612a6412031fa3456692252d2548169226922584b⟩,
      ⟨1, 2, extendPacket0 0x235c235c235c235c235c235c235c2a800a0a06530a0a1197148c0a0a0a0a6876⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2170
