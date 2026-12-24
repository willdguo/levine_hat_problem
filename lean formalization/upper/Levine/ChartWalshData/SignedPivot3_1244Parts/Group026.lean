import Levine.ChartWalshData.SignedPivot3_1244Parts.Group025


namespace Levine.ChartWalshPrice.SignedPivot3_1244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x64], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x72, extendPacket3 0x7722⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x70, extendPacket3 0x1144⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7908⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x1110⟩], [
    ⟨8, [
      ⟨extendPacket3 0x63, extendPacket3 0x3, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x7a, extendPacket3 0x6, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x61, extendPacket3 0x9, extendPacket3 0x4444⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x29, extendPacket3 0x5050⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x2d, extendPacket3 0xa14⟩,
      ⟨extendPacket3 0x6b, extendPacket3 0x7, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x15, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x4e, extendPacket3 0x16, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x26a9⟩,
      ⟨0, 2, extendPacket3 0x1e16⟩,
      ⟨0, 3, extendPacket3 0x1100⟩,
      ⟨0, 4, extendPacket3 0x109f⟩,
      ⟨0, 5, extendPacket3 0x5508⟩,
      ⟨1, 2, extendPacket3 0x2aa2⟩,
      ⟨1, 3, extendPacket3 0x601⟩,
      ⟨1, 4, extendPacket3 0x208a⟩,
      ⟨1, 5, extendPacket3 0x601⟩,
      ⟨2, 3, extendPacket3 0x917⟩,
      ⟨2, 5, extendPacket3 0x917⟩,
      ⟨3, 5, extendPacket3 0x44⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1b, extendPacket3 0xf, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x10, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x5f, extendPacket3 0x17, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x44, extendPacket3 0x18, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x55, extendPacket3 0x19, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x36, extendPacket3 0x1a, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x1b, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x1c, extendPacket3 0x348⟩], [
      ⟨0, 1, extendPacket3 0x378b⟩,
      ⟨0, 2, extendPacket3 0x4408⟩,
      ⟨0, 3, extendPacket3 0x5497⟩,
      ⟨0, 4, extendPacket3 0x4803⟩,
      ⟨1, 2, extendPacket3 0x2b1f⟩,
      ⟨1, 3, extendPacket3 0x31d⟩,
      ⟨1, 4, extendPacket3 0x917⟩,
      ⟨2, 3, extendPacket3 0x359⟩,
      ⟨2, 4, extendPacket3 0x917⟩,
      ⟨3, 4, extendPacket3 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x70, extendPacket3 0x8, extendPacket3 0x1144⟩,
      ⟨extendPacket3 0xa, extendPacket3 0xe, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x71, extendPacket3 0x21, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x23, extendPacket3 0x330⟩,
      ⟨extendPacket3 0x57, extendPacket3 0x13, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x33f⟩,
      ⟨0, 2, extendPacket3 0xa0a⟩,
      ⟨0, 3, extendPacket3 0x1100⟩,
      ⟨0, 4, extendPacket3 0x917⟩,
      ⟨0, 5, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x22⟩,
      ⟨1, 3, extendPacket3 0x66⟩,
      ⟨1, 4, extendPacket3 0x282⟩,
      ⟨1, 5, extendPacket3 0x7bc⟩,
      ⟨2, 3, extendPacket3 0x44⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x2, extendPacket3 0xa, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x13, extendPacket3 0xb, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x69, extendPacket3 0xd, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x483⟩,
      ⟨0, 2, extendPacket3 0x483⟩,
      ⟨0, 3, extendPacket3 0x51c⟩,
      ⟨1, 3, extendPacket3 0x31d⟩,
      ⟨2, 3, extendPacket3 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x11, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x27, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x46, extendPacket3 0x12, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x483⟩,
      ⟨0, 2, extendPacket3 0x601⟩,
      ⟨0, 4, extendPacket3 0xc0b⟩,
      ⟨0, 5, extendPacket3 0x483⟩,
      ⟨1, 2, extendPacket3 0x2397⟩,
      ⟨1, 4, extendPacket3 0x2b1f⟩,
      ⟨1, 5, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0x917⟩,
      ⟨2, 5, extendPacket3 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x5d, extendPacket3 0x1d, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x3e, extendPacket3 0x1e, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x1f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x22, extendPacket3 0x6600⟩], [
      ⟨0, 1, extendPacket3 0x19f⟩,
      ⟨0, 2, extendPacket3 0x4e02⟩,
      ⟨0, 3, extendPacket3 0x4114⟩,
      ⟨0, 4, extendPacket3 0x4c80⟩,
      ⟨0, 5, extendPacket3 0x4408⟩,
      ⟨1, 2, extendPacket3 0x2a80⟩,
      ⟨1, 3, extendPacket3 0x2714⟩,
      ⟨1, 4, extendPacket3 0x2a80⟩,
      ⟨1, 5, extendPacket3 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x68, extendPacket3 0x24, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x26, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x31, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x32, extendPacket3 0x1e00⟩], [
      ⟨0, 1, extendPacket3 0x2714⟩,
      ⟨0, 2, extendPacket3 0x1b0a⟩,
      ⟨0, 4, extendPacket3 0x1100⟩,
      ⟨1, 2, extendPacket3 0x2a80⟩,
      ⟨1, 4, extendPacket3 0x2a80⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x18, extendPacket3 0x2c, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x37, extendPacket3 0x33, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x4d, extendPacket3 0x35, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x36, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x408b⟩,
      ⟨0, 2, extendPacket3 0x4209⟩,
      ⟨0, 4, extendPacket3 0x888⟩,
      ⟨1, 2, extendPacket3 0x19f⟩,
      ⟨1, 3, extendPacket3 0x2208⟩,
      ⟨1, 4, extendPacket3 0x299d⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0xb95⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x62, extendPacket3 0x2a, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x3f, extendPacket3 0x37, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x38, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x35, extendPacket3 0x39, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0x518b⟩,
      ⟨0, 2, extendPacket3 0x1817⟩,
      ⟨0, 3, extendPacket3 0x109f⟩,
      ⟨0, 4, extendPacket3 0x4114⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 3, extendPacket3 0x2397⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0xa0a⟩,
      ⟨3, 4, extendPacket3 0x917⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6a, extendPacket3 0x2e, extendPacket3 0x8c4⟩,
      ⟨extendPacket3 0x56, extendPacket3 0x3a, extendPacket3 0xc0c⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x3c, extendPacket3 0x4c8⟩], [
      ⟨0, 1, extendPacket3 0x51c⟩,
      ⟨0, 2, extendPacket3 0x51c⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x359⟩,
      ⟨1, 4, extendPacket3 0x888⟩,
      ⟨2, 3, extendPacket3 0x31d⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨3, 4, extendPacket3 0x44⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1244
