import Levine.ChartWalshData.SignedPivot4_4262Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_4262

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x48], 7, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0x4a, extendPacket3 0x1b82⟩,
    ⟨extendPacket3 0x5c, extendPacket3 0x588⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x504⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x140⟩,
    ⟨extendPacket3 0xb0, extendPacket3 0x510⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x79a0⟩], [
    ⟨16, [
      ⟨extendPacket3 0x7c, extendPacket3 0x14, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x81, extendPacket3 0x21, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x29, extendPacket3 0x1414⟩,
      ⟨extendPacket3 0xcc, extendPacket3 0x34, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x39, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x1d4⟩,
      ⟨0, 2, extendPacket3 0x1494⟩,
      ⟨0, 3, extendPacket3 0x563⟩,
      ⟨0, 4, extendPacket3 0x115d⟩,
      ⟨0, 5, extendPacket3 0x143e⟩,
      ⟨1, 2, extendPacket3 0x1540⟩,
      ⟨1, 3, extendPacket3 0x1540⟩,
      ⟨1, 4, extendPacket3 0x1089⟩,
      ⟨1, 5, extendPacket3 0x1089⟩,
      ⟨2, 4, extendPacket3 0x1d4⟩,
      ⟨2, 5, extendPacket3 0x17e⟩,
      ⟨3, 4, extendPacket3 0x17e⟩,
      ⟨4, 5, extendPacket3 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb1, extendPacket3 0x19, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0xa1, extendPacket3 0x31, extendPacket3 0x5050⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x3e, extendPacket3 0xa14⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x3f, extendPacket3 0x348⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x4d, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0xa20⟩,
      ⟨0, 2, extendPacket3 0x1023⟩,
      ⟨0, 3, extendPacket3 0x517c⟩,
      ⟨0, 4, extendPacket3 0x41d⟩,
      ⟨0, 5, extendPacket3 0x517c⟩,
      ⟨0, 6, extendPacket3 0x41d⟩,
      ⟨1, 2, extendPacket3 0x115d⟩,
      ⟨1, 3, extendPacket3 0x1d4⟩,
      ⟨1, 4, extendPacket3 0x95c⟩,
      ⟨1, 5, extendPacket3 0x95c⟩,
      ⟨1, 6, extendPacket3 0x95c⟩,
      ⟨2, 3, extendPacket3 0x1d4⟩,
      ⟨2, 4, extendPacket3 0x17e⟩,
      ⟨2, 5, extendPacket3 0x17e⟩,
      ⟨2, 6, extendPacket3 0x41d⟩,
      ⟨3, 4, extendPacket3 0x563⟩,
      ⟨3, 5, extendPacket3 0x17e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x27, extendPacket3 0x7, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x91, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x2e, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x4a, extendPacket3 0x606⟩], [
      ⟨0, 1, extendPacket3 0x4803⟩,
      ⟨0, 2, extendPacket3 0x54b5⟩,
      ⟨0, 3, extendPacket3 0x415f⟩,
      ⟨0, 5, extendPacket3 0x1540⟩,
      ⟨0, 6, extendPacket3 0x1494⟩,
      ⟨1, 2, extendPacket3 0x202⟩,
      ⟨1, 3, extendPacket3 0x9f6⟩,
      ⟨1, 5, extendPacket3 0xa20⟩,
      ⟨1, 6, extendPacket3 0x135f⟩,
      ⟨3, 6, extendPacket3 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x6, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x11, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x17, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x1023⟩,
      ⟨0, 2, extendPacket3 0x41d⟩,
      ⟨0, 4, extendPacket3 0x143e⟩,
      ⟨1, 2, extendPacket3 0x1540⟩,
      ⟨1, 4, extendPacket3 0x17e⟩,
      ⟨2, 4, extendPacket3 0x17e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa5, extendPacket3 0x45, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x5a, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x5c, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x4cb4⟩,
      ⟨0, 2, extendPacket3 0x50a8⟩,
      ⟨0, 6, extendPacket3 0x2020⟩,
      ⟨1, 2, extendPacket3 0x1540⟩,
      ⟨1, 3, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0x95c⟩,
      ⟨1, 6, extendPacket3 0x2020⟩,
      ⟨2, 3, extendPacket3 0xaa⟩,
      ⟨2, 4, extendPacket3 0x17e⟩,
      ⟨2, 6, extendPacket3 0x2020⟩,
      ⟨3, 6, extendPacket3 0x2020⟩,
      ⟨4, 6, extendPacket3 0x2020⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4262
