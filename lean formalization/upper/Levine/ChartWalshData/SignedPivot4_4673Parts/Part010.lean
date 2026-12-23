import Levine.ChartWalshData.SignedPivot4_4673Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4673

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4673 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x71, extendPacket0 0x4001⟩,
    ⟨extendPacket0 0x82, extendPacket0 0x202⟩,
    ⟨extendPacket0 0xd4, extendPacket0 0x808⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x6b80⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x7124⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x1400⟩,
    ⟨extendPacket0 0xf0, extendPacket0 0x7130⟩], [
    ⟨16, [
      ⟨extendPacket0 0x56, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x7, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x13, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x15, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x51, extendPacket0 0x21, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x32, extendPacket0 0x66⟩], [
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 3, extendPacket0 0x356⟩,
      ⟨0, 4, extendPacket0 0x34⟩,
      ⟨0, 5, extendPacket0 0x4141⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x481d⟩,
      ⟨1, 4, extendPacket0 0x34⟩,
      ⟨1, 5, extendPacket0 0x356⟩,
      ⟨2, 3, extendPacket0 0x4217⟩,
      ⟨2, 4, extendPacket0 0x8bc⟩,
      ⟨3, 4, extendPacket0 0xa0a⟩,
      ⟨3, 5, extendPacket0 0x2216⟩,
      ⟨4, 5, extendPacket0 0x2174⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x8, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x7c, extendPacket0 0x1c, extendPacket0 0x120c⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1d, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x85, extendPacket0 0x25, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x3a, extendPacket0 0x66⟩], [
      ⟨0, 3, extendPacket0 0x95c⟩,
      ⟨0, 4, extendPacket0 0x1420⟩,
      ⟨0, 5, extendPacket0 0x1d4⟩,
      ⟨1, 2, extendPacket0 0xa0a⟩,
      ⟨1, 3, extendPacket0 0x29c8⟩,
      ⟨1, 4, extendPacket0 0x2b6⟩,
      ⟨1, 5, extendPacket0 0x356⟩,
      ⟨2, 3, extendPacket0 0x29c8⟩,
      ⟨2, 4, extendPacket0 0x34⟩,
      ⟨2, 5, extendPacket0 0x95c⟩,
      ⟨3, 4, extendPacket0 0x4141⟩,
      ⟨3, 5, extendPacket0 0x6357⟩,
      ⟨4, 5, extendPacket0 0x2174⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8f, extendPacket0 0x1f, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0x76, extendPacket0 0x26, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x27, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x29, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x34, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x7b, extendPacket0 0x3b, extendPacket0 0x66⟩], [
      ⟨0, 1, extendPacket0 0x282⟩,
      ⟨0, 3, extendPacket0 0x2140⟩,
      ⟨0, 4, extendPacket0 0x1e0⟩,
      ⟨1, 2, extendPacket0 0xa0a⟩,
      ⟨1, 3, extendPacket0 0xbde⟩,
      ⟨1, 4, extendPacket0 0x362⟩,
      ⟨2, 3, extendPacket0 0x29c8⟩,
      ⟨2, 4, extendPacket0 0x34⟩,
      ⟨2, 5, extendPacket0 0x95c⟩,
      ⟨3, 4, extendPacket0 0x6beb⟩,
      ⟨3, 5, extendPacket0 0x49c9⟩,
      ⟨4, 5, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8a, extendPacket0 0x4a, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x52, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x74, extendPacket0 0x54, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x55, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x61, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x47, extendPacket0 0x67, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x4217⟩,
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 3, extendPacket0 0x95c⟩,
      ⟨0, 4, extendPacket0 0x4175⟩,
      ⟨0, 5, extendPacket0 0x4095⟩,
      ⟨0, 6, extendPacket0 0x1414⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x2140⟩,
      ⟨1, 4, extendPacket0 0x362⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨1, 6, extendPacket0 0x1414⟩,
      ⟨2, 3, extendPacket0 0x2140⟩,
      ⟨2, 4, extendPacket0 0x1e0⟩,
      ⟨3, 4, extendPacket0 0x4141⟩,
      ⟨3, 6, extendPacket0 0x1414⟩,
      ⟨5, 6, extendPacket0 0x1414⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4f, extendPacket0 0x2f, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x3d, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xde, extendPacket0 0x3e, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x48, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x4f, extendPacket0 0x483⟩], [
      ⟨0, 3, extendPacket0 0x356⟩,
      ⟨0, 4, extendPacket0 0x1420⟩,
      ⟨0, 5, extendPacket0 0x4141⟩,
      ⟨0, 6, extendPacket0 0x5481⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x95c⟩,
      ⟨1, 4, extendPacket0 0x1420⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨1, 6, extendPacket0 0x1696⟩,
      ⟨2, 3, extendPacket0 0x282⟩,
      ⟨2, 4, extendPacket0 0x1d48⟩,
      ⟨2, 6, extendPacket0 0x1414⟩,
      ⟨3, 4, extendPacket0 0xa0a⟩,
      ⟨3, 5, extendPacket0 0x6001⟩,
      ⟨3, 6, extendPacket0 0x4141⟩,
      ⟨4, 5, extendPacket0 0x2140⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x46, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x79, extendPacket0 0x49, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xd1, extendPacket0 0x51, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x5b, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x5d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x4217⟩,
      ⟨0, 2, extendPacket0 0x481d⟩,
      ⟨1, 2, extendPacket0 0xa0a⟩,
      ⟨1, 3, extendPacket0 0x43c3⟩,
      ⟨1, 4, extendPacket0 0x1742⟩,
      ⟨1, 6, extendPacket0 0x1414⟩,
      ⟨2, 3, extendPacket0 0x481d⟩,
      ⟨2, 4, extendPacket0 0x8bc⟩,
      ⟨3, 4, extendPacket0 0x3ebe⟩,
      ⟨3, 6, extendPacket0 0x1414⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd9, extendPacket0 0x19, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x1a, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0xd3, extendPacket0 0x23, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x38, extendPacket0 0x924⟩], [
      ⟨0, 1, extendPacket0 0x4217⟩,
      ⟨0, 3, extendPacket0 0x4217⟩,
      ⟨0, 4, extendPacket0 0x5561⟩,
      ⟨0, 5, extendPacket0 0x4095⟩,
      ⟨1, 3, extendPacket0 0x4b4b⟩,
      ⟨1, 4, extendPacket0 0x1696⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨3, 4, extendPacket0 0x4141⟩,
      ⟨3, 5, extendPacket0 0x481d⟩,
      ⟨4, 5, extendPacket0 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xdc, extendPacket0 0x4c, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x87, extendPacket0 0x57, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x68, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x8d, extendPacket0 0x6d, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x4095⟩,
      ⟨0, 3, extendPacket0 0x49c9⟩,
      ⟨0, 4, extendPacket0 0x5481⟩,
      ⟨0, 5, extendPacket0 0x4095⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x4141⟩,
      ⟨2, 3, extendPacket0 0x2a9e⟩,
      ⟨2, 4, extendPacket0 0x888⟩,
      ⟨2, 5, extendPacket0 0x888⟩,
      ⟨3, 4, extendPacket0 0x4141⟩,
      ⟨3, 5, extendPacket0 0x4217⟩,
      ⟨4, 5, extendPacket0 0x3480⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4673
