import Levine.ChartWalshData.SignedPivot5_2850Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2850 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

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

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x1590165], 8, ![
    ⟨extendPacket2 0x1e20062, extendPacket2 0x61026702⟩,
    ⟨extendPacket2 0x740051, extendPacket2 0x79085401⟩,
    ⟨extendPacket2 0x1d10008, extendPacket2 0x52017f80⟩,
    ⟨extendPacket2 0x1400140, extendPacket2 0x5040504⟩,
    ⟨extendPacket2 0xd001f4, extendPacket2 0x3107f08⟩,
    ⟨extendPacket2 0x1c00150, extendPacket2 0x7400510⟩,
    ⟨extendPacket2 0x16000e0, extendPacket2 0x5200320⟩,
    ⟨extendPacket2 0x18801c0, extendPacket2 0x79800740⟩], [
    ⟨16, [
      ⟨extendPacket2 0xe3003b, extendPacket2 0x150007, extendPacket2 0x30034803⟩,
      ⟨extendPacket2 0x110122, extendPacket2 0x240009, extendPacket2 0x14416006⟩,
      ⟨extendPacket2 0x1f50111, extendPacket2 0x3e000a, extendPacket2 0x22445005⟩,
      ⟨extendPacket2 0x8201f4, extendPacket2 0x410010, extendPacket2 0x44227800⟩,
      ⟨extendPacket2 0x1f1003b, extendPacket2 0x4c0007, extendPacket2 0x42240000⟩], [
      ⟨0, 1, extendPacket2 0x217404df⟩,
      ⟨0, 2, extendPacket2 0x52534d22⟩,
      ⟨0, 3, extendPacket2 0x600164de⟩,
      ⟨0, 4, extendPacket2 0x3af6520⟩,
      ⟨0, 5, extendPacket2 0x25100000⟩,
      ⟨0, 6, extendPacket2 0x1fe0000⟩,
      ⟨1, 2, extendPacket2 0xc57⟩,
      ⟨1, 3, extendPacket2 0x46454dd⟩,
      ⟨1, 4, extendPacket2 0x13261456⟩,
      ⟨1, 5, extendPacket2 0x11770000⟩,
      ⟨1, 6, extendPacket2 0x15130000⟩,
      ⟨2, 3, extendPacket2 0x59a0000⟩,
      ⟨2, 4, extendPacket2 0x3af0976⟩,
      ⟨2, 5, extendPacket2 0x3af0000⟩,
      ⟨2, 6, extendPacket2 0x13260000⟩,
      ⟨3, 4, extendPacket2 0x4640000⟩,
      ⟨3, 5, extendPacket2 0x4640000⟩,
      ⟨3, 6, extendPacket2 0x4640000⟩,
      ⟨4, 5, extendPacket2 0x4640000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3300c6, extendPacket2 0x50031, extendPacket2 0x30031818⟩,
      ⟨extendPacket2 0x4700ac, extendPacket2 0x70034, extendPacket2 0x48030198⟩,
      ⟨extendPacket2 0xa20186, extendPacket2 0x90039, extendPacket2 0x60061818⟩,
      ⟨extendPacket2 0x6018e, extendPacket2 0x1b003d, extendPacket2 0x18060198⟩], [
      ⟨0, 1, extendPacket2 0x41750000⟩,
      ⟨0, 2, extendPacket2 0x62500888⟩,
      ⟨0, 3, extendPacket2 0x60010521⟩,
      ⟨0, 4, extendPacket2 0x3af0888⟩,
      ⟨0, 5, extendPacket2 0x4454⟩,
      ⟨1, 2, extendPacket2 0x18010000⟩,
      ⟨1, 3, extendPacket2 0x97615a8⟩,
      ⟨1, 4, extendPacket2 0x18010000⟩,
      ⟨1, 5, extendPacket2 0x45aa⟩,
      ⟨2, 3, extendPacket2 0x12d80888⟩,
      ⟨3, 4, extendPacket2 0x3af0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x220082, extendPacket2 0x210041, extendPacket2 0x24424422⟩,
      ⟨extendPacket2 0x18700d3, extendPacket2 0x270043, extendPacket2 0x4b3003⟩,
      ⟨extendPacket2 0xc101f1, extendPacket2 0x34004a, extendPacket2 0x44115005⟩,
      ⟨extendPacket2 0x2401f9, extendPacket2 0x3a004e, extendPacket2 0x60182424⟩], [
      ⟨0, 1, extendPacket2 0x208a5523⟩,
      ⟨0, 2, extendPacket2 0x3af2455⟩,
      ⟨0, 3, extendPacket2 0x45116520⟩,
      ⟨0, 4, extendPacket2 0x23250000⟩,
      ⟨0, 6, extendPacket2 0x521⟩,
      ⟨1, 2, extendPacket2 0x408b0000⟩,
      ⟨1, 3, extendPacket2 0x208a1089⟩,
      ⟨1, 4, extendPacket2 0x12d80000⟩,
      ⟨1, 5, extendPacket2 0x2510000⟩,
      ⟨1, 6, extendPacket2 0x1fe⟩,
      ⟨2, 3, extendPacket2 0x59a0314⟩,
      ⟨2, 4, extendPacket2 0x11770000⟩,
      ⟨2, 5, extendPacket2 0x1fe0000⟩,
      ⟨2, 6, extendPacket2 0x521⟩,
      ⟨3, 4, extendPacket2 0x59a0000⟩,
      ⟨3, 6, extendPacket2 0x2ea⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1300ce, extendPacket2 0x4d0035, extendPacket2 0x2222208a⟩,
      ⟨extendPacket2 0x1850145, extendPacket2 0x4e0052, extendPacket2 0x2d2828⟩,
      ⟨extendPacket2 0x15011c, extendPacket2 0x560054, extendPacket2 0x240902a8⟩,
      ⟨extendPacket2 0x20036, extendPacket2 0x690059, extendPacket2 0x6060a0a⟩], [
      ⟨0, 1, extendPacket2 0x600134dc⟩,
      ⟨0, 2, extendPacket2 0x42da3b9f⟩,
      ⟨0, 3, extendPacket2 0x46445aa⟩,
      ⟨0, 4, extendPacket2 0x23250000⟩,
      ⟨0, 5, extendPacket2 0x59a208a⟩,
      ⟨0, 6, extendPacket2 0x464208a⟩,
      ⟨1, 2, extendPacket2 0x43240976⟩,
      ⟨1, 3, extendPacket2 0x31fd45aa⟩,
      ⟨1, 4, extendPacket2 0x108901fe⟩,
      ⟨1, 5, extendPacket2 0x13260000⟩,
      ⟨1, 6, extendPacket2 0x46401fe⟩,
      ⟨2, 3, extendPacket2 0x14ed0a62⟩,
      ⟨2, 4, extendPacket2 0x10890000⟩,
      ⟨2, 5, extendPacket2 0x132602ea⟩,
      ⟨2, 6, extendPacket2 0x1fe⟩,
      ⟨3, 4, extendPacket2 0x7cb02ea⟩,
      ⟨3, 5, extendPacket2 0x6350000⟩,
      ⟨3, 6, extendPacket2 0x7cb⟩,
      ⟨4, 5, extendPacket2 0x2ea⟩,
      ⟨4, 6, extendPacket2 0x4df⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1010041, extendPacket2 0x14002a, extendPacket2 0x11114411⟩,
      ⟨extendPacket2 0x410023, extendPacket2 0x1c002b, extendPacket2 0x14142211⟩,
      ⟨extendPacket2 0x350018, extendPacket2 0x1e002c, extendPacket2 0x5056600⟩], [
      ⟨0, 1, extendPacket2 0x41756315⟩,
      ⟨0, 2, extendPacket2 0x43246634⟩,
      ⟨0, 3, extendPacket2 0x25100000⟩,
      ⟨0, 5, extendPacket2 0x6354454⟩,
      ⟨1, 2, extendPacket2 0x41750000⟩,
      ⟨1, 3, extendPacket2 0x34670000⟩,
      ⟨1, 5, extendPacket2 0x45aa⟩,
      ⟨2, 3, extendPacket2 0x2510000⟩,
      ⟨3, 4, extendPacket2 0x2510000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f30005, extendPacket2 0x25005a, extendPacket2 0x30032121⟩,
      ⟨extendPacket2 0xc5003e, extendPacket2 0x46005d, extendPacket2 0x2409210c⟩,
      ⟨extendPacket2 0x26000d, extendPacket2 0x53005e, extendPacket2 0x140a002d⟩], [
      ⟨0, 1, extendPacket2 0x208a34dc⟩,
      ⟨0, 2, extendPacket2 0x3af3c54⟩,
      ⟨0, 3, extendPacket2 0x25100314⟩,
      ⟨0, 4, extendPacket2 0x3af0888⟩,
      ⟨0, 5, extendPacket2 0x208a0000⟩,
      ⟨0, 6, extendPacket2 0x208a0000⟩,
      ⟨1, 2, extendPacket2 0x10890521⟩,
      ⟨1, 3, extendPacket2 0x300301fe⟩,
      ⟨1, 4, extendPacket2 0x108901fe⟩,
      ⟨2, 3, extendPacket2 0x17420000⟩,
      ⟨2, 5, extendPacket2 0x10890000⟩,
      ⟨2, 6, extendPacket2 0x10890521⟩,
      ⟨3, 4, extendPacket2 0x7cb0000⟩,
      ⟨3, 6, extendPacket2 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1510183, extendPacket2 0x2c0063, extendPacket2 0x50053003⟩,
      ⟨extendPacket2 0x181018b, extendPacket2 0x3c0067, extendPacket2 0x50054803⟩,
      ⟨extendPacket2 0x1510044, extendPacket2 0x2c0070, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x7088⟩,
      ⟨0, 2, extendPacket2 0x4d22⟩,
      ⟨0, 3, extendPacket2 0x25100000⟩,
      ⟨0, 4, extendPacket2 0x43246520⟩,
      ⟨0, 5, extendPacket2 0x6350000⟩,
      ⟨1, 2, extendPacket2 0xc57⟩,
      ⟨1, 3, extendPacket2 0x30030000⟩,
      ⟨1, 4, extendPacket2 0x1456⟩,
      ⟨2, 3, extendPacket2 0x12d80000⟩,
      ⟨2, 4, extendPacket2 0x10890976⟩,
      ⟨3, 4, extendPacket2 0x3af0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc70033, extendPacket2 0x2f0003, extendPacket2 0x4b3300⟩,
      ⟨extendPacket2 0x170008, extendPacket2 0x3f0004, extendPacket2 0x4b3300⟩], [
      ⟨0, 1, extendPacket2 0x37c8⟩,
      ⟨0, 2, extendPacket2 0x2741⟩,
      ⟨0, 3, extendPacket2 0x25100000⟩,
      ⟨0, 4, extendPacket2 0x3af0000⟩,
      ⟨0, 5, extendPacket2 0x6350000⟩,
      ⟨1, 2, extendPacket2 0x1456⟩,
      ⟨1, 3, extendPacket2 0x30030000⟩,
      ⟨1, 4, extendPacket2 0x10890000⟩,
      ⟨2, 3, extendPacket2 0x12d80000⟩,
      ⟨2, 4, extendPacket2 0x10890000⟩,
      ⟨3, 4, extendPacket2 0x7cb0000⟩,
      ⟨4, 5, extendPacket2 0x4640000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1830049, extendPacket2 0x55002e, extendPacket2 0x330891⟩,
      ⟨extendPacket2 0x1f7002b, extendPacket2 0x57002f, extendPacket2 0x330891⟩], [
      ⟨0, 1, extendPacket2 0x11770521⟩,
      ⟨0, 2, extendPacket2 0x12d80888⟩,
      ⟨0, 3, extendPacket2 0x25100000⟩,
      ⟨0, 5, extendPacket2 0x6354454⟩,
      ⟨1, 2, extendPacket2 0x2510000⟩,
      ⟨1, 3, extendPacket2 0x25100000⟩,
      ⟨1, 4, extendPacket2 0x2510000⟩,
      ⟨1, 5, extendPacket2 0x45aa⟩,
      ⟨1, 6, extendPacket2 0x4640000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2850
