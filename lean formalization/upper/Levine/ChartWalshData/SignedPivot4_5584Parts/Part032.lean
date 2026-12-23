import Levine.ChartWalshData.SignedPivot4_5584Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot4_5584

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x8f], 7, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x4941⟩,
    ⟨extendPacket4 0xa2, extendPacket4 0x7102⟩,
    ⟨extendPacket4 0xf4, extendPacket4 0x6508⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x164⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x170⟩,
    ⟨extendPacket4 0x40, extendPacket4 0xa00⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x6980⟩], [
    ⟨8, [
      ⟨extendPacket4 0x46, extendPacket4 0x1e, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x2b, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x33, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x40, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x59, extendPacket4 0x41, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x87, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x76, extendPacket4 0xe, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x61cb⟩,
      ⟨0, 2, extendPacket4 0x6ad5⟩,
      ⟨0, 3, extendPacket4 0x4a6b⟩,
      ⟨0, 4, extendPacket4 0x19f⟩,
      ⟨0, 5, extendPacket4 0xb1e⟩,
      ⟨0, 6, extendPacket4 0x61cb⟩,
      ⟨1, 3, extendPacket4 0x408b⟩,
      ⟨1, 5, extendPacket4 0x19f⟩,
      ⟨2, 3, extendPacket4 0x1ab⟩,
      ⟨2, 4, extendPacket4 0x19f⟩,
      ⟨2, 5, extendPacket4 0xb1e⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0xa81⟩,
      ⟨4, 5, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xd1, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x5, extendPacket4 0xd, extendPacket4 0x924⟩,
      ⟨extendPacket4 0xe1, extendPacket4 0x11, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x13, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x82, extendPacket4 0xa, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x20df⟩,
      ⟨0, 2, extendPacket4 0x2b94⟩,
      ⟨0, 3, extendPacket4 0xad4⟩,
      ⟨0, 4, extendPacket4 0x4ba1⟩,
      ⟨1, 3, extendPacket4 0x19f⟩,
      ⟨1, 4, extendPacket4 0x19f⟩,
      ⟨2, 3, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xf, extendPacket4 0x47, extendPacket4 0x34cb⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x52, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0xc8, extendPacket4 0x60, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x66, extendPacket4 0x16, extendPacket4 0x78⟩,
      ⟨extendPacket4 0xb7, extendPacket4 0x17, extendPacket4 0x4411⟩], [
      ⟨0, 1, extendPacket4 0x5bc2⟩,
      ⟨0, 2, extendPacket4 0x6b4a⟩,
      ⟨0, 3, extendPacket4 0x4120⟩,
      ⟨0, 4, extendPacket4 0x4175⟩,
      ⟨0, 5, extendPacket4 0x4114⟩,
      ⟨0, 6, extendPacket4 0x408b⟩,
      ⟨1, 2, extendPacket4 0x3117⟩,
      ⟨1, 3, extendPacket4 0x4141⟩,
      ⟨1, 4, extendPacket4 0x1002⟩,
      ⟨1, 5, extendPacket4 0x2115⟩,
      ⟨1, 6, extendPacket4 0xa81⟩,
      ⟨2, 3, extendPacket4 0x61⟩,
      ⟨2, 4, extendPacket4 0x408⟩,
      ⟨2, 6, extendPacket4 0xe89⟩,
      ⟨3, 6, extendPacket4 0x61⟩,
      ⟨5, 6, extendPacket4 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x15, extendPacket4 0x15, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x91, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x2d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xd4, extendPacket4 0xc, extendPacket4 0x4444⟩], [
      ⟨0, 1, extendPacket4 0x2140⟩,
      ⟨0, 2, extendPacket4 0x65c3⟩,
      ⟨0, 3, extendPacket4 0x19f⟩,
      ⟨0, 4, extendPacket4 0x1ca⟩,
      ⟨0, 5, extendPacket4 0x40de⟩,
      ⟨1, 3, extendPacket4 0x4141⟩,
      ⟨2, 3, extendPacket4 0x408⟩,
      ⟨2, 4, extendPacket4 0x408⟩,
      ⟨2, 5, extendPacket4 0x19f⟩,
      ⟨3, 4, extendPacket4 0x61⟩,
      ⟨3, 5, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xb1, extendPacket4 0x29, extendPacket4 0x4224⟩,
      ⟨extendPacket4 0x50, extendPacket4 0x38, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x4a, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0x92, extendPacket4 0x12, extendPacket4 0x5050⟩], [
      ⟨0, 1, extendPacket4 0x4114⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨0, 4, extendPacket4 0x4120⟩,
      ⟨0, 5, extendPacket4 0x4a0a⟩,
      ⟨0, 6, extendPacket4 0xb1e⟩,
      ⟨1, 3, extendPacket4 0x11a9⟩,
      ⟨1, 4, extendPacket4 0x119d⟩,
      ⟨1, 6, extendPacket4 0x1b1c⟩,
      ⟨3, 4, extendPacket4 0x55⟩,
      ⟨3, 6, extendPacket4 0x61⟩,
      ⟨4, 5, extendPacket4 0xab5⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4c, extendPacket4 0x54, extendPacket4 0x78⟩,
      ⟨extendPacket4 0xc4, extendPacket4 0x14, extendPacket4 0x78⟩], [
      ⟨0, 2, extendPacket4 0x2b94⟩,
      ⟨0, 6, extendPacket4 0x2140⟩,
      ⟨2, 6, extendPacket4 0xb1e⟩,
      ⟨4, 6, extendPacket4 0x34⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5584
