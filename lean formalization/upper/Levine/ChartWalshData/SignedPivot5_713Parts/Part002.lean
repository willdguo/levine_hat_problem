import Levine.ChartWalshData.SignedPivot5_713Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_713

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_713


namespace Levine.ChartWalshPrice.SignedPivot5_713

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 713 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_713


namespace Levine.ChartWalshPrice.SignedPivot5_713

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 713 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x35, 0x1cb], 7, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5411⟩,
    ⟨extendPacket0 0xb2, extendPacket0 0x6032⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x14⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x3c28⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x4440⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x700⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x3a80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x51, extendPacket0 0x1, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x1b0, extendPacket0 0x14, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x1c, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x1d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x4520⟩,
      ⟨0, 2, extendPacket0 0x451d⟩,
      ⟨0, 3, extendPacket0 0x549⟩,
      ⟨0, 4, extendPacket0 0x17⟩,
      ⟨1, 4, extendPacket0 0x4520⟩,
      ⟨2, 3, extendPacket0 0x17⟩,
      ⟨3, 4, extendPacket0 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x126, extendPacket0 0xe, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0x102, extendPacket0 0x16, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x18, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x4520⟩,
      ⟨0, 3, extendPacket0 0x574⟩,
      ⟨0, 4, extendPacket0 0x450a⟩,
      ⟨1, 2, extendPacket0 0x20a0⟩,
      ⟨1, 3, extendPacket0 0x2828⟩,
      ⟨1, 4, extendPacket0 0x451d⟩,
      ⟨2, 3, extendPacket0 0x89f⟩,
      ⟨2, 4, extendPacket0 0x17⟩,
      ⟨3, 4, extendPacket0 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_713


namespace Levine.ChartWalshPrice.SignedPivot5_713

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 713 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 713 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_713
