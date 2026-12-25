import Levine.ChartWalshData.SignedPivot6_177Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 177 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 10 1 [0x35102e1, 0xe40324, 0x1980338], 7, ![
    ⟨extendPacket0 0xd200da, extendPacket0 0x67021882⟩,
    ⟨extendPacket0 0x1710018, extendPacket0 0x77017f84⟩,
    ⟨extendPacket0 0x1e40279, extendPacket0 0x5b086e81⟩,
    ⟨extendPacket0 0x11003ec, extendPacket0 0x22046088⟩,
    ⟨extendPacket0 0x2600380, extendPacket0 0x44506720⟩,
    ⟨extendPacket0 0x1c00220, extendPacket0 0x23604410⟩,
    ⟨extendPacket0 0x3080340, extendPacket0 0x19806640⟩], [
    ⟨16, [
      ⟨extendPacket0 0x470018, extendPacket0 0x70002, extendPacket0 0x48030780⟩,
      ⟨extendPacket0 0x61006c, extendPacket0 0xa0018, extendPacket0 0x50050780⟩,
      ⟨extendPacket0 0x260018, extendPacket0 0xd0002, extendPacket0 0x18060000⟩], [
      ⟨0, 1, extendPacket0 0x22f2208⟩,
      ⟨0, 2, extendPacket0 0x70b512ec⟩,
      ⟨0, 3, extendPacket0 0x439f28e5⟩,
      ⟨1, 2, extendPacket0 0x180113c8⟩,
      ⟨1, 3, extendPacket0 0x22f0f33⟩,
      ⟨1, 4, extendPacket0 0x551⟩,
      ⟨2, 3, extendPacket0 0x29040000⟩,
      ⟨2, 4, extendPacket0 0x3ce⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_177
