import Levine.ChartWalshData.SignedPivot5_409Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot5_409

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 9 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket7 0xf1, extendPacket7 0x5001⟩,
    ⟨extendPacket7 0x52, extendPacket7 0x6602⟩,
    ⟨extendPacket7 0x164, extendPacket7 0x6008⟩,
    ⟨extendPacket7 0x108, extendPacket7 0x6780⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x10⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x520⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x540⟩,
    ⟨extendPacket7 0x100, extendPacket7 0x1800⟩], [
    ⟨8, [
      ⟨extendPacket7 0x6c, extendPacket7 0xc, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0xe, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x116, extendPacket7 0x26, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x1fa, extendPacket7 0x6a, extendPacket7 0x4b0⟩,
      ⟨extendPacket7 0xe0, extendPacket7 0xa0, extendPacket7 0x550⟩,
      ⟨extendPacket7 0x8c, extendPacket7 0xac, extendPacket7 0x2d0⟩,
      ⟨extendPacket7 0x83, extendPacket7 0x23, extendPacket7 0x2211⟩], [
      ⟨0, 1, extendPacket7 0x208a⟩,
      ⟨0, 3, extendPacket7 0x362⟩,
      ⟨0, 6, extendPacket7 0x416b⟩,
      ⟨1, 2, extendPacket7 0x282⟩,
      ⟨1, 3, extendPacket7 0x502⟩,
      ⟨1, 5, extendPacket7 0x4e2⟩,
      ⟨1, 6, extendPacket7 0x408b⟩,
      ⟨1, 7, extendPacket7 0x780⟩,
      ⟨2, 3, extendPacket7 0x208a⟩,
      ⟨2, 5, extendPacket7 0x208a⟩,
      ⟨2, 7, extendPacket7 0x1e0⟩,
      ⟨3, 5, extendPacket7 0x362⟩,
      ⟨3, 6, extendPacket7 0x4e2⟩,
      ⟨3, 7, extendPacket7 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x42, extendPacket7 0x12, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x126, extendPacket7 0x16, extendPacket7 0x606⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x408c⟩,
      ⟨extendPacket7 0x4f, extendPacket7 0x4f, extendPacket7 0x3480⟩,
      ⟨extendPacket7 0x105, extendPacket7 0x55, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x1e7, extendPacket7 0x27, extendPacket7 0x140a⟩], [
      ⟨0, 1, extendPacket7 0x282⟩,
      ⟨0, 2, extendPacket7 0x208a⟩,
      ⟨0, 3, extendPacket7 0x1a83⟩,
      ⟨0, 5, extendPacket7 0x588a⟩,
      ⟨0, 6, extendPacket7 0x588a⟩,
      ⟨1, 2, extendPacket7 0x6661⟩,
      ⟨1, 3, extendPacket7 0x6001⟩,
      ⟨1, 4, extendPacket7 0x282⟩,
      ⟨1, 5, extendPacket7 0x64e3⟩,
      ⟨1, 6, extendPacket7 0x6001⟩,
      ⟨2, 4, extendPacket7 0x208a⟩,
      ⟨2, 5, extendPacket7 0x208a⟩,
      ⟨3, 4, extendPacket7 0x282⟩,
      ⟨3, 6, extendPacket7 0x4e2⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x108, extendPacket7 0x8, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x23, extendPacket7 0x43, extendPacket7 0x3300⟩,
      ⟨extendPacket7 0x1f9, extendPacket7 0x9, extendPacket7 0x3480⟩], [
      ⟨0, 1, extendPacket7 0x5c68⟩,
      ⟨0, 3, extendPacket7 0x5be8⟩,
      ⟨0, 6, extendPacket7 0x588a⟩,
      ⟨1, 3, extendPacket7 0x6661⟩,
      ⟨1, 6, extendPacket7 0x6781⟩,
      ⟨3, 6, extendPacket7 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x52, extendPacket7 0x2, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x1e9, extendPacket7 0x19, extendPacket7 0x3480⟩], [
      ⟨0, 1, extendPacket7 0x660⟩,
      ⟨0, 2, extendPacket7 0x7800⟩,
      ⟨0, 4, extendPacket7 0x588a⟩,
      ⟨0, 6, extendPacket7 0x588a⟩,
      ⟨1, 3, extendPacket7 0x6661⟩,
      ⟨1, 4, extendPacket7 0x6661⟩,
      ⟨2, 3, extendPacket7 0x282⟩,
      ⟨3, 4, extendPacket7 0x282⟩,
      ⟨3, 6, extendPacket7 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_409
