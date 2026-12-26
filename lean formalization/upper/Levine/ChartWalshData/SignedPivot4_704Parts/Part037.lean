import Levine.ChartWalshData.SignedPivot4_704Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0xf1, extendPacket5 0x3e01⟩,
    ⟨extendPacket5 0x92, extendPacket5 0xc42⟩,
    ⟨extendPacket5 0xa4, extendPacket5 0x1208⟩,
    ⟨extendPacket5 0xc8, extendPacket5 0x1480⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x50⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x6a20⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket5 0xb2, extendPacket5 0x22, extendPacket5 0xc12⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x26, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x39, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x42, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x41, extendPacket5 0x71, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x4e, extendPacket5 0x7e, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0x1e00⟩,
      ⟨0, 2, extendPacket5 0x3602⟩,
      ⟨0, 3, extendPacket5 0x352b⟩,
      ⟨0, 4, extendPacket5 0x25a2⟩,
      ⟨0, 5, extendPacket5 0x25a2⟩,
      ⟨0, 6, extendPacket5 0xe89⟩,
      ⟨1, 2, extendPacket5 0x52⟩,
      ⟨1, 3, extendPacket5 0x140a⟩,
      ⟨1, 4, extendPacket5 0x4d1⟩,
      ⟨1, 6, extendPacket5 0xa0a⟩,
      ⟨2, 3, extendPacket5 0x1723⟩,
      ⟨2, 4, extendPacket5 0x329⟩,
      ⟨2, 5, extendPacket5 0x52⟩,
      ⟨2, 6, extendPacket5 0x4803⟩,
      ⟨3, 5, extendPacket5 0x52⟩,
      ⟨3, 6, extendPacket5 0x4209⟩,
      ⟨4, 5, extendPacket5 0x52⟩,
      ⟨4, 6, extendPacket5 0x4209⟩,
      ⟨5, 6, extendPacket5 0x425b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4c, extendPacket5 0x2c, extendPacket5 0x2d0⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0xa2, extendPacket5 0x32, extendPacket5 0xc12⟩,
      ⟨extendPacket5 0x47, extendPacket5 0x47, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0xc0, extendPacket5 0x80, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x88, extendPacket5 0x6180⟩], [
      ⟨0, 1, extendPacket5 0x3c5a⟩,
      ⟨0, 2, extendPacket5 0x2802⟩,
      ⟨0, 3, extendPacket5 0x923⟩,
      ⟨0, 4, extendPacket5 0xda0⟩,
      ⟨0, 5, extendPacket5 0x2c81⟩,
      ⟨0, 6, extendPacket5 0x4209⟩,
      ⟨0, 7, extendPacket5 0x6e88⟩,
      ⟨1, 2, extendPacket5 0x52⟩,
      ⟨1, 3, extendPacket5 0x1d29⟩,
      ⟨1, 4, extendPacket5 0x52⟩,
      ⟨1, 5, extendPacket5 0x52⟩,
      ⟨1, 6, extendPacket5 0x52⟩,
      ⟨2, 3, extendPacket5 0x7aa⟩,
      ⟨2, 5, extendPacket5 0x37b⟩,
      ⟨2, 6, extendPacket5 0xa0a⟩,
      ⟨3, 5, extendPacket5 0x4d1⟩,
      ⟨3, 6, extendPacket5 0x4209⟩,
      ⟨3, 7, extendPacket5 0x7aa⟩,
      ⟨4, 5, extendPacket5 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x39, extendPacket5 0x9, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x15, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x16, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x19, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x1a, extendPacket5 0x1806⟩], [
      ⟨0, 2, extendPacket5 0x2121⟩,
      ⟨0, 3, extendPacket5 0x2b2b⟩,
      ⟨0, 4, extendPacket5 0x2fa8⟩,
      ⟨1, 2, extendPacket5 0x483⟩,
      ⟨1, 3, extendPacket5 0x923⟩,
      ⟨2, 3, extendPacket5 0x1723⟩,
      ⟨3, 4, extendPacket5 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x55, extendPacket5 0x5, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0xc7, extendPacket5 0x7, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x5a, extendPacket5 0xa, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x3480⟩], [
      ⟨0, 1, extendPacket5 0x32d3⟩,
      ⟨0, 3, extendPacket5 0x3ba2⟩,
      ⟨1, 2, extendPacket5 0x37b⟩,
      ⟨1, 3, extendPacket5 0x1d7b⟩,
      ⟨2, 3, extendPacket5 0x13a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x24, extendPacket5 0x44, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x4b, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x31, extendPacket5 0x81, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x98, extendPacket5 0x6180⟩], [
      ⟨0, 2, extendPacket5 0x25a2⟩,
      ⟨0, 3, extendPacket5 0x31a8⟩,
      ⟨0, 4, extendPacket5 0x25a2⟩,
      ⟨0, 6, extendPacket5 0x3c08⟩,
      ⟨0, 7, extendPacket5 0x31a8⟩,
      ⟨1, 3, extendPacket5 0xda0⟩,
      ⟨1, 6, extendPacket5 0x4c80⟩,
      ⟨2, 3, extendPacket5 0x1723⟩,
      ⟨2, 6, extendPacket5 0x4803⟩,
      ⟨3, 4, extendPacket5 0x483⟩,
      ⟨3, 6, extendPacket5 0x483⟩,
      ⟨3, 7, extendPacket5 0x7aa⟩,
      ⟨4, 6, extendPacket5 0x4209⟩,
      ⟨4, 7, extendPacket5 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1f, extendPacket5 0x1f, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x43, extendPacket5 0x23, extendPacket5 0x3003⟩], [
      ⟨0, 2, extendPacket5 0x2121⟩,
      ⟨0, 3, extendPacket5 0x2b2b⟩,
      ⟨0, 4, extendPacket5 0x352b⟩,
      ⟨0, 5, extendPacket5 0x352b⟩,
      ⟨1, 2, extendPacket5 0x483⟩,
      ⟨1, 3, extendPacket5 0x923⟩,
      ⟨1, 4, extendPacket5 0x483⟩,
      ⟨1, 5, extendPacket5 0x483⟩,
      ⟨2, 3, extendPacket5 0x1723⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19, extendPacket5 0x29, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x48, extendPacket5 0x48, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x1e00⟩,
      ⟨0, 3, extendPacket5 0xda0⟩,
      ⟨0, 5, extendPacket5 0x2fa8⟩,
      ⟨0, 6, extendPacket5 0x2208⟩,
      ⟨1, 3, extendPacket5 0x1d29⟩,
      ⟨1, 6, extendPacket5 0xe89⟩,
      ⟨3, 5, extendPacket5 0x483⟩,
      ⟨3, 6, extendPacket5 0x483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704
