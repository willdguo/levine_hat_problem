import Levine.ChartWalshData.SignedPivot3_496Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot3_496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x450003], 6, ![
    ⟨extendPacket2 0x320073, extendPacket2 0x67320403⟩,
    ⟨extendPacket2 0x410054, extendPacket2 0x63314e08⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x100060, extendPacket2 0x143724⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x1400140⟩,
    ⟨extendPacket2 0x540070, extendPacket2 0x4e083730⟩], [
    ⟨16, [
      ⟨extendPacket2 0x410027, extendPacket2 0x20003, extendPacket2 0x22110a0a⟩,
      ⟨extendPacket2 0x80008, extendPacket2 0x40004, extendPacket2 0x55002a80⟩,
      ⟨extendPacket2 0x22002f, extendPacket2 0x90007, extendPacket2 0x24240483⟩,
      ⟨extendPacket2 0x120013, extendPacket2 0x110009, extendPacket2 0x42422121⟩,
      ⟨extendPacket2 0x1a0047, extendPacket2 0x15000b, extendPacket2 0x11220528⟩,
      ⟨extendPacket2 0x430027, extendPacket2 0x1b0003, extendPacket2 0x550000⟩], [
      ⟨0, 1, extendPacket2 0x26950c15⟩,
      ⟨0, 2, extendPacket2 0x557623df⟩,
      ⟨0, 3, extendPacket2 0x25e90549⟩,
      ⟨0, 4, extendPacket2 0x40a80000⟩,
      ⟨1, 2, extendPacket2 0x55e0dc1⟩,
      ⟨1, 3, extendPacket2 0x1702a8⟩,
      ⟨1, 4, extendPacket2 0x1c30000⟩,
      ⟨2, 3, extendPacket2 0x2208⟩,
      ⟨2, 4, extendPacket2 0x120b0000⟩,
      ⟨3, 4, extendPacket2 0x1d40000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x49001b, extendPacket2 0x6000d, extendPacket2 0x8914422⟩,
      ⟨extendPacket2 0x2a004f, extendPacket2 0xd000f, extendPacket2 0x8a202a8⟩,
      ⟨extendPacket2 0x20007, extendPacket2 0x190013, extendPacket2 0x660a0a⟩,
      ⟨extendPacket2 0x4b0028, extendPacket2 0x1f0014, extendPacket2 0x554c80⟩], [
      ⟨0, 1, extendPacket2 0x49d4e02⟩,
      ⟨0, 2, extendPacket2 0x8ab07d6⟩,
      ⟨0, 3, extendPacket2 0x54a⟩,
      ⟨0, 4, extendPacket2 0x2bf049e⟩,
      ⟨1, 2, extendPacket2 0xdd60e89⟩,
      ⟨1, 3, extendPacket2 0x174aa8⟩,
      ⟨1, 4, extendPacket2 0x1c34088⟩,
      ⟨2, 3, extendPacket2 0x89f0888⟩,
      ⟨2, 4, extendPacket2 0x348029c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x180040, extendPacket2 0xc0018, extendPacket2 0x61802424⟩,
      ⟨extendPacket2 0xa0014, extendPacket2 0x1d001a, extendPacket2 0x8a22828⟩,
      ⟨extendPacket2 0x150048, extendPacket2 0x22001c, extendPacket2 0x21210924⟩,
      ⟨extendPacket2 0x27001c, extendPacket2 0x23001e, extendPacket2 0x48030528⟩], [
      ⟨0, 1, extendPacket2 0x602b0000⟩,
      ⟨0, 2, extendPacket2 0x62b70000⟩,
      ⟨0, 3, extendPacket2 0x602b0000⟩,
      ⟨0, 4, extendPacket2 0x230000⟩,
      ⟨0, 5, extendPacket2 0x63630000⟩,
      ⟨1, 2, extendPacket2 0x95c2e1d⟩,
      ⟨1, 3, extendPacket2 0xbc0⟩,
      ⟨2, 3, extendPacket2 0x94b0a14⟩,
      ⟨2, 4, extendPacket2 0x8880000⟩,
      ⟨2, 5, extendPacket2 0xa030000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x28000f, extendPacket2 0x140017, extendPacket2 0x34800483⟩,
      ⟨extendPacket2 0x2f000b, extendPacket2 0x270025, extendPacket2 0x34800483⟩], [
      ⟨0, 1, extendPacket2 0x21400003⟩,
      ⟨0, 2, extendPacket2 0x19dc0000⟩,
      ⟨0, 4, extendPacket2 0x24090003⟩,
      ⟨0, 5, extendPacket2 0x2c810003⟩,
      ⟨1, 2, extendPacket2 0x15de01d4⟩,
      ⟨1, 3, extendPacket2 0xbc0⟩,
      ⟨1, 4, extendPacket2 0x601⟩,
      ⟨1, 5, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0xa20⟩,
      ⟨2, 4, extendPacket2 0x1080029c⟩,
      ⟨2, 5, extendPacket2 0x108002a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_496
