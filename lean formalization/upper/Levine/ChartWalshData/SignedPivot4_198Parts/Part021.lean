import Levine.ChartWalshData.SignedPivot4_198Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xf300f300f300f300c200d400c500c4, 0x38003800380038000000cb00da003a], 3, ![
    ⟨extendPacket1 0x3000300030003000100030005009d, extendPacket1 0x3333333333333333555533332d2d0ca9⟩,
    ⟨extendPacket1 0x41004100410041006e004600dd00e8, extendPacket1 0x543554355435543560ee1f7e0dc920f0⟩,
    ⟨extendPacket1 0x81008100810081000c00fd00660028, extendPacket1 0xb550b550b550b5507f80dd91f6e7f90⟩], [
    ⟨8, [
      ⟨extendPacket1 0x3000300030003006f00fd00050028, extendPacket1 0x10001000100010003000400010004, extendPacket1 0x2211221122112211300304c82d003300⟩,
      ⟨extendPacket1 0x42004200420042006300fe00be00b5, extendPacket1 0x30003000300030007000500070005, extendPacket1 0x6600660066006600300304c82d003300⟩,
      ⟨extendPacket1 0xc300c300c300c3006f00fd00050028, extendPacket1 0x70007000700070003000400010004, extendPacket1 0x44114411441144110000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2394239423942394036041892e202580⟩,
      ⟨0, 2, extendPacket1 0x4b404b404b404b4506305e02c8113a0⟩,
      ⟨1, 2, extendPacket1 0x45a345a345a345a369432121212104a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_198
