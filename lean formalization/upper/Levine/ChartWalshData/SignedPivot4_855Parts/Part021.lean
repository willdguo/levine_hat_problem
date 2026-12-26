import Levine.ChartWalshData.SignedPivot4_855Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_855

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x530037, 0x3d0059], 3, ![
    ⟨extendPacket1 0x70006, extendPacket1 0x4b4b1e1e⟩,
    ⟨extendPacket1 0x110011, extendPacket1 0x55515551⟩,
    ⟨extendPacket1 0x230022, extendPacket1 0x33636636⟩], [
    ⟨16, [
      ⟨extendPacket1 0x70006, extendPacket1 0x10001, extendPacket1 0x48481818⟩,
      ⟨extendPacket1 0x110011, extendPacket1 0x20002, extendPacket1 0x50505050⟩,
      ⟨extendPacket1 0x160017, extendPacket1 0x30003, extendPacket1 0x18184848⟩], [
      ⟨0, 1, extendPacket1 0x487b18ea⟩,
      ⟨0, 2, extendPacket1 0x50915091⟩,
      ⟨1, 2, extendPacket1 0x48031892⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x240024, extendPacket1 0x50005, extendPacket1 0x28282828⟩,
      ⟨extendPacket1 0x350035, extendPacket1 0x70007, extendPacket1 0x28282828⟩], [
      ⟨0, 1, extendPacket1 0x18ea483c⟩,
      ⟨0, 2, extendPacket1 0x50545091⟩,
      ⟨1, 2, extendPacket1 0x686238b4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855
