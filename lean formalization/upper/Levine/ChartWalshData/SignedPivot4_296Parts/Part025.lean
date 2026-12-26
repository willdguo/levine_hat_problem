import Levine.ChartWalshData.SignedPivot4_296Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0xc200c2004200cc004c008900c300c1], 3, ![
    ⟨extendPacket2 0x10001000100010001000200030002, extendPacket2 0x55555555555555555555666633336666⟩,
    ⟨extendPacket2 0x40004000400020002000400040004, extendPacket2 0x78787878787866666666787878787878⟩,
    ⟨extendPacket2 0x800080008000c000c000900080008, extendPacket2 0x7f807f807f8007f807f82ad57f807f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x800080008000300030004000c000a, extendPacket2 0x40004000400030003000200060005, extendPacket2 0x66006600660022222222606004c801e0⟩,
      ⟨extendPacket2 0x900090009000c000c0009000f000c, extendPacket2 0x50005000500040004000400070006, extendPacket2 0x20c120c120c102a802a820c104c801e0⟩,
      ⟨extendPacket2 0xc000c000c000e000e000b000c000a, extendPacket2 0x60006000600060006000500060005, extendPacket2 0x66006600660208a208a40a100000000⟩,
      ⟨extendPacket2 0xd000d000d000300030004000c000a, extendPacket2 0x70007000700030003000200060005, extendPacket2 0x40a140a140a100000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x7d617d615563270a25a24b6151c82ce0⟩,
      ⟨0, 2, extendPacket2 0x18481848304a4c22460249c954a829a8⟩,
      ⟨1, 2, extendPacket2 0x13c113c113c167ab67ab2222112125a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x400040004000d000d000d00070008, extendPacket2 0x20002000200050005000600030004, extendPacket2 0x28282828282810891089108948036180⟩,
      ⟨extendPacket2 0x500050005000f000f000f000b000e, extendPacket2 0x30003000300070007000700050007, extendPacket2 0x28282828282810891089108948036180⟩], [
      ⟨0, 1, extendPacket2 0x31aa31aa19a81d291f813a091a834c81⟩,
      ⟨0, 2, extendPacket2 0x18481848304a4c22460228a9182b29a8⟩,
      ⟨1, 2, extendPacket2 0x1143114311434589458922225a2225a2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_296
