import Levine.ChartWalshData.SignedPivot4_668Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_668

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x260023], 7, ![
    ⟨extendPacket4 0x910031, extendPacket4 0x7d415501⟩,
    ⟨extendPacket4 0xf200c4, extendPacket4 0x4f025148⟩,
    ⟨extendPacket4 0x80008, extendPacket4 0x7f807f80⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0x6400f2, extendPacket4 0x79084f02⟩,
    ⟨extendPacket4 0x400040, extendPacket4 0x1200120⟩,
    ⟨extendPacket4 0x800080, extendPacket4 0x28102810⟩], [
    ⟨16, [
      ⟨extendPacket4 0x80007, extendPacket4 0x40013, extendPacket4 0x7800004b⟩,
      ⟨extendPacket4 0x23000f, extendPacket4 0x230017, extendPacket4 0x3003004b⟩,
      ⟨extendPacket4 0x2b0007, extendPacket4 0x270013, extendPacket4 0x48030000⟩], [
      ⟨0, 1, extendPacket4 0x6ba00000⟩,
      ⟨0, 2, extendPacket4 0x33390329⟩,
      ⟨0, 4, extendPacket4 0x13a0⟩,
      ⟨0, 5, extendPacket4 0x78000000⟩,
      ⟨1, 2, extendPacket4 0x11220048⟩,
      ⟨2, 4, extendPacket4 0x1122⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x70008, extendPacket4 0x130004, extendPacket4 0x4b1e00⟩,
      ⟨extendPacket4 0xf0026, extendPacket4 0x17001a, extendPacket4 0x4b1e00⟩], [
      ⟨0, 1, extendPacket4 0x1122⟩,
      ⟨0, 2, extendPacket4 0x41140a⟩,
      ⟨0, 3, extendPacket4 0x140a⟩,
      ⟨0, 4, extendPacket4 0x528⟩,
      ⟨1, 2, extendPacket4 0x11220c11⟩,
      ⟨1, 4, extendPacket4 0x13a013a0⟩,
      ⟨2, 3, extendPacket4 0xa10⟩,
      ⟨2, 4, extendPacket4 0x3290a10⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x170017, extendPacket4 0x1b001b, extendPacket4 0x4b004b⟩,
      ⟨extendPacket4 0x1f001f, extendPacket4 0x1f001f, extendPacket4 0x4b004b⟩], [
      ⟨0, 2, extendPacket4 0x410329⟩,
      ⟨0, 4, extendPacket4 0x13a0⟩,
      ⟨1, 2, extendPacket4 0x11220048⟩,
      ⟨1, 4, extendPacket4 0x13a00000⟩,
      ⟨2, 4, extendPacket4 0x3291122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_668
