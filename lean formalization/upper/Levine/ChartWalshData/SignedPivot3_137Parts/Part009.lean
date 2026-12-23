import Levine.ChartWalshData.SignedPivot3_137Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x240023], 6, ![
    ⟨extendPacket5 0x510031, extendPacket5 0x44615521⟩,
    ⟨extendPacket5 0x120044, extendPacket5 0x66626948⟩,
    ⟨extendPacket5 0x80008, extendPacket5 0x7f807f80⟩,
    ⟨extendPacket5 0x100010, extendPacket5 0x40004⟩,
    ⟨extendPacket5 0x240072, extendPacket5 0x78087722⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x11301130⟩], [
    ⟨16, [
      ⟨extendPacket5 0x8001f, extendPacket5 0x4001f, extendPacket5 0x34800483⟩,
      ⟨extendPacket5 0x1a000c, extendPacket5 0x60026, extendPacket5 0x10c20780⟩,
      ⟨extendPacket5 0x190013, extendPacket5 0x250039, extendPacket5 0x20c10303⟩,
      ⟨extendPacket5 0xb001f, extendPacket5 0x27001f, extendPacket5 0x4830000⟩], [
      ⟨0, 1, extendPacket5 0x224b0da3⟩,
      ⟨0, 2, extendPacket5 0x6320b91⟩,
      ⟨0, 3, extendPacket5 0x518⟩,
      ⟨0, 4, extendPacket5 0x518⟩,
      ⟨0, 5, extendPacket5 0x4c00483⟩,
      ⟨1, 2, extendPacket5 0x14280601⟩,
      ⟨1, 4, extendPacket5 0x33⟩,
      ⟨1, 5, extendPacket5 0x208a0000⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 4, extendPacket5 0x282⟩,
      ⟨2, 5, extendPacket5 0x282⟩,
      ⟨4, 5, extendPacket5 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x20008, extendPacket5 0xa0004, extendPacket5 0x24424b00⟩,
      ⟨extendPacket5 0x180007, extendPacket5 0xc0013, extendPacket5 0x33004b00⟩,
      ⟨extendPacket5 0x10008, extendPacket5 0x290004, extendPacket5 0x14410000⟩,
      ⟨extendPacket5 0x130008, extendPacket5 0x2b0004, extendPacket5 0x3030000⟩], [
      ⟨0, 1, extendPacket5 0x4345a0⟩,
      ⟨0, 2, extendPacket5 0x173a4b1a⟩,
      ⟨0, 4, extendPacket5 0x4110⟩,
      ⟨0, 5, extendPacket5 0x4c00000⟩,
      ⟨1, 2, extendPacket5 0x27280f12⟩,
      ⟨1, 4, extendPacket5 0x920⟩,
      ⟨1, 5, extendPacket5 0x2820000⟩,
      ⟨2, 4, extendPacket5 0x319⟩,
      ⟨2, 5, extendPacket5 0x11080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa0018, extendPacket5 0xe000c, extendPacket5 0x9423480⟩,
      ⟨extendPacket5 0x2c000f, extendPacket5 0x140017, extendPacket5 0x7803480⟩,
      ⟨extendPacket5 0x90018, extendPacket5 0x2d000c, extendPacket5 0xa410000⟩,
      ⟨extendPacket5 0x1b0018, extendPacket5 0x2f000c, extendPacket5 0x4830000⟩], [
      ⟨0, 1, extendPacket5 0x433182⟩,
      ⟨0, 2, extendPacket5 0xeba01a8⟩,
      ⟨0, 3, extendPacket5 0x4b01410⟩,
      ⟨0, 4, extendPacket5 0x4b01410⟩,
      ⟨0, 5, extendPacket5 0x4c00000⟩,
      ⟨1, 2, extendPacket5 0xda80483⟩,
      ⟨1, 3, extendPacket5 0x2b12111⟩,
      ⟨1, 4, extendPacket5 0x2b12111⟩,
      ⟨1, 5, extendPacket5 0x2820000⟩,
      ⟨2, 3, extendPacket5 0x190019b⟩,
      ⟨2, 4, extendPacket5 0x19001a8⟩,
      ⟨2, 5, extendPacket5 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x120017, extendPacket5 0x2001b, extendPacket5 0x42420303⟩,
      ⟨extendPacket5 0x110003, extendPacket5 0x210031, extendPacket5 0x41410303⟩,
      ⟨extendPacket5 0x30017, extendPacket5 0x23001b, extendPacket5 0x3030000⟩], [
      ⟨0, 1, extendPacket5 0x444b0483⟩,
      ⟨0, 2, extendPacket5 0x6320000⟩,
      ⟨0, 3, extendPacket5 0x33⟩,
      ⟨0, 5, extendPacket5 0x40c8408b⟩,
      ⟨1, 2, extendPacket5 0x5200601⟩,
      ⟨1, 4, extendPacket5 0x33⟩,
      ⟨1, 5, extendPacket5 0x2824123⟩,
      ⟨2, 3, extendPacket5 0x319⟩,
      ⟨3, 4, extendPacket5 0x33⟩,
      ⟨4, 5, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x240004, extendPacket5 0x100022, extendPacket5 0x78005028⟩,
      ⟨extendPacket5 0x4b001c, extendPacket5 0x7002e, extendPacket5 0x4c800528⟩,
      ⟨extendPacket5 0x360031, extendPacket5 0x120001, extendPacket5 0x140a5500⟩,
      ⟨extendPacket5 0x3e0004, extendPacket5 0x160022, extendPacket5 0x208a0000⟩], [
      ⟨0, 1, extendPacket5 0x44085890⟩,
      ⟨0, 2, extendPacket5 0x40b80c38⟩,
      ⟨0, 3, extendPacket5 0x4b0⟩,
      ⟨0, 4, extendPacket5 0x4c800000⟩,
      ⟨0, 5, extendPacket5 0x5500⟩,
      ⟨1, 2, extendPacket5 0x3c2a0518⟩,
      ⟨1, 3, extendPacket5 0x19b⟩,
      ⟨2, 4, extendPacket5 0x8880000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 137 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137
