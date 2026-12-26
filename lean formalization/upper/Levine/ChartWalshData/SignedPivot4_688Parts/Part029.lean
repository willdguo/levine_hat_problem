import Levine.ChartWalshData.SignedPivot4_688Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_688

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x53001100170057, 0x4c004c005b001b], 3, ![
    ⟨extendPacket3 0x300020003004a, extendPacket3 0x33336666333318c6⟩,
    ⟨extendPacket3 0xdb009d009c0023, extendPacket3 0xb9714a941fc3363⟩,
    ⟨extendPacket3 0x6600e800e800c7, extendPacket3 0x1f6e38f038f00c6b⟩], [
    ⟨8, [
      ⟨extendPacket3 0x3000200030023, extendPacket3 0x1000100010002, extendPacket3 0x2211224403033300⟩,
      ⟨extendPacket3 0xdb00e800eb00e4, extendPacket3 0x2000400050006, extendPacket3 0xa14285003033300⟩,
      ⟨extendPacket3 0x6500ea00030023, extendPacket3 0x5000500010002, extendPacket3 0x28050a1400000000⟩], [
      ⟨0, 1, extendPacket3 0x1e5228a028a0082a⟩,
      ⟨0, 2, extendPacket3 0x20062ef506a31122⟩,
      ⟨1, 2, extendPacket3 0x3807272021216b02⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_688
