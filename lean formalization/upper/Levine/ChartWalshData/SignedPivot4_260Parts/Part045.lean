import Levine.ChartWalshData.SignedPivot4_260Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_260

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 2 0

def packet7 : Section.Packet :=
  ⟨2, masks 8 2 [0x56005600b40052], 3, ![
    ⟨extendPacket7 0x1000100010001, extendPacket7 0x5555555555555555⟩,
    ⟨extendPacket7 0x8000800080008, extendPacket7 0x7f807f807f807f80⟩,
    ⟨extendPacket7 0x12001200140012, extendPacket7 0x66626662787c6662⟩], [
    ⟨16, [
      ⟨extendPacket7 0x1000100080001, extendPacket7 0x1000100020001, extendPacket7 0x1144114455001144⟩,
      ⟨extendPacket7 0x9000900140009, extendPacket7 0x3000300040003, extendPacket7 0x8c408c4780008c4⟩,
      ⟨extendPacket7 0x1a001a0015001a, extendPacket7 0x6000600050006, extendPacket7 0x198019802d001980⟩], [
      ⟨0, 1, extendPacket7 0x3d843d844d4a3d8c⟩,
      ⟨0, 2, extendPacket7 0x3c083c0864823c08⟩,
      ⟨1, 2, extendPacket7 0xdc10dc111430dc1⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x120012001c0012, extendPacket7 0x4000400060004, extendPacket7 0x4422442202a84422⟩,
      ⟨extendPacket7 0x1b001b001d001b, extendPacket7 0x7000700070007, extendPacket7 0x4422442202a84422⟩], [
      ⟨0, 1, extendPacket7 0x4268426832ca4268⟩,
      ⟨0, 2, extendPacket7 0xf220f22332a0f22⟩,
      ⟨1, 2, extendPacket7 0x563056311430563⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8000800010008, extendPacket7 0x2000200010002, extendPacket7 0x3300330000553300⟩,
      ⟨extendPacket7 0x13001300090013, extendPacket7 0x5000500030005, extendPacket7 0x3300330000553300⟩], [
      ⟨0, 1, extendPacket7 0x354a354a183d354a⟩,
      ⟨0, 2, extendPacket7 0x78007801b020780⟩,
      ⟨1, 2, extendPacket7 0x3649364911433649⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_260
