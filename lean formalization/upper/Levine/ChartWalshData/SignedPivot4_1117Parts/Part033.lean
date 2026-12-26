import Levine.ChartWalshData.SignedPivot4_1117Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_1117

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x8d00c6], 7, ![
    ⟨extendPacket4 0xfa0031, extendPacket4 0x15825501⟩,
    ⟨extendPacket4 0x390052, extendPacket4 0x2a816342⟩,
    ⟨extendPacket4 0x6c0008, extendPacket4 0x2887f80⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0x880020, extendPacket4 0x76900050⟩,
    ⟨extendPacket4 0x400064, extendPacket4 0x5207d08⟩,
    ⟨extendPacket4 0xa800e0, extendPacket4 0x76c00c60⟩], [
    ⟨16, [
      ⟨extendPacket4 0x390008, extendPacket4 0x20004, extendPacket4 0x2a801980⟩,
      ⟨extendPacket4 0x860011, extendPacket4 0xd0011, extendPacket4 0x140a1111⟩,
      ⟨extendPacket4 0x880019, extendPacket4 0x100015, extendPacket4 0x34800891⟩,
      ⟨extendPacket4 0x270008, extendPacket4 0x170004, extendPacket4 0xa0a0000⟩], [
      ⟨0, 1, extendPacket4 0xe2a07a0⟩,
      ⟨0, 2, extendPacket4 0x12d01aa3⟩,
      ⟨0, 3, extendPacket4 0x14fb0000⟩,
      ⟨0, 4, extendPacket4 0x16a21102⟩,
      ⟨1, 2, extendPacket4 0xa580550⟩,
      ⟨1, 4, extendPacket4 0x2ea00000⟩,
      ⟨2, 3, extendPacket4 0xdb0000⟩,
      ⟨2, 4, extendPacket4 0x4a908da⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e0018, extendPacket4 0x15000c, extendPacket4 0x208a1980⟩,
      ⟨extendPacket4 0x830001, extendPacket4 0x230019, extendPacket4 0x22221111⟩,
      ⟨extendPacket4 0x2c0009, extendPacket4 0x24001d, extendPacket4 0x2a80891⟩], [
      ⟨0, 1, extendPacket4 0x12207a0⟩,
      ⟨0, 2, extendPacket4 0x37b1aa3⟩,
      ⟨0, 4, extendPacket4 0x58b1102⟩,
      ⟨0, 5, extendPacket4 0x4720000⟩,
      ⟨1, 2, extendPacket4 0x2820550⟩,
      ⟨1, 4, extendPacket4 0x208a0000⟩,
      ⟨1, 5, extendPacket4 0x21a80000⟩,
      ⟨2, 4, extendPacket4 0x208a08da⟩,
      ⟨2, 5, extendPacket4 0x1f90000⟩,
      ⟨4, 5, extendPacket4 0x58b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1117
