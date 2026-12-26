import Levine.ChartWalshData.SignedPivot4_698Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x820082008200f2, 0xd900d90039008c], 3, ![
    ⟨extendPacket2 0x400040004001f, extendPacket2 0x78787878787834cf⟩,
    ⟨extendPacket2 0x41004100de00a4, extendPacket2 0x5475547536ba2e28⟩,
    ⟨extendPacket2 0x830083006500d6, extendPacket2 0x653365332c5d493a⟩], [
    ⟨8, [
      ⟨extendPacket2 0x4100410004001f, extendPacket2 0x2000200010001, extendPacket2 0x550055780010c2⟩,
      ⟨extendPacket2 0x87008700bb00bb, extendPacket2 0x5000500060003, extendPacket2 0x4b004b180610c2⟩,
      ⟨extendPacket2 0xc600c600bf001f, extendPacket2 0x7000700070001, extendPacket2 0x1e001e60060000⟩], [
      ⟨0, 1, extendPacket2 0xfc00fc785258d8⟩,
      ⟨0, 2, extendPacket2 0x1025102579342a08⟩,
      ⟨1, 2, extendPacket2 0x107710774170208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_698
