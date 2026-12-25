import Levine.ChartWalshData.SignedPivot4_3840Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3840 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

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

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x92009200b10041, 0xf800c500f200f2], 6, ![
    ⟨extendPacket1 0xb900b100340034, extendPacket1 0x72810d0178087808⟩,
    ⟨extendPacket1 0xf4000800080008, extendPacket1 0x25087f807f807f80⟩,
    ⟨extendPacket1 0xea00e200f10022, extendPacket1 0x44823b0208256602⟩,
    ⟨extendPacket1 0x48002000900090, extendPacket1 0x7aa4006458305830⟩,
    ⟨extendPacket1 0x60009400e200f1, extendPacket1 0x54020483b020825⟩,
    ⟨extendPacket1 0x9000f000a000a0, extendPacket1 0x58305d7058405840⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e000800080008, extendPacket1 0x6000200020002, extendPacket1 0x208a330007802a80⟩,
      ⟨extendPacket1 0x5001200130016, extendPacket1 0xb002400140005, extendPacket1 0x2409222203030a0a⟩,
      ⟨extendPacket1 0x1b001a001b001e, extendPacket1 0xd002600160007, extendPacket1 0x48311220483208a⟩], [
      ⟨0, 1, extendPacket1 0x200d0000000008d9⟩,
      ⟨0, 2, extendPacket1 0x228f000000002ad1⟩,
      ⟨1, 2, extendPacket1 0x44a17120ed90282⟩,
      ⟨1, 3, extendPacket1 0x208a006800000000⟩,
      ⟨1, 4, extendPacket1 0x21454f830000⟩,
      ⟨1, 5, extendPacket1 0x330900000000⟩,
      ⟨2, 3, extendPacket1 0x282006800000000⟩,
      ⟨2, 4, extendPacket1 0x214509680000⟩,
      ⟨2, 5, extendPacket1 0x4a500000000⟩,
      ⟨3, 4, extendPacket1 0x40e90000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
