import Levine.ChartWalshData.SignedPivot4_1813Parts.Part088

namespace Levine.ChartWalshPrice.SignedPivot4_1813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket18 := widen 8 0 0

def packet18 : Section.Packet :=
  ⟨0, masks 8 0 [0x6c], 7, ![
    ⟨extendPacket18 0x71, extendPacket18 0x5001⟩,
    ⟨extendPacket18 0x5a, extendPacket18 0x1cc2⟩,
    ⟨extendPacket18 0x24, extendPacket18 0x7808⟩,
    ⟨extendPacket18 0x10, extendPacket18 0x4⟩,
    ⟨extendPacket18 0x60, extendPacket18 0x550⟩,
    ⟨extendPacket18 0xc8, extendPacket18 0x18a0⟩,
    ⟨extendPacket18 0x80, extendPacket18 0x6200⟩], [
    ⟨8, [
      ⟨extendPacket18 0x70, extendPacket18 0x18, extendPacket18 0x550⟩,
      ⟨extendPacket18 0xd8, extendPacket18 0x28, extendPacket18 0x10a4⟩,
      ⟨extendPacket18 0x82, extendPacket18 0x2a, extendPacket18 0x66⟩,
      ⟨extendPacket18 0x6c, extendPacket18 0x64, extendPacket18 0x2a8⟩,
      ⟨extendPacket18 0xd, extendPacket18 0x6d, extendPacket18 0x1089⟩,
      ⟨extendPacket18 0xc, extendPacket18 0x74, extendPacket18 0x198⟩,
      ⟨extendPacket18 0x13, extendPacket18 0x7b, extendPacket18 0x330⟩,
      ⟨extendPacket18 0x25, extendPacket18 0x1d, extendPacket18 0x505⟩,
      ⟨extendPacket18 0x7f, extendPacket18 0x1f, extendPacket18 0x1e⟩], [
      ⟨0, 1, extendPacket18 0x5692⟩,
      ⟨0, 2, extendPacket18 0x5222⟩,
      ⟨0, 4, extendPacket18 0x102b⟩,
      ⟨0, 5, extendPacket18 0x102b⟩,
      ⟨0, 6, extendPacket18 0x4209⟩,
      ⟨1, 2, extendPacket18 0x6c9b⟩,
      ⟨1, 3, extendPacket18 0x888⟩,
      ⟨1, 4, extendPacket18 0x1943⟩,
      ⟨1, 5, extendPacket18 0x1853⟩,
      ⟨1, 6, extendPacket18 0x3281⟩,
      ⟨2, 3, extendPacket18 0x2a22⟩,
      ⟨2, 4, extendPacket18 0x2a22⟩,
      ⟨2, 5, extendPacket18 0x82a⟩,
      ⟨2, 6, extendPacket18 0x4209⟩,
      ⟨3, 4, extendPacket18 0x110⟩,
      ⟨3, 5, extendPacket18 0xa2⟩,
      ⟨3, 6, extendPacket18 0x2208⟩,
      ⟨4, 5, extendPacket18 0xa2⟩,
      ⟨4, 6, extendPacket18 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x24, extendPacket18 0x4, extendPacket18 0x7800⟩,
      ⟨extendPacket18 0xb9, extendPacket18 0x21, extendPacket18 0x40a1⟩,
      ⟨extendPacket18 0xd5, extendPacket18 0x45, extendPacket18 0x4209⟩,
      ⟨extendPacket18 0x12, extendPacket18 0x62, extendPacket18 0x2222⟩,
      ⟨extendPacket18 0x1d, extendPacket18 0x65, extendPacket18 0x1089⟩,
      ⟨extendPacket18 0x4b, extendPacket18 0x13, extendPacket18 0x4803⟩], [
      ⟨0, 1, extendPacket18 0x4a23⟩,
      ⟨0, 4, extendPacket18 0x4209⟩,
      ⟨0, 5, extendPacket18 0x5222⟩,
      ⟨0, 6, extendPacket18 0x5222⟩,
      ⟨1, 4, extendPacket18 0x82a⟩,
      ⟨1, 5, extendPacket18 0x82a⟩,
      ⟨1, 6, extendPacket18 0x2a22⟩,
      ⟨2, 5, extendPacket18 0x888⟩,
      ⟨2, 6, extendPacket18 0x2a22⟩,
      ⟨5, 6, extendPacket18 0x22aa⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x7c, extendPacket18 0x6c, extendPacket18 0x2a8⟩,
      ⟨extendPacket18 0x1c, extendPacket18 0x7c, extendPacket18 0x780⟩,
      ⟨extendPacket18 0x3a, extendPacket18 0x12, extendPacket18 0x1980⟩,
      ⟨extendPacket18 0x9d, extendPacket18 0x25, extendPacket18 0x1089⟩,
      ⟨extendPacket18 0xb6, extendPacket18 0x26, extendPacket18 0x2828⟩,
      ⟨extendPacket18 0xc7, extendPacket18 0x27, extendPacket18 0x2409⟩], [
      ⟨0, 1, extendPacket18 0x1cb1⟩,
      ⟨0, 2, extendPacket18 0x2a22⟩,
      ⟨1, 2, extendPacket18 0x18f1⟩,
      ⟨1, 3, extendPacket18 0xcc8⟩,
      ⟨1, 4, extendPacket18 0x1529⟩,
      ⟨1, 5, extendPacket18 0x18f1⟩,
      ⟨1, 6, extendPacket18 0xcc8⟩,
      ⟨2, 3, extendPacket18 0x82a⟩,
      ⟨2, 4, extendPacket18 0x2b60⟩,
      ⟨2, 6, extendPacket18 0x82a⟩,
      ⟨3, 4, extendPacket18 0x142⟩,
      ⟨3, 5, extendPacket18 0xa2⟩,
      ⟨4, 5, extendPacket18 0x142⟩,
      ⟨4, 6, extendPacket18 0x234a⟩,
      ⟨5, 6, extendPacket18 0xa2⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x45, extendPacket18 0xd, extendPacket18 0x2805⟩,
      ⟨extendPacket18 0x1f, extendPacket18 0xf, extendPacket18 0x3048⟩,
      ⟨extendPacket18 0x1, extendPacket18 0x19, extendPacket18 0x55⟩,
      ⟨extendPacket18 0xe, extendPacket18 0x1e, extendPacket18 0x1e⟩,
      ⟨extendPacket18 0x4a, extendPacket18 0xa, extendPacket18 0x1806⟩], [
      ⟨0, 1, extendPacket18 0x878⟩,
      ⟨0, 2, extendPacket18 0x102b⟩,
      ⟨0, 4, extendPacket18 0x1079⟩,
      ⟨1, 2, extendPacket18 0x2a22⟩,
      ⟨1, 4, extendPacket18 0x1853⟩,
      ⟨2, 4, extendPacket18 0x878⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x60, extendPacket18 0x10, extendPacket18 0x550⟩,
      ⟨extendPacket18 0x2, extendPacket18 0x6a, extendPacket18 0x2442⟩,
      ⟨extendPacket18 0x3, extendPacket18 0x73, extendPacket18 0x3003⟩,
      ⟨extendPacket18 0x44, extendPacket18 0x14, extendPacket18 0x1818⟩,
      ⟨extendPacket18 0x35, extendPacket18 0x15, extendPacket18 0x909⟩], [
      ⟨0, 1, extendPacket18 0x10db⟩,
      ⟨0, 2, extendPacket18 0x3a09⟩,
      ⟨0, 4, extendPacket18 0x142⟩,
      ⟨0, 5, extendPacket18 0x1089⟩,
      ⟨0, 6, extendPacket18 0x102b⟩,
      ⟨1, 3, extendPacket18 0xc6a⟩,
      ⟨1, 4, extendPacket18 0xc6a⟩,
      ⟨1, 5, extendPacket18 0x440⟩,
      ⟨1, 6, extendPacket18 0x440⟩,
      ⟨2, 3, extendPacket18 0x2a22⟩,
      ⟨2, 4, extendPacket18 0x2b32⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x11, extendPacket18 0x11, extendPacket18 0x4411⟩,
      ⟨extendPacket18 0x1e, extendPacket18 0x16, extendPacket18 0x4092⟩,
      ⟨extendPacket18 0x3b, extendPacket18 0xb, extendPacket18 0x483⟩], [
      ⟨0, 1, extendPacket18 0x10db⟩,
      ⟨0, 2, extendPacket18 0x5222⟩,
      ⟨0, 3, extendPacket18 0x102b⟩,
      ⟨0, 4, extendPacket18 0x1079⟩,
      ⟨1, 2, extendPacket18 0x52d2⟩,
      ⟨1, 3, extendPacket18 0x149b⟩,
      ⟨1, 4, extendPacket18 0x149b⟩,
      ⟨2, 4, extendPacket18 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0xf, extendPacket18 0x7, extendPacket18 0x483⟩,
      ⟨extendPacket18 0x2b, extendPacket18 0x3, extendPacket18 0x483⟩], [
      ⟨0, 1, extendPacket18 0x5a08⟩,
      ⟨0, 2, extendPacket18 0x1801⟩,
      ⟨1, 2, extendPacket18 0x5692⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1813
