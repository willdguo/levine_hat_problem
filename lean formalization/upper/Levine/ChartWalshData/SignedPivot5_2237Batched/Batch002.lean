import Levine.ChartWalshData.SignedPivot5_2237Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x0, 0x0, 0x200000000000000000000000000000000000000000000000000000000000000002, 0x300000000000000000000000000000000000000000000000000000000000000000, 0x100000000000000000000000000000000000000000000000000000000000100002, 0x0, 0x100002, 0x21000000, 0x0, 0x21000000, 0x200000000000000000000000000000000000000000000000000000000000000002, 0x300000000000000000000000000000000000000000000000000000000001100000, 0x100000000000000000000000000000000000000000000000000000000021100002, 0x1100000, 0x21100002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2237 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2237 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2237 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2237 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x92009200920122, 0x13900fd00ed0075], 3, ![
    ⟨extendPacket0 0x400f500f40005, extendPacket0 0x78780e495b1c2d2d⟩,
    ⟨extendPacket0 0x1b50121012101b5, extendPacket0 0x4f49152515254f49⟩,
    ⟨extendPacket0 0xcb0037003600c9, extendPacket0 0x6f834b1f1e4a09e5⟩], [
    ⟨8, [
      ⟨extendPacket0 0x40037003601b5, extendPacket0 0x1000400040002, extendPacket0 0x60600a0a0a0a4b00⟩,
      ⟨extendPacket0 0xcb011601170179, extendPacket0 0x4000600060007, extendPacket0 0x61800a0a0a0a4b00⟩,
      ⟨extendPacket0 0xcf0037003601b5, extendPacket0 0x5000400040002, extendPacket0 0x1e0000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a800a0f1c8243d6⟩,
      ⟨0, 2, extendPacket0 0x6ba0348534850a58⟩,
      ⟨1, 2, extendPacket0 0x28500483120e630e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237

namespace Levine.ChartWalshPrice.SignedPivot5_2237

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2237 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2237 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2237
