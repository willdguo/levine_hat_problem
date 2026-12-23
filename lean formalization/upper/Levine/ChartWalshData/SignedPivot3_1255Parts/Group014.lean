import Levine.ChartWalshData.SignedPivot3_1255Parts.Group013


namespace Levine.ChartWalshPrice.SignedPivot3_1255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x19], 6, ![
    ⟨extendPacket1 0x22, extendPacket1 0x6742⟩,
    ⟨extendPacket1 0x3c, extendPacket1 0x688⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x67c4⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x1810⟩,
    ⟨extendPacket1 0x78, extendPacket1 0x66e0⟩], [
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0x7, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x46, extendPacket1 0xb, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x1b, extendPacket1 0x1212⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x1c, extendPacket1 0x55⟩], [
      ⟨0, 1, extendPacket1 0x584⟩,
      ⟨0, 2, extendPacket1 0x1259⟩,
      ⟨0, 3, extendPacket1 0x4e5⟩,
      ⟨0, 4, extendPacket1 0x123f⟩,
      ⟨1, 2, extendPacket1 0x1717⟩,
      ⟨1, 3, extendPacket1 0x66⟩,
      ⟨1, 4, extendPacket1 0x1011⟩,
      ⟨2, 3, extendPacket1 0x1077⟩,
      ⟨2, 4, extendPacket1 0x1011⟩,
      ⟨3, 4, extendPacket1 0x66⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x44, extendPacket1 0x22, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x29, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x2e, extendPacket1 0x4224⟩], [
      ⟨0, 1, extendPacket1 0x2720⟩,
      ⟨0, 2, extendPacket1 0x4408⟩,
      ⟨0, 3, extendPacket1 0x60ad⟩,
      ⟨0, 5, extendPacket1 0x1cd⟩,
      ⟨1, 2, extendPacket1 0x706⟩,
      ⟨1, 3, extendPacket1 0x66⟩,
      ⟨2, 3, extendPacket1 0x66⟩,
      ⟨2, 5, extendPacket1 0x66⟩,
      ⟨3, 5, extendPacket1 0x161⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x3, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x33, extendPacket1 0x5, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x6, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x58, extendPacket1 0x8, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x22e⟩,
      ⟨0, 2, extendPacket1 0x351f⟩,
      ⟨0, 3, extendPacket1 0x6600⟩,
      ⟨1, 2, extendPacket1 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x49, extendPacket1 0xc, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0x6b, extendPacket1 0xd, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x75, extendPacket1 0xe, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x62, extendPacket1 0x11, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x4e5⟩,
      ⟨0, 2, extendPacket1 0x7611⟩,
      ⟨0, 3, extendPacket1 0x66ac⟩,
      ⟨0, 4, extendPacket1 0x6600⟩,
      ⟨1, 2, extendPacket1 0x1011⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x7c, extendPacket1 0x12, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x5e, extendPacket1 0x13, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x51, extendPacket1 0x14, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x73, extendPacket1 0x15, extendPacket1 0x2211⟩], [
      ⟨0, 1, extendPacket1 0x6328⟩,
      ⟨0, 2, extendPacket1 0x6001⟩,
      ⟨1, 2, extendPacket1 0x706⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x4, extendPacket1 0x32, extendPacket1 0x2850⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x35, extendPacket1 0xc12⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x1, extendPacket1 0x2442⟩], [
      ⟨0, 1, extendPacket1 0x25c4⟩,
      ⟨0, 2, extendPacket1 0x22e⟩,
      ⟨0, 4, extendPacket1 0x2c7f⟩,
      ⟨0, 5, extendPacket1 0x24c3⟩,
      ⟨1, 2, extendPacket1 0x706⟩,
      ⟨1, 4, extendPacket1 0x810⟩,
      ⟨2, 4, extendPacket1 0x810⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x57, extendPacket1 0xf, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x17, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x18, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x6160⟩,
      ⟨0, 2, extendPacket1 0x6160⟩,
      ⟨0, 3, extendPacket1 0x2720⟩,
      ⟨0, 4, extendPacket1 0x4120⟩,
      ⟨1, 2, extendPacket1 0x706⟩,
      ⟨1, 3, extendPacket1 0x248⟩,
      ⟨1, 4, extendPacket1 0x22e⟩,
      ⟨2, 3, extendPacket1 0x161⟩,
      ⟨2, 4, extendPacket1 0x107⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1255
