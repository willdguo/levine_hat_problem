import Levine.ChartWalshData.SignedPivot5_1361Parts.Part046

namespace Levine.ChartWalshPrice.SignedPivot5_1361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 9 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 9 0 [0xac], 8, ![
    ⟨extendPacket8 0x111, extendPacket8 0x5101⟩,
    ⟨extendPacket8 0xb2, extendPacket8 0x6402⟩,
    ⟨extendPacket8 0x64, extendPacket8 0x7908⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x140, extendPacket8 0x510⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x140⟩,
    ⟨extendPacket8 0xe0, extendPacket8 0x320⟩,
    ⟨extendPacket8 0x188, extendPacket8 0x7980⟩], [
    ⟨16, [
      ⟨extendPacket8 0x1f2, extendPacket8 0x12, extendPacket8 0x2112⟩,
      ⟨extendPacket8 0xe3, extendPacket8 0x13, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x35, extendPacket8 0x15, extendPacket8 0x909⟩,
      ⟨extendPacket8 0x196, extendPacket8 0x16, extendPacket8 0x1818⟩], [
      ⟨0, 1, extendPacket8 0x408b⟩,
      ⟨0, 2, extendPacket8 0x79f9⟩,
      ⟨1, 2, extendPacket8 0x4de8⟩,
      ⟨2, 4, extendPacket8 0x412⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa2, extendPacket8 0xa, extendPacket8 0x6006⟩,
      ⟨extendPacket8 0x165, extendPacket8 0xd, extendPacket8 0x2805⟩,
      ⟨extendPacket8 0x41, extendPacket8 0x19, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x186, extendPacket8 0x1e, extendPacket8 0x1806⟩], [
      ⟨0, 1, extendPacket8 0x35e8⟩,
      ⟨0, 2, extendPacket8 0x5973⟩,
      ⟨0, 4, extendPacket8 0x5eb⟩,
      ⟨1, 2, extendPacket8 0x6d62⟩,
      ⟨1, 4, extendPacket8 0x408b⟩,
      ⟨2, 4, extendPacket8 0xd63⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x51, extendPacket8 0x11, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x1e2, extendPacket8 0x1a, extendPacket8 0x2112⟩,
      ⟨extendPacket8 0x25, extendPacket8 0x1d, extendPacket8 0x2d00⟩,
      ⟨extendPacket8 0x187, extendPacket8 0x27, extendPacket8 0x4803⟩], [
      ⟨0, 1, extendPacket8 0x408b⟩,
      ⟨0, 2, extendPacket8 0x6001⟩,
      ⟨0, 4, extendPacket8 0x1f9⟩,
      ⟨0, 5, extendPacket8 0x1089⟩,
      ⟨1, 2, extendPacket8 0x2802⟩,
      ⟨1, 3, extendPacket8 0x412⟩,
      ⟨1, 4, extendPacket8 0x4172⟩,
      ⟨1, 5, extendPacket8 0x408b⟩,
      ⟨2, 3, extendPacket8 0x971⟩,
      ⟨2, 4, extendPacket8 0xd63⟩,
      ⟨2, 5, extendPacket8 0x1801⟩,
      ⟨3, 4, extendPacket8 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1e1, extendPacket8 0x49, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x42, extendPacket8 0x4a, extendPacket8 0x6006⟩,
      ⟨extendPacket8 0x185, extendPacket8 0x4d, extendPacket8 0x2805⟩,
      ⟨extendPacket8 0x26, extendPacket8 0x4e, extendPacket8 0x1806⟩], [
      ⟨0, 1, extendPacket8 0x7088⟩,
      ⟨0, 2, extendPacket8 0x1801⟩,
      ⟨1, 2, extendPacket8 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x11, extendPacket8 0x31, extendPacket8 0x4141⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x53, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x62, extendPacket8 0x4422⟩,
      ⟨extendPacket8 0x1e0, extendPacket8 0x70, extendPacket8 0x550⟩], [
      ⟨0, 1, extendPacket8 0x408b⟩,
      ⟨0, 4, extendPacket8 0x4172⟩,
      ⟨0, 5, extendPacket8 0x1f9⟩,
      ⟨0, 6, extendPacket8 0x1f9⟩,
      ⟨1, 4, extendPacket8 0x412⟩,
      ⟨1, 5, extendPacket8 0x412⟩,
      ⟨1, 6, extendPacket8 0x4499⟩,
      ⟨4, 5, extendPacket8 0x412⟩,
      ⟨4, 6, extendPacket8 0x5eb⟩,
      ⟨5, 6, extendPacket8 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1, extendPacket8 0x39, extendPacket8 0x550⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x5b, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x6a, extendPacket8 0x660⟩,
      ⟨extendPacket8 0x43, extendPacket8 0x73, extendPacket8 0x33⟩], [
      ⟨0, 3, extendPacket8 0x408b⟩,
      ⟨0, 4, extendPacket8 0x4560⟩,
      ⟨0, 5, extendPacket8 0x1f9⟩,
      ⟨0, 6, extendPacket8 0x220⟩,
      ⟨1, 3, extendPacket8 0x408b⟩,
      ⟨1, 4, extendPacket8 0x4499⟩,
      ⟨1, 5, extendPacket8 0x5eb⟩,
      ⟨3, 4, extendPacket8 0x1f9⟩,
      ⟨3, 6, extendPacket8 0x1f9⟩,
      ⟨4, 5, extendPacket8 0x5eb⟩,
      ⟨4, 6, extendPacket8 0x632⟩,
      ⟨5, 6, extendPacket8 0x3d9⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1e3, extendPacket8 0x23, extendPacket8 0x2442⟩,
      ⟨extendPacket8 0x24, extendPacket8 0x24, extendPacket8 0x3048⟩,
      ⟨extendPacket8 0x36, extendPacket8 0x46, extendPacket8 0x140a⟩], [
      ⟨0, 1, extendPacket8 0x749a⟩,
      ⟨0, 2, extendPacket8 0x4172⟩,
      ⟨0, 5, extendPacket8 0x1170⟩,
      ⟨1, 2, extendPacket8 0x65ea⟩,
      ⟨1, 5, extendPacket8 0x5eb⟩,
      ⟨1, 6, extendPacket8 0x412⟩,
      ⟨2, 5, extendPacket8 0x1f9⟩,
      ⟨2, 6, extendPacket8 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1361
