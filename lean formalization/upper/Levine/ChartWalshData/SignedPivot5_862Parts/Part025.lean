import Levine.ChartWalshData.SignedPivot5_862Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_862

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x138013b], 8, ![
    ⟨extendPacket2 0x710131, extendPacket2 0x54010501⟩,
    ⟨extendPacket2 0x1920124, extendPacket2 0x38222828⟩,
    ⟨extendPacket2 0x12400d2, extendPacket2 0x28286922⟩,
    ⟨extendPacket2 0x1500150, extendPacket2 0x51045104⟩,
    ⟨extendPacket2 0x1600160, extendPacket2 0x51105110⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x1400140⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0xe000e00⟩,
    ⟨extendPacket2 0x1c801c8, extendPacket2 0x20802080⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1240015, extendPacket2 0x40003, extendPacket2 0x28280909⟩,
      ⟨extendPacket2 0x501f6, extendPacket2 0xd0006, extendPacket2 0x924410a⟩,
      ⟨extendPacket2 0x1e60047, extendPacket2 0xe0047, extendPacket2 0x410a4803⟩,
      ⟨extendPacket2 0x440015, extendPacket2 0x140003, extendPacket2 0x60180000⟩,
      ⟨extendPacket2 0x860015, extendPacket2 0x1e0003, extendPacket2 0x1e0000⟩], [
      ⟨0, 1, extendPacket2 0xa20077c⟩,
      ⟨0, 2, extendPacket2 0x416b⟩,
      ⟨0, 3, extendPacket2 0x51560000⟩,
      ⟨0, 4, extendPacket2 0x50020000⟩,
      ⟨0, 6, extendPacket2 0x157⟩,
      ⟨1, 2, extendPacket2 0xb5d⟩,
      ⟨1, 3, extendPacket2 0x4a350000⟩,
      ⟨1, 4, extendPacket2 0x21de0000⟩,
      ⟨1, 6, extendPacket2 0xc21⟩,
      ⟨2, 6, extendPacket2 0x416b⟩,
      ⟨3, 4, extendPacket2 0x10170000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_862
