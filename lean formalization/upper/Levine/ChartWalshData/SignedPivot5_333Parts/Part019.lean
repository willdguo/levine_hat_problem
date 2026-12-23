import Levine.ChartWalshData.SignedPivot5_333Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_333

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0xfe00fe00fe00fe00ff017701760153], 8, ![
    ⟨extendPacket1 0x13101310131013100b1013100b100b1, extendPacket1 0x7c417c417c417c4156417c4156415641⟩,
    ⟨extendPacket1 0x1d201d201d201d201d201d201d201e4, extendPacket1 0x4c024c024c024c024c024c024c025208⟩,
    ⟨extendPacket1 0x1e401e401e401e401e4008800880088, extendPacket1 0x520852085208520852087c807c807c80⟩,
    ⟨extendPacket1 0x19001900190019001900190019001d2, extendPacket1 0x2a042a042a042a042a042a042a044c02⟩,
    ⟨extendPacket1 0x1a001a001a001a001a001e401e40020, extendPacket1 0x2a102a102a102a102a10520852080010⟩,
    ⟨extendPacket1 0x1c001c001c001c001c001a001a00190, extendPacket1 0x2a602a602a602a602a602a102a102a04⟩,
    ⟨extendPacket1 0x880088008800880088008000800080, extendPacket1 0x7c807c807c807c807c80030003000300⟩,
    ⟨extendPacket1 0x100010001000100010001c001c001c0, extendPacket1 0x290029002900290029002a602a602a60⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe300e300e300e30036008800880088, extendPacket1 0x30003000300030006000400040004, extendPacket1 0x30033003300330031e00780034803480⟩,
      ⟨extendPacket1 0x360036003600360042004200390039, extendPacket1 0x6000600060006000a000a00050005, extendPacket1 0x1e001e001e001e00660066002a802a80⟩,
      ⟨extendPacket1 0x420042004200420044003600360036, extendPacket1 0xa000a000a000a001400120012000a, extendPacket1 0x660066006600660078001e001e001e00⟩,
      ⟨extendPacket1 0x970097009700970036008800880088, extendPacket1 0xf000f000f000f0006000400040004, extendPacket1 0x48034803480348030000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x59b4780013b413a4⟩,
      ⟨0, 2, extendPacket1 0x59b559b559b559b542b678003bb63ba6⟩,
      ⟨0, 3, extendPacket1 0x388b388b388b388b44087708000013a4⟩,
      ⟨0, 4, extendPacket1 0x5f0a173613b40000⟩,
      ⟨1, 2, extendPacket1 0x4830483048304830d3500000c350c25⟩,
      ⟨1, 3, extendPacket1 0x4830483048304832389000000000000⟩,
      ⟨1, 4, extendPacket1 0xf0800000c350000⟩,
      ⟨2, 3, extendPacket1 0x1b021b021b021b022802000000000c25⟩,
      ⟨3, 4, extendPacket1 0x23891b0200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_333
