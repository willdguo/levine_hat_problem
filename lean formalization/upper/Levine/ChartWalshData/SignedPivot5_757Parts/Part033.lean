import Levine.ChartWalshData.SignedPivot5_757Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 9 2 [0x54005401d200d4], 3, ![
    ⟨extendPacket4 0x1000100010001, extendPacket4 0x5555555555555555⟩,
    ⟨extendPacket4 0x8000800040008, extendPacket4 0x7f807f8078787f80⟩,
    ⟨extendPacket4 0x14001400080014, extendPacket4 0x787c787c7f80787c⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1000100010008, extendPacket4 0x1000100010002, extendPacket4 0x550055055001e00⟩,
      ⟨extendPacket4 0x9000900040015, extendPacket4 0x3000300020005, extendPacket4 0x2850285078000c21⟩,
      ⟨extendPacket4 0x1400140008001d, extendPacket4 0x4000400040007, extendPacket4 0x285028507f801221⟩,
      ⟨extendPacket4 0x1c001c000d0008, extendPacket4 0x6000600070002, extendPacket4 0x550055052800000⟩], [
      ⟨0, 1, extendPacket4 0x1d261d2636022e47⟩,
      ⟨0, 2, extendPacket4 0x3602360237e23602⟩,
      ⟨1, 2, extendPacket4 0x390539053ec40a64⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8000800050001, extendPacket4 0x2000200030001, extendPacket4 0x660066002d005500⟩,
      ⟨extendPacket4 0x15001500090014, extendPacket4 0x5000500050004, extendPacket4 0x240924092a805028⟩,
      ⟨extendPacket4 0x1d001d000c001c, extendPacket4 0x7000700060006, extendPacket4 0x4209420907800528⟩], [
      ⟨0, 1, extendPacket4 0x66f066f3602350e⟩,
      ⟨0, 2, extendPacket4 0x6600660037e26600⟩,
      ⟨1, 2, extendPacket4 0x224c224c3ec4112d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_757
