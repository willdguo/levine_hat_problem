import Levine.ChartWalshData.SignedPivot4_1586Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xa9], 7, ![
    ⟨extendPacket1 0xb2, extendPacket1 0x4022⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x5428⟩,
    ⟨extendPacket1 0x31, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x40, extendPacket1 0xa10⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x2640⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x5380⟩], [
    ⟨16, [
      ⟨extendPacket1 0x21, extendPacket1 0xc, extendPacket1 0x505⟩,
      ⟨extendPacket1 0xc5, extendPacket1 0xe, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x13, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x50, extendPacket1 0x18, extendPacket1 0xa14⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x1b, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0xb0, extendPacket1 0x28, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x29, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x3e, extendPacket1 0x528⟩], [
      ⟨0, 3, extendPacket1 0x2a⟩,
      ⟨0, 4, extendPacket1 0x810⟩,
      ⟨0, 5, extendPacket1 0x2040⟩,
      ⟨1, 2, extendPacket1 0x181⟩,
      ⟨1, 3, extendPacket1 0x2a⟩,
      ⟨1, 4, extendPacket1 0x83a⟩,
      ⟨1, 5, extendPacket1 0x163a⟩,
      ⟨2, 4, extendPacket1 0x5c8⟩,
      ⟨2, 5, extendPacket1 0x1108⟩,
      ⟨3, 4, extendPacket1 0xac0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x56, extendPacket1 0x3, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x67, extendPacket1 0x7, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x32, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0x2c, extendPacket1 0x42, extendPacket1 0x528⟩], [
      ⟨0, 1, extendPacket1 0x14c0⟩,
      ⟨0, 2, extendPacket1 0x410a⟩,
      ⟨0, 4, extendPacket1 0x40a1⟩,
      ⟨0, 5, extendPacket1 0x40a1⟩,
      ⟨1, 2, extendPacket1 0x5c8⟩,
      ⟨1, 4, extendPacket1 0x1089⟩,
      ⟨1, 5, extendPacket1 0x699⟩,
      ⟨1, 6, extendPacket1 0x37b⟩,
      ⟨2, 5, extendPacket1 0x1610⟩,
      ⟨2, 6, extendPacket1 0x718⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x31, extendPacket1 0x4, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x21, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x25, extendPacket1 0x3300⟩], [
      ⟨0, 1, extendPacket1 0x14c0⟩,
      ⟨0, 2, extendPacket1 0x4120⟩,
      ⟨0, 5, extendPacket1 0x40a1⟩,
      ⟨1, 2, extendPacket1 0x5e2⟩,
      ⟨1, 5, extendPacket1 0x6b3⟩,
      ⟨1, 6, extendPacket1 0x351⟩,
      ⟨2, 5, extendPacket1 0x3398⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1586 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1586 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1586 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1586


namespace Levine.ChartWalshPrice.SignedPivot4_1586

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

end Levine.ChartWalshPrice.SignedPivot4_1586
