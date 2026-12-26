import Levine.ChartWalshData.SignedPivot4_984Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket9 0xb1, extendPacket9 0x5001⟩,
    ⟨extendPacket9 0xf2, extendPacket9 0x6002⟩,
    ⟨extendPacket9 0xc4, extendPacket9 0x7e48⟩,
    ⟨extendPacket9 0x88, extendPacket9 0x7a80⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x50⟩,
    ⟨extendPacket9 0xe0, extendPacket9 0x660⟩,
    ⟨extendPacket9 0x80, extendPacket9 0x500⟩], [
    ⟨16, [
      ⟨extendPacket9 0xe0, extendPacket9 0x40, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x95, extendPacket9 0x45, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0xac, extendPacket9 0x4c, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0x22, extendPacket9 0x72, extendPacket9 0x4422⟩,
      ⟨extendPacket9 0x14, extendPacket9 0x74, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x2d, extendPacket9 0x7d, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x97, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x3003⟩,
      ⟨0, 2, extendPacket9 0x888⟩,
      ⟨0, 3, extendPacket9 0x1089⟩,
      ⟨0, 4, extendPacket9 0x5002⟩,
      ⟨0, 5, extendPacket9 0x1089⟩,
      ⟨0, 6, extendPacket9 0x40f3⟩,
      ⟨0, 7, extendPacket9 0x408b⟩,
      ⟨1, 2, extendPacket9 0x552a⟩,
      ⟨1, 4, extendPacket9 0x6001⟩,
      ⟨1, 5, extendPacket9 0x208a⟩,
      ⟨1, 6, extendPacket9 0x40f3⟩,
      ⟨1, 7, extendPacket9 0x408b⟩,
      ⟨2, 4, extendPacket9 0x1f81⟩,
      ⟨2, 5, extendPacket9 0x1d29⟩,
      ⟨2, 6, extendPacket9 0xa58⟩,
      ⟨2, 7, extendPacket9 0x78⟩,
      ⟨3, 4, extendPacket9 0x2a8⟩,
      ⟨3, 5, extendPacket9 0x2a8⟩,
      ⟨3, 6, extendPacket9 0xa20⟩,
      ⟨4, 6, extendPacket9 0x78⟩,
      ⟨5, 6, extendPacket9 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x4c, extendPacket9 0xc, extendPacket9 0x4c8⟩,
      ⟨extendPacket9 0x26, extendPacket9 0x16, extendPacket9 0x606⟩,
      ⟨extendPacket9 0x29, extendPacket9 0x19, extendPacket9 0x285⟩,
      ⟨extendPacket9 0x81, extendPacket9 0x31, extendPacket9 0x55⟩,
      ⟨extendPacket9 0x8e, extendPacket9 0x3e, extendPacket9 0x1e⟩], [
      ⟨0, 1, extendPacket9 0x7088⟩,
      ⟨0, 2, extendPacket9 0x2222⟩,
      ⟨0, 3, extendPacket9 0x408b⟩,
      ⟨0, 5, extendPacket9 0x40f3⟩,
      ⟨1, 2, extendPacket9 0x15d9⟩,
      ⟨1, 3, extendPacket9 0x4223⟩,
      ⟨1, 5, extendPacket9 0x40f3⟩,
      ⟨2, 3, extendPacket9 0x780⟩,
      ⟨2, 4, extendPacket9 0x7f8⟩,
      ⟨2, 5, extendPacket9 0x78⟩,
      ⟨3, 4, extendPacket9 0x2a8⟩,
      ⟨3, 5, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x39, extendPacket9 0x9, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x16, extendPacket9 0x26, extendPacket9 0xc12⟩,
      ⟨extendPacket9 0x2f, extendPacket9 0x2f, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x42, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0xb, extendPacket9 0x6b, extendPacket9 0x33⟩], [
      ⟨0, 1, extendPacket9 0x7088⟩,
      ⟨0, 2, extendPacket9 0x1f81⟩,
      ⟨0, 3, extendPacket9 0x5002⟩,
      ⟨0, 5, extendPacket9 0x507a⟩,
      ⟨0, 6, extendPacket9 0x40f3⟩,
      ⟨1, 2, extendPacket9 0x1801⟩,
      ⟨1, 3, extendPacket9 0x62a9⟩,
      ⟨1, 5, extendPacket9 0x408b⟩,
      ⟨1, 6, extendPacket9 0x6001⟩,
      ⟨2, 3, extendPacket9 0x1f81⟩,
      ⟨2, 5, extendPacket9 0x1ad1⟩,
      ⟨2, 6, extendPacket9 0x2d0⟩,
      ⟨3, 5, extendPacket9 0x2d0⟩,
      ⟨3, 6, extendPacket9 0x78⟩,
      ⟨5, 6, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x91, extendPacket9 0x21, extendPacket9 0x5050⟩,
      ⟨extendPacket9 0x24, extendPacket9 0x44, extendPacket9 0x5028⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x4d, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x8a, extendPacket9 0x5a, extendPacket9 0x10c2⟩,
      ⟨extendPacket9 0x1b, extendPacket9 0x7b, extendPacket9 0x33⟩], [
      ⟨0, 1, extendPacket9 0x3003⟩,
      ⟨0, 2, extendPacket9 0x62a9⟩,
      ⟨0, 3, extendPacket9 0x2a8⟩,
      ⟨0, 4, extendPacket9 0x1089⟩,
      ⟨0, 5, extendPacket9 0x1089⟩,
      ⟨0, 6, extendPacket9 0x507a⟩,
      ⟨1, 2, extendPacket9 0x2d0⟩,
      ⟨1, 3, extendPacket9 0x2a8⟩,
      ⟨1, 5, extendPacket9 0x40f3⟩,
      ⟨1, 6, extendPacket9 0x78⟩,
      ⟨2, 3, extendPacket9 0x2a8⟩,
      ⟨2, 4, extendPacket9 0x2d0⟩,
      ⟨2, 6, extendPacket9 0xa20⟩,
      ⟨3, 4, extendPacket9 0x2a8⟩,
      ⟨3, 5, extendPacket9 0x78⟩,
      ⟨3, 6, extendPacket9 0xa20⟩,
      ⟨4, 5, extendPacket9 0x78⟩,
      ⟨4, 6, extendPacket9 0x78⟩,
      ⟨5, 6, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x6, extendPacket9 0x36, extendPacket9 0x1e⟩,
      ⟨extendPacket9 0x9, extendPacket9 0x39, extendPacket9 0x55⟩,
      ⟨extendPacket9 0x2, extendPacket9 0x52, extendPacket9 0x66⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x5d, extendPacket9 0x2d⟩], [
      ⟨0, 1, extendPacket9 0x7088⟩,
      ⟨0, 2, extendPacket9 0x6079⟩,
      ⟨0, 5, extendPacket9 0x40f3⟩,
      ⟨0, 6, extendPacket9 0x40f3⟩,
      ⟨1, 2, extendPacket9 0x507a⟩,
      ⟨1, 5, extendPacket9 0x40f3⟩,
      ⟨1, 6, extendPacket9 0x40f3⟩,
      ⟨2, 3, extendPacket9 0x78⟩,
      ⟨2, 5, extendPacket9 0x78⟩,
      ⟨2, 6, extendPacket9 0x78⟩,
      ⟨3, 5, extendPacket9 0x78⟩,
      ⟨3, 6, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x43, extendPacket9 0x3, extendPacket9 0x3003⟩,
      ⟨extendPacket9 0x87, extendPacket9 0x7, extendPacket9 0x4803⟩,
      ⟨extendPacket9 0x88, extendPacket9 0x8, extendPacket9 0x7800⟩], [
      ⟨0, 1, extendPacket9 0x7088⟩,
      ⟨0, 2, extendPacket9 0x1801⟩,
      ⟨1, 2, extendPacket9 0x4803⟩,
      ⟨1, 3, extendPacket9 0x6001⟩,
      ⟨2, 3, extendPacket9 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1f, extendPacket9 0x1f, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x19, extendPacket9 0x29, extendPacket9 0x891⟩,
      ⟨extendPacket9 0x4, extendPacket9 0x64, extendPacket9 0x1818⟩], [
      ⟨0, 1, extendPacket9 0x1089⟩,
      ⟨0, 2, extendPacket9 0x1879⟩,
      ⟨0, 4, extendPacket9 0x1089⟩,
      ⟨0, 5, extendPacket9 0x10f1⟩,
      ⟨1, 2, extendPacket9 0x2a8⟩,
      ⟨1, 3, extendPacket9 0x2a8⟩,
      ⟨2, 3, extendPacket9 0x1aa9⟩,
      ⟨2, 4, extendPacket9 0x2a8⟩,
      ⟨2, 5, extendPacket9 0x78⟩,
      ⟨2, 6, extendPacket9 0x1259⟩,
      ⟨3, 4, extendPacket9 0x2a8⟩,
      ⟨3, 5, extendPacket9 0x2d0⟩,
      ⟨3, 6, extendPacket9 0xa58⟩,
      ⟨5, 6, extendPacket9 0x2d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x83, extendPacket9 0x63, extendPacket9 0x33⟩,
      ⟨extendPacket9 0x8c, extendPacket9 0x6c, extendPacket9 0x78⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x87, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x7088⟩,
      ⟨0, 2, extendPacket9 0x6079⟩,
      ⟨0, 5, extendPacket9 0x40f3⟩,
      ⟨0, 6, extendPacket9 0x40f3⟩,
      ⟨0, 7, extendPacket9 0x408b⟩,
      ⟨1, 2, extendPacket9 0x507a⟩,
      ⟨1, 5, extendPacket9 0x40f3⟩,
      ⟨1, 6, extendPacket9 0x40f3⟩,
      ⟨1, 7, extendPacket9 0x408b⟩,
      ⟨2, 3, extendPacket9 0x78⟩,
      ⟨2, 5, extendPacket9 0x78⟩,
      ⟨2, 6, extendPacket9 0x78⟩,
      ⟨2, 7, extendPacket9 0x78⟩,
      ⟨3, 5, extendPacket9 0x78⟩,
      ⟨3, 6, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xf, extendPacket9 0xf, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0x4b, extendPacket9 0x483⟩], [
      ⟨0, 1, extendPacket9 0x7088⟩,
      ⟨0, 2, extendPacket9 0x6001⟩,
      ⟨0, 6, extendPacket9 0x408b⟩,
      ⟨1, 2, extendPacket9 0x5002⟩,
      ⟨1, 6, extendPacket9 0x408b⟩,
      ⟨2, 3, extendPacket9 0x2d0⟩,
      ⟨2, 6, extendPacket9 0x780⟩,
      ⟨3, 6, extendPacket9 0x2d0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_984
