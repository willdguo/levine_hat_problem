import Levine.ChartWalshData.SignedPivot3_1410Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x47], 6, ![
    ⟨extendPacket5 0x51, extendPacket5 0x5011⟩,
    ⟨extendPacket5 0x72, extendPacket5 0x6002⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x54⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x320⟩,
    ⟨extendPacket5 0x64, extendPacket5 0x7e48⟩], [
    ⟨16, [
      ⟨extendPacket5 0x23, extendPacket5 0x3, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x3300⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x13, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x7088⟩,
      ⟨0, 2, extendPacket5 0x530a⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x6309⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨2, 4, extendPacket5 0x308⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x41, extendPacket5 0x9, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x17, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x2a, extendPacket5 0x1806⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x1801⟩,
      ⟨0, 3, extendPacket5 0x10c5⟩,
      ⟨0, 4, extendPacket5 0x1089⟩,
      ⟨0, 5, extendPacket5 0x40d2⟩,
      ⟨1, 2, extendPacket5 0x5002⟩,
      ⟨1, 3, extendPacket5 0x40c7⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨1, 5, extendPacket5 0x40c7⟩,
      ⟨2, 3, extendPacket5 0x1801⟩,
      ⟨2, 4, extendPacket5 0x1801⟩,
      ⟨2, 5, extendPacket5 0x1801⟩,
      ⟨3, 5, extendPacket5 0x15⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x5, extendPacket5 0x39, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x3d, extendPacket5 0x2d⟩], [
      ⟨0, 2, extendPacket5 0x15⟩,
      ⟨0, 4, extendPacket5 0x109c⟩,
      ⟨2, 3, extendPacket5 0x15⟩,
      ⟨2, 4, extendPacket5 0x1221⟩,
      ⟨2, 5, extendPacket5 0x308⟩,
      ⟨3, 4, extendPacket5 0x59⟩,
      ⟨4, 5, extendPacket5 0x344⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x7c, extendPacket5 0x2c, extendPacket5 0x198⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x2e, extendPacket5 0x6018⟩,
      ⟨extendPacket5 0x59, extendPacket5 0x5, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x7a, extendPacket5 0x6, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x7, extendPacket5 0x4c80⟩], [
      ⟨0, 1, extendPacket5 0x7088⟩,
      ⟨0, 2, extendPacket5 0x620⟩,
      ⟨1, 2, extendPacket5 0x1b09⟩,
      ⟨1, 3, extendPacket5 0x6058⟩,
      ⟨1, 5, extendPacket5 0x604d⟩,
      ⟨2, 3, extendPacket5 0x1a0⟩,
      ⟨2, 5, extendPacket5 0x1a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x62, extendPacket5 0xa, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x33, extendPacket5 0xb, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x18, extendPacket5 0xc, extendPacket5 0x5280⟩,
      ⟨extendPacket5 0x49, extendPacket5 0xd, extendPacket5 0x285⟩], [
      ⟨0, 1, extendPacket5 0x5017⟩,
      ⟨0, 2, extendPacket5 0x709d⟩,
      ⟨0, 3, extendPacket5 0x4c⟩,
      ⟨0, 5, extendPacket5 0x2e4⟩,
      ⟨1, 3, extendPacket5 0x15⟩,
      ⟨2, 3, extendPacket5 0x15⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x3b, extendPacket5 0xf, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x71, extendPacket5 0x11, extendPacket5 0x1221⟩,
      ⟨extendPacket5 0x52, extendPacket5 0x12, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x28, extendPacket5 0x14, extendPacket5 0x7800⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x1b09⟩,
      ⟨0, 3, extendPacket5 0x1089⟩,
      ⟨0, 4, extendPacket5 0x1129⟩,
      ⟨1, 2, extendPacket5 0x2b0a⟩,
      ⟨1, 3, extendPacket5 0x408b⟩,
      ⟨1, 4, extendPacket5 0x412b⟩,
      ⟨2, 3, extendPacket5 0x1801⟩,
      ⟨2, 4, extendPacket5 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410
