import Levine.ChartWalshData.SignedPivot4_244Parts.Part033

namespace Levine.ChartWalshPrice.SignedPivot4_244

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
    ⟨extendPacket5 0xb1, extendPacket5 0x4041⟩,
    ⟨extendPacket5 0xd2, extendPacket5 0x7042⟩,
    ⟨extendPacket5 0xe4, extendPacket5 0x6e48⟩,
    ⟨extendPacket5 0x88, extendPacket5 0x6a80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x10⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x1620⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x1500⟩], [
    ⟨16, [
      ⟨extendPacket5 0x88, extendPacket5 0x8, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x39, extendPacket5 0x9, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x4b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0x4d, extendPacket5 0x4209⟩], [
      ⟨0, 1, extendPacket5 0x40c0⟩,
      ⟨0, 2, extendPacket5 0x68c2⟩,
      ⟨0, 3, extendPacket5 0x2a8⟩,
      ⟨1, 2, extendPacket5 0x19aa⟩,
      ⟨1, 6, extendPacket5 0x4b⟩,
      ⟨2, 6, extendPacket5 0x1b49⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6c, extendPacket5 0xc, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x16, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x19, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x52, extendPacket5 0x6060⟩,
      ⟨extendPacket5 0x34, extendPacket5 0x54, extendPacket5 0x5028⟩], [
      ⟨0, 1, extendPacket5 0x40c0⟩,
      ⟨0, 2, extendPacket5 0x68c2⟩,
      ⟨0, 3, extendPacket5 0x2a8⟩,
      ⟨1, 2, extendPacket5 0x3ea0⟩,
      ⟨1, 6, extendPacket5 0x31a8⟩,
      ⟨2, 3, extendPacket5 0x2fc9⟩,
      ⟨2, 4, extendPacket5 0x7cb⟩,
      ⟨2, 6, extendPacket5 0x1169⟩,
      ⟨3, 4, extendPacket5 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x63, extendPacket5 0x3, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x26, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x29, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0x32, extendPacket5 0x62, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x64, extendPacket5 0x6060⟩], [
      ⟨0, 1, extendPacket5 0x7123⟩,
      ⟨0, 2, extendPacket5 0x4ae0⟩,
      ⟨0, 3, extendPacket5 0x4b⟩,
      ⟨0, 5, extendPacket5 0x4b⟩,
      ⟨1, 2, extendPacket5 0x3920⟩,
      ⟨1, 5, extendPacket5 0x31e3⟩,
      ⟨1, 6, extendPacket5 0x2222⟩,
      ⟨2, 3, extendPacket5 0xa20⟩,
      ⟨2, 6, extendPacket5 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4c, extendPacket5 0x2c, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x6b, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x3d, extendPacket5 0x6d, extendPacket5 0x4209⟩], [
      ⟨0, 1, extendPacket5 0x1169⟩,
      ⟨0, 2, extendPacket5 0x4aab⟩,
      ⟨0, 3, extendPacket5 0x40c0⟩,
      ⟨1, 2, extendPacket5 0x16a2⟩,
      ⟨1, 3, extendPacket5 0x51a9⟩,
      ⟨1, 4, extendPacket5 0x1169⟩,
      ⟨1, 6, extendPacket5 0x4b⟩,
      ⟨2, 3, extendPacket5 0xf43⟩,
      ⟨2, 4, extendPacket5 0xf43⟩,
      ⟨2, 6, extendPacket5 0x1b49⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x36, extendPacket5 0x6, extendPacket5 0x140a⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x42, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x44, extendPacket5 0x5028⟩], [
      ⟨0, 1, extendPacket5 0x40c0⟩,
      ⟨0, 2, extendPacket5 0x40c0⟩,
      ⟨1, 2, extendPacket5 0x4b⟩,
      ⟨1, 6, extendPacket5 0x1122⟩,
      ⟨2, 6, extendPacket5 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1f, extendPacket5 0x1f, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x3b, extendPacket5 0x5b, extendPacket5 0x40a1⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x5d, extendPacket5 0x5028⟩], [
      ⟨0, 2, extendPacket5 0x4223⟩,
      ⟨0, 3, extendPacket5 0x4268⟩,
      ⟨0, 6, extendPacket5 0x4b⟩,
      ⟨1, 2, extendPacket5 0x2a8⟩,
      ⟨1, 3, extendPacket5 0x4268⟩,
      ⟨1, 6, extendPacket5 0x1169⟩,
      ⟨2, 3, extendPacket5 0x780⟩,
      ⟨2, 6, extendPacket5 0x2a8⟩,
      ⟨3, 6, extendPacket5 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x22, extendPacket5 0x72, extendPacket5 0x6060⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x74, extendPacket5 0x6060⟩], [
      ⟨0, 1, extendPacket5 0x40c0⟩,
      ⟨0, 2, extendPacket5 0x40c0⟩,
      ⟨1, 2, extendPacket5 0x3300⟩,
      ⟨1, 6, extendPacket5 0x2a8⟩,
      ⟨2, 6, extendPacket5 0x1122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_244
