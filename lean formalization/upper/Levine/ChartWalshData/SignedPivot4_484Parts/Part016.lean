import Levine.ChartWalshData.SignedPivot4_484Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 484 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x2300f40033002300730033003100a1, 0x1c009800fc00fc006c001c006c001c], 3, ![
    ⟨extendPacket0 0x30090000300030003000300020002, extendPacket0 0x33330554333333333333333366666666⟩,
    ⟨extendPacket0 0x14001f002500250011001500110014, extendPacket0 0x787c34cf2d1d2d1d55512d295551787c⟩,
    ⟨extendPacket0 0x21005b004400440025002100250021, extendPacket0 0x55654fb77b787b782d1d55652d1d5565⟩], [
    ⟨16, [
      ⟨extendPacket0 0x17001f004400440034003400270023, extendPacket0 0x30002000400040006000600050005, extendPacket0 0x48482442484848484848484848480303⟩,
      ⟨extendPacket0 0x22005b004700470037003700340037, extendPacket0 0x50004000500050007000700060007, extendPacket0 0x42420c12484848484848484848480303⟩,
      ⟨extendPacket0 0x360044004400440034003400270023, extendPacket0 0x70006000400040006000600050005, extendPacket0 0xa0a2850000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x72604b0598068a064451cc964c91786⟩,
      ⟨0, 2, extendPacket0 0x202c04c8454964c91cc964c91cc9308c⟩,
      ⟨1, 2, extendPacket0 0x6be82802118320a3300330032cca2785⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_484
