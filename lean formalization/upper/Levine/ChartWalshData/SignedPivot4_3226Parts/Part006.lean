import Levine.ChartWalshData.SignedPivot4_3226Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3226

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

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket1 0xa2, extendPacket1 0x402⟩,
    ⟨extendPacket1 0x24, extendPacket1 0x7818⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x71, extendPacket1 0x5001⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x520⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x540⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x6204⟩], [
    ⟨16, [
      ⟨extendPacket1 0x24, extendPacket1 0x2, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0x16, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x1a, extendPacket1 0x2121⟩,
      ⟨extendPacket1 0x4c, extendPacket1 0x26, extendPacket1 0x2d0⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x28, extendPacket1 0x4141⟩], [
      ⟨1, 2, extendPacket1 0x18⟩,
      ⟨1, 3, extendPacket1 0x6001⟩,
      ⟨1, 4, extendPacket1 0x388d⟩,
      ⟨1, 5, extendPacket1 0x5974⟩,
      ⟨2, 4, extendPacket1 0xbec⟩,
      ⟨2, 5, extendPacket1 0xbec⟩,
      ⟨3, 4, extendPacket1 0x1169⟩,
      ⟨3, 5, extendPacket1 0x1169⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0xa4, extendPacket1 0x42, extendPacket1 0x120c⟩,
      ⟨extendPacket1 0xac, extendPacket1 0x46, extendPacket1 0x408c⟩], [
      ⟨1, 2, extendPacket1 0x1089⟩,
      ⟨1, 6, extendPacket1 0x5280⟩,
      ⟨2, 6, extendPacket1 0x284⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3226 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3226 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3226 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226
