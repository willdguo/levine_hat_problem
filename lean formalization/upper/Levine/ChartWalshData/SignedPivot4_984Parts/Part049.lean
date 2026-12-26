import Levine.ChartWalshData.SignedPivot4_984Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x1c], 7, ![
    ⟨extendPacket8 0x39, extendPacket8 0x2a81⟩,
    ⟨extendPacket8 0x7a, extendPacket8 0x1a82⟩,
    ⟨extendPacket8 0x4c, extendPacket8 0x4c8⟩,
    ⟨extendPacket8 0x98, extendPacket8 0x7a84⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x50⟩,
    ⟨extendPacket8 0xe0, extendPacket8 0x660⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x500⟩], [
    ⟨16, [
      ⟨extendPacket8 0x39, extendPacket8 0x1, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x4c, extendPacket8 0x4, extendPacket8 0x4c8⟩,
      ⟨extendPacket8 0xf, extendPacket8 0x7, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x11, extendPacket8 0x2850⟩,
      ⟨extendPacket8 0xe0, extendPacket8 0x20, extendPacket8 0x660⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x3b, extendPacket8 0x33⟩], [
      ⟨0, 1, extendPacket8 0x308c⟩,
      ⟨0, 2, extendPacket8 0x8f⟩,
      ⟨0, 3, extendPacket8 0x1089⟩,
      ⟨0, 4, extendPacket8 0x288d⟩,
      ⟨0, 5, extendPacket8 0x227⟩,
      ⟨1, 2, extendPacket8 0x25f⟩,
      ⟨1, 3, extendPacket8 0x208a⟩,
      ⟨1, 4, extendPacket8 0xf7⟩,
      ⟨1, 5, extendPacket8 0xf7⟩,
      ⟨2, 5, extendPacket8 0x780⟩,
      ⟨3, 4, extendPacket8 0x78⟩,
      ⟨3, 5, extendPacket8 0x78⟩,
      ⟨4, 5, extendPacket8 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x16, extendPacket8 0x16, extendPacket8 0x140a⟩,
      ⟨extendPacket8 0x2f, extendPacket8 0x17, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x48, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x15, extendPacket8 0x65, extendPacket8 0x909⟩], [
      ⟨0, 1, extendPacket8 0x8f⟩,
      ⟨0, 2, extendPacket8 0x888⟩,
      ⟨0, 3, extendPacket8 0x888⟩,
      ⟨0, 4, extendPacket8 0x8f⟩,
      ⟨0, 5, extendPacket8 0x807⟩,
      ⟨0, 6, extendPacket8 0x5a7⟩,
      ⟨1, 2, extendPacket8 0x1089⟩,
      ⟨1, 3, extendPacket8 0x1089⟩,
      ⟨1, 4, extendPacket8 0x1089⟩,
      ⟨1, 6, extendPacket8 0x1089⟩,
      ⟨2, 3, extendPacket8 0x780⟩,
      ⟨2, 4, extendPacket8 0x8f⟩,
      ⟨2, 5, extendPacket8 0x70f⟩,
      ⟨2, 6, extendPacket8 0x5df⟩,
      ⟨3, 6, extendPacket8 0x528⟩,
      ⟨5, 6, extendPacket8 0x550⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x81, extendPacket8 0x19, extendPacket8 0x55⟩,
      ⟨extendPacket8 0x8e, extendPacket8 0x1e, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x4f, extendPacket8 0x4b⟩], [
      ⟨0, 1, extendPacket8 0x3003⟩,
      ⟨0, 2, extendPacket8 0x25f⟩,
      ⟨0, 3, extendPacket8 0x1006⟩,
      ⟨0, 4, extendPacket8 0xf7⟩,
      ⟨0, 6, extendPacket8 0x8f⟩,
      ⟨1, 3, extendPacket8 0x2005⟩,
      ⟨1, 4, extendPacket8 0xf7⟩,
      ⟨1, 6, extendPacket8 0x8f⟩,
      ⟨2, 3, extendPacket8 0x227⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨2, 6, extendPacket8 0x78⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x43, extendPacket8 0x3, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0xac, extendPacket8 0x24, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0x83, extendPacket8 0x33, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x3c, extendPacket8 0x1818⟩,
      ⟨extendPacket8 0xfb, extendPacket8 0x1b, extendPacket8 0x891⟩], [
      ⟨0, 1, extendPacket8 0xa20⟩,
      ⟨0, 2, extendPacket8 0xa20⟩,
      ⟨0, 3, extendPacket8 0x1089⟩,
      ⟨0, 4, extendPacket8 0x22d5⟩,
      ⟨0, 5, extendPacket8 0x287a⟩,
      ⟨1, 2, extendPacket8 0x1221⟩,
      ⟨1, 3, extendPacket8 0x1089⟩,
      ⟨1, 4, extendPacket8 0x107e⟩,
      ⟨1, 5, extendPacket8 0x107e⟩,
      ⟨2, 3, extendPacket8 0x2a8⟩,
      ⟨2, 4, extendPacket8 0x78⟩,
      ⟨2, 5, extendPacket8 0xf7⟩,
      ⟨4, 5, extendPacket8 0x78⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x2, extendPacket8 0x2a, extendPacket8 0x66⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x2d, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0x97, extendPacket8 0xf, extendPacket8 0x4b⟩], [
      ⟨0, 1, extendPacket8 0x3003⟩,
      ⟨0, 3, extendPacket8 0x1006⟩,
      ⟨0, 5, extendPacket8 0xf7⟩,
      ⟨1, 2, extendPacket8 0x25f⟩,
      ⟨1, 3, extendPacket8 0x2005⟩,
      ⟨1, 5, extendPacket8 0xf7⟩,
      ⟨2, 3, extendPacket8 0x227⟩,
      ⟨2, 5, extendPacket8 0x78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_984
