import Levine.ChartWalshData.SignedPivot4_4817Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_4817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x2b], 7, ![
    ⟨extendPacket6 0xf1, extendPacket6 0x2201⟩,
    ⟨extendPacket6 0x94, extendPacket6 0xa08⟩,
    ⟨extendPacket6 0x8a, extendPacket6 0x6b82⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x7604⟩,
    ⟨extendPacket6 0xd0, extendPacket6 0x7610⟩,
    ⟨extendPacket6 0xa8, extendPacket6 0xca0⟩,
    ⟨extendPacket6 0xe8, extendPacket6 0x8c0⟩], [
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0x6, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xe1, extendPacket6 0x19, extendPacket6 0x2211⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x1e, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x3c, extendPacket6 0x22, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2b, extendPacket6 0x10a4⟩], [
      ⟨0, 1, extendPacket6 0x2a62⟩,
      ⟨0, 2, extendPacket6 0x6a74⟩,
      ⟨0, 3, extendPacket6 0x2208⟩,
      ⟨0, 4, extendPacket6 0x2017⟩,
      ⟨0, 5, extendPacket6 0xe2⟩,
      ⟨1, 2, extendPacket6 0x4209⟩,
      ⟨1, 3, extendPacket6 0x187e⟩,
      ⟨1, 4, extendPacket6 0x21f⟩,
      ⟨1, 5, extendPacket6 0x21f⟩,
      ⟨2, 3, extendPacket6 0x4da8⟩,
      ⟨2, 4, extendPacket6 0x5d4⟩,
      ⟨3, 5, extendPacket6 0x10f6⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x84, extendPacket6 0x1a, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x35, extendPacket6 0x33⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x41, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x6c, extendPacket6 0x66⟩], [
      ⟨0, 1, extendPacket6 0x2a62⟩,
      ⟨0, 2, extendPacket6 0x21f⟩,
      ⟨0, 4, extendPacket6 0x21f⟩,
      ⟨0, 5, extendPacket6 0x2fd⟩,
      ⟨0, 6, extendPacket6 0x2fd⟩,
      ⟨1, 2, extendPacket6 0x20f5⟩,
      ⟨1, 3, extendPacket6 0xa75⟩,
      ⟨1, 4, extendPacket6 0xa75⟩,
      ⟨1, 6, extendPacket6 0xa97⟩,
      ⟨2, 3, extendPacket6 0x21f⟩,
      ⟨2, 4, extendPacket6 0x4d6⟩,
      ⟨2, 5, extendPacket6 0x6c9⟩,
      ⟨2, 6, extendPacket6 0xe2⟩,
      ⟨3, 4, extendPacket6 0x21f⟩,
      ⟨3, 5, extendPacket6 0x2fd⟩,
      ⟨3, 6, extendPacket6 0x2fd⟩,
      ⟨4, 5, extendPacket6 0x2fd⟩,
      ⟨5, 6, extendPacket6 0xe2⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x21, extendPacket6 0x11, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0xe2, extendPacket6 0x2c, extendPacket6 0x1122⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x2d, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x33, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x8d, extendPacket6 0x43, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x72, extendPacket6 0x78⟩,
      ⟨extendPacket6 0xc0, extendPacket6 0x8, extendPacket6 0x6600⟩], [
      ⟨0, 1, extendPacket6 0x86a⟩,
      ⟨0, 2, extendPacket6 0x4b83⟩,
      ⟨0, 3, extendPacket6 0x3003⟩,
      ⟨0, 4, extendPacket6 0x434⟩,
      ⟨0, 6, extendPacket6 0x20f5⟩,
      ⟨1, 2, extendPacket6 0x20f5⟩,
      ⟨1, 3, extendPacket6 0x1420⟩,
      ⟨1, 4, extendPacket6 0x434⟩,
      ⟨1, 5, extendPacket6 0xe2⟩,
      ⟨1, 6, extendPacket6 0x21f⟩,
      ⟨2, 3, extendPacket6 0x50e0⟩,
      ⟨2, 4, extendPacket6 0x44c0⟩,
      ⟨2, 5, extendPacket6 0x434⟩,
      ⟨3, 4, extendPacket6 0x1420⟩,
      ⟨3, 5, extendPacket6 0xe2⟩,
      ⟨4, 5, extendPacket6 0x2fd⟩,
      ⟨4, 6, extendPacket6 0x2fd⟩,
      ⟨5, 6, extendPacket6 0xe2⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x7, extendPacket6 0x47, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x7b, extendPacket6 0x5, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0x2017⟩,
      ⟨0, 6, extendPacket6 0x21f⟩,
      ⟨1, 2, extendPacket6 0x60e3⟩,
      ⟨1, 6, extendPacket6 0xa97⟩,
      ⟨2, 6, extendPacket6 0x4016⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4817
