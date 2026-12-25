import Levine.ChartWalshData.SignedPivot5_643Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_643

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 9 1 [0xf600f4], 3, ![
    ⟨extendPacket4 0x10001, extendPacket4 0x55555555⟩,
    ⟨extendPacket4 0x1910191, extendPacket4 0x73317331⟩,
    ⟨extendPacket4 0x1a901a9, extendPacket4 0xca50ca5⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1910191, extendPacket4 0x20002, extendPacket4 0x12211221⟩,
      ⟨extendPacket4 0x1900190, extendPacket4 0x30003, extendPacket4 0x6600660⟩,
      ⟨extendPacket4 0x380038, extendPacket4 0x60006, extendPacket4 0x1e001e00⟩,
      ⟨extendPacket4 0x390039, extendPacket4 0x70007, extendPacket4 0xa410a41⟩], [
      ⟨0, 1, extendPacket4 0x4a904a9⟩,
      ⟨0, 2, extendPacket4 0x1d481d48⟩,
      ⟨1, 2, extendPacket4 0x5490549⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x10001, extendPacket4 0x10001, extendPacket4 0x14411441⟩,
      ⟨extendPacket4 0x1a901a9, extendPacket4 0x40004, extendPacket4 0xc210c21⟩,
      ⟨extendPacket4 0x1a801a8, extendPacket4 0x50005, extendPacket4 0x18601860⟩], [
      ⟨0, 1, extendPacket4 0x4a904a9⟩,
      ⟨0, 2, extendPacket4 0x1d481d48⟩,
      ⟨1, 2, extendPacket4 0x5490549⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_643
