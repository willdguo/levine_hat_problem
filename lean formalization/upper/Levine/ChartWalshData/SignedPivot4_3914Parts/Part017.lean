import Levine.ChartWalshData.SignedPivot4_3914Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_3914

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3914 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0x38], 6, ![
    ⟨extendPacket0 0xaa, extendPacket0 0x7b82⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x1a08⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x6404⟩,
    ⟨extendPacket0 0x99, extendPacket0 0x48c1⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x79e0⟩,
    ⟨extendPacket0 0xd8, extendPacket0 0x1b90⟩], [
    ⟨16, [
      ⟨extendPacket0 0xaa, extendPacket0 0x1, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x3, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xa8, extendPacket0 0x14, extendPacket0 0x8c4⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x15, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x16, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x228f⟩,
      ⟨0, 2, extendPacket0 0x48af⟩,
      ⟨0, 3, extendPacket0 0x6060⟩,
      ⟨0, 4, extendPacket0 0x83b⟩,
      ⟨1, 2, extendPacket0 0x21a⟩,
      ⟨1, 3, extendPacket0 0xd2⟩,
      ⟨1, 4, extendPacket0 0x27b⟩,
      ⟨2, 3, extendPacket0 0x60b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6c, extendPacket0 0x22, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x24, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x27, extendPacket0 0x618⟩], [
      ⟨0, 1, extendPacket0 0x23bd⟩,
      ⟨0, 2, extendPacket0 0x47b8⟩,
      ⟨0, 3, extendPacket0 0x6180⟩,
      ⟨0, 5, extendPacket0 0x4094⟩,
      ⟨1, 2, extendPacket0 0x2638⟩,
      ⟨2, 3, extendPacket0 0x60b2⟩,
      ⟨2, 5, extendPacket0 0xb3⟩,
      ⟨3, 5, extendPacket0 0x41a6⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xac, extendPacket0 0x26, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x31, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x32, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0xde, extendPacket0 0x7, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0xb3⟩,
      ⟨0, 2, extendPacket0 0x228f⟩,
      ⟨0, 3, extendPacket0 0xa40⟩,
      ⟨0, 4, extendPacket0 0x22ee⟩,
      ⟨0, 5, extendPacket0 0x21a7⟩,
      ⟨1, 2, extendPacket0 0x21a⟩,
      ⟨1, 3, extendPacket0 0xa40⟩,
      ⟨1, 4, extendPacket0 0x27b⟩,
      ⟨2, 5, extendPacket0 0x2026⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xf1, extendPacket0 0x18, extendPacket0 0x2121⟩,
      ⟨extendPacket0 0xae, extendPacket0 0x33, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x9, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0xa, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x1089⟩,
      ⟨0, 3, extendPacket0 0x1e0⟩,
      ⟨0, 4, extendPacket0 0x2175⟩,
      ⟨1, 3, extendPacket0 0x27b⟩,
      ⟨1, 4, extendPacket0 0x27b⟩,
      ⟨1, 5, extendPacket0 0x2a9⟩,
      ⟨3, 4, extendPacket0 0xb3⟩,
      ⟨3, 5, extendPacket0 0x1e0⟩,
      ⟨4, 5, extendPacket0 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x87, extendPacket0 0xb, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x59, extendPacket0 0xc, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0xf3, extendPacket0 0xd, extendPacket0 0x505⟩,
      ⟨extendPacket0 0xed, extendPacket0 0xe, extendPacket0 0x2409⟩], [
      ⟨0, 1, extendPacket0 0x909⟩,
      ⟨0, 2, extendPacket0 0xfa4⟩,
      ⟨1, 2, extendPacket0 0x2638⟩,
      ⟨2, 3, extendPacket0 0xb3⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x47, extendPacket0 0xf, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x5b, extendPacket0 0x19, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x4027⟩,
      ⟨0, 2, extendPacket0 0x83b⟩,
      ⟨0, 3, extendPacket0 0x6bc0⟩,
      ⟨0, 4, extendPacket0 0x48ce⟩,
      ⟨1, 3, extendPacket0 0xa21⟩,
      ⟨2, 3, extendPacket0 0x6001⟩,
      ⟨3, 4, extendPacket0 0x181⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3914
