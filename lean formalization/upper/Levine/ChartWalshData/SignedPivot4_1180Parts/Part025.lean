import Levine.ChartWalshData.SignedPivot4_1180Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_1180

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x730073, 0x240059], 3, ![
    ⟨extendPacket2 0x30004, extendPacket2 0x33337878⟩,
    ⟨extendPacket2 0x6f007d, extendPacket2 0x329b54f9⟩,
    ⟨extendPacket2 0xb005f, extendPacket2 0x4cb332cf⟩], [
    ⟨16, [
      ⟨extendPacket2 0x30022, extendPacket2 0x10006, extendPacket2 0x33000606⟩,
      ⟨extendPacket2 0x80026, extendPacket2 0x50007, extendPacket2 0x33000606⟩], [
      ⟨0, 1, extendPacket2 0x4a5248f⟩,
      ⟨0, 2, extendPacket2 0x31c103af⟩,
      ⟨1, 2, extendPacket2 0x3252828⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x6f0004, extendPacket2 0x20001, extendPacket2 0x30034830⟩,
      ⟨extendPacket2 0xb005b, extendPacket2 0x40005, extendPacket2 0x48034830⟩,
      ⟨extendPacket2 0x640004, extendPacket2 0x60001, extendPacket2 0x78000000⟩], [
      ⟨0, 1, extendPacket2 0x4a5230f⟩,
      ⟨0, 2, extendPacket2 0x328d4919⟩,
      ⟨1, 2, extendPacket2 0x4b262828⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1180
