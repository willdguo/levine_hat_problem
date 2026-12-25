import Levine.ChartWalshData.SignedPivot4_3838Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3838 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3838 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3838 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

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

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xb60091], 7, ![
    ⟨extendPacket1 0x710022, extendPacket1 0x50016602⟩,
    ⟨extendPacket1 0x2200f4, extendPacket1 0x66022528⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0xe00071, extendPacket1 0x5d445001⟩,
    ⟨extendPacket1 0x900040, extendPacket1 0x58100524⟩,
    ⟨extendPacket1 0x540060, extendPacket1 0x7d480540⟩,
    ⟨extendPacket1 0xa00090, extendPacket1 0x58605810⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22002a, extendPacket1 0x20005, extendPacket1 0x66001980⟩,
      ⟨extendPacket1 0x80011, extendPacket1 0x40028, extendPacket1 0x7805500⟩,
      ⟨extendPacket1 0xe800ba, extendPacket1 0xc0045, extendPacket1 0x22444092⟩,
      ⟨extendPacket1 0xba0006, extendPacket1 0x160053, extendPacket1 0x40920c12⟩,
      ⟨extendPacket1 0x1002a, extendPacket1 0x190005, extendPacket1 0x550000⟩,
      ⟨extendPacket1 0x7002a, extendPacket1 0x230005, extendPacket1 0x3030000⟩], [
      ⟨0, 1, extendPacket1 0x40bf04e2⟩,
      ⟨0, 2, extendPacket1 0x30e1d03⟩,
      ⟨0, 3, extendPacket1 0x40bf0000⟩,
      ⟨0, 4, extendPacket1 0x40bf04e2⟩,
      ⟨0, 5, extendPacket1 0x40d34211⟩,
      ⟨0, 6, extendPacket1 0x4ccd⟩,
      ⟨1, 2, extendPacket1 0x6d8b0502⟩,
      ⟨1, 3, extendPacket1 0x60590502⟩,
      ⟨1, 4, extendPacket1 0xa3e0000⟩,
      ⟨1, 5, extendPacket1 0x40d30502⟩,
      ⟨1, 6, extendPacket1 0x890⟩,
      ⟨2, 3, extendPacket1 0xa3e5002⟩,
      ⟨2, 4, extendPacket1 0xbb20000⟩,
      ⟨2, 5, extendPacket1 0x3621213⟩,
      ⟨2, 6, extendPacket1 0x890⟩,
      ⟨3, 4, extendPacket1 0x95c0000⟩,
      ⟨4, 6, extendPacket1 0x890⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a0019, extendPacket1 0x6002c, extendPacket1 0x19800a41⟩,
      ⟨extendPacket1 0x700015, extendPacket1 0x18004a, extendPacket1 0x5500909⟩,
      ⟨extendPacket1 0xe000e, extendPacket1 0x3e0057, extendPacket1 0x21120198⟩,
      ⟨extendPacket1 0xa000f8, extendPacket1 0x400064, extendPacket1 0x186002d0⟩,
      ⟨extendPacket1 0x130019, extendPacket1 0x4b002c, extendPacket1 0x21210000⟩,
      ⟨extendPacket1 0x1b0019, extendPacket1 0x4f002c, extendPacket1 0x4830000⟩], [
      ⟨0, 1, extendPacket1 0x740607ac⟩,
      ⟨0, 2, extendPacket1 0x10bd0890⟩,
      ⟨0, 3, extendPacket1 0x1e0064c⟩,
      ⟨0, 4, extendPacket1 0x2468⟩,
      ⟨0, 6, extendPacket1 0x506e0edc⟩,
      ⟨1, 2, extendPacket1 0x240413df⟩,
      ⟨1, 3, extendPacket1 0x1e0145f⟩,
      ⟨1, 4, extendPacket1 0x2e3a2588⟩,
      ⟨1, 5, extendPacket1 0x20e60000⟩,
      ⟨1, 6, extendPacket1 0x64bb0d92⟩,
      ⟨2, 3, extendPacket1 0x1e01801⟩,
      ⟨2, 4, extendPacket1 0xa3e0890⟩,
      ⟨2, 5, extendPacket1 0x9301091⟩,
      ⟨2, 6, extendPacket1 0x8d01801⟩,
      ⟨3, 5, extendPacket1 0x115d⟩,
      ⟨3, 6, extendPacket1 0x1e01801⟩,
      ⟨4, 5, extendPacket1 0x8d00000⟩,
      ⟨4, 6, extendPacket1 0x890⟩,
      ⟨5, 6, extendPacket1 0x95c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x120008, extendPacket1 0x520004, extendPacket1 0x6600780⟩,
      ⟨extendPacket1 0x1a0013, extendPacket1 0x560019, extendPacket1 0x1e00303⟩,
      ⟨extendPacket1 0xf4001b, extendPacket1 0x60001d, extendPacket1 0x5280483⟩,
      ⟨extendPacket1 0x1c0008, extendPacket1 0x6c0004, extendPacket1 0x2a80000⟩], [
      ⟨0, 1, extendPacket1 0x660⟩,
      ⟨0, 2, extendPacket1 0x5782⟩,
      ⟨0, 3, extendPacket1 0x5280⟩,
      ⟨0, 4, extendPacket1 0x660⟩,
      ⟨1, 2, extendPacket1 0x7800660⟩,
      ⟨1, 3, extendPacket1 0x24680502⟩,
      ⟨1, 4, extendPacket1 0x60c0000⟩,
      ⟨1, 5, extendPacket1 0x6600000⟩,
      ⟨2, 3, extendPacket1 0xeb04093⟩,
      ⟨2, 4, extendPacket1 0x18c01e0⟩,
      ⟨2, 5, extendPacket1 0x18c0000⟩,
      ⟨2, 6, extendPacket1 0x95c0000⟩,
      ⟨3, 5, extendPacket1 0x208a0000⟩,
      ⟨3, 6, extendPacket1 0x9300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x90002, extendPacket1 0x1d0031, extendPacket1 0xa410066⟩,
      ⟨extendPacket1 0xf000a, extendPacket1 0x270035, extendPacket1 0x4b0066⟩,
      ⟨extendPacket1 0x60002, extendPacket1 0x3a0031, extendPacket1 0xa0a0000⟩], [
      ⟨0, 1, extendPacket1 0x40bf0000⟩,
      ⟨0, 2, extendPacket1 0x30e0502⟩,
      ⟨0, 3, extendPacket1 0x41330000⟩,
      ⟨0, 4, extendPacket1 0x48030000⟩,
      ⟨0, 5, extendPacket1 0x40bf0780⟩,
      ⟨1, 2, extendPacket1 0x30e0502⟩,
      ⟨1, 3, extendPacket1 0x633b0000⟩,
      ⟨1, 4, extendPacket1 0x48030000⟩,
      ⟨1, 5, extendPacket1 0x42510502⟩,
      ⟨2, 3, extendPacket1 0x3620000⟩,
      ⟨2, 4, extendPacket1 0x2c⟩,
      ⟨2, 5, extendPacket1 0x95c034e⟩,
      ⟨3, 5, extendPacket1 0x216a0000⟩,
      ⟨4, 5, extendPacket1 0x6c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x140017, extendPacket1 0x68007b, extendPacket1 0x2828004b⟩,
      ⟨extendPacket1 0x15001f, extendPacket1 0x71007f, extendPacket1 0x2828004b⟩], [
      ⟨0, 1, extendPacket1 0x22080780⟩,
      ⟨0, 2, extendPacket1 0x5a3c5002⟩,
      ⟨0, 3, extendPacket1 0x54cc⟩,
      ⟨0, 4, extendPacket1 0x50020000⟩,
      ⟨0, 5, extendPacket1 0x6c0780⟩,
      ⟨0, 6, extendPacket1 0x6c0000⟩,
      ⟨1, 2, extendPacket1 0x4d01034e⟩,
      ⟨1, 3, extendPacket1 0x7800502⟩,
      ⟨1, 4, extendPacket1 0x68890000⟩,
      ⟨1, 5, extendPacket1 0x502⟩,
      ⟨2, 3, extendPacket1 0x660415f⟩,
      ⟨2, 4, extendPacket1 0x18010000⟩,
      ⟨2, 5, extendPacket1 0x34e⟩,
      ⟨2, 6, extendPacket1 0x95c0000⟩,
      ⟨3, 5, extendPacket1 0x208a0000⟩,
      ⟨3, 6, extendPacket1 0x9300000⟩,
      ⟨4, 5, extendPacket1 0x6c0000⟩,
      ⟨4, 6, extendPacket1 0x6c0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1d0022, extendPacket1 0x750001, extendPacket1 0x52806600⟩,
      ⟨extendPacket1 0x5300f4, extendPacket1 0x30002, extendPacket1 0x30030528⟩,
      ⟨extendPacket1 0x79006c, extendPacket1 0x50046, extendPacket1 0x2a8002a8⟩,
      ⟨extendPacket1 0x5b00d6, extendPacket1 0x70003, extendPacket1 0x4803410a⟩,
      ⟨extendPacket1 0x1d00de, extendPacket1 0x750007, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x528061d5⟩,
      ⟨0, 2, extendPacket1 0x123f26c6⟩,
      ⟨0, 4, extendPacket1 0x50020000⟩,
      ⟨0, 5, extendPacket1 0x50020000⟩,
      ⟨0, 6, extendPacket1 0x5002064c⟩,
      ⟨1, 2, extendPacket1 0x28360660⟩,
      ⟨1, 6, extendPacket1 0x52e⟩,
      ⟨2, 4, extendPacket1 0x2820000⟩,
      ⟨2, 5, extendPacket1 0x2820000⟩,
      ⟨2, 6, extendPacket1 0x28201cc⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xe0001d, extendPacket1 0x8004e, extendPacket1 0x55004209⟩,
      ⟨extendPacket1 0x910004, extendPacket1 0x90062, extendPacket1 0x5056018⟩,
      ⟨extendPacket1 0xc2000c, extendPacket1 0xa0066, extendPacket1 0x18060618⟩,
      ⟨extendPacket1 0xb30085, extendPacket1 0xb000a, extendPacket1 0x48032409⟩], [
      ⟨0, 1, extendPacket1 0x46b30000⟩,
      ⟨0, 2, extendPacket1 0xa3e5500⟩,
      ⟨0, 3, extendPacket1 0x18c76c4⟩,
      ⟨0, 5, extendPacket1 0x6799⟩,
      ⟨0, 6, extendPacket1 0x2444⟩,
      ⟨1, 2, extendPacket1 0x11310000⟩,
      ⟨1, 3, extendPacket1 0x18c0000⟩,
      ⟨1, 6, extendPacket1 0x1cc⟩,
      ⟨2, 3, extendPacket1 0x1801⟩,
      ⟨2, 6, extendPacket1 0x115d⟩,
      ⟨3, 6, extendPacket1 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x9900fc, extendPacket1 0xd0006, extendPacket1 0x2855280⟩,
      ⟨extendPacket1 0xca0053, extendPacket1 0xe0009, extendPacket1 0x44443003⟩,
      ⟨extendPacket1 0xbb0079, extendPacket1 0xf000c, extendPacket1 0x14412a80⟩,
      ⟨extendPacket1 0xe9005b, extendPacket1 0x15000d, extendPacket1 0x52804803⟩], [
      ⟨0, 1, extendPacket1 0x44314211⟩,
      ⟨0, 2, extendPacket1 0x281a⟩,
      ⟨0, 3, extendPacket1 0x506e5280⟩,
      ⟨0, 4, extendPacket1 0x50020000⟩,
      ⟨1, 2, extendPacket1 0x11311091⟩,
      ⟨1, 3, extendPacket1 0x18c0000⟩,
      ⟨2, 3, extendPacket1 0x2821091⟩,
      ⟨2, 4, extendPacket1 0x2820000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb20096, extendPacket1 0x120013, extendPacket1 0x12120606⟩,
      ⟨extendPacket1 0xcb0048, extendPacket1 0x170014, extendPacket1 0x11115280⟩,
      ⟨extendPacket1 0x23009e, extendPacket1 0x1b0017, extendPacket1 0x3030186⟩,
      ⟨extendPacket1 0xb20031, extendPacket1 0x120018, extendPacket1 0x5500⟩], [
      ⟨0, 1, extendPacket1 0x50020780⟩,
      ⟨0, 2, extendPacket1 0x4b0d0282⟩,
      ⟨0, 3, extendPacket1 0x41330000⟩,
      ⟨0, 4, extendPacket1 0x58be0000⟩,
      ⟨1, 2, extendPacket1 0x5c3001e0⟩,
      ⟨1, 3, extendPacket1 0x46b30502⟩,
      ⟨1, 4, extendPacket1 0x4a810000⟩,
      ⟨2, 3, extendPacket1 0x5025002⟩,
      ⟨2, 4, extendPacket1 0x123f002c⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x5200a7, extendPacket1 0x1a000b, extendPacket1 0x60060303⟩,
      ⟨extendPacket1 0x5a00af, extendPacket1 0x1e000f, extendPacket1 0x18060483⟩,
      ⟨extendPacket1 0x5400bc, extendPacket1 0x200016, extendPacket1 0x78000780⟩], [
      ⟨0, 1, extendPacket1 0x660⟩,
      ⟨0, 2, extendPacket1 0x5782⟩,
      ⟨0, 3, extendPacket1 0x50025280⟩,
      ⟨0, 4, extendPacket1 0x660⟩,
      ⟨0, 5, extendPacket1 0x50020000⟩,
      ⟨1, 2, extendPacket1 0x14330660⟩,
      ⟨1, 3, extendPacket1 0x24680502⟩,
      ⟨1, 4, extendPacket1 0x68890000⟩,
      ⟨1, 5, extendPacket1 0x22640000⟩,
      ⟨2, 3, extendPacket1 0xc5e4093⟩,
      ⟨2, 4, extendPacket1 0x180101e0⟩,
      ⟨2, 5, extendPacket1 0xa520000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838
