import Levine.ChartWalshData.SignedPivot4_1093Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_1093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0xb], 7, ![
    ⟨extendPacket7 0xb9, extendPacket7 0x81⟩,
    ⟨extendPacket7 0x24, extendPacket7 0x7828⟩,
    ⟨extendPacket7 0x7a, extendPacket7 0x1ca2⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x510⟩,
    ⟨extendPacket7 0x60, extendPacket7 0x540⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x2a00⟩], [
    ⟨16, [
      ⟨extendPacket7 0x1e, extendPacket7 0x16, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0x1c, extendPacket7 0x186⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x1e, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x29, extendPacket7 0x49, extendPacket7 0x285⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x4b, extendPacket7 0x285⟩], [
      ⟨0, 1, extendPacket7 0x83⟩,
      ⟨1, 2, extendPacket7 0x2cd3⟩,
      ⟨1, 3, extendPacket7 0x2a⟩,
      ⟨1, 4, extendPacket7 0x502⟩,
      ⟨1, 6, extendPacket7 0xa20⟩,
      ⟨2, 3, extendPacket7 0xa9⟩,
      ⟨2, 6, extendPacket7 0x2828⟩,
      ⟨3, 4, extendPacket7 0x150⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xb7, extendPacket7 0x1f, extendPacket7 0x6018⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x2c, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x2e, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x5d, extendPacket7 0x330⟩,
      ⟨extendPacket7 0xbe, extendPacket7 0x66, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0x680a⟩,
      ⟨0, 2, extendPacket7 0x478⟩,
      ⟨0, 4, extendPacket7 0x502⟩,
      ⟨0, 6, extendPacket7 0xa0a⟩,
      ⟨1, 2, extendPacket7 0x83⟩,
      ⟨1, 3, extendPacket7 0x2a⟩,
      ⟨1, 4, extendPacket7 0x695a⟩,
      ⟨1, 5, extendPacket7 0x680a⟩,
      ⟨1, 6, extendPacket7 0xa0a⟩,
      ⟨2, 3, extendPacket7 0x2a⟩,
      ⟨2, 4, extendPacket7 0x528⟩,
      ⟨2, 5, extendPacket7 0x528⟩,
      ⟨2, 6, extendPacket7 0x2a⟩,
      ⟨3, 6, extendPacket7 0xa0a⟩,
      ⟨4, 5, extendPacket7 0x502⟩,
      ⟨4, 6, extendPacket7 0xb5a⟩,
      ⟨5, 6, extendPacket7 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1a, extendPacket7 0x24, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0xba, extendPacket7 0x54, extendPacket7 0x1212⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x55, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x27, extendPacket7 0x57, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0xaa3⟩,
      ⟨0, 4, extendPacket7 0x150⟩,
      ⟨0, 6, extendPacket7 0xa0a⟩,
      ⟨1, 2, extendPacket7 0x2cd3⟩,
      ⟨1, 4, extendPacket7 0x1522⟩,
      ⟨1, 5, extendPacket7 0x1020⟩,
      ⟨1, 6, extendPacket7 0x1a00⟩,
      ⟨2, 4, extendPacket7 0x502⟩,
      ⟨2, 5, extendPacket7 0x502⟩,
      ⟨2, 6, extendPacket7 0x2c7a⟩,
      ⟨4, 5, extendPacket7 0x502⟩,
      ⟨4, 6, extendPacket7 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x24, extendPacket7 0x2, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x39, extendPacket7 0x41, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x43, extendPacket7 0x5280⟩], [
      ⟨0, 1, extendPacket7 0x7800⟩,
      ⟨1, 2, extendPacket7 0x2881⟩,
      ⟨1, 6, extendPacket7 0x7220⟩,
      ⟨2, 6, extendPacket7 0x2828⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1093
