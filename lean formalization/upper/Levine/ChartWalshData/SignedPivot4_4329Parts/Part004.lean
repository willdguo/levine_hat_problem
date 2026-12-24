import Levine.ChartWalshData.SignedPivot4_4329Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4329 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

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

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x5c], 7, ![
    ⟨extendPacket1 0x39, extendPacket1 0x2b81⟩,
    ⟨extendPacket1 0xca, extendPacket1 0x2582⟩,
    ⟨extendPacket1 0xdc, extendPacket1 0x3b88⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x7a84⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x140⟩,
    ⟨extendPacket1 0x70, extendPacket1 0x510⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x3820⟩], [
    ⟨16, [
      ⟨extendPacket1 0x51, extendPacket1 0x9, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x28, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x29, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0xd2, extendPacket1 0x2a, extendPacket1 0xa14⟩], [
      ⟨0, 1, extendPacket1 0xd64⟩,
      ⟨0, 3, extendPacket1 0x102c⟩,
      ⟨0, 5, extendPacket1 0x15b⟩,
      ⟨1, 3, extendPacket1 0x20d⟩,
      ⟨1, 5, extendPacket1 0x1d4⟩,
      ⟨2, 5, extendPacket1 0x10a3⟩,
      ⟨3, 5, extendPacket1 0x4004⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xdc, extendPacket1 0x4, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x6, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x7, extendPacket1 0x3480⟩], [
      ⟨0, 1, extendPacket1 0x2c10⟩,
      ⟨0, 3, extendPacket1 0x11f8⟩,
      ⟨1, 3, extendPacket1 0x3d9⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x11, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0xea, extendPacket1 0x12, extendPacket1 0x2442⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x17, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x276b⟩,
      ⟨0, 2, extendPacket1 0x10a3⟩,
      ⟨0, 3, extendPacket1 0x11f8⟩,
      ⟨0, 4, extendPacket1 0x1d4⟩,
      ⟨1, 2, extendPacket1 0x412⟩,
      ⟨1, 3, extendPacket1 0x3d9⟩,
      ⟨1, 4, extendPacket1 0x1d4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329


namespace Levine.ChartWalshPrice.SignedPivot4_4329

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4329 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4329 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4329
