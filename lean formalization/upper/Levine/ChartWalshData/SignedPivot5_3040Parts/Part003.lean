import Levine.ChartWalshData.SignedPivot5_3040Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3040

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3040


namespace Levine.ChartWalshPrice.SignedPivot5_3040

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3040 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3040


namespace Levine.ChartWalshPrice.SignedPivot5_3040

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3040 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x163], 8, ![
    ⟨extendPacket0 0x161, extendPacket0 0x7e11⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x5418⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x5480⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x2a40⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x620⟩,
    ⟨extendPacket0 0x140, extendPacket0 0x2b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x5, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x39, extendPacket0 0xd, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x67, extendPacket0 0x13, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x5e, extendPacket0 0x1e, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x49d7⟩,
      ⟨0, 2, extendPacket0 0x941⟩,
      ⟨0, 3, extendPacket0 0x43f7⟩,
      ⟨0, 4, extendPacket0 0x2cab⟩,
      ⟨1, 3, extendPacket0 0x4b4⟩,
      ⟨1, 4, extendPacket0 0x61d5⟩,
      ⟨2, 3, extendPacket0 0x4a9⟩,
      ⟨2, 4, extendPacket0 0x4422⟩,
      ⟨3, 4, extendPacket0 0x215e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1ea, extendPacket0 0x14, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x1d3, extendPacket0 0x19, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x68, extendPacket0 0x24, extendPacket0 0x2a80⟩], [
      ⟨0, 2, extendPacket0 0x1e00⟩,
      ⟨0, 3, extendPacket0 0x1e00⟩,
      ⟨0, 4, extendPacket0 0xde8⟩,
      ⟨0, 5, extendPacket0 0x4e02⟩,
      ⟨2, 4, extendPacket0 0x4a9⟩,
      ⟨2, 5, extendPacket0 0x4a9⟩,
      ⟨4, 5, extendPacket0 0x62a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13f, extendPacket0 0x1f, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x21, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x51, extendPacket0 0x29, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x1420⟩,
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x1420⟩,
      ⟨0, 5, extendPacket0 0x1420⟩,
      ⟨1, 3, extendPacket0 0x4b4⟩,
      ⟨2, 3, extendPacket0 0x1d⟩,
      ⟨3, 4, extendPacket0 0x1d⟩,
      ⟨3, 5, extendPacket0 0x1d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb2, extendPacket0 0x18, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x130, extendPacket0 0x28, extendPacket0 0x2244⟩,
      ⟨extendPacket0 0x182, extendPacket0 0x30, extendPacket0 0x4242⟩], [
      ⟨0, 3, extendPacket0 0x61c8⟩,
      ⟨0, 4, extendPacket0 0x37c⟩,
      ⟨0, 5, extendPacket0 0x4096⟩,
      ⟨3, 4, extendPacket0 0x215e⟩,
      ⟨3, 5, extendPacket0 0x37c⟩,
      ⟨4, 5, extendPacket0 0x2143⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3040


namespace Levine.ChartWalshPrice.SignedPivot5_3040

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3040 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3040 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3040
