import Levine.ChartWalshData.SignedPivot4_297Parts.Part055

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xf200f200520072, 0xd400d400740024], 3, ![
    ⟨extendPacket4 0x1000100010001, extendPacket4 0x5555555555555555⟩,
    ⟨extendPacket4 0x8000800080008, extendPacket4 0x7f807f807f807f80⟩,
    ⟨extendPacket4 0x16001600160012, extendPacket4 0x1e1a1e1a1e1a6662⟩], [
    ⟨16, [
      ⟨extendPacket4 0x16001600160001, extendPacket4 0x4000400040001, extendPacket4 0x1818181818185050⟩,
      ⟨extendPacket4 0x17001700170009, extendPacket4 0x5000500050003, extendPacket4 0x4848484848482850⟩,
      ⟨extendPacket4 0x1e001e001e0012, extendPacket4 0x6000600060004, extendPacket4 0x6018601860186060⟩,
      ⟨extendPacket4 0x1f001f001f001a, extendPacket4 0x7000700070006, extendPacket4 0x3048304830481860⟩], [
      ⟨0, 1, extendPacket4 0x7e607e607e603a18⟩,
      ⟨0, 2, extendPacket4 0x780078007805a08⟩,
      ⟨1, 2, extendPacket4 0x511051105112828⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1000100010013, extendPacket4 0x1000100010005, extendPacket4 0x5050505050500033⟩,
      ⟨extendPacket4 0x800080008001b, extendPacket4 0x2000200020007, extendPacket4 0x7800780078000033⟩,
      ⟨extendPacket4 0x9000900090013, extendPacket4 0x3000300030005, extendPacket4 0x2850285028500000⟩], [
      ⟨0, 1, extendPacket4 0x7e607e607e600671⟩,
      ⟨0, 2, extendPacket4 0x780078007800780⟩,
      ⟨1, 2, extendPacket4 0x51105110511056e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
