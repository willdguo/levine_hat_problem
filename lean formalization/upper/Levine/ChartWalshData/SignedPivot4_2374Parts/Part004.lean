import Levine.ChartWalshData.SignedPivot4_2374Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2374 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x22], 7, ![
    ⟨extendPacket1 0x51, extendPacket1 0x5641⟩,
    ⟨extendPacket1 0xc4, extendPacket1 0x5258⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7c80⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x14⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x4c02⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x300⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x2a20⟩], [
    ⟨16, [
      ⟨extendPacket1 0x48, extendPacket1 0x4, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x5, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x12, extendPacket1 0x1e00⟩], [
      ⟨0, 1, extendPacket1 0x13a0⟩,
      ⟨0, 2, extendPacket1 0x3ba2⟩,
      ⟨0, 4, extendPacket1 0x13a0⟩,
      ⟨1, 2, extendPacket1 0xc21⟩,
      ⟨2, 4, extendPacket1 0xc21⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x41, extendPacket1 0x9, extendPacket1 0x1414⟩,
      ⟨extendPacket1 0x9, extendPacket1 0xd, extendPacket1 0x2094⟩,
      ⟨extendPacket1 0x3f, extendPacket1 0x17, extendPacket1 0x3480⟩], [
      ⟨0, 2, extendPacket1 0xc68⟩,
      ⟨0, 3, extendPacket1 0x140a⟩,
      ⟨0, 4, extendPacket1 0x1ca8⟩,
      ⟨1, 2, extendPacket1 0x34e3⟩,
      ⟨2, 3, extendPacket1 0x20bc⟩,
      ⟨2, 4, extendPacket1 0x20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2374 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2374 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374
