import Levine.ChartWalshData.SignedPivot3_834Parts.Group013


namespace Levine.ChartWalshPrice.SignedPivot3_834

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 834 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x90006], 6, ![
    ⟨extendPacket0 0x520071, extendPacket0 0x6f125f01⟩,
    ⟨extendPacket0 0x440016, extendPacket0 0x71181e0a⟩,
    ⟨extendPacket0 0x790008, extendPacket0 0x20817f80⟩,
    ⟨extendPacket0 0x100010, extendPacket0 0x140014⟩,
    ⟨extendPacket0 0x200020, extendPacket0 0x3200320⟩,
    ⟨extendPacket0 0x600060, extendPacket0 0xa400a40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x60016, extendPacket0 0xb0002, extendPacket0 0x1e0a0a⟩,
      ⟨extendPacket0 0x690008, extendPacket0 0xc0004, extendPacket0 0x20942a80⟩,
      ⟨extendPacket0 0x190019, extendPacket0 0x240025, extendPacket0 0x20c120c1⟩,
      ⟨extendPacket0 0xf000f, extendPacket0 0x270027, extendPacket0 0x4b004b⟩], [
      ⟨0, 1, extendPacket0 0x21210b8b⟩,
      ⟨0, 2, extendPacket0 0x200b2aa0⟩,
      ⟨0, 3, extendPacket0 0x1e0000⟩,
      ⟨0, 4, extendPacket0 0xb140c40⟩,
      ⟨0, 5, extendPacket0 0x3560522⟩,
      ⟨1, 2, extendPacket0 0x200b000a⟩,
      ⟨1, 3, extendPacket0 0x1e0000⟩,
      ⟨1, 4, extendPacket0 0x35607c1⟩,
      ⟨1, 5, extendPacket0 0x27c066a⟩,
      ⟨2, 3, extendPacket0 0x20940000⟩,
      ⟨2, 5, extendPacket0 0x208a2080⟩,
      ⟨4, 5, extendPacket0 0xb0a0b81⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb001e, extendPacket0 0x150006, extendPacket0 0x33208a⟩,
      ⟨extendPacket0 0xd0069, extendPacket0 0x1e000d, extendPacket0 0x2d2094⟩,
      ⟨extendPacket0 0x90009, extendPacket0 0x2c002d, extendPacket0 0x550055⟩,
      ⟨extendPacket0 0x1f001f, extendPacket0 0x2f002f, extendPacket0 0x4b004b⟩], [
      ⟨0, 1, extendPacket0 0x1e01ab⟩,
      ⟨0, 2, extendPacket0 0x2080⟩,
      ⟨0, 3, extendPacket0 0x200b0000⟩,
      ⟨0, 4, extendPacket0 0xa3e0c40⟩,
      ⟨0, 5, extendPacket0 0x3560522⟩,
      ⟨1, 2, extendPacket0 0x2080⟩,
      ⟨1, 3, extendPacket0 0x134000a⟩,
      ⟨1, 4, extendPacket0 0x27c07c1⟩,
      ⟨1, 5, extendPacket0 0x27c066a⟩,
      ⟨2, 3, extendPacket0 0x200b2080⟩,
      ⟨3, 4, extendPacket0 0x1340000⟩,
      ⟨3, 5, extendPacket0 0x1e0014⟩,
      ⟨4, 5, extendPacket0 0xb0a0b81⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x160067, extendPacket0 0x30003, extendPacket0 0xa0a410a⟩,
      ⟨extendPacket0 0x1d0011, extendPacket0 0x160021, extendPacket0 0x50284141⟩,
      ⟨extendPacket0 0x120007, extendPacket0 0x310023, extendPacket0 0x4242004b⟩,
      ⟨extendPacket0 0x40067, extendPacket0 0x320003, extendPacket0 0x18600000⟩], [
      ⟨0, 1, extendPacket0 0x400a4081⟩,
      ⟨0, 2, extendPacket0 0x41200000⟩,
      ⟨0, 4, extendPacket0 0x1e0c40⟩,
      ⟨0, 5, extendPacket0 0x48564402⟩,
      ⟨1, 2, extendPacket0 0x10080000⟩,
      ⟨1, 4, extendPacket0 0x1e07c1⟩,
      ⟨1, 5, extendPacket0 0x1274066a⟩,
      ⟨2, 4, extendPacket0 0x12a0000⟩,
      ⟨4, 5, extendPacket0 0xa200b81⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x20006, extendPacket0 0x39000a, extendPacket0 0x6060001e⟩,
      ⟨extendPacket0 0x140001, extendPacket0 0x3a0029, extendPacket0 0x60600055⟩,
      ⟨extendPacket0 0x20017, extendPacket0 0x39002b, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x600101ab⟩,
      ⟨0, 3, extendPacket0 0x14⟩,
      ⟨0, 4, extendPacket0 0xa200c40⟩,
      ⟨0, 5, extendPacket0 0x3480522⟩,
      ⟨1, 3, extendPacket0 0x14⟩,
      ⟨1, 4, extendPacket0 0x26207c1⟩,
      ⟨1, 5, extendPacket0 0x262066a⟩,
      ⟨3, 5, extendPacket0 0x14⟩,
      ⟨4, 5, extendPacket0 0xb0a0b81⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_834
