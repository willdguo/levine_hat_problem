import Levine.ChartWalshData.SignedPivot4_204Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf5, 0xeb], 6, ![
    ⟨extendPacket1 0xb9, extendPacket1 0x40a1⟩,
    ⟨extendPacket1 0x92, extendPacket1 0xc02⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x7ee4⟩,
    ⟨extendPacket1 0xec, extendPacket1 0x6ce8⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x6a70⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc7, extendPacket1 0xb, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xb4, extendPacket1 0xc, extendPacket1 0x120c⟩,
      ⟨extendPacket1 0x26, extendPacket1 0xe, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x32, extendPacket1 0x12, extendPacket1 0x2442⟩,
      ⟨extendPacket1 0x3f, extendPacket1 0x1f, extendPacket1 0x483⟩,
      ⟨extendPacket1 0xc0, extendPacket1 0x20, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0x38, extendPacket1 0x34, extendPacket1 0x6180⟩], [
      ⟨0, 1, extendPacket1 0xb0⟩,
      ⟨0, 2, extendPacket1 0x4513⟩,
      ⟨0, 3, extendPacket1 0xec⟩,
      ⟨0, 4, extendPacket1 0x41ad⟩,
      ⟨0, 5, extendPacket1 0xb0⟩,
      ⟨1, 2, extendPacket1 0x320c⟩,
      ⟨1, 3, extendPacket1 0x91e⟩,
      ⟨1, 4, extendPacket1 0xd2d⟩,
      ⟨1, 5, extendPacket1 0xe04⟩,
      ⟨2, 3, extendPacket1 0x77b⟩,
      ⟨2, 4, extendPacket1 0xee8⟩,
      ⟨2, 5, extendPacket1 0x2512⟩,
      ⟨4, 5, extendPacket1 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb9, extendPacket1 0x1, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x3, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0xd, extendPacket1 0xd, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x11, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x4c, extendPacket1 0x18, extendPacket1 0x618⟩], [
      ⟨0, 1, extendPacket1 0x4190⟩,
      ⟨0, 2, extendPacket1 0x7aa⟩,
      ⟨0, 3, extendPacket1 0xec⟩,
      ⟨0, 4, extendPacket1 0xd1⟩,
      ⟨1, 2, extendPacket1 0xd10⟩,
      ⟨2, 3, extendPacket1 0x71a⟩,
      ⟨2, 4, extendPacket1 0xe89⟩,
      ⟨3, 4, extendPacket1 0x399⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x14, extendPacket1 0x1c, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x25, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x26, extendPacket1 0x66⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x37, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x433⟩,
      ⟨0, 2, extendPacket1 0x2606⟩,
      ⟨0, 3, extendPacket1 0x4120⟩,
      ⟨0, 4, extendPacket1 0x41ad⟩,
      ⟨0, 5, extendPacket1 0x4234⟩,
      ⟨1, 2, extendPacket1 0x326d⟩,
      ⟨1, 4, extendPacket1 0x923⟩,
      ⟨1, 5, extendPacket1 0xe04⟩,
      ⟨2, 3, extendPacket1 0x2140⟩,
      ⟨2, 4, extendPacket1 0x19cb⟩,
      ⟨2, 5, extendPacket1 0x2c50⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2c, extendPacket1 0x28, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x2b, extendPacket1 0x942⟩,
      ⟨extendPacket1 0x35, extendPacket1 0x39, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0xe1, extendPacket1 0x5, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0xca, extendPacket1 0x6, extendPacket1 0x66⟩], [
      ⟨0, 1, extendPacket1 0x40e⟩,
      ⟨0, 2, extendPacket1 0x375⟩,
      ⟨0, 3, extendPacket1 0x3d⟩,
      ⟨0, 4, extendPacket1 0x8d⟩,
      ⟨0, 5, extendPacket1 0x329⟩,
      ⟨1, 2, extendPacket1 0xa37⟩,
      ⟨1, 3, extendPacket1 0x923⟩,
      ⟨1, 4, extendPacket1 0xd2d⟩,
      ⟨1, 5, extendPacket1 0x71a⟩,
      ⟨2, 3, extendPacket1 0x2140⟩,
      ⟨2, 4, extendPacket1 0x2802⟩,
      ⟨2, 5, extendPacket1 0x2c50⟩,
      ⟨3, 4, extendPacket1 0x8d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 204 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204
