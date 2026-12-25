import Levine.ChartWalshData.SignedPivot4_1973Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_1973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x1201⟩,
    ⟨extendPacket4 0xe2, extendPacket4 0x2102⟩,
    ⟨extendPacket4 0xf4, extendPacket4 0x3f08⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4704⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x4710⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x4720⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x4740⟩], [
    ⟨16, [
      ⟨extendPacket4 0x25, extendPacket4 0x5, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x3b, extendPacket4 0xb, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x62, extendPacket4 0x12, extendPacket4 0x6600⟩], [
      ⟨0, 1, extendPacket4 0x2277⟩,
      ⟨0, 2, extendPacket4 0xe89⟩,
      ⟨0, 3, extendPacket4 0x4209⟩,
      ⟨1, 2, extendPacket4 0x268b⟩,
      ⟨1, 3, extendPacket4 0x303⟩,
      ⟨1, 4, extendPacket4 0x2389⟩,
      ⟨2, 3, extendPacket4 0xa75⟩,
      ⟨2, 4, extendPacket4 0x601⟩,
      ⟨3, 4, extendPacket4 0x410a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0xe, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x17, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x41, extendPacket4 0x21, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x64, extendPacket4 0x24, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x303⟩,
      ⟨0, 2, extendPacket4 0x1801⟩,
      ⟨0, 3, extendPacket4 0x410a⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x1177⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x303⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x410a⟩,
      ⟨2, 4, extendPacket4 0x7981⟩,
      ⟨2, 5, extendPacket4 0x19ff⟩,
      ⟨3, 4, extendPacket4 0x410a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2d, extendPacket4 0xd, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0x1a, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x29, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x6c, extendPacket4 0x2c, extendPacket4 0x198⟩], [
      ⟨0, 1, extendPacket4 0x1274⟩,
      ⟨0, 2, extendPacket4 0x19ff⟩,
      ⟨0, 5, extendPacket4 0x1177⟩,
      ⟨1, 2, extendPacket4 0xa75⟩,
      ⟨1, 3, extendPacket4 0x2fd⟩,
      ⟨1, 4, extendPacket4 0x2389⟩,
      ⟨2, 4, extendPacket4 0x3003⟩,
      ⟨2, 5, extendPacket4 0x19ff⟩,
      ⟨3, 4, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x59, extendPacket4 0x19, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0x1f, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x57, extendPacket4 0x27, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x35, extendPacket4 0x35, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x2fd⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x2389⟩,
      ⟨1, 3, extendPacket4 0x1fe⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x303⟩,
      ⟨2, 3, extendPacket4 0xb8b⟩,
      ⟨2, 4, extendPacket4 0x3300⟩,
      ⟨2, 5, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5f, extendPacket4 0x2f, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0xf2, extendPacket4 0x32, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x33, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x1212⟩], [
      ⟨0, 1, extendPacket4 0x2174⟩,
      ⟨0, 2, extendPacket4 0x303⟩,
      ⟨0, 3, extendPacket4 0x1177⟩,
      ⟨0, 4, extendPacket4 0x303⟩,
      ⟨0, 5, extendPacket4 0x138a⟩,
      ⟨1, 2, extendPacket4 0x2174⟩,
      ⟨1, 3, extendPacket4 0x2277⟩,
      ⟨1, 4, extendPacket4 0x303⟩,
      ⟨2, 4, extendPacket4 0x3300⟩,
      ⟨2, 5, extendPacket4 0x1274⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0x38, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x3b, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0xec, extendPacket4 0x3c, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x1fe⟩,
      ⟨0, 2, extendPacket4 0xc74⟩,
      ⟨0, 4, extendPacket4 0x138a⟩,
      ⟨0, 5, extendPacket4 0x1274⟩,
      ⟨1, 2, extendPacket4 0xd8a⟩,
      ⟨1, 4, extendPacket4 0x2174⟩,
      ⟨2, 3, extendPacket4 0x40f4⟩,
      ⟨2, 4, extendPacket4 0x3300⟩,
      ⟨2, 5, extendPacket4 0x1274⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3d, extendPacket4 0x3d, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x42, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x54, extendPacket4 0x44, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x67, extendPacket4 0x47, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x303⟩,
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 3, extendPacket4 0x303⟩,
      ⟨0, 4, extendPacket4 0x303⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨0, 6, extendPacket4 0x303⟩,
      ⟨1, 2, extendPacket4 0x2802⟩,
      ⟨1, 3, extendPacket4 0x4209⟩,
      ⟨1, 6, extendPacket4 0x2fd⟩,
      ⟨2, 3, extendPacket4 0x410a⟩,
      ⟨2, 4, extendPacket4 0x410a⟩,
      ⟨2, 5, extendPacket4 0x138a⟩,
      ⟨2, 6, extendPacket4 0x1fe⟩,
      ⟨3, 4, extendPacket4 0x410a⟩,
      ⟨3, 5, extendPacket4 0x410a⟩,
      ⟨3, 6, extendPacket4 0x410a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x33, extendPacket4 0x3, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x8, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x51, extendPacket4 0x11, extendPacket4 0x5500⟩], [
      ⟨0, 1, extendPacket4 0x3300⟩,
      ⟨0, 2, extendPacket4 0x502⟩,
      ⟨0, 3, extendPacket4 0x410a⟩,
      ⟨0, 4, extendPacket4 0x138a⟩,
      ⟨1, 3, extendPacket4 0x2174⟩,
      ⟨2, 3, extendPacket4 0x601⟩,
      ⟨2, 4, extendPacket4 0x601⟩,
      ⟨3, 4, extendPacket4 0x410a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4a, extendPacket4 0x4a, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0x5c, extendPacket4 0x4c, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x6f, extendPacket4 0x4f, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x1fe⟩,
      ⟨0, 2, extendPacket4 0x1688⟩,
      ⟨0, 6, extendPacket4 0x138a⟩,
      ⟨1, 2, extendPacket4 0x7ff⟩,
      ⟨1, 6, extendPacket4 0x2fd⟩,
      ⟨2, 6, extendPacket4 0x1274⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf1, extendPacket4 0x51, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x53, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x55, extendPacket4 0x2121⟩], [
      ⟨0, 1, extendPacket4 0x1274⟩,
      ⟨0, 2, extendPacket4 0x303⟩,
      ⟨0, 6, extendPacket4 0x138a⟩,
      ⟨1, 2, extendPacket4 0x2174⟩,
      ⟨2, 6, extendPacket4 0x1274⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x36, extendPacket4 0x56, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x28, extendPacket4 0x58, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0xdc, extendPacket4 0x5c, extendPacket4 0x408c⟩], [
      ⟨1, 2, extendPacket4 0xe89⟩,
      ⟨1, 4, extendPacket4 0x2fd⟩,
      ⟨2, 3, extendPacket4 0xd8a⟩,
      ⟨2, 4, extendPacket4 0x4982⟩,
      ⟨3, 4, extendPacket4 0x976⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd2, extendPacket4 0x62, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x65, extendPacket4 0x2121⟩], [
      ⟨0, 1, extendPacket4 0x2277⟩,
      ⟨0, 2, extendPacket4 0x303⟩,
      ⟨0, 5, extendPacket4 0x1fe⟩,
      ⟨0, 6, extendPacket4 0x138a⟩,
      ⟨1, 2, extendPacket4 0x2174⟩,
      ⟨1, 6, extendPacket4 0x2fd⟩,
      ⟨2, 6, extendPacket4 0x1274⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe1, extendPacket4 0x61, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x66, extendPacket4 0x1212⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x6b, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x1177⟩,
      ⟨0, 2, extendPacket4 0x1274⟩,
      ⟨0, 3, extendPacket4 0x303⟩,
      ⟨0, 5, extendPacket4 0x1fe⟩,
      ⟨0, 6, extendPacket4 0x138a⟩,
      ⟨1, 2, extendPacket4 0x303⟩,
      ⟨1, 3, extendPacket4 0x303⟩,
      ⟨1, 6, extendPacket4 0x2fd⟩,
      ⟨2, 3, extendPacket4 0x303⟩,
      ⟨2, 5, extendPacket4 0x976⟩,
      ⟨2, 6, extendPacket4 0x1b02⟩,
      ⟨3, 5, extendPacket4 0x976⟩,
      ⟨3, 6, extendPacket4 0x976⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b, extendPacket4 0x5b, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x5d, extendPacket4 0x40a1⟩], [
      ⟨0, 1, extendPacket4 0x2fd⟩,
      ⟨0, 2, extendPacket4 0x303⟩,
      ⟨0, 6, extendPacket4 0x138a⟩,
      ⟨1, 3, extendPacket4 0x40f4⟩,
      ⟨1, 6, extendPacket4 0x2fd⟩,
      ⟨2, 3, extendPacket4 0x40f4⟩,
      ⟨2, 6, extendPacket4 0x1274⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1973
