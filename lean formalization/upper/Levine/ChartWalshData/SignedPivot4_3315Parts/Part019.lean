import Levine.ChartWalshData.SignedPivot4_3315Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_3315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xd5, 0xb9], 6, ![
    ⟨extendPacket1 0xd6, extendPacket1 0x590a⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x780c⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x4760⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x4110⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x3880⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x2, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0xf1, extendPacket1 0xa, extendPacket1 0x1221⟩,
      ⟨extendPacket1 0x2, extendPacket1 0xd, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x21, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x28, extendPacket1 0x780⟩], [
      ⟨0, 2, extendPacket1 0x48b1⟩,
      ⟨0, 3, extendPacket1 0x49ed⟩,
      ⟨0, 5, extendPacket1 0x48b1⟩,
      ⟨1, 3, extendPacket1 0x16e7⟩,
      ⟨1, 5, extendPacket1 0x440⟩,
      ⟨2, 3, extendPacket1 0x20eb⟩,
      ⟨2, 5, extendPacket1 0x2802⟩,
      ⟨3, 5, extendPacket1 0xac7⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x25, extendPacket1 0x6, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x27, extendPacket1 0xb, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0x61⟩,
      ⟨0, 2, extendPacket1 0x888⟩,
      ⟨0, 3, extendPacket1 0x195d⟩,
      ⟨1, 2, extendPacket1 0x133⟩,
      ⟨1, 3, extendPacket1 0x1087⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3315
