import Levine.ChartWalshData.SignedPivot4_3569Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_3569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xe0081], 7, ![
    ⟨extendPacket1 0x710022, extendPacket1 0x54016602⟩,
    ⟨extendPacket1 0x2a0034, extendPacket1 0x19827808⟩,
    ⟨extendPacket1 0xbc0008, extendPacket1 0x31887f80⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x1240124⟩,
    ⟨extendPacket1 0x500050, extendPacket1 0x1300130⟩,
    ⟨extendPacket1 0x600060, extendPacket1 0x1400140⟩,
    ⟨extendPacket1 0x8000f1, extendPacket1 0x36006201⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2a0016, extendPacket1 0x20003, extendPacket1 0x19800a0a⟩,
      ⟨extendPacket1 0x6a0008, extendPacket1 0xa0004, extendPacket1 0x18062a80⟩,
      ⟨extendPacket1 0x1b001e, extendPacket1 0xb0007, extendPacket1 0x483208a⟩,
      ⟨extendPacket1 0xa70016, extendPacket1 0xf0003, extendPacket1 0x5050000⟩], [
      ⟨0, 1, extendPacket1 0x8a2a80⟩,
      ⟨0, 2, extendPacket1 0x6010283⟩,
      ⟨0, 3, extendPacket1 0x15e0000⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 3, extendPacket1 0x1a090000⟩,
      ⟨2, 3, extendPacket1 0x1d40000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3569
