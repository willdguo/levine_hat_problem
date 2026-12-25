import Levine.ChartWalshData.SignedPivot4_257Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_257

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xe200c600b300f300f500c3001200d2, 0x4d00d900fd00bd00bb00e500d40014], 3, ![
    ⟨extendPacket1 0x500f800fe000700ff001f00010001, extendPacket1 0x2d2d6894768a4b4b23df34cf55555555⟩,
    ⟨extendPacket1 0x6d009200ba006f00bb00a200520042, extendPacket1 0x51fd72220db2379b58e7723665226526⟩,
    ⟨extendPacket1 0xc007d00d3000c00d300d000fe0082, extendPacket1 0x7f851f9243707f824371704768a7226⟩], [
    ⟨8, [
      ⟨extendPacket1 0x680085004400680044001f00ac0082, extendPacket1 0x30005000300030003000100060004, extendPacket1 0x7800090950287800780004c802a82222⟩,
      ⟨extendPacket1 0x640017002d0064006800bd00ad0083, extendPacket1 0x70007000500070006000300070005, extendPacket1 0x7800090950287800780004c802a82222⟩], [
      ⟨0, 1, extendPacket1 0x61a48297049007c5c231ac852a032ae⟩,
      ⟨0, 2, extendPacket1 0x3819662051c8581d706312224388030c⟩,
      ⟨1, 2, extendPacket1 0x5c09650920a07049584b140a5901110d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_257
