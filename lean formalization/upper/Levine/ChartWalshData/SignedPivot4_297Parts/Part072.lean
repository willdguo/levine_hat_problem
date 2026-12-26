import Levine.ChartWalshData.SignedPivot4_297Parts.Part071

namespace Levine.ChartWalshPrice.SignedPivot4_297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x73, 0x29], 6, ![
    ⟨extendPacket8 0xec, extendPacket8 0x1ac8⟩,
    ⟨extendPacket8 0x71, extendPacket8 0x5001⟩,
    ⟨extendPacket8 0x92, extendPacket8 0x7e02⟩,
    ⟨extendPacket8 0x50, extendPacket8 0x544⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x7ad0⟩,
    ⟨extendPacket8 0x80, extendPacket8 0x1860⟩], [
    ⟨4, [
      ⟨extendPacket8 0x21, extendPacket8 0xa, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x84, extendPacket8 0x11, extendPacket8 0x6018⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x12, extendPacket8 0x2211⟩,
      ⟨extendPacket8 0xbc, extendPacket8 0x9, extendPacket8 0x120c⟩], [
      ⟨0, 1, extendPacket8 0x5054⟩,
      ⟨0, 2, extendPacket8 0x2414⟩,
      ⟨0, 3, extendPacket8 0x61c⟩,
      ⟨0, 4, extendPacket8 0x21a⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨1, 3, extendPacket8 0x406f⟩,
      ⟨1, 4, extendPacket8 0x4013⟩]⟩,
    ⟨4, [
      ⟨extendPacket8 0xf, extendPacket8 0x7, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x15, extendPacket8 0x1818⟩,
      ⟨extendPacket8 0x46, extendPacket8 0x1d, extendPacket8 0x1806⟩,
      ⟨extendPacket8 0xa5, extendPacket8 0x1b, extendPacket8 0x55⟩], [
      ⟨0, 1, extendPacket8 0x7c⟩,
      ⟨0, 2, extendPacket8 0x3635⟩,
      ⟨0, 3, extendPacket8 0xec2⟩,
      ⟨0, 4, extendPacket8 0x324f⟩,
      ⟨1, 2, extendPacket8 0x103b⟩,
      ⟨1, 3, extendPacket8 0x1047⟩,
      ⟨1, 4, extendPacket8 0x103b⟩,
      ⟨2, 3, extendPacket8 0x266⟩,
      ⟨2, 4, extendPacket8 0x21a⟩,
      ⟨3, 4, extendPacket8 0x98⟩]⟩,
    ⟨4, [
      ⟨extendPacket8 0x1d, extendPacket8 0x23, extendPacket8 0x5028⟩,
      ⟨extendPacket8 0x4d, extendPacket8 0x2b, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x4, extendPacket8 0x31, extendPacket8 0x78⟩,
      ⟨extendPacket8 0xc9, extendPacket8 0x3a, extendPacket8 0x55⟩], [
      ⟨0, 1, extendPacket8 0x103b⟩,
      ⟨0, 2, extendPacket8 0xc40⟩,
      ⟨0, 3, extendPacket8 0x406⟩,
      ⟨0, 4, extendPacket8 0x103b⟩,
      ⟨0, 5, extendPacket8 0xac4⟩,
      ⟨1, 3, extendPacket8 0x5028⟩,
      ⟨1, 4, extendPacket8 0x103b⟩,
      ⟨1, 5, extendPacket8 0x7c⟩,
      ⟨2, 5, extendPacket8 0xa5c⟩,
      ⟨3, 4, extendPacket8 0x7c⟩,
      ⟨4, 5, extendPacket8 0xe4⟩]⟩,
    ⟨4, [
      ⟨extendPacket8 0x2e, extendPacket8 0xd, extendPacket8 0x408c⟩,
      ⟨extendPacket8 0x6c, extendPacket8 0x21, extendPacket8 0x2a8⟩,
      ⟨extendPacket8 0xb8, extendPacket8 0x38, extendPacket8 0x4224⟩], [
      ⟨0, 1, extendPacket8 0x5054⟩,
      ⟨0, 2, extendPacket8 0x14d9⟩,
      ⟨0, 3, extendPacket8 0x61c⟩,
      ⟨0, 4, extendPacket8 0x1221⟩,
      ⟨0, 5, extendPacket8 0x103b⟩,
      ⟨1, 2, extendPacket8 0x5028⟩,
      ⟨1, 4, extendPacket8 0x5028⟩,
      ⟨1, 5, extendPacket8 0x5054⟩,
      ⟨2, 3, extendPacket8 0x7c⟩,
      ⟨3, 4, extendPacket8 0xe4⟩,
      ⟨3, 5, extendPacket8 0x7c⟩,
      ⟨4, 5, extendPacket8 0xe4⟩]⟩,
    ⟨4, [
      ⟨extendPacket8 0x49, extendPacket8 0x1a, extendPacket8 0x2805⟩,
      ⟨extendPacket8 0xb3, extendPacket8 0xe, extendPacket8 0x2805⟩], [
      ⟨0, 1, extendPacket8 0x266⟩,
      ⟨0, 2, extendPacket8 0x1e61⟩,
      ⟨0, 3, extendPacket8 0x4e2⟩,
      ⟨0, 4, extendPacket8 0x1a67⟩,
      ⟨1, 2, extendPacket8 0x1221⟩,
      ⟨1, 4, extendPacket8 0x1047⟩,
      ⟨2, 3, extendPacket8 0x7c⟩,
      ⟨2, 4, extendPacket8 0x2208⟩,
      ⟨3, 4, extendPacket8 0xe4⟩]⟩,
    ⟨4, [
      ⟨extendPacket8 0x25, extendPacket8 0x3b, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0xb7, extendPacket8 0x3f, extendPacket8 0x2d⟩], [
      ⟨0, 1, extendPacket8 0x5232⟩,
      ⟨0, 2, extendPacket8 0x5028⟩,
      ⟨1, 2, extendPacket8 0x1221⟩,
      ⟨2, 3, extendPacket8 0x7c⟩,
      ⟨2, 5, extendPacket8 0x7c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_297
