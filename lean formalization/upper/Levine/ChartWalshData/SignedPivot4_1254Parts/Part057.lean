import Levine.ChartWalshData.SignedPivot4_1254Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot4_1254

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket10 0xf1, extendPacket10 0x4201⟩,
    ⟨extendPacket10 0x52, extendPacket10 0x6042⟩,
    ⟨extendPacket10 0x64, extendPacket10 0x7e08⟩,
    ⟨extendPacket10 0xc8, extendPacket10 0x6880⟩,
    ⟨extendPacket10 0x10, extendPacket10 0x4⟩,
    ⟨extendPacket10 0x20, extendPacket10 0x50⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x620⟩,
    ⟨extendPacket10 0xc0, extendPacket10 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket10 0x83, extendPacket10 0x23, extendPacket10 0x2211⟩,
      ⟨extendPacket10 0x9, extendPacket10 0x39, extendPacket10 0x2d0⟩,
      ⟨extendPacket10 0x12, extendPacket10 0x42, extendPacket10 0x6060⟩,
      ⟨extendPacket10 0x24, extendPacket10 0x44, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x1d, extendPacket10 0x4d, extendPacket10 0x1089⟩], [
      ⟨0, 1, extendPacket10 0x40d9⟩,
      ⟨0, 2, extendPacket10 0x3f0b⟩,
      ⟨0, 3, extendPacket10 0x4803⟩,
      ⟨0, 5, extendPacket10 0x329⟩,
      ⟨0, 6, extendPacket10 0x601⟩,
      ⟨1, 2, extendPacket10 0x6001⟩,
      ⟨1, 3, extendPacket10 0x6001⟩,
      ⟨1, 5, extendPacket10 0x20d8⟩,
      ⟨1, 6, extendPacket10 0x23f1⟩,
      ⟨2, 3, extendPacket10 0x32ab⟩,
      ⟨2, 4, extendPacket10 0xba1⟩,
      ⟨2, 5, extendPacket10 0xba1⟩,
      ⟨2, 6, extendPacket10 0xba1⟩,
      ⟨3, 4, extendPacket10 0x888⟩,
      ⟨3, 5, extendPacket10 0x8da⟩,
      ⟨3, 6, extendPacket10 0x888⟩,
      ⟨4, 5, extendPacket10 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x2b, extendPacket10 0x4b, extendPacket10 0x4c80⟩,
      ⟨extendPacket10 0x2, extendPacket10 0x52, extendPacket10 0x6600⟩,
      ⟨extendPacket10 0xd, extendPacket10 0x5d, extendPacket10 0x2a8⟩,
      ⟨extendPacket10 0x4, extendPacket10 0x64, extendPacket10 0x2828⟩], [
      ⟨0, 1, extendPacket10 0x6328⟩,
      ⟨0, 2, extendPacket10 0x6328⟩,
      ⟨0, 3, extendPacket10 0x4b2a⟩,
      ⟨0, 5, extendPacket10 0x43a2⟩,
      ⟨0, 6, extendPacket10 0x528⟩,
      ⟨1, 2, extendPacket10 0x6001⟩,
      ⟨1, 3, extendPacket10 0x888⟩,
      ⟨1, 4, extendPacket10 0x6001⟩,
      ⟨1, 5, extendPacket10 0x6001⟩,
      ⟨2, 3, extendPacket10 0xe89⟩,
      ⟨2, 4, extendPacket10 0xe89⟩,
      ⟨2, 5, extendPacket10 0x888⟩,
      ⟨3, 4, extendPacket10 0x888⟩,
      ⟨3, 6, extendPacket10 0x329⟩,
      ⟨4, 6, extendPacket10 0x329⟩,
      ⟨5, 6, extendPacket10 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xb, extendPacket10 0x6b, extendPacket10 0x4c80⟩,
      ⟨extendPacket10 0x22, extendPacket10 0x72, extendPacket10 0x6600⟩,
      ⟨extendPacket10 0x14, extendPacket10 0x74, extendPacket10 0x2828⟩,
      ⟨extendPacket10 0x2d, extendPacket10 0x7d, extendPacket10 0x2a8⟩], [
      ⟨0, 1, extendPacket10 0x6328⟩,
      ⟨0, 2, extendPacket10 0x6328⟩,
      ⟨0, 3, extendPacket10 0x4b2a⟩,
      ⟨0, 4, extendPacket10 0x43a2⟩,
      ⟨0, 6, extendPacket10 0x528⟩,
      ⟨1, 2, extendPacket10 0x6001⟩,
      ⟨1, 3, extendPacket10 0x888⟩,
      ⟨2, 3, extendPacket10 0xe89⟩,
      ⟨2, 4, extendPacket10 0x601⟩,
      ⟨3, 4, extendPacket10 0x888⟩,
      ⟨3, 6, extendPacket10 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x39, extendPacket10 0x9, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0xf, extendPacket10 0xf, extendPacket10 0x208a⟩,
      ⟨extendPacket10 0x26, extendPacket10 0x16, extendPacket10 0xa0a⟩], [
      ⟨0, 1, extendPacket10 0x208a⟩,
      ⟨0, 2, extendPacket10 0x6328⟩,
      ⟨0, 3, extendPacket10 0x4b2a⟩,
      ⟨0, 4, extendPacket10 0x43a2⟩,
      ⟨1, 2, extendPacket10 0x6ba0⟩,
      ⟨1, 3, extendPacket10 0x408b⟩,
      ⟨1, 4, extendPacket10 0x408b⟩,
      ⟨2, 3, extendPacket10 0x888⟩,
      ⟨2, 4, extendPacket10 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x29, extendPacket10 0x19, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0x1f, extendPacket10 0x1f, extendPacket10 0x208a⟩,
      ⟨extendPacket10 0x16, extendPacket10 0x26, extendPacket10 0xa0a⟩], [
      ⟨0, 1, extendPacket10 0x208a⟩,
      ⟨0, 2, extendPacket10 0x6328⟩,
      ⟨0, 3, extendPacket10 0x4b2a⟩,
      ⟨0, 4, extendPacket10 0x43a2⟩,
      ⟨0, 5, extendPacket10 0x43a2⟩,
      ⟨1, 2, extendPacket10 0x6ba0⟩,
      ⟨1, 3, extendPacket10 0x408b⟩,
      ⟨1, 4, extendPacket10 0x408b⟩,
      ⟨1, 5, extendPacket10 0x408b⟩,
      ⟨2, 3, extendPacket10 0x888⟩,
      ⟨2, 4, extendPacket10 0x888⟩,
      ⟨2, 5, extendPacket10 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x19, extendPacket10 0x29, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0x2f, extendPacket10 0x2f, extendPacket10 0x208a⟩,
      ⟨extendPacket10 0x6, extendPacket10 0x36, extendPacket10 0xa0a⟩], [
      ⟨0, 1, extendPacket10 0x208a⟩,
      ⟨0, 2, extendPacket10 0x6328⟩,
      ⟨0, 3, extendPacket10 0x4b2a⟩,
      ⟨0, 4, extendPacket10 0x43a2⟩,
      ⟨1, 2, extendPacket10 0x6ba0⟩,
      ⟨1, 3, extendPacket10 0x408b⟩,
      ⟨1, 4, extendPacket10 0x408b⟩,
      ⟨2, 3, extendPacket10 0x888⟩,
      ⟨2, 4, extendPacket10 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1b, extendPacket10 0x7b, extendPacket10 0x4803⟩,
      ⟨extendPacket10 0x7, extendPacket10 0x87, extendPacket10 0x303⟩,
      ⟨extendPacket10 0x8, extendPacket10 0x88, extendPacket10 0x4b00⟩], [
      ⟨0, 1, extendPacket10 0x6328⟩,
      ⟨0, 2, extendPacket10 0x6001⟩,
      ⟨0, 3, extendPacket10 0x4803⟩,
      ⟨0, 4, extendPacket10 0x329⟩,
      ⟨0, 5, extendPacket10 0x329⟩,
      ⟨0, 6, extendPacket10 0x408b⟩,
      ⟨0, 7, extendPacket10 0x329⟩,
      ⟨1, 2, extendPacket10 0x43a2⟩,
      ⟨1, 3, extendPacket10 0x4803⟩,
      ⟨1, 4, extendPacket10 0x408b⟩,
      ⟨1, 5, extendPacket10 0x408b⟩,
      ⟨1, 6, extendPacket10 0x208a⟩,
      ⟨1, 7, extendPacket10 0x43a2⟩,
      ⟨2, 4, extendPacket10 0xba1⟩,
      ⟨2, 5, extendPacket10 0xba1⟩,
      ⟨2, 6, extendPacket10 0x2802⟩,
      ⟨2, 7, extendPacket10 0xba1⟩,
      ⟨3, 7, extendPacket10 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x2e, extendPacket10 0x9e, extendPacket10 0x6180⟩,
      ⟨extendPacket10 0x27, extendPacket10 0xa7, extendPacket10 0x4b00⟩,
      ⟨extendPacket10 0x28, extendPacket10 0xa8, extendPacket10 0x2a80⟩], [
      ⟨0, 1, extendPacket10 0x6328⟩,
      ⟨0, 2, extendPacket10 0x6600⟩,
      ⟨0, 3, extendPacket10 0x4b2a⟩,
      ⟨0, 7, extendPacket10 0x528⟩,
      ⟨1, 2, extendPacket10 0x6001⟩,
      ⟨1, 3, extendPacket10 0x888⟩,
      ⟨1, 4, extendPacket10 0x6001⟩,
      ⟨1, 5, extendPacket10 0x6001⟩,
      ⟨2, 3, extendPacket10 0xba1⟩,
      ⟨2, 4, extendPacket10 0xba1⟩,
      ⟨2, 5, extendPacket10 0xba1⟩,
      ⟨3, 4, extendPacket10 0x888⟩,
      ⟨3, 5, extendPacket10 0x888⟩,
      ⟨3, 7, extendPacket10 0x329⟩,
      ⟨4, 7, extendPacket10 0x329⟩,
      ⟨5, 7, extendPacket10 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x17, extendPacket10 0x97, extendPacket10 0x4b00⟩,
      ⟨extendPacket10 0x18, extendPacket10 0x98, extendPacket10 0x4b00⟩], [
      ⟨0, 1, extendPacket10 0x6328⟩,
      ⟨0, 2, extendPacket10 0x2802⟩,
      ⟨0, 7, extendPacket10 0x43a2⟩,
      ⟨1, 2, extendPacket10 0x6ba0⟩,
      ⟨1, 3, extendPacket10 0x6001⟩,
      ⟨1, 7, extendPacket10 0x6328⟩,
      ⟨2, 3, extendPacket10 0x2802⟩,
      ⟨2, 7, extendPacket10 0x23a3⟩,
      ⟨3, 7, extendPacket10 0x329⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1254
