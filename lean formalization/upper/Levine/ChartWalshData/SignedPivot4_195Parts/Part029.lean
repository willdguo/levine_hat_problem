import Levine.ChartWalshData.SignedPivot4_195Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_195

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x34003400340034002400e700d50016, 0xba00ba00ba00ba003a0069005b0028], 3, ![
    ⟨extendPacket3 0x4b004b004b004b0001004c00b200ba, extendPacket3 0x4dd34dd34dd34dd35555069822325db2⟩,
    ⟨extendPacket3 0x2700270027002700400027005a0054, extendPacket3 0x4b5b4b5b4b5b4b5b01604b5b1882791c⟩,
    ⟨extendPacket3 0xc300c300c300c3008000c5007d007d, extendPacket3 0x76137613761376134440680d53d953d9⟩], [
    ⟨8, [
      ⟨extendPacket3 0x270027002700270001002700cf00c7, extendPacket3 0x20002000200020001000200050005, extendPacket3 0xa0a0a0a0a0a0a0a50500a0a004b0a41⟩,
      ⟨extendPacket3 0x880088008800880041008900270029, extendPacket3 0x50005000500050003000500060006, extendPacket3 0x2a802a802a802a8050052a80004b0a41⟩,
      ⟨extendPacket3 0xaf00af00af00af00c100ae00cf00c7, extendPacket3 0x70007000700070007000700050005, extendPacket3 0x208a208a208a208a0055208a00000000⟩], [
      ⟨0, 1, extendPacket3 0x88808880888088854901a83028249c9⟩,
      ⟨0, 2, extendPacket3 0xa0a0a0a0a0a0a0a0137026908cd6349⟩,
      ⟨1, 2, extendPacket3 0x220822082208220805492802026943c3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_195
