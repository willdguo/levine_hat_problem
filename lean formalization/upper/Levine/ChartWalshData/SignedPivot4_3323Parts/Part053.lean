import Levine.ChartWalshData.SignedPivot4_3323Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0xd2], 7, ![
    ⟨extendPacket9 0x91, extendPacket9 0x641⟩,
    ⟨extendPacket9 0x74, extendPacket9 0x7e08⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0x62, extendPacket9 0x6002⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x60⟩,
    ⟨extendPacket9 0x50, extendPacket9 0x610⟩,
    ⟨extendPacket9 0xc0, extendPacket9 0x5504⟩], [
    ⟨16, [
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x25, extendPacket9 0x43, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x2d, extendPacket9 0x47, extendPacket9 0x285⟩], [
      ⟨0, 1, extendPacket9 0x604⟩,
      ⟨0, 2, extendPacket9 0x49d⟩,
      ⟨0, 6, extendPacket9 0x780⟩,
      ⟨1, 2, extendPacket9 0x184⟩,
      ⟨2, 6, extendPacket9 0x184⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x28, extendPacket9 0x14, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x21, extendPacket9 0x71, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x29, extendPacket9 0x75, extendPacket9 0x285⟩], [
      ⟨0, 2, extendPacket9 0x49d⟩,
      ⟨0, 5, extendPacket9 0x604⟩,
      ⟨0, 6, extendPacket9 0x780⟩,
      ⟨2, 5, extendPacket9 0x184⟩,
      ⟨2, 6, extendPacket9 0x184⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x5, extendPacket9 0x53, extendPacket9 0x2d⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x57, extendPacket9 0x2d⟩], [
      ⟨0, 1, extendPacket9 0x604⟩,
      ⟨0, 2, extendPacket9 0x665⟩,
      ⟨1, 2, extendPacket9 0x31d⟩,
      ⟨1, 6, extendPacket9 0x780⟩,
      ⟨2, 4, extendPacket9 0x61⟩,
      ⟨2, 6, extendPacket9 0x604⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1, extendPacket9 0x61, extendPacket9 0x55⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x65, extendPacket9 0x55⟩], [
      ⟨0, 2, extendPacket9 0x665⟩,
      ⟨0, 5, extendPacket9 0x604⟩,
      ⟨2, 5, extendPacket9 0x31d⟩,
      ⟨2, 6, extendPacket9 0x604⟩,
      ⟨5, 6, extendPacket9 0x780⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x24, extendPacket9 0x22, extendPacket9 0x6018⟩,
      ⟨extendPacket9 0x2c, extendPacket9 0x26, extendPacket9 0x198⟩,
      ⟨extendPacket9 0x1a, extendPacket9 0x3c, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x6b, extendPacket9 0x348⟩,
      ⟨extendPacket9 0xf3, extendPacket9 0x9, extendPacket9 0x4242⟩,
      ⟨extendPacket9 0x54, extendPacket9 0x12, extendPacket9 0x2828⟩], [
      ⟨0, 1, extendPacket9 0x688c⟩,
      ⟨0, 2, extendPacket9 0xc74⟩,
      ⟨0, 3, extendPacket9 0x2272⟩,
      ⟨0, 6, extendPacket9 0x578⟩,
      ⟨1, 2, extendPacket9 0x2a9b⟩,
      ⟨1, 3, extendPacket9 0x688c⟩,
      ⟨1, 4, extendPacket9 0x2f8⟩,
      ⟨1, 5, extendPacket9 0x408e⟩,
      ⟨1, 6, extendPacket9 0x299⟩,
      ⟨2, 3, extendPacket9 0x2397⟩,
      ⟨2, 4, extendPacket9 0x2f8⟩,
      ⟨2, 5, extendPacket9 0xa11⟩,
      ⟨2, 6, extendPacket9 0x519⟩,
      ⟨3, 4, extendPacket9 0x20eb⟩,
      ⟨3, 5, extendPacket9 0x208a⟩,
      ⟨4, 5, extendPacket9 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x16, extendPacket9 0xa, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x1e, extendPacket9 0xe, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x5c, extendPacket9 0x16, extendPacket9 0x1e0⟩,
      ⟨extendPacket9 0x13, extendPacket9 0x59, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0xe5, extendPacket9 0x3, extendPacket9 0x4848⟩], [
      ⟨0, 1, extendPacket9 0x4afe⟩,
      ⟨0, 3, extendPacket9 0x2272⟩,
      ⟨0, 4, extendPacket9 0x2f8⟩,
      ⟨0, 6, extendPacket9 0x2f8⟩,
      ⟨1, 2, extendPacket9 0x6004⟩,
      ⟨1, 3, extendPacket9 0x4a9f⟩,
      ⟨1, 4, extendPacket9 0x61⟩,
      ⟨2, 3, extendPacket9 0x184⟩,
      ⟨2, 4, extendPacket9 0x1e5⟩,
      ⟨3, 4, extendPacket9 0x20eb⟩,
      ⟨3, 6, extendPacket9 0x208a⟩,
      ⟨4, 6, extendPacket9 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x42, extendPacket9 0x18, extendPacket9 0x6060⟩,
      ⟨extendPacket9 0xc, extendPacket9 0x36, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x38, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x5d, extendPacket9 0x4422⟩,
      ⟨extendPacket9 0xed, extendPacket9 0x7, extendPacket9 0x4c8⟩], [
      ⟨0, 1, extendPacket9 0x6e88⟩,
      ⟨0, 2, extendPacket9 0xbf4⟩,
      ⟨0, 3, extendPacket9 0x268e⟩,
      ⟨0, 4, extendPacket9 0x4fc⟩,
      ⟨0, 6, extendPacket9 0x578⟩,
      ⟨1, 2, extendPacket9 0x6004⟩,
      ⟨1, 3, extendPacket9 0x6004⟩,
      ⟨1, 4, extendPacket9 0x2f8⟩,
      ⟨1, 5, extendPacket9 0x888⟩,
      ⟨2, 3, extendPacket9 0x210e⟩,
      ⟨2, 4, extendPacket9 0x299⟩,
      ⟨2, 5, extendPacket9 0x888⟩,
      ⟨3, 4, extendPacket9 0x61⟩,
      ⟨3, 5, extendPacket9 0x208a⟩,
      ⟨3, 6, extendPacket9 0x410a⟩,
      ⟨4, 6, extendPacket9 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
