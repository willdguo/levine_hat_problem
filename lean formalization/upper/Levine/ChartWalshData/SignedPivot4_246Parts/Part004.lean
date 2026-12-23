import Levine.ChartWalshData.SignedPivot4_246Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 246 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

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

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x67, 0x7b], 6, ![
    ⟨extendPacket1 0x39, extendPacket1 0x2ac1⟩,
    ⟨extendPacket1 0x5a, extendPacket1 0x1ac2⟩,
    ⟨extendPacket1 0x98, extendPacket1 0x5a84⟩,
    ⟨extendPacket1 0xac, extendPacket1 0x22e8⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x2630⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2500⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22, extendPacket1 0x16, extendPacket1 0x4242⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x17, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x4c, extendPacket1 0x18, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x1a, extendPacket1 0xa0a⟩], [
      ⟨0, 1, extendPacket1 0xc4⟩,
      ⟨0, 2, extendPacket1 0x4ad8⟩,
      ⟨0, 3, extendPacket1 0xc4⟩,
      ⟨0, 4, extendPacket1 0x744⟩,
      ⟨1, 2, extendPacket1 0x4b⟩,
      ⟨1, 3, extendPacket1 0x83f⟩,
      ⟨1, 4, extendPacket1 0x528⟩,
      ⟨2, 3, extendPacket1 0x73⟩,
      ⟨2, 4, extendPacket1 0x528⟩,
      ⟨3, 4, extendPacket1 0x744⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x39, extendPacket1 0x1, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x34, extendPacket1 0xc, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0xd, extendPacket1 0xd, extendPacket1 0x2a8⟩], [
      ⟨0, 1, extendPacket1 0x3154⟩,
      ⟨0, 2, extendPacket1 0x3b88⟩,
      ⟨0, 3, extendPacket1 0x23fa⟩,
      ⟨1, 3, extendPacket1 0x2955⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 246 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246
