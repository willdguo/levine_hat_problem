import Levine.ChartWalshData.SignedPivot4_3914Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_3914

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0xbd], 7, ![
    ⟨extendPacket7 0xa2, extendPacket7 0x402⟩,
    ⟨extendPacket7 0x11, extendPacket7 0x5541⟩,
    ⟨extendPacket7 0xb4, extendPacket7 0x1a08⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x604⟩,
    ⟨extendPacket7 0xd0, extendPacket7 0x6410⟩,
    ⟨extendPacket7 0xe0, extendPacket7 0x6460⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x1d80⟩], [
    ⟨16, [
      ⟨extendPacket7 0x11, extendPacket7 0x2, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0xe0, extendPacket7 0x20, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0xa0, extendPacket7 0x28, extendPacket7 0x4224⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x29, extendPacket7 0x606⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x2b, extendPacket7 0x3003⟩], [
      ⟨0, 1, extendPacket7 0x540f⟩,
      ⟨0, 3, extendPacket7 0x20c⟩,
      ⟨0, 4, extendPacket7 0x6001⟩,
      ⟨1, 3, extendPacket7 0x50d9⟩,
      ⟨1, 4, extendPacket7 0x340e⟩,
      ⟨1, 5, extendPacket7 0x145f⟩,
      ⟨2, 4, extendPacket7 0x1285⟩,
      ⟨3, 4, extendPacket7 0x268b⟩,
      ⟨3, 5, extendPacket7 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xa5, extendPacket7 0x6, extendPacket7 0x348⟩,
      ⟨extendPacket7 0x42, extendPacket7 0x21, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x2c, extendPacket7 0x5028⟩,
      ⟨extendPacket7 0x88, extendPacket7 0x40, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x58, extendPacket7 0x2a80⟩], [
      ⟨0, 4, extendPacket7 0x6001⟩,
      ⟨0, 5, extendPacket7 0x61⟩,
      ⟨1, 2, extendPacket7 0x468a⟩,
      ⟨1, 3, extendPacket7 0x1e0⟩,
      ⟨1, 5, extendPacket7 0x4d6⟩,
      ⟨1, 6, extendPacket7 0x536⟩,
      ⟨2, 3, extendPacket7 0x1eba⟩,
      ⟨2, 4, extendPacket7 0xa84⟩,
      ⟨2, 5, extendPacket7 0x10e8⟩,
      ⟨2, 6, extendPacket7 0x1304⟩,
      ⟨3, 4, extendPacket7 0x6001⟩,
      ⟨3, 5, extendPacket7 0x61⟩,
      ⟨3, 6, extendPacket7 0x181⟩,
      ⟨4, 5, extendPacket7 0x2487⟩,
      ⟨4, 6, extendPacket7 0x2487⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x7, extendPacket7 0x909⟩,
      ⟨extendPacket7 0xf1, extendPacket7 0x22, extendPacket7 0x2121⟩,
      ⟨extendPacket7 0xa7, extendPacket7 0x2f, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0xab, extendPacket7 0x5b, extendPacket7 0x2805⟩], [
      ⟨0, 1, extendPacket7 0x41d1⟩,
      ⟨0, 4, extendPacket7 0x6001⟩,
      ⟨0, 5, extendPacket7 0x61⟩,
      ⟨1, 2, extendPacket7 0xe52⟩,
      ⟨1, 3, extendPacket7 0x6da⟩,
      ⟨1, 4, extendPacket7 0x358f⟩,
      ⟨1, 5, extendPacket7 0x2506⟩,
      ⟨1, 6, extendPacket7 0xc3f⟩,
      ⟨2, 3, extendPacket7 0xc3f⟩,
      ⟨2, 4, extendPacket7 0x1801⟩,
      ⟨2, 5, extendPacket7 0x26d⟩,
      ⟨2, 6, extendPacket7 0xb05⟩,
      ⟨3, 4, extendPacket7 0x2487⟩,
      ⟨3, 5, extendPacket7 0x26d⟩,
      ⟨3, 6, extendPacket7 0x20c⟩,
      ⟨4, 5, extendPacket7 0x2487⟩,
      ⟨4, 6, extendPacket7 0x2506⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xac, extendPacket7 0x5c, extendPacket7 0x2094⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x5d, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x5f, extendPacket7 0x3048⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x71, extendPacket7 0x10c2⟩], [
      ⟨0, 1, extendPacket7 0x1e0⟩,
      ⟨0, 2, extendPacket7 0x4b7⟩,
      ⟨0, 3, extendPacket7 0x4b7⟩,
      ⟨0, 4, extendPacket7 0x2030⟩,
      ⟨0, 5, extendPacket7 0x4d6⟩,
      ⟨0, 6, extendPacket7 0x181⟩,
      ⟨1, 2, extendPacket7 0x15de⟩,
      ⟨1, 3, extendPacket7 0x5158⟩,
      ⟨1, 4, extendPacket7 0x340e⟩,
      ⟨1, 5, extendPacket7 0x15de⟩,
      ⟨2, 4, extendPacket7 0x1285⟩,
      ⟨2, 6, extendPacket7 0x181⟩,
      ⟨3, 4, extendPacket7 0x468a⟩,
      ⟨3, 6, extendPacket7 0x181⟩,
      ⟨5, 6, extendPacket7 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x16, extendPacket7 0x5, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0xf4, extendPacket7 0xc, extendPacket7 0xc0c⟩,
      ⟨extendPacket7 0x56, extendPacket7 0xd, extendPacket7 0x1806⟩], [
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨0, 3, extendPacket7 0x4b7⟩,
      ⟨2, 3, extendPacket7 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x5, extendPacket7 0x2e, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x3c, extendPacket7 0x44, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x5a, extendPacket7 0x285⟩], [
      ⟨1, 2, extendPacket7 0x1285⟩,
      ⟨1, 3, extendPacket7 0x50b8⟩,
      ⟨1, 4, extendPacket7 0x358f⟩,
      ⟨1, 5, extendPacket7 0x358f⟩,
      ⟨1, 6, extendPacket7 0x15bf⟩,
      ⟨2, 3, extendPacket7 0x1285⟩,
      ⟨2, 4, extendPacket7 0x1285⟩,
      ⟨2, 5, extendPacket7 0x1285⟩,
      ⟨2, 6, extendPacket7 0x1285⟩,
      ⟨3, 4, extendPacket7 0x4486⟩,
      ⟨3, 5, extendPacket7 0x20c⟩,
      ⟨3, 6, extendPacket7 0x38d⟩,
      ⟨4, 6, extendPacket7 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xa9, extendPacket7 0x72, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x74, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x76, extendPacket7 0x4209⟩], [
      ⟨1, 2, extendPacket7 0x4959⟩,
      ⟨1, 3, extendPacket7 0x468a⟩,
      ⟨1, 4, extendPacket7 0x340e⟩,
      ⟨1, 5, extendPacket7 0x2030⟩,
      ⟨1, 6, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x1285⟩,
      ⟨2, 5, extendPacket7 0x61⟩,
      ⟨2, 6, extendPacket7 0x181⟩,
      ⟨3, 4, extendPacket7 0x468a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3914
