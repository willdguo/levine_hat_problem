import Levine.ChartWalshData.SignedPivot4_697Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xd600d600f20022, 0x2800ab005900dc], 3, ![
    ⟨extendPacket2 0x1000700040001, extendPacket2 0x55554b4b78785555⟩,
    ⟨extendPacket2 0x6000900130014, extendPacket2 0x1e1e2ad53337787c⟩,
    ⟨extendPacket2 0x12001300220022, extendPacket2 0x6662333766366636⟩], [
    ⟨16, [
      ⟨extendPacket2 0x7001400170015, extendPacket2 0x3000500030003, extendPacket2 0x480348484b002121⟩,
      ⟨extendPacket2 0x12001a00260023, extendPacket2 0x4000600050005, extendPacket2 0x442218601e002121⟩,
      ⟨extendPacket2 0x15001d00310015, extendPacket2 0x7000700060003, extendPacket2 0xc21502855000000⟩], [
      ⟨0, 1, extendPacket2 0x24c24c6f19300533⟩,
      ⟨0, 2, extendPacket2 0x403514e54db101f9⟩,
      ⟨1, 2, extendPacket2 0x4876404307f825f0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x13000e00130001, extendPacket2 0x5000300020001, extendPacket2 0x3030211222225050⟩,
      ⟨extendPacket2 0x14001300220014, extendPacket2 0x6000400040002, extendPacket2 0x3030211222225050⟩], [
      ⟨0, 1, extendPacket2 0x34d2311564b47442⟩,
      ⟨0, 2, extendPacket2 0x242e05c730353018⟩,
      ⟨1, 2, extendPacket2 0x24e56053521a1411⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_697
