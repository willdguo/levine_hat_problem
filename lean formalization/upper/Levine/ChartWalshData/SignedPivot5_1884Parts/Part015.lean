import Levine.ChartWalshData.SignedPivot5_1884Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1884

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1884 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1e701e7, 0xbb], 3, ![
    ⟨extendPacket0 0x30003, extendPacket0 0x33333333⟩,
    ⟨extendPacket0 0x5000d, extendPacket0 0x2d2d52ad⟩,
    ⟨extendPacket0 0x80015, extendPacket0 0x7f802d29⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80015, extendPacket0 0x40004, extendPacket0 0x78002d00⟩,
      ⟨extendPacket0 0xb0018, extendPacket0 0x50006, extendPacket0 0x8916180⟩,
      ⟨extendPacket0 0xd001b, extendPacket0 0x60007, extendPacket0 0x10894c80⟩,
      ⟨extendPacket0 0xe0015, extendPacket0 0x70004, extendPacket0 0x60180000⟩], [
      ⟨0, 1, extendPacket0 0x73d96889⟩,
      ⟨0, 2, extendPacket0 0x49e81c4d⟩,
      ⟨1, 2, extendPacket0 0x43e21d51⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1884
