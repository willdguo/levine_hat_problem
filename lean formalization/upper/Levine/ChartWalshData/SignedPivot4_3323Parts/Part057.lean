import Levine.ChartWalshData.SignedPivot4_3323Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0x3], 7, ![
    ⟨extendPacket10 0xf3, extendPacket10 0x6643⟩,
    ⟨extendPacket10 0x74, extendPacket10 0x7e08⟩,
    ⟨extendPacket10 0x88, extendPacket10 0x2c80⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x604⟩,
    ⟨extendPacket10 0x20, extendPacket10 0x60⟩,
    ⟨extendPacket10 0x50, extendPacket10 0x610⟩,
    ⟨extendPacket10 0x80, extendPacket10 0x5300⟩], [
    ⟨16, [
      ⟨extendPacket10 0xf, extendPacket10 0x7, extendPacket10 0x2442⟩,
      ⟨extendPacket10 0x60, extendPacket10 0x18, extendPacket10 0x660⟩,
      ⟨extendPacket10 0x1b, extendPacket10 0x1d, extendPacket10 0x8a2⟩,
      ⟨extendPacket10 0x4, extendPacket10 0x32, extendPacket10 0x2828⟩,
      ⟨extendPacket10 0x1c, extendPacket10 0x5e, extendPacket10 0x2a8⟩], [
      ⟨0, 1, extendPacket10 0x1e62⟩,
      ⟨0, 2, extendPacket10 0x20e8⟩,
      ⟨0, 3, extendPacket10 0x208a⟩,
      ⟨0, 4, extendPacket10 0x2476⟩,
      ⟨0, 5, extendPacket10 0x20e8⟩,
      ⟨0, 6, extendPacket10 0x1274⟩,
      ⟨1, 2, extendPacket10 0x888⟩,
      ⟨1, 3, extendPacket10 0x2089⟩,
      ⟨1, 5, extendPacket10 0x888⟩,
      ⟨1, 6, extendPacket10 0x49d⟩,
      ⟨2, 3, extendPacket10 0xf08⟩,
      ⟨2, 6, extendPacket10 0x49d⟩,
      ⟨3, 4, extendPacket10 0x61⟩,
      ⟨4, 5, extendPacket10 0x61⟩,
      ⟨4, 6, extendPacket10 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xfc, extendPacket10 0x6, extendPacket10 0x5280⟩,
      ⟨extendPacket10 0x14, extendPacket10 0x1a, extendPacket10 0x7800⟩,
      ⟨extendPacket10 0x28, extendPacket10 0x54, extendPacket10 0x2a80⟩], [
      ⟨0, 1, extendPacket10 0x3a14⟩,
      ⟨0, 2, extendPacket10 0x6908⟩,
      ⟨0, 3, extendPacket10 0x6180⟩,
      ⟨0, 4, extendPacket10 0x4594⟩,
      ⟨0, 6, extendPacket10 0x329c⟩,
      ⟨1, 2, extendPacket10 0x1980⟩,
      ⟨1, 3, extendPacket10 0x1980⟩,
      ⟨1, 4, extendPacket10 0x1215⟩,
      ⟨1, 6, extendPacket10 0xc15⟩,
      ⟨2, 4, extendPacket10 0x49d⟩,
      ⟨2, 6, extendPacket10 0x49d⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xc8, extendPacket10 0xc, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0x8, extendPacket10 0x44, extendPacket10 0x2a80⟩], [
      ⟨0, 1, extendPacket10 0x1980⟩,
      ⟨0, 2, extendPacket10 0xf08⟩,
      ⟨0, 3, extendPacket10 0x780⟩,
      ⟨0, 6, extendPacket10 0x329c⟩,
      ⟨1, 3, extendPacket10 0x2801⟩,
      ⟨1, 6, extendPacket10 0xc15⟩,
      ⟨2, 3, extendPacket10 0x780⟩,
      ⟨2, 6, extendPacket10 0x49d⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xd8, extendPacket10 0x24, extendPacket10 0x2a80⟩,
      ⟨extendPacket10 0x18, extendPacket10 0x6c, extendPacket10 0x2a80⟩], [
      ⟨0, 1, extendPacket10 0x1980⟩,
      ⟨0, 2, extendPacket10 0xf08⟩,
      ⟨0, 3, extendPacket10 0x780⟩,
      ⟨0, 6, extendPacket10 0x329c⟩,
      ⟨1, 3, extendPacket10 0x2801⟩,
      ⟨1, 6, extendPacket10 0xc15⟩,
      ⟨2, 3, extendPacket10 0x780⟩,
      ⟨2, 6, extendPacket10 0x49d⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x2f, extendPacket10 0x17, extendPacket10 0x140a⟩,
      ⟨extendPacket10 0x24, extendPacket10 0x22, extendPacket10 0x1818⟩,
      ⟨extendPacket10 0x1f, extendPacket10 0x2f, extendPacket10 0x4b⟩,
      ⟨extendPacket10 0x70, extendPacket10 0x30, extendPacket10 0x660⟩,
      ⟨extendPacket10 0xb, extendPacket10 0x35, extendPacket10 0x33⟩,
      ⟨extendPacket10 0xc7, extendPacket10 0xb, extendPacket10 0xa0a⟩], [
      ⟨0, 1, extendPacket10 0x1d7f⟩,
      ⟨0, 2, extendPacket10 0x31e⟩,
      ⟨0, 3, extendPacket10 0x7e1⟩,
      ⟨0, 4, extendPacket10 0x61⟩,
      ⟨0, 5, extendPacket10 0x2414⟩,
      ⟨1, 2, extendPacket10 0x1215⟩,
      ⟨1, 4, extendPacket10 0x1108⟩,
      ⟨1, 5, extendPacket10 0x3a14⟩,
      ⟨2, 3, extendPacket10 0xf08⟩,
      ⟨2, 4, extendPacket10 0x61⟩,
      ⟨2, 5, extendPacket10 0x31d⟩,
      ⟨4, 5, extendPacket10 0x31d⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x27, extendPacket10 0x53, extendPacket10 0xa0a⟩,
      ⟨extendPacket10 0x13, extendPacket10 0x59, extendPacket10 0x3003⟩,
      ⟨extendPacket10 0x23, extendPacket10 0x61, extendPacket10 0x1111⟩,
      ⟨extendPacket10 0x2c, extendPacket10 0x66, extendPacket10 0x198⟩,
      ⟨extendPacket10 0xc, extendPacket10 0x76, extendPacket10 0x2a8⟩,
      ⟨extendPacket10 0x54, extendPacket10 0x12, extendPacket10 0x2828⟩], [
      ⟨0, 1, extendPacket10 0x208a⟩,
      ⟨0, 2, extendPacket10 0xc74⟩,
      ⟨0, 3, extendPacket10 0x3⟩,
      ⟨0, 4, extendPacket10 0x49d⟩,
      ⟨0, 5, extendPacket10 0x2475⟩,
      ⟨0, 6, extendPacket10 0x2768⟩,
      ⟨1, 3, extendPacket10 0x3181⟩,
      ⟨1, 4, extendPacket10 0x1108⟩,
      ⟨1, 5, extendPacket10 0x3a14⟩,
      ⟨1, 6, extendPacket10 0xf08⟩,
      ⟨2, 4, extendPacket10 0x4fc⟩,
      ⟨2, 5, extendPacket10 0xc15⟩,
      ⟨2, 6, extendPacket10 0x31d⟩,
      ⟨4, 5, extendPacket10 0x61⟩,
      ⟨4, 6, extendPacket10 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x2b, extendPacket10 0x25, extendPacket10 0x483⟩,
      ⟨extendPacket10 0xf4, extendPacket10 0x42, extendPacket10 0x2d00⟩,
      ⟨extendPacket10 0x7, extendPacket10 0x43, extendPacket10 0xa41⟩,
      ⟨extendPacket10 0x5c, extendPacket10 0x56, extendPacket10 0x1e0⟩,
      ⟨extendPacket10 0xd3, extendPacket10 0x11, extendPacket10 0x2222⟩], [
      ⟨0, 1, extendPacket10 0x3a75⟩,
      ⟨0, 2, extendPacket10 0x783⟩,
      ⟨0, 4, extendPacket10 0x2476⟩,
      ⟨0, 5, extendPacket10 0x3⟩,
      ⟨0, 6, extendPacket10 0x32fd⟩,
      ⟨1, 2, extendPacket10 0x780⟩,
      ⟨1, 4, extendPacket10 0x61⟩,
      ⟨2, 4, extendPacket10 0x4fc⟩,
      ⟨2, 5, extendPacket10 0x780⟩,
      ⟨2, 6, extendPacket10 0x780⟩,
      ⟨4, 6, extendPacket10 0x37c⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x17, extendPacket10 0x6b, extendPacket10 0xa0a⟩,
      ⟨extendPacket10 0xe7, extendPacket10 0x1b, extendPacket10 0xa0a⟩], [
      ⟨0, 1, extendPacket10 0x1980⟩,
      ⟨0, 2, extendPacket10 0xf08⟩,
      ⟨0, 4, extendPacket10 0x31e⟩,
      ⟨0, 5, extendPacket10 0x270a⟩,
      ⟨0, 6, extendPacket10 0x1216⟩,
      ⟨1, 4, extendPacket10 0x888⟩,
      ⟨1, 5, extendPacket10 0x2089⟩,
      ⟨1, 6, extendPacket10 0x888⟩,
      ⟨2, 5, extendPacket10 0xf08⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
