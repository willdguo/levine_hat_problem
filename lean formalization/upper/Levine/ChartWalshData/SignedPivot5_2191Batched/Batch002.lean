import Levine.ChartWalshData.SignedPivot5_2191Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2191 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2191 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x20000000000000000000000000000000000000080a0000000000020000800000800a2028888, 0x80040000000004000008000000400000c888, 0x200000000000000000000000000000000000000000400000000000004000000004000000000, 0x408000000000000020000000000000a0009000, 0x100000000000000000000000000040000000000000000000000000000002025000, 0x2400000000000000000000080020001404, 0x100000000000000000000000000000808400000000040004000000000000001404, 0x10000000000000000000000000000000100000002000000000000000000000000000000000000000000000000000400050002000800a400f800, 0xa000000000000000000000000004001008, 0x1000000020000000000000000000000000000000000004000000000000000000100020000400204310c, 0x1000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000002000000000004000069904, 0x1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000200000004000580, 0x100000000000000001000000000000000000000000000000000000000000400010800000000a4002508, 0x200000000000200008020000000204800c, 0x1000000000000000000000000000000010000000000000000100000000000000000000000000000008000000000000001000000080020066084]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2191 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2191 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2191 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191

namespace Levine.ChartWalshPrice.SignedPivot5_2191

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2191 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x193], 3, ![
    ⟨extendPacket0 0x3, extendPacket0 0x3333⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5551⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3, extendPacket0 0x1, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x3, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x7, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0xa0e⟩,
      ⟨0, 2, extendPacket0 0x3484⟩,
      ⟨1, 2, extendPacket0 0x29ad⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x4, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x5, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0x2211⟩], [
      ⟨0, 1, extendPacket0 0x725c⟩,
      ⟨0, 2, extendPacket0 0x3484⟩,
      ⟨1, 2, extendPacket0 0x3007⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2191
