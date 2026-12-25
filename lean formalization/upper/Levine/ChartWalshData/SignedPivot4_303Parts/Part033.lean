import Levine.ChartWalshData.SignedPivot4_303Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x2700b4, 0x990029], 6, ![
    ⟨extendPacket4 0xb20092, extendPacket4 0x75127502⟩,
    ⟨extendPacket4 0x310031, extendPacket4 0x55415541⟩,
    ⟨extendPacket4 0xd000d0, extendPacket4 0x16041604⟩,
    ⟨extendPacket4 0x64006c, extendPacket4 0x7d080288⟩,
    ⟨extendPacket4 0x400040, extendPacket4 0x5600560⟩,
    ⟨extendPacket4 0xc800e8, extendPacket4 0x69806990⟩], [
    ⟨16, [
      ⟨extendPacket4 0x310031, extendPacket4 0x20002, extendPacket4 0x41414141⟩,
      ⟨extendPacket4 0x37002e, extendPacket4 0xf000d, extendPacket4 0x4b6006⟩,
      ⟨extendPacket4 0x130002, extendPacket4 0x170015, extendPacket4 0x11220066⟩,
      ⟨extendPacket4 0x240033, extendPacket4 0x180017, extendPacket4 0x50282121⟩], [
      ⟨0, 1, extendPacket4 0x71a54455⟩,
      ⟨0, 2, extendPacket4 0x14204120⟩,
      ⟨0, 3, extendPacket4 0x512f6426⟩,
      ⟨0, 4, extendPacket4 0x456e2506⟩,
      ⟨1, 2, extendPacket4 0x61062b⟩,
      ⟨1, 3, extendPacket4 0x20eb0294⟩,
      ⟨1, 4, extendPacket4 0x11a40061⟩,
      ⟨1, 5, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x1ab0427⟩,
      ⟨2, 4, extendPacket4 0x14200446⟩,
      ⟨3, 4, extendPacket4 0x1ab0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6002c, extendPacket4 0xd0018, extendPacket4 0x60602a8⟩,
      ⟨extendPacket4 0x22001d, extendPacket4 0x15001a, extendPacket4 0x60602a8⟩], [
      ⟨0, 1, extendPacket4 0x21402140⟩,
      ⟨0, 3, extendPacket4 0xca70000⟩,
      ⟨0, 4, extendPacket4 0x44e1155⟩,
      ⟨0, 5, extendPacket4 0xd0c0000⟩,
      ⟨1, 3, extendPacket4 0x2802020c⟩,
      ⟨1, 4, extendPacket4 0x1134⟩,
      ⟨1, 5, extendPacket4 0xd0c208a⟩,
      ⟨2, 3, extendPacket4 0x2040000⟩,
      ⟨2, 4, extendPacket4 0x2040000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_303
