import Levine.ChartWalshData.SignedPivot4_5656Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5656

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5656 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xb2], 7, ![
    ⟨extendPacket0 0xd1, extendPacket0 0x905⟩,
    ⟨extendPacket0 0xd4, extendPacket0 0x2428⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x2980⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6c22⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x5510⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x940⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x5600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x90, extendPacket0 0x10, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x23, extendPacket0 0x19, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x1a, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x28, extendPacket0 0x2442⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x2b, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x31, extendPacket0 0x550⟩], [
      ⟨0, 1, extendPacket0 0x2e53⟩,
      ⟨0, 2, extendPacket0 0x912⟩,
      ⟨0, 3, extendPacket0 0x4b00⟩,
      ⟨0, 4, extendPacket0 0x1ad3⟩,
      ⟨0, 5, extendPacket0 0x8c3⟩,
      ⟨1, 2, extendPacket0 0x630⟩,
      ⟨1, 3, extendPacket0 0x4ad1⟩,
      ⟨1, 4, extendPacket0 0x630⟩,
      ⟨1, 5, extendPacket0 0x20a0⟩,
      ⟨2, 3, extendPacket0 0x938⟩,
      ⟨2, 4, extendPacket0 0x2741⟩,
      ⟨3, 4, extendPacket0 0x51f9⟩,
      ⟨3, 5, extendPacket0 0x43e9⟩,
      ⟨4, 5, extendPacket0 0x1d1⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5, extendPacket0 0x3, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0xd, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x215b⟩,
      ⟨0, 2, extendPacket0 0x8c3⟩,
      ⟨0, 3, extendPacket0 0x8c3⟩,
      ⟨1, 2, extendPacket0 0x7cb⟩,
      ⟨1, 3, extendPacket0 0x61a⟩,
      ⟨2, 3, extendPacket0 0x2849⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf6, extendPacket0 0x2a, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x32, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x3c, extendPacket0 0x1122⟩], [
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x334b⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x334b⟩,
      ⟨3, 4, extendPacket0 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3c, extendPacket0 0x26, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x3f, extendPacket0 0x34cb⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x49, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x1fb⟩,
      ⟨0, 2, extendPacket0 0x8c3⟩,
      ⟨0, 3, extendPacket0 0x938⟩,
      ⟨0, 4, extendPacket0 0x7cb⟩,
      ⟨0, 5, extendPacket0 0x1d1⟩,
      ⟨0, 6, extendPacket0 0x1d1⟩,
      ⟨1, 2, extendPacket0 0x2741⟩,
      ⟨1, 3, extendPacket0 0x61a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x20a0⟩,
      ⟨1, 6, extendPacket0 0x1420⟩,
      ⟨2, 3, extendPacket0 0x8c3⟩,
      ⟨2, 4, extendPacket0 0x3480⟩,
      ⟨2, 6, extendPacket0 0x215b⟩,
      ⟨3, 4, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x1fb⟩,
      ⟨3, 6, extendPacket0 0x2a⟩,
      ⟨4, 5, extendPacket0 0x13c1⟩,
      ⟨4, 6, extendPacket0 0x140a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5656
