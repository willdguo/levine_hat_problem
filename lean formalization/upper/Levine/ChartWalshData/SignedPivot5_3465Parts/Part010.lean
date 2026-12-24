import Levine.ChartWalshData.SignedPivot5_3465Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_3465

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

end Levine.ChartWalshPrice.SignedPivot5_3465

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0x2101d3, 0x1be004c], 7, ![
    ⟨extendPacket1 0xc201b1, extendPacket1 0x61424101⟩,
    ⟨extendPacket1 0x5401f4, extendPacket1 0x79486d08⟩,
    ⟨extendPacket1 0x18001ea, extendPacket1 0x14040c82⟩,
    ⟨extendPacket1 0x1b10180, extendPacket1 0x41011404⟩,
    ⟨extendPacket1 0x1100110, extendPacket1 0x12101210⟩,
    ⟨extendPacket1 0x880148, extendPacket1 0x79806ca0⟩,
    ⟨extendPacket1 0x1c001a0, extendPacket1 0x15201440⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1270031, extendPacket1 0xb0009, extendPacket1 0x48030505⟩,
      ⟨extendPacket1 0x186002f, extendPacket1 0x13000f, extendPacket1 0xa0a0483⟩,
      ⟨extendPacket1 0x6008e, extendPacket1 0x17001e, extendPacket1 0x6180186⟩,
      ⟨extendPacket1 0x1210031, extendPacket1 0x1c0009, extendPacket1 0x44110000⟩], [
      ⟨0, 1, extendPacket1 0x41200567⟩,
      ⟨0, 2, extendPacket1 0x55b801ab⟩,
      ⟨0, 3, extendPacket1 0x1ab046e⟩,
      ⟨0, 4, extendPacket1 0x50370000⟩,
      ⟨1, 2, extendPacket1 0x14980000⟩,
      ⟨1, 3, extendPacket1 0x9230c44⟩,
      ⟨1, 4, extendPacket1 0x18340567⟩,
      ⟨2, 3, extendPacket1 0x15330c44⟩,
      ⟨2, 4, extendPacket1 0x168800a2⟩,
      ⟨3, 4, extendPacket1 0x1117046e⟩,
      ⟨4, 6, extendPacket1 0x58f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3465 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3465 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465
