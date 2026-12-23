import Levine.ChartWalshData.SignedPivot4_513Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_513

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket2 0xb1, extendPacket2 0x4821⟩,
    ⟨extendPacket2 0x52, extendPacket2 0x6522⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x6508⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x6180⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x30⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1d40⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1e00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2b, extendPacket2 0xb, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x3e, extendPacket2 0xe, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xf3, extendPacket2 0x13, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x1e, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x35, extendPacket2 0x505⟩,
      ⟨extendPacket2 0xf8, extendPacket2 0x38, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x3b, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x33⟩,
      ⟨0, 2, extendPacket2 0x33⟩,
      ⟨0, 3, extendPacket2 0x40b8⟩,
      ⟨0, 4, extendPacket2 0xa41⟩,
      ⟨0, 5, extendPacket2 0xa72⟩,
      ⟨1, 2, extendPacket2 0x67b2⟩,
      ⟨1, 3, extendPacket2 0x40b8⟩,
      ⟨1, 4, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0x2739⟩,
      ⟨3, 4, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15, extendPacket2 0x5, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0x47, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0xc8, extendPacket2 0x8, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x2b, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xfd, extendPacket2 0x2d, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x6a40⟩,
      ⟨0, 2, extendPacket2 0x33⟩,
      ⟨0, 3, extendPacket2 0xbb8⟩,
      ⟨0, 5, extendPacket2 0x4aca⟩,
      ⟨1, 2, extendPacket2 0x6032⟩,
      ⟨1, 3, extendPacket2 0x664b⟩,
      ⟨1, 5, extendPacket2 0x4172⟩,
      ⟨2, 3, extendPacket2 0x780⟩,
      ⟨2, 5, extendPacket2 0x33⟩,
      ⟨3, 5, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x35, extendPacket2 0x25, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x4c, extendPacket2 0x2c, extendPacket2 0x4b0⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x2e, extendPacket2 0x6018⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x51, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x5a, extendPacket2 0x1e0⟩], [
      ⟨0, 1, extendPacket2 0x26c0⟩,
      ⟨0, 2, extendPacket2 0x408b⟩,
      ⟨0, 4, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x408b⟩,
      ⟨0, 6, extendPacket2 0x4141⟩,
      ⟨1, 2, extendPacket2 0x1f9⟩,
      ⟨1, 3, extendPacket2 0x6781⟩,
      ⟨1, 4, extendPacket2 0x1f9⟩,
      ⟨1, 5, extendPacket2 0x1f9⟩,
      ⟨1, 6, extendPacket2 0x1f9⟩,
      ⟨2, 3, extendPacket2 0x1ca⟩,
      ⟨3, 4, extendPacket2 0x1ca⟩,
      ⟨3, 5, extendPacket2 0x1ca⟩,
      ⟨3, 6, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5, extendPacket2 0x15, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x41, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x44, extendPacket2 0x4848⟩], [
      ⟨0, 2, extendPacket2 0x408b⟩,
      ⟨0, 4, extendPacket2 0xa41⟩,
      ⟨0, 6, extendPacket2 0xa41⟩,
      ⟨2, 4, extendPacket2 0x1ca⟩,
      ⟨2, 6, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x63, extendPacket2 0x43, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0xf9, extendPacket2 0x49, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x4a, extendPacket2 0x10c2⟩], [
      ⟨0, 1, extendPacket2 0xb8b⟩,
      ⟨0, 3, extendPacket2 0x1f9⟩,
      ⟨0, 6, extendPacket2 0x1240⟩,
      ⟨1, 3, extendPacket2 0x26f3⟩,
      ⟨1, 6, extendPacket2 0xa41⟩,
      ⟨3, 6, extendPacket2 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3b, extendPacket2 0x1b, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x4f, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x34, extendPacket2 0x54, extendPacket2 0x4848⟩], [
      ⟨0, 2, extendPacket2 0xb8b⟩,
      ⟨0, 3, extendPacket2 0x4b00⟩,
      ⟨0, 4, extendPacket2 0x33⟩,
      ⟨0, 6, extendPacket2 0x4af9⟩,
      ⟨1, 2, extendPacket2 0x408b⟩,
      ⟨1, 4, extendPacket2 0x33⟩,
      ⟨1, 6, extendPacket2 0xa72⟩,
      ⟨2, 3, extendPacket2 0x64a⟩,
      ⟨2, 4, extendPacket2 0x1ca⟩,
      ⟨3, 6, extendPacket2 0x64a⟩,
      ⟨4, 6, extendPacket2 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f, extendPacket2 0x5f, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x64, extendPacket2 0x3048⟩], [
      ⟨0, 1, extendPacket2 0x2140⟩,
      ⟨0, 2, extendPacket2 0x40b8⟩,
      ⟨0, 3, extendPacket2 0x4172⟩,
      ⟨0, 6, extendPacket2 0x1240⟩,
      ⟨1, 2, extendPacket2 0x40b8⟩,
      ⟨1, 3, extendPacket2 0x6678⟩,
      ⟨1, 4, extendPacket2 0x2140⟩,
      ⟨1, 5, extendPacket2 0x2140⟩,
      ⟨1, 6, extendPacket2 0x1240⟩,
      ⟨2, 3, extendPacket2 0x64a⟩,
      ⟨2, 4, extendPacket2 0x1ca⟩,
      ⟨2, 5, extendPacket2 0x1ca⟩,
      ⟨3, 6, extendPacket2 0x1240⟩,
      ⟨4, 6, extendPacket2 0x1240⟩,
      ⟨5, 6, extendPacket2 0x1240⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_513
