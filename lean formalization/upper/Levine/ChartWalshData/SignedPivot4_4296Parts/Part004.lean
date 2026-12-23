import Levine.ChartWalshData.SignedPivot4_4296Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4296 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4296 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4296 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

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

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x3400f1003700e5, 0xba008e00b900bb], 6, ![
    ⟨extendPacket1 0x3100a200a20039, extendPacket1 0x5401774277422b81⟩,
    ⟨extendPacket1 0x820094001100aa, extendPacket1 0x76026808554108c2⟩,
    ⟨extendPacket1 0x40001100400068, extendPacket1 0x444554104447a84⟩,
    ⟨extendPacket1 0x94006000940094, extendPacket1 0x6808050468086808⟩,
    ⟨extendPacket1 0x70005000700070, extendPacket1 0x510045005100510⟩,
    ⟨extendPacket1 0xc800c800c800c8, extendPacket1 0x6ba06ba06ba06ba0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x710011002700c2, extendPacket1 0x50004000b0006, extendPacket1 0x500514410a0a4242⟩,
      ⟨extendPacket1 0xc200c200c50007, extendPacket1 0x60009000e000b, extendPacket1 0x4242424209094242⟩,
      ⟨extendPacket1 0x41007100c300c2, extendPacket1 0x11000c00130006, extendPacket1 0x1111500503030000⟩,
      ⟨extendPacket1 0xc30006002700c2, extendPacket1 0x13001b000b0006, extendPacket1 0x303060600000000⟩,
      ⟨extendPacket1 0x10011002700c2, extendPacket1 0x150004000b0006, extendPacket1 0x55000000000000⟩], [
      ⟨0, 1, extendPacket1 0x402b071260010042⟩,
      ⟨0, 2, extendPacket1 0x1450454800000a0a⟩,
      ⟨0, 3, extendPacket1 0x1124433a4a26⟩,
      ⟨0, 4, extendPacket1 0x527022200470000⟩,
      ⟨0, 5, extendPacket1 0x31200000d0c0000⟩,
      ⟨1, 2, extendPacket1 0x453000001330042⟩,
      ⟨1, 3, extendPacket1 0x12760010042⟩,
      ⟨1, 4, extendPacket1 0x1706000000470000⟩,
      ⟨2, 3, extendPacket1 0x12708284803⟩,
      ⟨2, 4, extendPacket1 0x174000000000000⟩,
      ⟨2, 5, extendPacket1 0x312000000000000⟩,
      ⟨3, 4, extendPacket1 0x44400000000⟩,
      ⟨4, 5, extendPacket1 0x7060000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296
