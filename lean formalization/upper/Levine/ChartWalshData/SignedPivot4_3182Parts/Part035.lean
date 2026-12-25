import Levine.ChartWalshData.SignedPivot4_3182Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_3182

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
    ⟨extendPacket5 0x91, extendPacket5 0x441⟩,
    ⟨extendPacket5 0xe2, extendPacket5 0x3202⟩,
    ⟨extendPacket5 0xf4, extendPacket5 0x2c08⟩,
    ⟨extendPacket5 0x88, extendPacket5 0x2e80⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x5404⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x60⟩,
    ⟨extendPacket5 0xd0, extendPacket5 0x5410⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x5100⟩], [
    ⟨16, [
      ⟨extendPacket5 0x71, extendPacket5 0x31, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x3d, extendPacket5 0x120c⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x44, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0xba, extendPacket5 0x4a, extendPacket5 0x4092⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x4b, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x56, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x3783⟩,
      ⟨0, 2, extendPacket5 0x208a⟩,
      ⟨0, 3, extendPacket5 0x49d⟩,
      ⟨0, 4, extendPacket5 0x4589⟩,
      ⟨0, 5, extendPacket5 0x49d⟩,
      ⟨0, 6, extendPacket5 0x158b⟩,
      ⟨1, 2, extendPacket5 0x1f81⟩,
      ⟨1, 3, extendPacket5 0x1709⟩,
      ⟨1, 4, extendPacket5 0x7088⟩,
      ⟨1, 5, extendPacket5 0x2208⟩,
      ⟨1, 6, extendPacket5 0x49d⟩,
      ⟨2, 3, extendPacket5 0x61f⟩,
      ⟨2, 4, extendPacket5 0x2c9f⟩,
      ⟨2, 5, extendPacket5 0x208a⟩,
      ⟨2, 6, extendPacket5 0x49d⟩,
      ⟨3, 4, extendPacket5 0x4114⟩,
      ⟨3, 6, extendPacket5 0x61f⟩,
      ⟨4, 5, extendPacket5 0x4589⟩,
      ⟨4, 6, extendPacket5 0x4589⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2d, extendPacket5 0x1d, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x25, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x3b, extendPacket5 0x8a2⟩], [
      ⟨0, 1, extendPacket5 0x2269⟩,
      ⟨0, 2, extendPacket5 0x2476⟩,
      ⟨0, 3, extendPacket5 0x67e⟩,
      ⟨0, 4, extendPacket5 0x61⟩,
      ⟨0, 5, extendPacket5 0x49d⟩,
      ⟨1, 2, extendPacket5 0x2802⟩,
      ⟨1, 3, extendPacket5 0x49d⟩,
      ⟨1, 4, extendPacket5 0x158b⟩,
      ⟨1, 5, extendPacket5 0x13f5⟩,
      ⟨2, 3, extendPacket5 0x2c9f⟩,
      ⟨2, 4, extendPacket5 0x888⟩,
      ⟨2, 5, extendPacket5 0x4fc⟩,
      ⟨3, 5, extendPacket5 0x2e3⟩,
      ⟨4, 5, extendPacket5 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x88, extendPacket5 0x8, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x9e, extendPacket5 0xe, extendPacket5 0x208a⟩], [
      ⟨1, 2, extendPacket5 0x2a80⟩,
      ⟨1, 3, extendPacket5 0x282⟩,
      ⟨2, 3, extendPacket5 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x22, extendPacket5 0x12, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x32, extendPacket5 0x66⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x34, extendPacket5 0x6060⟩], [
      ⟨1, 2, extendPacket5 0x3501⟩,
      ⟨1, 4, extendPacket5 0x4589⟩,
      ⟨1, 5, extendPacket5 0x20eb⟩,
      ⟨2, 4, extendPacket5 0x5002⟩,
      ⟨2, 5, extendPacket5 0x61⟩,
      ⟨4, 5, extendPacket5 0x4114⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x51, extendPacket5 0x11, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x41, extendPacket5 0x41, extendPacket5 0x5050⟩,
      ⟨extendPacket5 0x81, extendPacket5 0x51, extendPacket5 0x55⟩], [
      ⟨0, 4, extendPacket5 0x15ea⟩,
      ⟨0, 6, extendPacket5 0x158b⟩,
      ⟨1, 4, extendPacket5 0x3501⟩,
      ⟨1, 6, extendPacket5 0x3501⟩,
      ⟨2, 4, extendPacket5 0x3501⟩,
      ⟨2, 6, extendPacket5 0x3501⟩,
      ⟨4, 6, extendPacket5 0x4114⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d, extendPacket5 0x6d, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x26, extendPacket5 0x76, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x79, extendPacket5 0x891⟩], [
      ⟨0, 1, extendPacket5 0x319c⟩,
      ⟨0, 2, extendPacket5 0x2c9f⟩,
      ⟨0, 4, extendPacket5 0x158b⟩,
      ⟨0, 6, extendPacket5 0x1116⟩,
      ⟨1, 2, extendPacket5 0x3d89⟩,
      ⟨1, 3, extendPacket5 0x3501⟩,
      ⟨1, 4, extendPacket5 0x1709⟩,
      ⟨1, 6, extendPacket5 0x2695⟩,
      ⟨2, 3, extendPacket5 0x2c9f⟩,
      ⟨2, 4, extendPacket5 0x158b⟩,
      ⟨2, 6, extendPacket5 0x2417⟩,
      ⟨3, 4, extendPacket5 0x282⟩,
      ⟨3, 6, extendPacket5 0x61f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19, extendPacket5 0x9, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x61⟩,
      ⟨0, 2, extendPacket5 0x61⟩,
      ⟨1, 2, extendPacket5 0x2695⟩,
      ⟨1, 3, extendPacket5 0x49d⟩,
      ⟨2, 3, extendPacket5 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x9, extendPacket5 0x59, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x5f, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x61⟩,
      ⟨0, 2, extendPacket5 0x61⟩,
      ⟨1, 2, extendPacket5 0x2695⟩,
      ⟨1, 3, extendPacket5 0x49d⟩,
      ⟨2, 3, extendPacket5 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x12, extendPacket5 0x62, extendPacket5 0x6060⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x64, extendPacket5 0x6060⟩], [
      ⟨1, 2, extendPacket5 0x3501⟩,
      ⟨1, 4, extendPacket5 0x4589⟩,
      ⟨1, 5, extendPacket5 0x61⟩,
      ⟨2, 4, extendPacket5 0x5002⟩,
      ⟨2, 5, extendPacket5 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3182
