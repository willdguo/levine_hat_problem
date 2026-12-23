import Levine.ChartWalshData.SignedPivot3_1145Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x14], 6, ![
    ⟨extendPacket3 0x21, extendPacket3 0x5411⟩,
    ⟨extendPacket3 0x42, extendPacket3 0x7e22⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x6680⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x1844⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x6008⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x1900⟩], [
    ⟨16, [
      ⟨extendPacket3 0x21, extendPacket3 0x1, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x6, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x18, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x23, extendPacket3 0x3333⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x24, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x7833⟩,
      ⟨0, 2, extendPacket3 0x1706⟩,
      ⟨0, 3, extendPacket3 0x4408⟩,
      ⟨0, 4, extendPacket3 0x1584⟩,
      ⟨0, 5, extendPacket3 0x917⟩,
      ⟨1, 2, extendPacket3 0x13a7⟩,
      ⟨1, 3, extendPacket3 0x3c08⟩,
      ⟨1, 4, extendPacket3 0x6d84⟩,
      ⟨1, 5, extendPacket3 0x37ae⟩,
      ⟨2, 5, extendPacket3 0xb84⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x68, extendPacket3 0x4, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x29, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x31, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x3b, extendPacket3 0x348⟩], [
      ⟨0, 1, extendPacket3 0x2208⟩,
      ⟨0, 2, extendPacket3 0x4408⟩,
      ⟨0, 3, extendPacket3 0x5c09⟩,
      ⟨0, 4, extendPacket3 0x483⟩,
      ⟨0, 5, extendPacket3 0x588a⟩,
      ⟨1, 2, extendPacket3 0x2208⟩,
      ⟨1, 3, extendPacket3 0x37c8⟩,
      ⟨1, 4, extendPacket3 0x2208⟩,
      ⟨1, 5, extendPacket3 0x378c⟩,
      ⟨3, 4, extendPacket3 0x29c8⟩,
      ⟨4, 5, extendPacket3 0x906⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb, extendPacket3 0x7, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x2, extendPacket3 0xa, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x9, extendPacket3 0xd, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x1107⟩,
      ⟨0, 2, extendPacket3 0x1706⟩,
      ⟨0, 3, extendPacket3 0x1107⟩,
      ⟨1, 2, extendPacket3 0x1a83⟩,
      ⟨1, 3, extendPacket3 0x1706⟩,
      ⟨2, 3, extendPacket3 0xb84⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x12, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x15, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x330f⟩,
      ⟨0, 2, extendPacket3 0x1706⟩,
      ⟨0, 3, extendPacket3 0x483⟩,
      ⟨0, 4, extendPacket3 0x208a⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 3, extendPacket3 0x282⟩,
      ⟨1, 4, extendPacket3 0x2208⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6a, extendPacket3 0xe, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x2e, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x36, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x3c, extendPacket3 0x348⟩,
      ⟨extendPacket3 0x63, extendPacket3 0x3, extendPacket3 0x2222⟩], [
      ⟨0, 1, extendPacket3 0x222a⟩,
      ⟨0, 3, extendPacket3 0x1c82⟩,
      ⟨0, 5, extendPacket3 0x1c82⟩,
      ⟨1, 2, extendPacket3 0x222a⟩,
      ⟨1, 3, extendPacket3 0x3568⟩,
      ⟨1, 4, extendPacket3 0x208a⟩,
      ⟨1, 5, extendPacket3 0x378c⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0x282⟩,
      ⟨3, 4, extendPacket3 0x29c8⟩,
      ⟨3, 5, extendPacket3 0x44⟩,
      ⟨4, 5, extendPacket3 0x906⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
