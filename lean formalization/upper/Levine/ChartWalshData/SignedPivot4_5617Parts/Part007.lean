import Levine.ChartWalshData.SignedPivot4_5617Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5617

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

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x54, 0x5a], 6, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x2041⟩,
    ⟨extendPacket2 0x2a, extendPacket2 0x1882⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x5e64⟩,
    ⟨extendPacket2 0x3c, extendPacket2 0x688⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x7470⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x5f00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0xa, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x13, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x19, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x18cf⟩,
      ⟨0, 2, extendPacket2 0xc1a⟩,
      ⟨0, 3, extendPacket2 0xdf⟩,
      ⟨1, 2, extendPacket2 0x11c9⟩,
      ⟨1, 3, extendPacket2 0x8a⟩,
      ⟨1, 4, extendPacket2 0x8a⟩,
      ⟨2, 3, extendPacket2 0x5c3⟩,
      ⟨2, 4, extendPacket2 0x140a⟩,
      ⟨3, 4, extendPacket2 0x8a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xaa, extendPacket2 0x6, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x26, extendPacket2 0x66⟩], [
      ⟨1, 2, extendPacket2 0x1b28⟩,
      ⟨1, 4, extendPacket2 0x1824⟩,
      ⟨1, 5, extendPacket2 0xa0a⟩,
      ⟨2, 4, extendPacket2 0x1e00⟩,
      ⟨2, 5, extendPacket2 0xc4f⟩,
      ⟨4, 5, extendPacket2 0x624⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5617 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5617 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5617 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617
