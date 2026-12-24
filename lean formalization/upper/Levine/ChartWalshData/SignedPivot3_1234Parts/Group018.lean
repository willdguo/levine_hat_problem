import Levine.ChartWalshData.SignedPivot3_1234Parts.Group017


namespace Levine.ChartWalshPrice.SignedPivot3_1234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x37], 6, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6742⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x64, extendPacket2 0x7f4c⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x610⟩,
    ⟨extendPacket2 0x70, extendPacket2 0x760⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x6, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x46, extendPacket2 0xa, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x70, extendPacket2 0x20, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x29, extendPacket2 0x924⟩], [
      ⟨0, 1, extendPacket2 0x1394⟩,
      ⟨0, 2, extendPacket2 0x1e00⟩,
      ⟨0, 3, extendPacket2 0x1144⟩,
      ⟨0, 5, extendPacket2 0x576⟩,
      ⟨1, 2, extendPacket2 0x1ab7⟩,
      ⟨1, 3, extendPacket2 0x66⟩,
      ⟨1, 5, extendPacket2 0x311⟩,
      ⟨2, 5, extendPacket2 0x945⟩,
      ⟨3, 5, extendPacket2 0x66⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x1a, extendPacket2 0x120c⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x2d, extendPacket2 0x120c⟩], [
      ⟨0, 1, extendPacket2 0x1454⟩,
      ⟨0, 2, extendPacket2 0x1122⟩,
      ⟨0, 3, extendPacket2 0xc⟩,
      ⟨0, 4, extendPacket2 0x1684⟩,
      ⟨0, 5, extendPacket2 0x1144⟩,
      ⟨1, 2, extendPacket2 0x311⟩,
      ⟨1, 3, extendPacket2 0xc⟩,
      ⟨1, 4, extendPacket2 0x601⟩,
      ⟨1, 5, extendPacket2 0x311⟩,
      ⟨2, 3, extendPacket2 0xc⟩,
      ⟨3, 4, extendPacket2 0xc⟩,
      ⟨3, 5, extendPacket2 0xc⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3, extendPacket2 0x33, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x37, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x510⟩,
      ⟨0, 2, extendPacket2 0x311⟩,
      ⟨0, 4, extendPacket2 0x7a6⟩,
      ⟨1, 2, extendPacket2 0x377⟩,
      ⟨1, 4, extendPacket2 0x601⟩,
      ⟨2, 4, extendPacket2 0x311⟩,
      ⟨2, 5, extendPacket2 0x66⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x11, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x5, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x1e, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x2, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x33, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x3b, extendPacket2 0x7, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x57a4⟩,
      ⟨0, 2, extendPacket2 0x1a7⟩,
      ⟨0, 3, extendPacket2 0x4120⟩,
      ⟨0, 4, extendPacket2 0x4120⟩,
      ⟨1, 2, extendPacket2 0xbf3⟩,
      ⟨1, 3, extendPacket2 0x2121⟩,
      ⟨1, 4, extendPacket2 0x2121⟩,
      ⟨2, 3, extendPacket2 0x1c1⟩,
      ⟨2, 4, extendPacket2 0x1a7⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x64, extendPacket2 0x8, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0x75, extendPacket2 0x9, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x7d, extendPacket2 0xd, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x31a4⟩,
      ⟨0, 2, extendPacket2 0xc33⟩,
      ⟨1, 2, extendPacket2 0x1144⟩,
      ⟨2, 3, extendPacket2 0x66⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x57, extendPacket2 0xb, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x5f, extendPacket2 0xf, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x14, extendPacket2 0x1980⟩], [
      ⟨0, 1, extendPacket2 0x1394⟩,
      ⟨0, 2, extendPacket2 0xb95⟩,
      ⟨0, 3, extendPacket2 0x1122⟩,
      ⟨0, 4, extendPacket2 0x1122⟩,
      ⟨1, 2, extendPacket2 0x884⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 4, extendPacket2 0x884⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x51, extendPacket2 0x11, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x6a, extendPacket2 0x16, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0x7b, extendPacket2 0x17, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x1233⟩,
      ⟨0, 2, extendPacket2 0x1233⟩,
      ⟨0, 4, extendPacket2 0x2b6⟩,
      ⟨1, 2, extendPacket2 0x311⟩,
      ⟨1, 4, extendPacket2 0x311⟩,
      ⟨2, 4, extendPacket2 0x311⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1234
