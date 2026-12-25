import Levine.ChartWalshData.SignedPivot4_279Parts.Part051

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket9 0x71, extendPacket9 0x5601⟩,
    ⟨extendPacket9 0x92, extendPacket9 0x2222⟩,
    ⟨extendPacket9 0xa4, extendPacket9 0x3c28⟩,
    ⟨extendPacket9 0xc8, extendPacket9 0x3880⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x10⟩,
    ⟨extendPacket9 0x80, extendPacket9 0x4440⟩,
    ⟨extendPacket9 0xc0, extendPacket9 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket9 0x47, extendPacket9 0x7, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x26, extendPacket9 0x16, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x3b, extendPacket9 0x1b, extendPacket9 0x40a1⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x1d, extendPacket9 0x2a8⟩], [
      ⟨0, 1, extendPacket9 0x64a⟩,
      ⟨0, 2, extendPacket9 0x52cb⟩,
      ⟨0, 3, extendPacket9 0x5a43⟩,
      ⟨0, 4, extendPacket9 0x4141⟩,
      ⟨1, 2, extendPacket9 0xee8⟩,
      ⟨1, 3, extendPacket9 0x888⟩,
      ⟨1, 4, extendPacket9 0x2a⟩,
      ⟨2, 3, extendPacket9 0x1089⟩,
      ⟨2, 4, extendPacket9 0x8a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x92, extendPacket9 0x2, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x24, extendPacket9 0x44, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x39, extendPacket9 0x49, extendPacket9 0xa41⟩,
      ⟨extendPacket9 0xf, extendPacket9 0x4f, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x303⟩,
      ⟨0, 2, extendPacket9 0x52cb⟩,
      ⟨0, 3, extendPacket9 0x1b02⟩,
      ⟨1, 2, extendPacket9 0x26ea⟩,
      ⟨1, 3, extendPacket9 0x2a⟩,
      ⟨1, 6, extendPacket9 0x26ea⟩,
      ⟨2, 3, extendPacket9 0x182b⟩,
      ⟨2, 6, extendPacket9 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x82, extendPacket9 0x12, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x34, extendPacket9 0x54, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x29, extendPacket9 0x59, extendPacket9 0xa41⟩,
      ⟨extendPacket9 0x1f, extendPacket9 0x5f, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x303⟩,
      ⟨0, 2, extendPacket9 0x52cb⟩,
      ⟨0, 3, extendPacket9 0x1b02⟩,
      ⟨1, 2, extendPacket9 0x26ea⟩,
      ⟨1, 3, extendPacket9 0x2a⟩,
      ⟨1, 6, extendPacket9 0x26ea⟩,
      ⟨2, 3, extendPacket9 0x182b⟩,
      ⟨2, 6, extendPacket9 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb2, extendPacket9 0x22, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x4, extendPacket9 0x64, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x19, extendPacket9 0x69, extendPacket9 0xa41⟩,
      ⟨extendPacket9 0x2f, extendPacket9 0x6f, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x303⟩,
      ⟨0, 2, extendPacket9 0x52cb⟩,
      ⟨0, 3, extendPacket9 0x1b02⟩,
      ⟨1, 2, extendPacket9 0x26ea⟩,
      ⟨1, 3, extendPacket9 0x2a⟩,
      ⟨1, 6, extendPacket9 0x26ea⟩,
      ⟨2, 3, extendPacket9 0x182b⟩,
      ⟨2, 6, extendPacket9 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x12, extendPacket9 0x42, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x14, extendPacket9 0x74, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x79, extendPacket9 0xa41⟩,
      ⟨extendPacket9 0x3f, extendPacket9 0x7f, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x303⟩,
      ⟨0, 2, extendPacket9 0x52cb⟩,
      ⟨0, 3, extendPacket9 0x1b02⟩,
      ⟨1, 2, extendPacket9 0x26ea⟩,
      ⟨1, 3, extendPacket9 0x2a⟩,
      ⟨1, 4, extendPacket9 0x23a3⟩,
      ⟨1, 5, extendPacket9 0x23a3⟩,
      ⟨1, 6, extendPacket9 0x549⟩,
      ⟨2, 3, extendPacket9 0x182b⟩,
      ⟨2, 6, extendPacket9 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x36, extendPacket9 0x6, extendPacket9 0x140a⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0xb, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0xd, extendPacket9 0x1089⟩], [
      ⟨0, 1, extendPacket9 0x10a3⟩,
      ⟨0, 2, extendPacket9 0x16e9⟩,
      ⟨0, 3, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0xb8b⟩,
      ⟨1, 3, extendPacket9 0xb8b⟩,
      ⟨2, 3, extendPacket9 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x16, extendPacket9 0x26, extendPacket9 0x140a⟩,
      ⟨extendPacket9 0xb, extendPacket9 0x2b, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x3d, extendPacket9 0x2d, extendPacket9 0x1089⟩], [
      ⟨0, 1, extendPacket9 0x10a3⟩,
      ⟨0, 2, extendPacket9 0x16e9⟩,
      ⟨0, 3, extendPacket9 0x64a⟩,
      ⟨1, 2, extendPacket9 0xb8b⟩,
      ⟨1, 3, extendPacket9 0xb8b⟩,
      ⟨2, 3, extendPacket9 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x6, extendPacket9 0x36, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x3b, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x2d, extendPacket9 0x3d, extendPacket9 0x2a8⟩], [
      ⟨0, 1, extendPacket9 0x64a⟩,
      ⟨0, 2, extendPacket9 0x888⟩,
      ⟨1, 2, extendPacket9 0xdeb⟩,
      ⟨1, 3, extendPacket9 0xb8b⟩,
      ⟨2, 3, extendPacket9 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279
