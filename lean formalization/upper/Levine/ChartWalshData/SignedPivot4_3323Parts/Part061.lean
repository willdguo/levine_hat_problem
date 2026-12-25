import Levine.ChartWalshData.SignedPivot4_3323Parts.Part060

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket11 := widen 8 0 0

def packet11 : Section.Packet :=
  ⟨0, masks 8 0 [0x16], 7, ![
    ⟨extendPacket11 0xc1, extendPacket11 0x51⟩,
    ⟨extendPacket11 0x32, extendPacket11 0x6612⟩,
    ⟨extendPacket11 0x88, extendPacket11 0x2c80⟩,
    ⟨extendPacket11 0x40, extendPacket11 0x604⟩,
    ⟨extendPacket11 0x20, extendPacket11 0x60⟩,
    ⟨extendPacket11 0x74, extendPacket11 0x7e08⟩,
    ⟨extendPacket11 0x80, extendPacket11 0x5300⟩], [
    ⟨16, [
      ⟨extendPacket11 0x72, extendPacket11 0xa, extendPacket11 0x6006⟩,
      ⟨extendPacket11 0x60, extendPacket11 0x18, extendPacket11 0x660⟩,
      ⟨extendPacket11 0xc0, extendPacket11 0x48, extendPacket11 0x5500⟩,
      ⟨extendPacket11 0x1, extendPacket11 0x49, extendPacket11 0x1144⟩,
      ⟨extendPacket11 0x1a, extendPacket11 0x56, extendPacket11 0x10c2⟩,
      ⟨extendPacket11 0x13, extendPacket11 0x5b, extendPacket11 0x3003⟩,
      ⟨extendPacket11 0x7, extendPacket11 0x63, extendPacket11 0x4b⟩,
      ⟨extendPacket11 0x1c, extendPacket11 0x7c, extendPacket11 0x2a8⟩], [
      ⟨0, 1, extendPacket11 0x2384⟩,
      ⟨0, 3, extendPacket11 0x31d⟩,
      ⟨0, 4, extendPacket11 0x13⟩,
      ⟨0, 5, extendPacket11 0x31d⟩,
      ⟨0, 6, extendPacket11 0x30e⟩,
      ⟨1, 2, extendPacket11 0xb86⟩,
      ⟨1, 3, extendPacket11 0x49d⟩,
      ⟨1, 4, extendPacket11 0x2719⟩,
      ⟨1, 5, extendPacket11 0xf1b⟩,
      ⟨1, 6, extendPacket11 0x628e⟩,
      ⟨2, 3, extendPacket11 0x780⟩,
      ⟨2, 4, extendPacket11 0x61⟩,
      ⟨2, 5, extendPacket11 0x1688⟩,
      ⟨3, 5, extendPacket11 0x1108⟩,
      ⟨3, 6, extendPacket11 0x48e⟩,
      ⟨4, 5, extendPacket11 0x36f⟩,
      ⟨4, 6, extendPacket11 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xc8, extendPacket11 0xc, extendPacket11 0x2a80⟩,
      ⟨extendPacket11 0x9, extendPacket11 0xd, extendPacket11 0x891⟩,
      ⟨extendPacket11 0x12, extendPacket11 0x12, extendPacket11 0x6600⟩,
      ⟨extendPacket11 0x1b, extendPacket11 0x1f, extendPacket11 0x483⟩,
      ⟨extendPacket11 0x46, extendPacket11 0x22, extendPacket11 0x1818⟩,
      ⟨extendPacket11 0xfc, extendPacket11 0x24, extendPacket11 0x5280⟩,
      ⟨extendPacket11 0x6, extendPacket11 0x2a, extendPacket11 0xa0a⟩], [
      ⟨0, 1, extendPacket11 0x13⟩,
      ⟨0, 2, extendPacket11 0xc06⟩,
      ⟨0, 4, extendPacket11 0x13⟩,
      ⟨1, 2, extendPacket11 0x6e9b⟩,
      ⟨1, 3, extendPacket11 0x2099⟩,
      ⟨1, 4, extendPacket11 0x6613⟩,
      ⟨1, 5, extendPacket11 0x5c17⟩,
      ⟨2, 3, extendPacket11 0x780⟩,
      ⟨2, 4, extendPacket11 0x48e⟩,
      ⟨2, 5, extendPacket11 0x1586⟩,
      ⟨3, 5, extendPacket11 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x29, extendPacket11 0x1d, extendPacket11 0x2a80⟩,
      ⟨extendPacket11 0xf, extendPacket11 0x27, extendPacket11 0x208a⟩,
      ⟨extendPacket11 0x26, extendPacket11 0x3a, extendPacket11 0xa0a⟩], [
      ⟨0, 1, extendPacket11 0x48e⟩,
      ⟨0, 2, extendPacket11 0xc06⟩,
      ⟨0, 5, extendPacket11 0x30e⟩,
      ⟨1, 2, extendPacket11 0xb86⟩,
      ⟨1, 3, extendPacket11 0x208a⟩,
      ⟨1, 4, extendPacket11 0x270a⟩,
      ⟨1, 5, extendPacket11 0x2384⟩,
      ⟨2, 3, extendPacket11 0x888⟩,
      ⟨2, 4, extendPacket11 0x48e⟩,
      ⟨2, 5, extendPacket11 0x888⟩,
      ⟨3, 5, extendPacket11 0x888⟩,
      ⟨4, 5, extendPacket11 0x30e⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1d, extendPacket11 0x35, extendPacket11 0x5280⟩,
      ⟨extendPacket11 0x14, extendPacket11 0x38, extendPacket11 0x7800⟩,
      ⟨extendPacket11 0x8, extendPacket11 0x44, extendPacket11 0x2a80⟩], [
      ⟨0, 1, extendPacket11 0x4584⟩,
      ⟨0, 2, extendPacket11 0x48e⟩,
      ⟨0, 5, extendPacket11 0x1206⟩,
      ⟨1, 2, extendPacket11 0x6908⟩,
      ⟨1, 3, extendPacket11 0x6180⟩,
      ⟨1, 4, extendPacket11 0x2384⟩,
      ⟨1, 5, extendPacket11 0x3a04⟩,
      ⟨1, 6, extendPacket11 0x328c⟩,
      ⟨2, 4, extendPacket11 0x888⟩,
      ⟨2, 5, extendPacket11 0x1980⟩,
      ⟨2, 6, extendPacket11 0x888⟩,
      ⟨3, 5, extendPacket11 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x2f, extendPacket11 0x37, extendPacket11 0x3480⟩,
      ⟨extendPacket11 0x28, extendPacket11 0x54, extendPacket11 0x3480⟩], [
      ⟨0, 1, extendPacket11 0x2384⟩,
      ⟨0, 2, extendPacket11 0x48e⟩,
      ⟨0, 5, extendPacket11 0x1206⟩,
      ⟨1, 2, extendPacket11 0x780⟩,
      ⟨1, 5, extendPacket11 0x2384⟩,
      ⟨1, 6, extendPacket11 0x328c⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨2, 6, extendPacket11 0x48e⟩,
      ⟨5, 6, extendPacket11 0x1206⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0xf4, extendPacket11 0x60, extendPacket11 0x2d00⟩,
      ⟨extendPacket11 0x5c, extendPacket11 0x74, extendPacket11 0x1e0⟩,
      ⟨extendPacket11 0x32, extendPacket11 0x2, extendPacket11 0x6600⟩,
      ⟨extendPacket11 0x49, extendPacket11 0x5, extendPacket11 0x20c1⟩,
      ⟨extendPacket11 0x7b, extendPacket11 0x7, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0xd3, extendPacket11 0x13, extendPacket11 0x2222⟩], [
      ⟨0, 1, extendPacket11 0x4265⟩,
      ⟨0, 2, extendPacket11 0x8fa⟩,
      ⟨0, 4, extendPacket11 0x72⟩,
      ⟨1, 2, extendPacket11 0x691b⟩,
      ⟨1, 4, extendPacket11 0x2476⟩,
      ⟨1, 5, extendPacket11 0x2404⟩,
      ⟨1, 6, extendPacket11 0x2404⟩,
      ⟨2, 4, extendPacket11 0x4ef⟩,
      ⟨2, 5, extendPacket11 0xb86⟩,
      ⟨2, 6, extendPacket11 0xb86⟩,
      ⟨4, 5, extendPacket11 0x61⟩,
      ⟨4, 6, extendPacket11 0x36f⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x21, extendPacket11 0x59, extendPacket11 0x4114⟩,
      ⟨extendPacket11 0x15, extendPacket11 0x71, extendPacket11 0x909⟩,
      ⟨extendPacket11 0x27, extendPacket11 0x73, extendPacket11 0x909⟩,
      ⟨extendPacket11 0x2e, extendPacket11 0x7e, extendPacket11 0x186⟩,
      ⟨extendPacket11 0xfa, extendPacket11 0xe, extendPacket11 0x4092⟩], [
      ⟨0, 1, extendPacket11 0x4119⟩,
      ⟨0, 3, extendPacket11 0x30e⟩,
      ⟨0, 6, extendPacket11 0x30e⟩,
      ⟨1, 2, extendPacket11 0x4e11⟩,
      ⟨1, 3, extendPacket11 0x2384⟩,
      ⟨1, 4, extendPacket11 0x4597⟩,
      ⟨1, 5, extendPacket11 0x48e⟩,
      ⟨1, 6, extendPacket11 0x4217⟩,
      ⟨2, 3, extendPacket11 0x2b0c⟩,
      ⟨2, 4, extendPacket11 0x48e⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨2, 6, extendPacket11 0x780⟩,
      ⟨3, 5, extendPacket11 0xb86⟩,
      ⟨5, 6, extendPacket11 0x780⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0x3b, extendPacket11 0xf, extendPacket11 0x4803⟩,
      ⟨extendPacket11 0x69, extendPacket11 0x15, extendPacket11 0x891⟩,
      ⟨extendPacket11 0x9a, extendPacket11 0x16, extendPacket11 0x4092⟩], [
      ⟨0, 1, extendPacket11 0x4597⟩,
      ⟨0, 2, extendPacket11 0x48e⟩,
      ⟨0, 3, extendPacket11 0x13⟩,
      ⟨0, 4, extendPacket11 0x13⟩,
      ⟨1, 2, extendPacket11 0x888⟩,
      ⟨1, 3, extendPacket11 0x6193⟩,
      ⟨1, 4, extendPacket11 0x4597⟩,
      ⟨2, 3, extendPacket11 0x2802⟩,
      ⟨2, 4, extendPacket11 0xc06⟩]⟩,
    ⟨8, [
      ⟨extendPacket11 0xe, extendPacket11 0x6e, extendPacket11 0x4092⟩,
      ⟨extendPacket11 0xba, extendPacket11 0x6, extendPacket11 0x4092⟩], [
      ⟨1, 2, extendPacket11 0xf08⟩,
      ⟨1, 3, extendPacket11 0x6193⟩,
      ⟨1, 5, extendPacket11 0x5c17⟩,
      ⟨1, 6, extendPacket11 0x549f⟩,
      ⟨2, 3, extendPacket11 0x208a⟩,
      ⟨2, 5, extendPacket11 0x780⟩,
      ⟨2, 6, extendPacket11 0x48e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
