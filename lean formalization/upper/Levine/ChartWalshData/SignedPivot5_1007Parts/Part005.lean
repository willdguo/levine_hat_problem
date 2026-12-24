import Levine.ChartWalshData.SignedPivot5_1007Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1007 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1007


namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1007 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x173, 0x11d], 7, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x1608⟩,
    ⟨extendPacket0 0x9a, extendPacket0 0x3582⟩,
    ⟨extendPacket0 0x110, extendPacket0 0x4204⟩,
    ⟨extendPacket0 0x128, extendPacket0 0x3d90⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x10a0⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x3cc0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xfd, extendPacket0 0x13, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x1b9, extendPacket0 0x21, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x123, extendPacket0 0x25, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xf6, extendPacket0 0x26, extendPacket0 0x2222⟩], [
      ⟨0, 1, extendPacket0 0x5272⟩,
      ⟨0, 2, extendPacket0 0x30db⟩,
      ⟨0, 4, extendPacket0 0x508c⟩,
      ⟨0, 5, extendPacket0 0x507e⟩,
      ⟨1, 2, extendPacket0 0x26f7⟩,
      ⟨1, 4, extendPacket0 0x6a5⟩,
      ⟨1, 5, extendPacket0 0x6a5⟩,
      ⟨2, 4, extendPacket0 0x4a9⟩,
      ⟨2, 5, extendPacket0 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d5, extendPacket0 0x3, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0xe, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0x49, extendPacket0 0x19, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x107b⟩,
      ⟨0, 2, extendPacket0 0x44ac⟩,
      ⟨0, 3, extendPacket0 0x4005⟩,
      ⟨0, 4, extendPacket0 0x4a9⟩,
      ⟨0, 5, extendPacket0 0x14d2⟩,
      ⟨1, 2, extendPacket0 0x20c⟩,
      ⟨1, 3, extendPacket0 0x20c⟩,
      ⟨1, 5, extendPacket0 0x14d2⟩,
      ⟨2, 3, extendPacket0 0x20c⟩,
      ⟨2, 4, extendPacket0 0x4a9⟩,
      ⟨3, 4, extendPacket0 0x20c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x128, extendPacket0 0x10, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x16, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x19c, extendPacket0 0x1a, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x1420⟩,
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨1, 2, extendPacket0 0x549⟩,
      ⟨1, 3, extendPacket0 0x45b⟩,
      ⟨1, 4, extendPacket0 0x8a2⟩,
      ⟨2, 3, extendPacket0 0x549⟩,
      ⟨2, 4, extendPacket0 0x850⟩,
      ⟨3, 4, extendPacket0 0xf2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd3, extendPacket0 0x1d, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x106, extendPacket0 0x1e, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x5272⟩,
      ⟨0, 2, extendPacket0 0xf2⟩,
      ⟨0, 3, extendPacket0 0x20c⟩,
      ⟨0, 4, extendPacket0 0x8a2⟩,
      ⟨1, 2, extendPacket0 0xf2⟩,
      ⟨1, 3, extendPacket0 0x4005⟩,
      ⟨1, 4, extendPacket0 0x8a2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1007


namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1007 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1007 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1007


namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1007 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1007
