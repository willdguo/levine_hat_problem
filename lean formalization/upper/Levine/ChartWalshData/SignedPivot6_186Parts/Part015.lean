import Levine.ChartWalshData.SignedPivot6_186Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 186 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 10 1 [0x3f20225, 0x395019b], 8, ![
    ⟨extendPacket0 0x2b10071, extendPacket0 0x4415501⟩,
    ⟨extendPacket0 0x28801d2, extendPacket0 0x2e804302⟩,
    ⟨extendPacket0 0x2520110, extendPacket0 0x36022404⟩,
    ⟨extendPacket0 0x11001e4, extendPacket0 0x24045d08⟩,
    ⟨extendPacket0 0x600040, extendPacket0 0x500040⟩,
    ⟨extendPacket0 0x2240180, extendPacket0 0x28482520⟩,
    ⟨extendPacket0 0x3000108, extendPacket0 0x74205b80⟩,
    ⟨extendPacket0 0x28003a0, extendPacket0 0x51007510⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2880036, extendPacket0 0x2000a, extendPacket0 0x2a80140a⟩,
      ⟨extendPacket0 0x390085, extendPacket0 0x3000d, extendPacket0 0x20c10c0c⟩,
      ⟨extendPacket0 0x590126, extendPacket0 0x13000e, extendPacket0 0x8911806⟩,
      ⟨extendPacket0 0x3f80036, extendPacket0 0x1a000a, extendPacket0 0x2d00000⟩], [
      ⟨0, 1, extendPacket0 0x28260000⟩,
      ⟨0, 2, extendPacket0 0x14a4⟩,
      ⟨0, 3, extendPacket0 0x888⟩,
      ⟨0, 4, extendPacket0 0x590000⟩,
      ⟨1, 2, extendPacket0 0x586⟩,
      ⟨1, 3, extendPacket0 0x2820888⟩,
      ⟨1, 4, extendPacket0 0xa0a0000⟩,
      ⟨2, 3, extendPacket0 0x1bb⟩,
      ⟨3, 4, extendPacket0 0x590000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_186
