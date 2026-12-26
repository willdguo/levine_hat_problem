import Levine.ChartWalshData.SignedPivot4_458Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x630063006300d7, 0x5900590058002a], 3, ![
    ⟨extendPacket2 0x4000400030005, extendPacket2 0x7878787833332d2d⟩,
    ⟨extendPacket2 0xce00ce0021006c, extendPacket2 0x789e789e55650698⟩,
    ⟨extendPacket2 0xd900d90049000e, extendPacket2 0x33d133d12b85619e⟩], [
    ⟨16, [
      ⟨extendPacket2 0x400040003000e, extendPacket2 0x1000100010004, extendPacket2 0x6060606033004092⟩,
      ⟨extendPacket2 0x1700170021000b, extendPacket2 0x6000600020005, extendPacket2 0x4242424255004092⟩,
      ⟨extendPacket2 0x1300130022000e, extendPacket2 0x7000700030004, extendPacket2 0x2222222266000000⟩], [
      ⟨0, 1, extendPacket2 0x412341237d8540cc⟩,
      ⟨0, 2, extendPacket2 0x4e604e601045465a⟩,
      ⟨1, 2, extendPacket2 0x286028601211046c⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xce00ce00680005, extendPacket2 0x2000200060001, extendPacket2 0x601860184c802409⟩,
      ⟨extendPacket2 0xd900d9006b0062, extendPacket2 0x4000400070006, extendPacket2 0x221122114c806600⟩,
      ⟨extendPacket2 0xdd00dd00680067, extendPacket2 0x5000500060007, extendPacket2 0x4209420900004209⟩], [
      ⟨0, 1, extendPacket2 0x43d943d9478c6647⟩,
      ⟨0, 2, extendPacket2 0x4a9b4a9b09ec6001⟩,
      ⟨1, 2, extendPacket2 0x28602860032a046c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_458
