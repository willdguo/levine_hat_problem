import Levine.ChartWalshData.SignedPivot4_3139Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_3139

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
    ⟨extendPacket4 0x51, extendPacket4 0x5041⟩,
    ⟨extendPacket4 0xa2, extendPacket4 0x3e02⟩,
    ⟨extendPacket4 0xb4, extendPacket4 0x2008⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x7a80⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x5804⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x500⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x5810⟩], [
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x41, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0xb3, extendPacket4 0x43, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x47, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x48, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x4e, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0x4f, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x5063⟩,
      ⟨0, 2, extendPacket4 0x607e⟩,
      ⟨0, 3, extendPacket4 0x1215⟩,
      ⟨0, 6, extendPacket4 0x502⟩,
      ⟨1, 2, extendPacket4 0x1717⟩,
      ⟨1, 3, extendPacket4 0x2208⟩,
      ⟨2, 3, extendPacket4 0x2208⟩,
      ⟨2, 6, extendPacket4 0x502⟩,
      ⟨3, 6, extendPacket4 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x9, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x34, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x35, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x3b, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x3d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x70e9⟩,
      ⟨0, 2, extendPacket4 0x5002⟩,
      ⟨0, 3, extendPacket4 0x5063⟩,
      ⟨0, 4, extendPacket4 0x61⟩,
      ⟨0, 5, extendPacket4 0x61⟩,
      ⟨1, 2, extendPacket4 0x1215⟩,
      ⟨1, 3, extendPacket4 0x5894⟩,
      ⟨1, 4, extendPacket4 0x6889⟩,
      ⟨1, 5, extendPacket4 0x2269⟩,
      ⟨2, 3, extendPacket4 0x2208⟩,
      ⟨2, 5, extendPacket4 0x61⟩,
      ⟨3, 4, extendPacket4 0x896⟩,
      ⟨3, 5, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x8, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0xbb, extendPacket4 0xb, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0xd94⟩,
      ⟨0, 2, extendPacket4 0x4095⟩,
      ⟨0, 3, extendPacket4 0x4095⟩,
      ⟨1, 2, extendPacket4 0x1717⟩,
      ⟨1, 3, extendPacket4 0x5782⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xbc, extendPacket4 0x4c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x55, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x5a, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x67, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x1717⟩,
      ⟨0, 4, extendPacket4 0x1097⟩,
      ⟨0, 5, extendPacket4 0x1097⟩,
      ⟨1, 2, extendPacket4 0xf16⟩,
      ⟨1, 3, extendPacket4 0x4f83⟩,
      ⟨1, 4, extendPacket4 0x5d96⟩,
      ⟨1, 5, extendPacket4 0x1717⟩,
      ⟨2, 3, extendPacket4 0x282⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨2, 6, extendPacket4 0x502⟩,
      ⟨3, 4, extendPacket4 0x896⟩,
      ⟨5, 6, extendPacket4 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x28, extendPacket4 0x68, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0xb1, extendPacket4 0x71, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x72, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x73, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x388b⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 4, extendPacket4 0x5894⟩,
      ⟨0, 6, extendPacket4 0x502⟩,
      ⟨1, 4, extendPacket4 0x4095⟩,
      ⟨3, 6, extendPacket4 0x502⟩,
      ⟨4, 6, extendPacket4 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5, extendPacket4 0x75, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x7a, extendPacket4 0x8c4⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x7c, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x4d, extendPacket4 0x7d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x657c⟩,
      ⟨0, 2, extendPacket4 0x307c⟩,
      ⟨0, 3, extendPacket4 0x61⟩,
      ⟨0, 4, extendPacket4 0x896⟩,
      ⟨1, 2, extendPacket4 0x1215⟩,
      ⟨1, 3, extendPacket4 0xd94⟩,
      ⟨1, 4, extendPacket4 0x4095⟩,
      ⟨2, 3, extendPacket4 0x282⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨3, 5, extendPacket4 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x12, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x1d, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x1717⟩,
      ⟨0, 4, extendPacket4 0x1097⟩,
      ⟨1, 2, extendPacket4 0xf16⟩,
      ⟨1, 3, extendPacket4 0x4f83⟩,
      ⟨1, 4, extendPacket4 0x5d96⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨3, 4, extendPacket4 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x32, extendPacket4 0x606⟩,
      ⟨extendPacket4 0xb9, extendPacket4 0x39, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x1717⟩,
      ⟨0, 2, extendPacket4 0x1097⟩,
      ⟨0, 4, extendPacket4 0x1097⟩,
      ⟨1, 2, extendPacket4 0x1717⟩,
      ⟨1, 3, extendPacket4 0x4f83⟩,
      ⟨1, 4, extendPacket4 0x5d96⟩,
      ⟨2, 3, extendPacket4 0x282⟩,
      ⟨3, 4, extendPacket4 0x896⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb6, extendPacket4 0x36, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x4a, extendPacket4 0x3a, extendPacket4 0x66⟩], [
      ⟨1, 2, extendPacket4 0x896⟩,
      ⟨1, 3, extendPacket4 0x4803⟩,
      ⟨1, 4, extendPacket4 0x4a81⟩,
      ⟨2, 4, extendPacket4 0x896⟩,
      ⟨2, 5, extendPacket4 0x61⟩,
      ⟨3, 4, extendPacket4 0xa14⟩,
      ⟨3, 5, extendPacket4 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3139
