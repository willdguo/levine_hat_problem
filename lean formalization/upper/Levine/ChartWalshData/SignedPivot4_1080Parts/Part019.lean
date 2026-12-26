import Levine.ChartWalshData.SignedPivot4_1080Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_1080

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xaa0028], 3, ![
    ⟨extendPacket1 0x10001, extendPacket1 0x55555555⟩,
    ⟨extendPacket1 0x40002, extendPacket1 0x78786666⟩,
    ⟨extendPacket1 0xa0004, extendPacket1 0x19e67878⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa0003, extendPacket1 0x40003, extendPacket1 0x19803030⟩,
      ⟨extendPacket1 0xb0005, extendPacket1 0x50005, extendPacket1 0x48032828⟩,
      ⟨extendPacket1 0xe0006, extendPacket1 0x60006, extendPacket1 0x61801818⟩,
      ⟨extendPacket1 0xf0003, extendPacket1 0x70003, extendPacket1 0x30030000⟩], [
      ⟨0, 1, extendPacket1 0x78e31068⟩,
      ⟨0, 2, extendPacket1 0x40681cfa⟩,
      ⟨1, 2, extendPacket1 0x47c23d68⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x10001, extendPacket1 0x10001, extendPacket1 0x5505050⟩,
      ⟨extendPacket1 0x40004, extendPacket1 0x20004, extendPacket1 0x785050⟩,
      ⟨extendPacket1 0x50001, extendPacket1 0x30001, extendPacket1 0x5280000⟩], [
      ⟨0, 1, extendPacket1 0x4183840⟩,
      ⟨0, 2, extendPacket1 0x40687492⟩,
      ⟨1, 2, extendPacket1 0x45401540⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1080
