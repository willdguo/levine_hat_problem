import Levine.ChartWalshData.SignedPivot4_179Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_179

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x45004500410044], 3, ![
    ⟨extendPacket2 0x2000200020001, extendPacket2 0x6666666666665555⟩,
    ⟨extendPacket2 0x5000500040002, extendPacket2 0x2d2d2d2d78786666⟩,
    ⟨extendPacket2 0x8000800080008, extendPacket2 0x7f807f807f807f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8000800020003, extendPacket2 0x4000400010003, extendPacket2 0x7800780060602222⟩,
      ⟨extendPacket2 0xa000a00040009, extendPacket2 0x5000500020005, extendPacket2 0x1860186078002a80⟩,
      ⟨extendPacket2 0xd000d0006000a, extendPacket2 0x6000600030006, extendPacket2 0x502850281e0008a2⟩,
      ⟨extendPacket2 0xf000f000c0003, extendPacket2 0x7000700060003, extendPacket2 0x3048304806600000⟩], [
      ⟨0, 1, extendPacket2 0x19e819e832e007aa⟩,
      ⟨0, 2, extendPacket2 0x212121214e480eca⟩,
      ⟨1, 2, extendPacket2 0x6022602242222feb⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2000200080002, extendPacket2 0x1000100040002, extendPacket2 0x6060606078004422⟩,
      ⟨extendPacket2 0x50005000a000b, extendPacket2 0x2000200050007, extendPacket2 0x2828282819804422⟩,
      ⟨extendPacket2 0x70007000e0002, extendPacket2 0x3000300070002, extendPacket2 0x4848484861800000⟩], [
      ⟨0, 1, extendPacket2 0x19e819e8548107aa⟩,
      ⟨0, 2, extendPacket2 0x212121212829424a⟩,
      ⟨1, 2, extendPacket2 0x6022602225a2056b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_179
