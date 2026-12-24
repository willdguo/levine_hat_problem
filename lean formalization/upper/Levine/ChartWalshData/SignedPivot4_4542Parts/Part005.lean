import Levine.ChartWalshData.SignedPivot4_4542Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4542 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4542 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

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

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x5e], 7, ![
    ⟨extendPacket2 0x99, extendPacket2 0x3881⟩,
    ⟨extendPacket2 0x42, extendPacket2 0x6022⟩,
    ⟨extendPacket2 0xfc, extendPacket2 0x12a8⟩,
    ⟨extendPacket2 0x68, extendPacket2 0x7884⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1240⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x1410⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x1300⟩], [
    ⟨16, [
      ⟨extendPacket2 0x27, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0xa, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xd, extendPacket2 0x5005⟩], [
      ⟨0, 1, extendPacket2 0x31d7⟩,
      ⟨0, 2, extendPacket2 0x39d2⟩,
      ⟨0, 3, extendPacket2 0x288f⟩,
      ⟨1, 2, extendPacket2 0x2007⟩,
      ⟨1, 3, extendPacket2 0x60a6⟩,
      ⟨2, 3, extendPacket2 0xa7⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xfc, extendPacket2 0x4, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x11, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x1c, extendPacket2 0x2828⟩], [
      ⟨0, 2, extendPacket2 0x39d2⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨0, 4, extendPacket2 0x1298⟩,
      ⟨2, 3, extendPacket2 0x2a⟩,
      ⟨2, 4, extendPacket2 0x123f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb, extendPacket2 0x23, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x29, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x2e, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x31d7⟩,
      ⟨0, 2, extendPacket2 0x39d2⟩,
      ⟨0, 3, extendPacket2 0x288f⟩,
      ⟨1, 2, extendPacket2 0x2007⟩,
      ⟨1, 3, extendPacket2 0x60a6⟩,
      ⟨2, 3, extendPacket2 0xa7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542
