import Levine.ChartWalshData.SignedPivot4_2317Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2317 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2317 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2317 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x3f0038], 7, ![
    ⟨extendPacket1 0xd10019, extendPacket1 0x34412ac1⟩,
    ⟨extendPacket1 0x4a0082, extendPacket1 0x18c20642⟩,
    ⟨extendPacket1 0x94005c, extendPacket1 0x184806c8⟩,
    ⟨extendPacket1 0xe800e8, extendPacket1 0x1ec41ec4⟩,
    ⟨extendPacket1 0x300030, extendPacket1 0x500050⟩,
    ⟨extendPacket1 0x680068, extendPacket1 0x7ee07ee0⟩,
    ⟨extendPacket1 0xc000c0, extendPacket1 0x61006100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4a0019, extendPacket1 0x20001, extendPacket1 0x10c220c1⟩,
      ⟨extendPacket1 0x3f005c, extendPacket1 0x170004, extendPacket1 0x300304c8⟩,
      ⟨extendPacket1 0x22002f, extendPacket1 0x22000f, extendPacket1 0x66002409⟩,
      ⟨extendPacket1 0x110019, extendPacket1 0x410001, extendPacket1 0x41410000⟩,
      ⟨extendPacket1 0x280019, extendPacket1 0x480001, extendPacket1 0x7800000⟩], [
      ⟨0, 1, extendPacket1 0xc0b25dd⟩,
      ⟨0, 2, extendPacket1 0x3d0529a9⟩,
      ⟨0, 3, extendPacket1 0x25a22121⟩,
      ⟨0, 4, extendPacket1 0x21210000⟩,
      ⟨0, 5, extendPacket1 0x45dc0000⟩,
      ⟨0, 6, extendPacket1 0x257b0000⟩,
      ⟨1, 2, extendPacket1 0xa600ad⟩,
      ⟨1, 3, extendPacket1 0xd90451⟩,
      ⟨1, 4, extendPacket1 0x102f0000⟩,
      ⟨1, 5, extendPacket1 0x43040000⟩,
      ⟨1, 6, extendPacket1 0xd90000⟩,
      ⟨2, 3, extendPacket1 0x483085a⟩,
      ⟨3, 5, extendPacket1 0x25b0000⟩,
      ⟨3, 6, extendPacket1 0x237a0000⟩,
      ⟨5, 6, extendPacket1 0x60010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xd10045, extendPacket1 0x10005, extendPacket1 0x14412409⟩,
      ⟨extendPacket1 0x450029, extendPacket1 0x50011, extendPacket1 0x24092211⟩,
      ⟨extendPacket1 0xf0006, extendPacket1 0x7001e, extendPacket1 0x30480618⟩], [
      ⟨0, 1, extendPacket1 0x392006ac⟩,
      ⟨0, 2, extendPacket1 0x18012b2b⟩,
      ⟨0, 3, extendPacket1 0x250⟩,
      ⟨0, 4, extendPacket1 0x21f3⟩,
      ⟨1, 2, extendPacket1 0xd900ad⟩,
      ⟨1, 3, extendPacket1 0x451⟩,
      ⟨1, 4, extendPacket1 0x451⟩,
      ⟨2, 3, extendPacket1 0x483085a⟩,
      ⟨2, 4, extendPacket1 0x7f⟩,
      ⟨3, 4, extendPacket1 0xd2⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x39002d, extendPacket1 0x90025, extendPacket1 0x2a804209⟩,
      ⟨extendPacket1 0x36001e, extendPacket1 0xe0046, extendPacket1 0xa0a410a⟩,
      ⟨extendPacket1 0x1e0007, extendPacket1 0x460047, extendPacket1 0x208a0303⟩], [
      ⟨0, 1, extendPacket1 0x2970022f⟩,
      ⟨0, 2, extendPacket1 0x2504085a⟩,
      ⟨0, 3, extendPacket1 0x237a0000⟩,
      ⟨0, 5, extendPacket1 0x41866251⟩,
      ⟨0, 6, extendPacket1 0x607e2371⟩,
      ⟨1, 2, extendPacket1 0x85100ad⟩,
      ⟨1, 3, extendPacket1 0x2820000⟩,
      ⟨1, 5, extendPacket1 0x418d⟩,
      ⟨1, 6, extendPacket1 0xa60000⟩,
      ⟨2, 3, extendPacket1 0x6d80000⟩,
      ⟨2, 5, extendPacket1 0x85a⟩,
      ⟨2, 6, extendPacket1 0x7f007f⟩,
      ⟨5, 6, extendPacket1 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6006a, extendPacket1 0x1e000a, extendPacket1 0xa0a1806⟩,
      ⟨extendPacket1 0x2d0036, extendPacket1 0x25000e, extendPacket1 0x42091806⟩,
      ⟨extendPacket1 0x27006a, extendPacket1 0x4f000a, extendPacket1 0x48030000⟩], [
      ⟨0, 1, extendPacket1 0x8f704fc⟩,
      ⟨0, 2, extendPacket1 0x45a0c74⟩,
      ⟨0, 3, extendPacket1 0x23a30000⟩,
      ⟨0, 5, extendPacket1 0x60010000⟩,
      ⟨0, 6, extendPacket1 0x60010000⟩,
      ⟨1, 2, extendPacket1 0xd900d2⟩,
      ⟨1, 4, extendPacket1 0xa60000⟩,
      ⟨1, 5, extendPacket1 0x43040000⟩,
      ⟨1, 6, extendPacket1 0x82e0000⟩,
      ⟨2, 3, extendPacket1 0x45a1024⟩,
      ⟨2, 4, extendPacket1 0x82e0000⟩,
      ⟨2, 5, extendPacket1 0xd90000⟩,
      ⟨3, 4, extendPacket1 0x2820000⟩,
      ⟨3, 5, extendPacket1 0x625a0000⟩,
      ⟨5, 6, extendPacket1 0x60010000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317
