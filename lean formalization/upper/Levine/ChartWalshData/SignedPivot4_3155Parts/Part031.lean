import Levine.ChartWalshData.SignedPivot4_3155Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_3155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0xf1, extendPacket4 0x4101⟩,
    ⟨extendPacket4 0x62, extendPacket4 0x6302⟩,
    ⟨extendPacket4 0x74, extendPacket4 0x7d08⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x504⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x1420⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x510⟩,
    ⟨extendPacket4 0xe0, extendPacket4 0x1440⟩], [
    ⟨16, [
      ⟨extendPacket4 0xaa, extendPacket4 0x2a, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x33, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x3b, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0xa1, extendPacket4 0x41, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0xc3, extendPacket4 0x43, extendPacket4 0x2211⟩], [
      ⟨0, 1, extendPacket4 0x6283⟩,
      ⟨0, 2, extendPacket4 0x2802⟩,
      ⟨0, 3, extendPacket4 0x4396⟩,
      ⟨0, 5, extendPacket4 0x45e8⟩,
      ⟨0, 6, extendPacket4 0x45e8⟩,
      ⟨1, 3, extendPacket4 0x563⟩,
      ⟨1, 4, extendPacket4 0x6562⟩,
      ⟨1, 5, extendPacket4 0x2208⟩,
      ⟨1, 6, extendPacket4 0x26f4⟩,
      ⟨2, 4, extendPacket4 0x1d03⟩,
      ⟨2, 6, extendPacket4 0x563⟩,
      ⟨3, 4, extendPacket4 0x282⟩,
      ⟨3, 5, extendPacket4 0x563⟩,
      ⟨4, 5, extendPacket4 0x10e8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xef, extendPacket4 0xf, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xcd, extendPacket4 0x1d, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x27, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0xc8, extendPacket4 0x28, extendPacket4 0x2a80⟩], [
      ⟨0, 1, extendPacket4 0x4209⟩,
      ⟨0, 2, extendPacket4 0x2802⟩,
      ⟨0, 3, extendPacket4 0x408b⟩,
      ⟨0, 4, extendPacket4 0x408b⟩,
      ⟨0, 5, extendPacket4 0x408b⟩,
      ⟨1, 2, extendPacket4 0x299d⟩,
      ⟨1, 3, extendPacket4 0x19f⟩,
      ⟨1, 4, extendPacket4 0x2208⟩,
      ⟨1, 5, extendPacket4 0x2397⟩,
      ⟨2, 3, extendPacket4 0xb95⟩,
      ⟨2, 4, extendPacket4 0x208a⟩,
      ⟨3, 5, extendPacket4 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0x1a, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x25, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x35, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x2397⟩,
      ⟨0, 2, extendPacket4 0x3c16⟩,
      ⟨0, 3, extendPacket4 0x31d⟩,
      ⟨0, 4, extendPacket4 0x4477⟩,
      ⟨1, 2, extendPacket4 0x917⟩,
      ⟨1, 3, extendPacket4 0x2115⟩,
      ⟨1, 4, extendPacket4 0x4396⟩,
      ⟨1, 5, extendPacket4 0x19f⟩,
      ⟨2, 3, extendPacket4 0x917⟩,
      ⟨2, 4, extendPacket4 0x1c9c⟩,
      ⟨2, 5, extendPacket4 0x1d03⟩,
      ⟨3, 4, extendPacket4 0x31d⟩,
      ⟨4, 5, extendPacket4 0x4fc⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0xe, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x12, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xc5, extendPacket4 0x15, extendPacket4 0x210c⟩], [
      ⟨0, 2, extendPacket4 0x619e⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨0, 4, extendPacket4 0x4114⟩,
      ⟨1, 2, extendPacket4 0x276b⟩,
      ⟨1, 3, extendPacket4 0x563⟩,
      ⟨1, 4, extendPacket4 0x19f⟩,
      ⟨2, 3, extendPacket4 0x31d⟩,
      ⟨2, 4, extendPacket4 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd, extendPacket4 0x3d, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x44, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0xcb, extendPacket4 0x4b, extendPacket4 0x891⟩], [
      ⟨0, 1, extendPacket4 0x2115⟩,
      ⟨0, 2, extendPacket4 0x3d89⟩,
      ⟨0, 4, extendPacket4 0x563⟩,
      ⟨0, 5, extendPacket4 0x19f⟩,
      ⟨0, 6, extendPacket4 0x19f⟩,
      ⟨1, 2, extendPacket4 0xc74⟩,
      ⟨1, 3, extendPacket4 0x4fc⟩,
      ⟨1, 4, extendPacket4 0x2208⟩,
      ⟨1, 6, extendPacket4 0x2115⟩,
      ⟨2, 3, extendPacket4 0x19ff⟩,
      ⟨2, 4, extendPacket4 0x25e9⟩,
      ⟨2, 5, extendPacket4 0x158b⟩,
      ⟨2, 6, extendPacket4 0x31fd⟩,
      ⟨3, 4, extendPacket4 0x282⟩,
      ⟨3, 5, extendPacket4 0x19f⟩,
      ⟨3, 6, extendPacket4 0x19f⟩,
      ⟨4, 5, extendPacket4 0x158b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2c, extendPacket4 0x4c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x56, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x58, extendPacket4 0x1980⟩], [
      ⟨1, 2, extendPacket4 0x1f81⟩,
      ⟨1, 3, extendPacket4 0x31d⟩,
      ⟨2, 3, extendPacket4 0x1f81⟩,
      ⟨2, 4, extendPacket4 0x563⟩,
      ⟨3, 4, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x71, extendPacket4 0x31, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0xe1, extendPacket4 0x51, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x2115⟩,
      ⟨0, 2, extendPacket4 0x2476⟩,
      ⟨0, 4, extendPacket4 0x563⟩,
      ⟨0, 5, extendPacket4 0x4114⟩,
      ⟨0, 6, extendPacket4 0x408b⟩,
      ⟨1, 2, extendPacket4 0x1414⟩,
      ⟨1, 4, extendPacket4 0x25e9⟩,
      ⟨1, 6, extendPacket4 0x2115⟩,
      ⟨2, 4, extendPacket4 0x3062⟩,
      ⟨2, 6, extendPacket4 0x3062⟩,
      ⟨4, 5, extendPacket4 0x19f⟩,
      ⟨4, 6, extendPacket4 0x19f⟩,
      ⟨5, 6, extendPacket4 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x8, extendPacket4 0x1e00⟩], [
      ⟨1, 2, extendPacket4 0x1f81⟩,
      ⟨1, 3, extendPacket4 0x31d⟩,
      ⟨2, 3, extendPacket4 0x1d03⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3155
