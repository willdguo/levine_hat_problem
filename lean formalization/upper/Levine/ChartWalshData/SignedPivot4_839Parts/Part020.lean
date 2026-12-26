import Levine.ChartWalshData.SignedPivot4_839Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x110051, 0x760036], 6, ![
    ⟨extendPacket1 0xa200d2, extendPacket1 0x6060762⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0x310031, extendPacket1 0x55015501⟩,
    ⟨extendPacket1 0x440024, extendPacket1 0x79487828⟩,
    ⟨extendPacket1 0x600070, extendPacket1 0x1600164⟩,
    ⟨extendPacket1 0xe00080, extendPacket1 0x61506030⟩], [
    ⟨16, [
      ⟨extendPacket1 0x80008, extendPacket1 0x20002, extendPacket1 0x19801980⟩,
      ⟨extendPacket1 0x150015, extendPacket1 0x1c000c, extendPacket1 0x9090909⟩,
      ⟨extendPacket1 0x1d001d, extendPacket1 0x1e000e, extendPacket1 0x10891089⟩], [
      ⟨0, 1, extendPacket1 0x1130⟩,
      ⟨0, 2, extendPacket1 0x138c⟩,
      ⟨0, 3, extendPacket1 0x6010000⟩,
      ⟨1, 2, extendPacket1 0x10891a83⟩,
      ⟨1, 3, extendPacket1 0x1afb19b8⟩,
      ⟨1, 4, extendPacket1 0x19c00000⟩,
      ⟨2, 3, extendPacket1 0xdb20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x130013, extendPacket1 0x350035, extendPacket1 0x330033⟩,
      ⟨extendPacket1 0x1b001b, extendPacket1 0x370037, extendPacket1 0x330033⟩], [
      ⟨0, 1, extendPacket1 0x53a110e⟩,
      ⟨0, 2, extendPacket1 0x7b8138c⟩,
      ⟨1, 2, extendPacket1 0x6010305⟩,
      ⟨1, 4, extendPacket1 0x780000⟩,
      ⟨1, 5, extendPacket1 0x78003e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_839
