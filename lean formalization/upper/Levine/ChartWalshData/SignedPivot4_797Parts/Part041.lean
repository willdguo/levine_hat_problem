import Levine.ChartWalshData.SignedPivot4_797Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_797

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x64], 7, ![
    ⟨extendPacket6 0x91, extendPacket6 0x1151⟩,
    ⟨extendPacket6 0xf2, extendPacket6 0x2302⟩,
    ⟨extendPacket6 0x88, extendPacket6 0x3b80⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x44, extendPacket6 0x7948⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x160⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x4400⟩], [
    ⟨16, [
      ⟨extendPacket6 0x81, extendPacket6 0x9, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x82, extendPacket6 0x2a, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x2e, extendPacket6 0x942⟩,
      ⟨extendPacket6 0x24, extendPacket6 0x30, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x3d, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x41, extendPacket6 0x550⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x44, extendPacket6 0x780⟩], [
      ⟨0, 1, extendPacket6 0x340⟩,
      ⟨0, 2, extendPacket6 0x1a83⟩,
      ⟨0, 3, extendPacket6 0x78⟩,
      ⟨0, 4, extendPacket6 0x5dcb⟩,
      ⟨0, 5, extendPacket6 0x1089⟩,
      ⟨0, 6, extendPacket6 0x4470⟩,
      ⟨1, 2, extendPacket6 0xa0a⟩,
      ⟨1, 3, extendPacket6 0x2208⟩,
      ⟨1, 4, extendPacket6 0x2121⟩,
      ⟨1, 5, extendPacket6 0x329⟩,
      ⟨1, 6, extendPacket6 0x329⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x4ce9⟩,
      ⟨2, 5, extendPacket6 0x888⟩,
      ⟨2, 6, extendPacket6 0x45a3⟩,
      ⟨3, 4, extendPacket6 0x69⟩,
      ⟨3, 5, extendPacket6 0x69⟩,
      ⟨4, 5, extendPacket6 0x8e1⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x88, extendPacket6 0x4, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x27, extendPacket6 0x13, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x2e, extendPacket6 0x1e, extendPacket6 0x6180⟩], [
      ⟨0, 1, extendPacket6 0x340⟩,
      ⟨0, 3, extendPacket6 0x1c2⟩,
      ⟨0, 4, extendPacket6 0x4c80⟩,
      ⟨1, 2, extendPacket6 0xba1⟩,
      ⟨1, 3, extendPacket6 0x2121⟩,
      ⟨1, 4, extendPacket6 0x2261⟩,
      ⟨2, 3, extendPacket6 0x1ab⟩,
      ⟨2, 4, extendPacket6 0x4c80⟩,
      ⟨3, 4, extendPacket6 0x4461⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x19, extendPacket6 0x5, extendPacket6 0x2211⟩,
      ⟨extendPacket6 0x92, extendPacket6 0x22, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x23, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x209b⟩,
      ⟨0, 2, extendPacket6 0x351⟩,
      ⟨0, 5, extendPacket6 0x1133⟩,
      ⟨1, 2, extendPacket6 0x2208⟩,
      ⟨1, 5, extendPacket6 0x2208⟩,
      ⟨2, 5, extendPacket6 0x114b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x91, extendPacket6 0x1, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x9, extendPacket6 0xd, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x26, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x13a0⟩,
      ⟨0, 2, extendPacket6 0x1afb⟩,
      ⟨0, 3, extendPacket6 0x11⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x19c3⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1, extendPacket6 0x49, extendPacket6 0x550⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x4c, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x89, extendPacket6 0x4d, extendPacket6 0x2d0⟩], [
      ⟨0, 2, extendPacket6 0xbb0⟩,
      ⟨0, 4, extendPacket6 0x4c80⟩,
      ⟨0, 6, extendPacket6 0x4408⟩,
      ⟨2, 4, extendPacket6 0x4461⟩,
      ⟨2, 6, extendPacket6 0x4408⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2f, extendPacket6 0x57, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x62, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x83, extendPacket6 0x63, extendPacket6 0x1221⟩], [
      ⟨0, 1, extendPacket6 0x306a⟩,
      ⟨0, 2, extendPacket6 0x1b41⟩,
      ⟨0, 4, extendPacket6 0x1801⟩,
      ⟨0, 5, extendPacket6 0x1ab⟩,
      ⟨1, 2, extendPacket6 0x3003⟩,
      ⟨1, 4, extendPacket6 0x20e3⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨2, 5, extendPacket6 0x114b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8b, extendPacket6 0x27, extendPacket6 0x33⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x2b, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x13a0⟩,
      ⟨0, 2, extendPacket6 0x351⟩,
      ⟨0, 3, extendPacket6 0x1d3⟩,
      ⟨1, 2, extendPacket6 0x1122⟩,
      ⟨1, 3, extendPacket6 0x1ab⟩,
      ⟨2, 5, extendPacket6 0x69⟩,
      ⟨3, 5, extendPacket6 0x69⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_797
