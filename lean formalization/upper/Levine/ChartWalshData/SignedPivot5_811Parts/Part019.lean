import Levine.ChartWalshData.SignedPivot5_811Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0xd400d4017100d1, 0xaa00aa00240024], 7, ![
    ⟨extendPacket1 0x1b101b101920192, extendPacket1 0x3b013b0108220822⟩,
    ⟨extendPacket1 0x192019201c801c8, extendPacket1 0x822082210801080⟩,
    ⟨extendPacket1 0x500050015101d1, extendPacket1 0x144014430113a51⟩,
    ⟨extendPacket1 0xe000e001100024, extendPacket1 0xb100b1064047868⟩,
    ⟨extendPacket1 0xa400a401a40090, extendPacket1 0x7228722816280a44⟩,
    ⟨extendPacket1 0x1c801c8008000c0, extendPacket1 0x108010800a400b00⟩,
    ⟨extendPacket1 0x100010001c00100, extendPacket1 0x640064006f006400⟩], [
    ⟨16, [
      ⟨extendPacket1 0x23002300410043, extendPacket1 0x30003000c0005, extendPacket1 0x2222222214143030⟩,
      ⟨extendPacket1 0x1720172001b0019, extendPacket1 0xa000a000f0006, extendPacket1 0x330033000332850⟩,
      ⟨extendPacket1 0x87008700360024, extendPacket1 0x13001300110008, extendPacket1 0x410a410a140a1860⟩,
      ⟨extendPacket1 0x44004401e50043, extendPacket1 0x180018001c0005, extendPacket1 0x60186018002d0000⟩], [
      ⟨0, 1, extendPacket1 0x251c251c002a0000⟩,
      ⟨0, 2, extendPacket1 0x31b73db4⟩,
      ⟨0, 3, extendPacket1 0x378c378c24230925⟩,
      ⟨0, 4, extendPacket1 0x68386838002a0000⟩,
      ⟨1, 2, extendPacket1 0x112d5a⟩,
      ⟨1, 3, extendPacket1 0x115011500000000⟩,
      ⟨1, 4, extendPacket1 0x4c1b4c1b00000000⟩,
      ⟨2, 3, extendPacket1 0x10c4⟩,
      ⟨2, 4, extendPacket1 0x15af0000⟩,
      ⟨3, 4, extendPacket1 0x55be55be15af0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_811
