import Levine.ChartWalshData.SignedPivot4_797Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_797

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 797 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb20091, 0x7500e4, 0xd90048], 5, ![
    ⟨extendPacket0 0x9900da, extendPacket0 0x6ed15cd2⟩,
    ⟨extendPacket0 0x520011, extendPacket0 0x67525551⟩,
    ⟨extendPacket0 0x38004c, extendPacket0 0x7fd406c8⟩,
    ⟨extendPacket0 0x4c0068, extendPacket0 0x6c87ee0⟩,
    ⟨extendPacket0 0xe000b0, extendPacket0 0x45604454⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e0011, extendPacket0 0xa0002, extendPacket0 0x61805500⟩,
      ⟨extendPacket0 0x870087, extendPacket0 0xb0007, extendPacket0 0x3030942⟩,
      ⟨extendPacket0 0xb200b0, extendPacket0 0x120010, extendPacket0 0x22224444⟩,
      ⟨extendPacket0 0x2b006a, extendPacket0 0x130011, extendPacket0 0x40a11806⟩], [
      ⟨0, 1, extendPacket0 0x1265da2⟩,
      ⟨0, 2, extendPacket0 0x822⟩,
      ⟨0, 3, extendPacket0 0x62b50000⟩,
      ⟨0, 4, extendPacket0 0x62b55c66⟩,
      ⟨1, 2, extendPacket0 0x1c4⟩,
      ⟨1, 3, extendPacket0 0x170000⟩,
      ⟨1, 4, extendPacket0 0x170000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_797
