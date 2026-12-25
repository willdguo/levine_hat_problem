import Levine.ChartWalshData.SignedPivot4_3097Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_3097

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
    ⟨extendPacket5 0x51, extendPacket5 0x5041⟩,
    ⟨extendPacket5 0xe2, extendPacket5 0x7202⟩,
    ⟨extendPacket5 0xf4, extendPacket5 0x6c08⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x7a80⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x1404⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x60⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x500⟩,
    ⟨extendPacket5 0xd0, extendPacket5 0x1410⟩], [
    ⟨16, [
      ⟨extendPacket5 0x8a, extendPacket5 0x2a, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x4f, extendPacket5 0x4f, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0xd1, extendPacket5 0x51, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x28, extendPacket5 0x68, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0xa0, extendPacket5 0x70, extendPacket5 0x1144⟩,
      ⟨extendPacket5 0x42, extendPacket5 0x72, extendPacket5 0x66⟩], [
      ⟨0, 1, extendPacket5 0x6001⟩,
      ⟨0, 2, extendPacket5 0x5561⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x501c⟩,
      ⟨0, 6, extendPacket5 0x15ea⟩,
      ⟨1, 2, extendPacket5 0x7214⟩,
      ⟨1, 3, extendPacket5 0x181f⟩,
      ⟨1, 4, extendPacket5 0x1097⟩,
      ⟨1, 5, extendPacket5 0x1215⟩,
      ⟨1, 6, extendPacket5 0x329f⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 5, extendPacket5 0x2596⟩,
      ⟨2, 6, extendPacket5 0x2802⟩,
      ⟨3, 5, extendPacket5 0x2e3⟩,
      ⟨3, 6, extendPacket5 0x282⟩,
      ⟨4, 5, extendPacket5 0x61⟩,
      ⟨5, 6, extendPacket5 0x57d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x47, extendPacket5 0x7, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x48, extendPacket5 0x8, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x9, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x2e3⟩,
      ⟨0, 2, extendPacket5 0x20eb⟩,
      ⟨0, 3, extendPacket5 0x2e3⟩,
      ⟨1, 2, extendPacket5 0x2a80⟩,
      ⟨1, 3, extendPacket5 0x2208⟩,
      ⟨2, 3, extendPacket5 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd6, extendPacket5 0x16, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x35, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x3b, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x3d, extendPacket5 0x285⟩], [
      ⟨0, 1, extendPacket5 0x62e2⟩,
      ⟨0, 2, extendPacket5 0x68e8⟩,
      ⟨0, 3, extendPacket5 0x61⟩,
      ⟨1, 2, extendPacket5 0x408b⟩,
      ⟨1, 3, extendPacket5 0x282⟩,
      ⟨1, 5, extendPacket5 0x2e3⟩,
      ⟨2, 3, extendPacket5 0xd94⟩,
      ⟨2, 5, extendPacket5 0x8e9⟩,
      ⟨3, 4, extendPacket5 0x51c⟩,
      ⟨3, 5, extendPacket5 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0x4e, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x25, extendPacket5 0x55, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0x5a, extendPacket5 0x186⟩,
      ⟨extendPacket5 0x27, extendPacket5 0x67, extendPacket5 0x4803⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x7096⟩,
      ⟨0, 3, extendPacket5 0x501c⟩,
      ⟨0, 4, extendPacket5 0x1097⟩,
      ⟨0, 5, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x7096⟩,
      ⟨1, 3, extendPacket5 0x181f⟩,
      ⟨1, 4, extendPacket5 0x329f⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨1, 6, extendPacket5 0x301d⟩,
      ⟨2, 3, extendPacket5 0x2596⟩,
      ⟨2, 4, extendPacket5 0xd94⟩,
      ⟨2, 5, extendPacket5 0x2802⟩,
      ⟨2, 6, extendPacket5 0x2596⟩,
      ⟨3, 4, extendPacket5 0x79e⟩,
      ⟨4, 6, extendPacket5 0x158b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x2442⟩,
      ⟨extendPacket5 0x91, extendPacket5 0x11, extendPacket5 0x4444⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x12, extendPacket5 0x6006⟩], [
      ⟨0, 1, extendPacket5 0x62e2⟩,
      ⟨0, 2, extendPacket5 0x10f6⟩,
      ⟨0, 3, extendPacket5 0x1274⟩,
      ⟨0, 4, extendPacket5 0x10f6⟩,
      ⟨1, 2, extendPacket5 0xf16⟩,
      ⟨1, 3, extendPacket5 0x181f⟩,
      ⟨1, 4, extendPacket5 0x1097⟩,
      ⟨2, 3, extendPacket5 0x2714⟩,
      ⟨2, 4, extendPacket5 0x3501⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2d, extendPacket5 0x1d, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x32, extendPacket5 0x606⟩], [
      ⟨0, 1, extendPacket5 0x329f⟩,
      ⟨0, 2, extendPacket5 0x2596⟩,
      ⟨0, 4, extendPacket5 0x1097⟩,
      ⟨0, 5, extendPacket5 0x1097⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x282⟩,
      ⟨1, 4, extendPacket5 0x329f⟩,
      ⟨1, 5, extendPacket5 0x301d⟩,
      ⟨2, 4, extendPacket5 0x2596⟩,
      ⟨2, 5, extendPacket5 0x2596⟩,
      ⟨3, 4, extendPacket5 0x79e⟩,
      ⟨3, 5, extendPacket5 0x282⟩,
      ⟨4, 5, extendPacket5 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x41, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x47, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x48, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x7275⟩,
      ⟨0, 2, extendPacket5 0x7d63⟩,
      ⟨1, 2, extendPacket5 0x5894⟩,
      ⟨1, 3, extendPacket5 0x1215⟩,
      ⟨2, 3, extendPacket5 0xf16⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14, extendPacket5 0x34, extendPacket5 0x1860⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x3a, extendPacket5 0x1860⟩], [
      ⟨1, 2, extendPacket5 0x3895⟩,
      ⟨1, 3, extendPacket5 0x301d⟩,
      ⟨1, 5, extendPacket5 0x61⟩,
      ⟨2, 3, extendPacket5 0x2802⟩,
      ⟨2, 5, extendPacket5 0x61⟩,
      ⟨3, 5, extendPacket5 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3097
