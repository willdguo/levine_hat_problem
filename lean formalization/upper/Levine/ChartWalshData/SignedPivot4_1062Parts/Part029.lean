import Levine.ChartWalshData.SignedPivot4_1062Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_1062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0xa20061, 0x5c005c], 3, ![
    ⟨extendPacket3 0x10002, extendPacket3 0x55556666⟩,
    ⟨extendPacket3 0xc000c, extendPacket3 0x7f807f8⟩,
    ⟨extendPacket3 0x140014, extendPacket3 0x787c787c⟩], [
    ⟨16, [
      ⟨extendPacket3 0x14000e, extendPacket3 0x40003, extendPacket3 0x60606018⟩,
      ⟨extendPacket3 0x150014, extendPacket3 0x50004, extendPacket3 0x21217800⟩,
      ⟨extendPacket3 0x180016, extendPacket3 0x60005, extendPacket3 0x61801818⟩,
      ⟨extendPacket3 0x19000e, extendPacket3 0x70003, extendPacket3 0x20c10000⟩], [
      ⟨0, 1, extendPacket3 0x79f9704d⟩,
      ⟨0, 2, extendPacket3 0x19a7b49⟩,
      ⟨1, 2, extendPacket3 0x1113025f⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x10018, extendPacket3 0x10006, extendPacket3 0x50501980⟩,
      ⟨extendPacket3 0xc001a, extendPacket3 0x20007, extendPacket3 0x781980⟩,
      ⟨extendPacket3 0xd0018, extendPacket3 0x30006, extendPacket3 0x50280000⟩], [
      ⟨0, 1, extendPacket3 0x486009b4⟩,
      ⟨0, 2, extendPacket3 0x19a1d31⟩,
      ⟨1, 2, extendPacket3 0x11130426⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1062
