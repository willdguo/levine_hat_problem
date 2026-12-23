import Levine.ChartWalshData.SignedPivot4_5658Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5658

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5658 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xd3], 7, ![
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0xa08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x1402⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x304⟩,
    ⟨extendPacket0 0x70, extendPacket0 0xa50⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x7820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x1, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x16, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x7, extendPacket0 0xb, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x8e9⟩,
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨0, 3, extendPacket0 0x1177⟩,
      ⟨0, 6, extendPacket0 0x1c98⟩,
      ⟨1, 2, extendPacket0 0xa24⟩,
      ⟨2, 3, extendPacket0 0x319⟩,
      ⟨3, 6, extendPacket0 0x1c98⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28, extendPacket0 0x14, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x1b, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0xdd, extendPacket0 0x27, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0xd2, extendPacket0 0x28, extendPacket0 0x1212⟩], [
      ⟨0, 1, extendPacket0 0x4fd2⟩,
      ⟨0, 2, extendPacket0 0x726f⟩,
      ⟨0, 3, extendPacket0 0x5053⟩,
      ⟨0, 4, extendPacket0 0x10a3⟩,
      ⟨0, 5, extendPacket0 0x1739⟩,
      ⟨1, 2, extendPacket0 0x2b01⟩,
      ⟨1, 3, extendPacket0 0xea7⟩,
      ⟨1, 5, extendPacket0 0x51⟩,
      ⟨2, 4, extendPacket0 0x2423⟩,
      ⟨2, 5, extendPacket0 0x2174⟩,
      ⟨3, 4, extendPacket0 0x483⟩,
      ⟨3, 5, extendPacket0 0x4d2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x5, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x8e9⟩,
      ⟨0, 2, extendPacket0 0x20a0⟩,
      ⟨0, 3, extendPacket0 0x1177⟩,
      ⟨0, 6, extendPacket0 0x1c98⟩,
      ⟨1, 2, extendPacket0 0x20a0⟩,
      ⟨1, 3, extendPacket0 0xa24⟩,
      ⟨2, 3, extendPacket0 0x23b9⟩,
      ⟨3, 6, extendPacket0 0x1c98⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5658
