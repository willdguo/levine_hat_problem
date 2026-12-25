import Levine.ChartWalshData.SignedPivot5_389Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_389

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 9 3 [0x173017301730173017a00ba00770076], 3, ![
    ⟨extendPacket3 0x30003000300030001000100030001, extendPacket3 0x33333333333333335555555533335555⟩,
    ⟨extendPacket3 0x80008000800080004000400080008, extendPacket3 0x7f807f807f807f80787878787f807f80⟩,
    ⟨extendPacket3 0x11001100110011000a000a00110012, extendPacket3 0x555155515551555119e619e655516662⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11001100110011000a000a000b0013, extendPacket3 0x40004000400040004000400030005, extendPacket3 0x5500550055005500186018604c801122⟩,
      ⟨extendPacket3 0x12001200120012000b000b0012001a, extendPacket3 0x50005000500050005000500050006, extendPacket3 0x66006600660066000c210c2144221980⟩,
      ⟨extendPacket3 0x19001900190019000f000f001a001b, extendPacket3 0x60006000600060007000700070007, extendPacket3 0x2a802a802a802a801441144108a208a2⟩,
      ⟨extendPacket3 0x1a001a001a001a000a000a000b0013, extendPacket3 0x70007000700070004000400030005, extendPacket3 0x19801980198019800000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x2fd42fd42fd42fd40563056305631fe0⟩,
      ⟨0, 2, extendPacket3 0x5a085a085a085a085a085a080f080f08⟩,
      ⟨1, 2, extendPacket3 0x123c123c123c123c550055004f830563⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x30003000300030001000100080008, extendPacket3 0x10001000100010001000100020002, extendPacket3 0x33003300330033001414005561802a80⟩,
      ⟨extendPacket3 0x80008000800080004000400110009, extendPacket3 0x20002000200020002000200040003, extendPacket3 0x7f807f807f807f803030007841412a80⟩,
      ⟨extendPacket3 0xb000b000b000b0005000500190008, extendPacket3 0x30003000300030003000300060002, extendPacket3 0x4c804c804c804c802424002d20c10000⟩], [
      ⟨0, 1, extendPacket3 0x2fd42fd42fd42fd42f341bff055c68e8⟩,
      ⟨0, 2, extendPacket3 0x5a085a085a085a085a085a082d005a08⟩,
      ⟨1, 2, extendPacket3 0x123c123c123c123c5500550040d5505d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_389
