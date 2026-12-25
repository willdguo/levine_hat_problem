import Levine.ChartWalshData.SignedPivot4_3323Parts.Part064

namespace Levine.ChartWalshPrice.SignedPivot4_3323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket12 := widen 8 0 0

def packet12 : Section.Packet :=
  ⟨0, masks 8 0 [0x98], 7, ![
    ⟨extendPacket12 0x91, extendPacket12 0x641⟩,
    ⟨extendPacket12 0x62, extendPacket12 0x6002⟩,
    ⟨extendPacket12 0xf4, extendPacket12 0x2d08⟩,
    ⟨extendPacket12 0x40, extendPacket12 0x604⟩,
    ⟨extendPacket12 0x20, extendPacket12 0x60⟩,
    ⟨extendPacket12 0xd0, extendPacket12 0x5510⟩,
    ⟨extendPacket12 0x88, extendPacket12 0x2c80⟩], [
    ⟨16, [
      ⟨extendPacket12 0xf4, extendPacket12 0x4, extendPacket12 0x2d00⟩,
      ⟨extendPacket12 0x22, extendPacket12 0xa, extendPacket12 0x6006⟩,
      ⟨extendPacket12 0xd0, extendPacket12 0x20, extendPacket12 0x5500⟩,
      ⟨extendPacket12 0x24, extendPacket12 0x24, extendPacket12 0x1818⟩,
      ⟨extendPacket12 0x6, extendPacket12 0x2e, extendPacket12 0x1e⟩], [
      ⟨0, 2, extendPacket12 0x780⟩,
      ⟨0, 5, extendPacket12 0x780⟩,
      ⟨1, 2, extendPacket12 0x208a⟩,
      ⟨1, 3, extendPacket12 0x6098⟩,
      ⟨1, 5, extendPacket12 0x4012⟩,
      ⟨2, 3, extendPacket12 0x31d⟩,
      ⟨2, 5, extendPacket12 0x1980⟩,
      ⟨3, 5, extendPacket12 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x25, extendPacket12 0xd, extendPacket12 0x210c⟩,
      ⟨extendPacket12 0x42, extendPacket12 0x12, extendPacket12 0x6060⟩,
      ⟨extendPacket12 0x27, extendPacket12 0x17, extendPacket12 0x410a⟩,
      ⟨extendPacket12 0x1, extendPacket12 0x29, extendPacket12 0x55⟩,
      ⟨extendPacket12 0x3, extendPacket12 0x33, extendPacket12 0x33⟩], [
      ⟨0, 1, extendPacket12 0x60f9⟩,
      ⟨0, 2, extendPacket12 0x780⟩,
      ⟨0, 3, extendPacket12 0x61⟩,
      ⟨0, 4, extendPacket12 0x61⟩,
      ⟨0, 5, extendPacket12 0x780⟩,
      ⟨1, 2, extendPacket12 0x208a⟩,
      ⟨1, 5, extendPacket12 0x2192⟩,
      ⟨2, 3, extendPacket12 0x228f⟩,
      ⟨2, 4, extendPacket12 0x208a⟩,
      ⟨2, 5, extendPacket12 0x6405⟩,
      ⟨3, 5, extendPacket12 0x31d⟩,
      ⟨4, 5, extendPacket12 0x179⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x2, extendPacket12 0x1a, extendPacket12 0x66⟩,
      ⟨extendPacket12 0x4, extendPacket12 0x34, extendPacket12 0x78⟩,
      ⟨extendPacket12 0x26, extendPacket12 0x3e, extendPacket12 0x1e⟩], [
      ⟨0, 2, extendPacket12 0x780⟩,
      ⟨0, 5, extendPacket12 0x780⟩,
      ⟨1, 2, extendPacket12 0x410a⟩,
      ⟨1, 4, extendPacket12 0x61⟩,
      ⟨1, 5, extendPacket12 0x2192⟩,
      ⟨2, 3, extendPacket12 0x31d⟩,
      ⟨2, 4, extendPacket12 0x61⟩,
      ⟨2, 5, extendPacket12 0x6405⟩,
      ⟨3, 4, extendPacket12 0x61⟩,
      ⟨3, 5, extendPacket12 0x31d⟩,
      ⟨4, 5, extendPacket12 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x5, extendPacket12 0x1d, extendPacket12 0x2409⟩,
      ⟨extendPacket12 0x1e, extendPacket12 0x46, extendPacket12 0x208a⟩,
      ⟨extendPacket12 0x1f, extendPacket12 0x6f, extendPacket12 0x483⟩], [
      ⟨0, 1, extendPacket12 0x2417⟩,
      ⟨0, 2, extendPacket12 0xf08⟩,
      ⟨0, 4, extendPacket12 0x49d⟩,
      ⟨0, 5, extendPacket12 0x585⟩,
      ⟨0, 6, extendPacket12 0xa8d⟩,
      ⟨1, 2, extendPacket12 0x6098⟩,
      ⟨1, 3, extendPacket12 0x208a⟩,
      ⟨1, 5, extendPacket12 0x208a⟩,
      ⟨2, 3, extendPacket12 0x698⟩,
      ⟨2, 4, extendPacket12 0x208a⟩,
      ⟨2, 5, extendPacket12 0x6405⟩,
      ⟨2, 6, extendPacket12 0x250f⟩,
      ⟨3, 6, extendPacket12 0x698⟩,
      ⟨5, 6, extendPacket12 0x585⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x7, extendPacket12 0x7, extendPacket12 0x303⟩,
      ⟨extendPacket12 0x23, extendPacket12 0x23, extendPacket12 0x303⟩], [
      ⟨0, 2, extendPacket12 0x205⟩,
      ⟨0, 5, extendPacket12 0x205⟩,
      ⟨1, 2, extendPacket12 0x4012⟩,
      ⟨1, 5, extendPacket12 0x208a⟩,
      ⟨2, 5, extendPacket12 0x6180⟩]⟩,
    ⟨8, [
      ⟨extendPacket12 0x60, extendPacket12 0x18, extendPacket12 0x660⟩,
      ⟨extendPacket12 0x46, extendPacket12 0x26, extendPacket12 0x1818⟩,
      ⟨extendPacket12 0x21, extendPacket12 0x39, extendPacket12 0x1111⟩,
      ⟨extendPacket12 0x19, extendPacket12 0x41, extendPacket12 0x20c1⟩,
      ⟨extendPacket12 0xea, extendPacket12 0x42, extendPacket12 0x4c80⟩,
      ⟨extendPacket12 0x5c, extendPacket12 0x54, extendPacket12 0x1e0⟩,
      ⟨extendPacket12 0x1c, extendPacket12 0x5c, extendPacket12 0x2a8⟩,
      ⟨extendPacket12 0x18, extendPacket12 0x68, extendPacket12 0x2a80⟩,
      ⟨extendPacket12 0x1a, extendPacket12 0x72, extendPacket12 0x8a2⟩,
      ⟨extendPacket12 0xf3, extendPacket12 0x3, extendPacket12 0x4242⟩], [
      ⟨0, 1, extendPacket12 0x468a⟩,
      ⟨0, 2, extendPacket12 0x2a66⟩,
      ⟨0, 3, extendPacket12 0x6f9⟩,
      ⟨0, 4, extendPacket12 0x49d⟩,
      ⟨0, 5, extendPacket12 0x17f1⟩,
      ⟨0, 6, extendPacket12 0x8e9⟩,
      ⟨1, 2, extendPacket12 0x888⟩,
      ⟨1, 4, extendPacket12 0x20eb⟩,
      ⟨1, 5, extendPacket12 0x309a⟩,
      ⟨1, 6, extendPacket12 0x4012⟩,
      ⟨2, 3, extendPacket12 0x291a⟩,
      ⟨2, 4, extendPacket12 0x2c9f⟩,
      ⟨2, 5, extendPacket12 0x1d1d⟩,
      ⟨2, 6, extendPacket12 0xd0d⟩,
      ⟨3, 5, extendPacket12 0x1010⟩,
      ⟨4, 5, extendPacket12 0x1071⟩,
      ⟨4, 6, extendPacket12 0x4fc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3323
