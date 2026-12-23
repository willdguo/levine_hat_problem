import Levine.ChartWalshData.SignedPivot3_786Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x60072], 6, ![
    ⟨extendPacket1 0x710031, extendPacket1 0x3e415425⟩,
    ⟨extendPacket1 0x160054, extendPacket1 0x1e0a1208⟩,
    ⟨extendPacket1 0x680068, extendPacket1 0x14801480⟩,
    ⟨extendPacket1 0x400042, extendPacket1 0x6a640c02⟩,
    ⟨extendPacket1 0x500050, extendPacket1 0x6a706a70⟩,
    ⟨extendPacket1 0x600060, extendPacket1 0x6b006b00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6000d, extendPacket1 0x1a0007, extendPacket1 0x1212002d⟩,
      ⟨extendPacket1 0x90004, extendPacket1 0x1d0012, extendPacket1 0x2d00078⟩,
      ⟨extendPacket1 0x1f0009, extendPacket1 0x1f0015, extendPacket1 0x30030055⟩,
      ⟨extendPacket1 0x11000d, extendPacket1 0x210007, extendPacket1 0x41410000⟩,
      ⟨extendPacket1 0x18000d, extendPacket1 0x3c0007, extendPacket1 0x61800000⟩], [
      ⟨0, 1, extendPacket1 0x2257031d⟩,
      ⟨0, 2, extendPacket1 0x13c10000⟩,
      ⟨0, 3, extendPacket1 0x42030000⟩,
      ⟨0, 4, extendPacket1 0x31713f5⟩,
      ⟨0, 5, extendPacket1 0x25c30000⟩,
      ⟨1, 2, extendPacket1 0x3170318⟩,
      ⟨1, 3, extendPacket1 0x610000⟩,
      ⟨1, 4, extendPacket1 0x3410d9⟩,
      ⟨2, 3, extendPacket1 0x41200000⟩,
      ⟨2, 4, extendPacket1 0x340379⟩,
      ⟨2, 5, extendPacket1 0x7940000⟩,
      ⟨3, 4, extendPacket1 0x41410000⟩,
      ⟨3, 5, extendPacket1 0x3230000⟩,
      ⟨4, 5, extendPacket1 0x3230000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x160016, extendPacket1 0x2000a, extendPacket1 0x1e000a0a⟩,
      ⟨extendPacket1 0xf0012, extendPacket1 0x70018, extendPacket1 0x34802222⟩,
      ⟨extendPacket1 0x600005, extendPacket1 0x200023, extendPacket1 0x4b002828⟩,
      ⟨extendPacket1 0x80016, extendPacket1 0x24000a, extendPacket1 0x61800000⟩], [
      ⟨0, 1, extendPacket1 0x2cd40318⟩,
      ⟨0, 2, extendPacket1 0x10d60000⟩,
      ⟨0, 3, extendPacket1 0x46800000⟩,
      ⟨0, 4, extendPacket1 0x2fa8⟩,
      ⟨0, 5, extendPacket1 0x6e8204b2⟩,
      ⟨1, 2, extendPacket1 0x7940000⟩,
      ⟨1, 3, extendPacket1 0x7c10a0a⟩,
      ⟨1, 4, extendPacket1 0x2121⟩,
      ⟨1, 5, extendPacket1 0xa0a⟩,
      ⟨2, 3, extendPacket1 0x41410000⟩,
      ⟨2, 5, extendPacket1 0x7940000⟩,
      ⟨3, 4, extendPacket1 0x25a2⟩,
      ⟨3, 5, extendPacket1 0xe89⟩,
      ⟨4, 5, extendPacket1 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x67001b, extendPacket1 0x3000d, extendPacket1 0x4b4803⟩,
      ⟨extendPacket1 0x19001f, extendPacket1 0x5001f, extendPacket1 0x20c13003⟩,
      ⟨extendPacket1 0x1e0008, extendPacket1 0x260024, extendPacket1 0x208a7800⟩], [
      ⟨0, 1, extendPacket1 0x268b1391⟩,
      ⟨0, 2, extendPacket1 0x7c10000⟩,
      ⟨0, 3, extendPacket1 0x46804120⟩,
      ⟨0, 4, extendPacket1 0x2c81⟩,
      ⟨0, 5, extendPacket1 0x6482468a⟩,
      ⟨1, 2, extendPacket1 0x79e0000⟩,
      ⟨1, 3, extendPacket1 0x7c11a83⟩,
      ⟨1, 4, extendPacket1 0x3281⟩,
      ⟨1, 5, extendPacket1 0xa1a83⟩,
      ⟨2, 5, extendPacket1 0x4830000⟩,
      ⟨3, 4, extendPacket1 0x25a2⟩,
      ⟨3, 5, extendPacket1 0xe89⟩,
      ⟨4, 5, extendPacket1 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x590060, extendPacket1 0xd0020, extendPacket1 0x40a14b00⟩,
      ⟨extendPacket1 0x7000c, extendPacket1 0x230036, extendPacket1 0x41410348⟩,
      ⟨extendPacket1 0xe0017, extendPacket1 0x3e003b, extendPacket1 0x61800942⟩,
      ⟨extendPacket1 0x40001a, extendPacket1 0x8003c, extendPacket1 0x60601122⟩,
      ⟨extendPacket1 0x590031, extendPacket1 0xd0001, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x59004f, extendPacket1 0xd000f, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x268107af⟩,
      ⟨0, 2, extendPacket1 0x25c3140f⟩,
      ⟨0, 3, extendPacket1 0x483140f⟩,
      ⟨0, 4, extendPacket1 0x26e00ee8⟩,
      ⟨0, 5, extendPacket1 0x25c35198⟩,
      ⟨1, 2, extendPacket1 0x7940000⟩,
      ⟨1, 3, extendPacket1 0x7c1140a⟩,
      ⟨1, 4, extendPacket1 0x1089⟩,
      ⟨1, 5, extendPacket1 0xa0a⟩,
      ⟨2, 3, extendPacket1 0x61140a⟩,
      ⟨2, 4, extendPacket1 0x4830348⟩,
      ⟨2, 5, extendPacket1 0x7940000⟩,
      ⟨3, 4, extendPacket1 0x41410dc1⟩,
      ⟨3, 5, extendPacket1 0x3230000⟩,
      ⟨4, 5, extendPacket1 0x3230329⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x170059, extendPacket1 0x3b0005, extendPacket1 0x480340a1⟩,
      ⟨extendPacket1 0x3e0013, extendPacket1 0xe0029, extendPacket1 0x60063003⟩,
      ⟨extendPacket1 0x4f001e, extendPacket1 0xf002e, extendPacket1 0x5005208a⟩,
      ⟨extendPacket1 0x380001, extendPacket1 0x140031, extendPacket1 0x78005005⟩,
      ⟨extendPacket1 0x170065, extendPacket1 0x3b0003, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x3b96031d⟩,
      ⟨0, 2, extendPacket1 0xa5545a3⟩,
      ⟨0, 3, extendPacket1 0x3b960483⟩,
      ⟨0, 4, extendPacket1 0x3281708d⟩,
      ⟨0, 5, extendPacket1 0xe835606⟩,
      ⟨1, 2, extendPacket1 0x317079b⟩,
      ⟨1, 3, extendPacket1 0x4120140a⟩,
      ⟨1, 4, extendPacket1 0x3232121⟩,
      ⟨1, 5, extendPacket1 0x4831089⟩,
      ⟨2, 3, extendPacket1 0x41410483⟩,
      ⟨2, 4, extendPacket1 0x2208⟩,
      ⟨2, 5, extendPacket1 0x483⟩,
      ⟨3, 5, extendPacket1 0x42030000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x10027, extendPacket1 0x39000b, extendPacket1 0x14414209⟩,
      ⟨extendPacket1 0x310050, extendPacket1 0x90010, extendPacket1 0x50054830⟩,
      ⟨extendPacket1 0x560061, extendPacket1 0xa0011, extendPacket1 0x44442211⟩,
      ⟨extendPacket1 0x10038, extendPacket1 0x390014, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x10046, extendPacket1 0x39001a, extendPacket1 0x5028⟩], [
      ⟨0, 1, extendPacket1 0x7941089⟩,
      ⟨0, 2, extendPacket1 0x552a⟩,
      ⟨0, 3, extendPacket1 0x46b41d29⟩,
      ⟨0, 4, extendPacket1 0x14616913⟩,
      ⟨0, 5, extendPacket1 0x14550000⟩,
      ⟨1, 3, extendPacket1 0x46d51391⟩,
      ⟨1, 4, extendPacket1 0x329⟩,
      ⟨2, 3, extendPacket1 0x1d18⟩,
      ⟨2, 4, extendPacket1 0x2121⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 786 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786
