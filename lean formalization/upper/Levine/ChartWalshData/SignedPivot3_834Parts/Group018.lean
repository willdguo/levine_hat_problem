import Levine.ChartWalshData.SignedPivot3_834Parts.Group017


namespace Levine.ChartWalshPrice.SignedPivot3_834

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0xc], 6, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5f01⟩,
    ⟨extendPacket1 0x52, extendPacket1 0x6f12⟩,
    ⟨extendPacket1 0x4c, extendPacket1 0xe98⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x14⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x320⟩,
    ⟨extendPacket1 0x60, extendPacket1 0xa40⟩], [
    ⟨16, [
      ⟨extendPacket1 0x23, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0xe, extendPacket1 0xe, extendPacket1 0x186⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x21, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x29, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0x726b⟩,
      ⟨0, 2, extendPacket1 0x4276⟩,
      ⟨0, 3, extendPacket1 0x415⟩,
      ⟨0, 5, extendPacket1 0x5121⟩,
      ⟨1, 2, extendPacket1 0x2277⟩,
      ⟨1, 3, extendPacket1 0x1e⟩,
      ⟨1, 5, extendPacket1 0x13d⟩,
      ⟨2, 3, extendPacket1 0x96⟩,
      ⟨3, 5, extendPacket1 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3, extendPacket1 0x13, extendPacket1 0x33⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x27, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x34, extendPacket1 0x78⟩], [
      ⟨0, 1, extendPacket1 0x348⟩,
      ⟨0, 2, extendPacket1 0x13d⟩,
      ⟨0, 4, extendPacket1 0xd63⟩,
      ⟨0, 5, extendPacket1 0x26b⟩,
      ⟨1, 2, extendPacket1 0x1e⟩,
      ⟨1, 4, extendPacket1 0x536⟩,
      ⟨1, 5, extendPacket1 0x356⟩,
      ⟨2, 4, extendPacket1 0x13d⟩,
      ⟨4, 5, extendPacket1 0x968⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xd, extendPacket1 0x1d, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x2f, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x3a, extendPacket1 0x66⟩], [
      ⟨0, 1, extendPacket1 0x123⟩,
      ⟨0, 2, extendPacket1 0x356⟩,
      ⟨0, 3, extendPacket1 0x356⟩,
      ⟨0, 4, extendPacket1 0xd63⟩,
      ⟨0, 5, extendPacket1 0x26b⟩,
      ⟨1, 2, extendPacket1 0x1e⟩,
      ⟨1, 3, extendPacket1 0x13d⟩,
      ⟨1, 4, extendPacket1 0x536⟩,
      ⟨1, 5, extendPacket1 0x13d⟩,
      ⟨2, 3, extendPacket1 0x275⟩,
      ⟨2, 4, extendPacket1 0x13d⟩,
      ⟨2, 5, extendPacket1 0x26b⟩,
      ⟨3, 5, extendPacket1 0x1e⟩,
      ⟨4, 5, extendPacket1 0x968⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1d, extendPacket1 0x15, extendPacket1 0x1221⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x1b, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x32, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0x71, extendPacket1 0x1, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0x52, extendPacket1 0x2, extendPacket1 0x2d00⟩], [
      ⟨0, 1, extendPacket1 0x784b⟩,
      ⟨0, 2, extendPacket1 0x1001⟩,
      ⟨0, 3, extendPacket1 0x1001⟩,
      ⟨0, 4, extendPacket1 0x4120⟩,
      ⟨0, 5, extendPacket1 0x4408⟩,
      ⟨1, 3, extendPacket1 0x2002⟩,
      ⟨1, 4, extendPacket1 0x2534⟩,
      ⟨1, 5, extendPacket1 0x123⟩,
      ⟨2, 4, extendPacket1 0x275⟩,
      ⟨4, 5, extendPacket1 0x123⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1c, extendPacket1 0x3c, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x6f, extendPacket1 0x7, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x61, extendPacket1 0x9, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x42, extendPacket1 0xa, extendPacket1 0x6600⟩], [
      ⟨0, 1, extendPacket1 0x7000⟩,
      ⟨0, 2, extendPacket1 0x12e2⟩,
      ⟨0, 3, extendPacket1 0x1742⟩,
      ⟨0, 4, extendPacket1 0xf08⟩,
      ⟨0, 5, extendPacket1 0x528⟩,
      ⟨1, 2, extendPacket1 0x22e1⟩,
      ⟨1, 3, extendPacket1 0x2121⟩,
      ⟨1, 5, extendPacket1 0x13d⟩,
      ⟨2, 3, extendPacket1 0x2e3⟩,
      ⟨2, 4, extendPacket1 0x3c0⟩,
      ⟨2, 5, extendPacket1 0x96⟩,
      ⟨4, 5, extendPacket1 0xb03⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_834
