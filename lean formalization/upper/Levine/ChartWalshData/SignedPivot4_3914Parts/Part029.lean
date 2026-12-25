import Levine.ChartWalshData.SignedPivot4_3914Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_3914

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket3 0xa2, extendPacket3 0x402⟩,
    ⟨extendPacket3 0xe4, extendPacket3 0x1c18⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x1d80⟩,
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x6404⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x6460⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x6200⟩], [
    ⟨16, [
      ⟨extendPacket3 0x88, extendPacket3 0x4, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x8, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x11, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0xac, extendPacket3 0x16, extendPacket3 0x210c⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xe0, extendPacket3 0x20, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x2828⟩], [
      ⟨0, 1, extendPacket3 0xc27⟩,
      ⟨0, 2, extendPacket3 0xda6⟩,
      ⟨0, 3, extendPacket3 0x470b⟩,
      ⟨0, 4, extendPacket3 0x2224⟩,
      ⟨1, 2, extendPacket3 0x1cae⟩,
      ⟨1, 3, extendPacket3 0x57e3⟩,
      ⟨1, 4, extendPacket3 0x4aad⟩,
      ⟨1, 5, extendPacket3 0x8e9⟩,
      ⟨2, 3, extendPacket3 0x4af⟩,
      ⟨2, 4, extendPacket3 0x2aac⟩,
      ⟨3, 4, extendPacket3 0x470b⟩,
      ⟨3, 5, extendPacket3 0x4244⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe4, extendPacket3 0x2, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x17, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x42, extendPacket3 0x21, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x82, extendPacket3 0x31, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x41, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x44, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x143e⟩,
      ⟨0, 2, extendPacket3 0xda6⟩,
      ⟨0, 3, extendPacket3 0x4244⟩,
      ⟨0, 4, extendPacket3 0x6001⟩,
      ⟨0, 5, extendPacket3 0x4ce⟩,
      ⟨0, 6, extendPacket3 0x2224⟩,
      ⟨1, 2, extendPacket3 0x1819⟩,
      ⟨1, 4, extendPacket3 0xc3f⟩,
      ⟨2, 4, extendPacket3 0x2b2d⟩,
      ⟨2, 6, extendPacket3 0x23a5⟩,
      ⟨3, 4, extendPacket3 0x476a⟩,
      ⟨3, 5, extendPacket3 0x468a⟩,
      ⟨4, 5, extendPacket3 0x2224⟩,
      ⟨4, 6, extendPacket3 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6c, extendPacket3 0x6, extendPacket3 0x198⟩,
      ⟨extendPacket3 0xa6, extendPacket3 0x23, extendPacket3 0x2850⟩,
      ⟨extendPacket3 0xf1, extendPacket3 0x28, extendPacket3 0x2121⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x2a, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x35, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xaa, extendPacket3 0x45, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x53, extendPacket3 0x606⟩], [
      ⟨0, 1, extendPacket3 0x4b7⟩,
      ⟨0, 2, extendPacket3 0x4af⟩,
      ⟨0, 5, extendPacket3 0x4af⟩,
      ⟨0, 6, extendPacket3 0x4af⟩,
      ⟨1, 2, extendPacket3 0xdbe⟩,
      ⟨1, 3, extendPacket3 0x4af⟩,
      ⟨1, 4, extendPacket3 0x2224⟩,
      ⟨1, 5, extendPacket3 0xc5e⟩,
      ⟨1, 6, extendPacket3 0x2e03⟩,
      ⟨2, 3, extendPacket3 0x52e⟩,
      ⟨2, 4, extendPacket3 0x52e⟩,
      ⟨2, 5, extendPacket3 0x61⟩,
      ⟨2, 6, extendPacket3 0x268b⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x52e⟩,
      ⟨4, 5, extendPacket3 0x2224⟩,
      ⟨4, 6, extendPacket3 0x2224⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46, extendPacket3 0x3, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x4c, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x66, extendPacket3 0x2d0⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x6e, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x1819⟩,
      ⟨1, 2, extendPacket3 0x1819⟩,
      ⟨1, 3, extendPacket3 0x5e8b⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 5, extendPacket3 0x145f⟩,
      ⟨1, 6, extendPacket3 0x3a3d⟩,
      ⟨2, 3, extendPacket3 0x4ce⟩,
      ⟨2, 5, extendPacket3 0x54f⟩,
      ⟨3, 4, extendPacket3 0x468a⟩,
      ⟨3, 5, extendPacket3 0x54f⟩,
      ⟨3, 6, extendPacket3 0x4244⟩,
      ⟨4, 5, extendPacket3 0x268b⟩,
      ⟨4, 6, extendPacket3 0x6001⟩,
      ⟨5, 6, extendPacket3 0x2245⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa8, extendPacket3 0x34, extendPacket3 0x1144⟩,
      ⟨extendPacket3 0xa4, extendPacket3 0x52, extendPacket3 0x120c⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x5b, extendPacket3 0x348⟩], [
      ⟨0, 1, extendPacket3 0x888⟩,
      ⟨0, 2, extendPacket3 0x909⟩,
      ⟨0, 3, extendPacket3 0x4244⟩,
      ⟨0, 4, extendPacket3 0x6001⟩,
      ⟨0, 6, extendPacket3 0x2224⟩,
      ⟨1, 2, extendPacket3 0x1426⟩,
      ⟨1, 3, extendPacket3 0x52e⟩,
      ⟨1, 4, extendPacket3 0xc27⟩,
      ⟨1, 5, extendPacket3 0x1447⟩,
      ⟨1, 6, extendPacket3 0x1426⟩,
      ⟨2, 3, extendPacket3 0x52e⟩,
      ⟨2, 4, extendPacket3 0xc27⟩,
      ⟨2, 5, extendPacket3 0x54f⟩,
      ⟨3, 4, extendPacket3 0x26ea⟩,
      ⟨3, 5, extendPacket3 0x4ce⟩,
      ⟨3, 6, extendPacket3 0x23c4⟩,
      ⟨4, 5, extendPacket3 0x4ce⟩,
      ⟨4, 6, extendPacket3 0x4af⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0x3d, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0xa0, extendPacket3 0x70, extendPacket3 0x4224⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x71, extendPacket3 0x606⟩], [
      ⟨0, 2, extendPacket3 0x52e⟩,
      ⟨0, 3, extendPacket3 0x476a⟩,
      ⟨0, 4, extendPacket3 0x2224⟩,
      ⟨0, 5, extendPacket3 0x61⟩,
      ⟨0, 6, extendPacket3 0x268b⟩,
      ⟨1, 3, extendPacket3 0x4e02⟩,
      ⟨1, 4, extendPacket3 0x4e02⟩,
      ⟨2, 3, extendPacket3 0x4e02⟩,
      ⟨2, 4, extendPacket3 0x909⟩,
      ⟨2, 5, extendPacket3 0x52e⟩,
      ⟨3, 4, extendPacket3 0x270a⟩,
      ⟨3, 5, extendPacket3 0x52e⟩,
      ⟨3, 6, extendPacket3 0x6060⟩,
      ⟨5, 6, extendPacket3 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xae, extendPacket3 0x67, extendPacket3 0x198⟩,
      ⟨extendPacket3 0xf5, extendPacket3 0xa, extendPacket3 0x909⟩,
      ⟨extendPacket3 0xdf, extendPacket3 0xf, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x12, extendPacket3 0x1818⟩], [
      ⟨0, 1, extendPacket3 0x1091⟩,
      ⟨0, 3, extendPacket3 0x181⟩,
      ⟨1, 2, extendPacket3 0x1110⟩,
      ⟨1, 3, extendPacket3 0x1980⟩,
      ⟨1, 4, extendPacket3 0x1819⟩,
      ⟨1, 5, extendPacket3 0x18⟩,
      ⟨1, 6, extendPacket3 0x18⟩,
      ⟨2, 3, extendPacket3 0x181⟩,
      ⟨2, 5, extendPacket3 0x181⟩,
      ⟨2, 6, extendPacket3 0x181⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x60, extendPacket3 0x60, extendPacket3 0x660⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x79, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0x7d, extendPacket3 0xe, extendPacket3 0x1441⟩], [
      ⟨0, 1, extendPacket3 0x1801⟩,
      ⟨0, 2, extendPacket3 0x909⟩,
      ⟨0, 3, extendPacket3 0x43c5⟩,
      ⟨0, 4, extendPacket3 0x6001⟩,
      ⟨0, 5, extendPacket3 0x61⟩,
      ⟨0, 6, extendPacket3 0x2224⟩,
      ⟨1, 2, extendPacket3 0x1426⟩,
      ⟨1, 3, extendPacket3 0x4225⟩,
      ⟨1, 4, extendPacket3 0x5603⟩,
      ⟨1, 5, extendPacket3 0x1447⟩,
      ⟨1, 6, extendPacket3 0x1426⟩,
      ⟨2, 3, extendPacket3 0x61⟩,
      ⟨2, 6, extendPacket3 0x52e⟩,
      ⟨3, 4, extendPacket3 0x46eb⟩,
      ⟨3, 5, extendPacket3 0x61⟩,
      ⟨3, 6, extendPacket3 0x43c5⟩,
      ⟨4, 5, extendPacket3 0x61⟩,
      ⟨4, 6, extendPacket3 0x468a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3914
