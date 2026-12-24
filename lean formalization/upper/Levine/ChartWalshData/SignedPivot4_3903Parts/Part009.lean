import Levine.ChartWalshData.SignedPivot4_3903Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3903 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 3903 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0x350034], 7, ![
    ⟨extendPacket5 0x4200b1, extendPacket5 0x60624c21⟩,
    ⟨extendPacket5 0xd10042, extendPacket5 0x4a416062⟩,
    ⟨extendPacket5 0xc800c8, extendPacket5 0x60806080⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x6040604⟩,
    ⟨extendPacket5 0x300030, extendPacket5 0x700070⟩,
    ⟨extendPacket5 0x540054, extendPacket5 0x7e687e68⟩,
    ⟨extendPacket5 0xc000c0, extendPacket5 0x1f001f00⟩], [
    ⟨16, [
      ⟨extendPacket5 0x4200b1, extendPacket5 0x10001, extendPacket5 0x60600c21⟩,
      ⟨extendPacket5 0xd10042, extendPacket5 0x20002, extendPacket5 0xa416060⟩,
      ⟨extendPacket5 0x20002, extendPacket5 0x9000a, extendPacket5 0x22222442⟩,
      ⟨extendPacket5 0x1b000b, extendPacket5 0xf0017, extendPacket5 0x48034803⟩], [
      ⟨0, 1, extendPacket5 0x2aef2cef⟩,
      ⟨0, 2, extendPacket5 0x5b6933⟩,
      ⟨0, 3, extendPacket5 0x6060063a⟩,
      ⟨0, 4, extendPacket5 0x909⟩,
      ⟨0, 5, extendPacket5 0x356⟩,
      ⟨1, 2, extendPacket5 0x6953003b⟩,
      ⟨1, 3, extendPacket5 0xf5320eb⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨1, 5, extendPacket5 0x5360000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x190009, extendPacket5 0x6001d, extendPacket5 0x20c12244⟩,
      ⟨extendPacket5 0x160016, extendPacket5 0x210022, extendPacket5 0x140a0a0a⟩,
      ⟨extendPacket5 0xf0014, extendPacket5 0x270028, extendPacket5 0x4833048⟩,
      ⟨extendPacket5 0x140056, extendPacket5 0x28002a, extendPacket5 0x30481806⟩], [
      ⟨0, 1, extendPacket5 0x408b40b0⟩,
      ⟨0, 2, extendPacket5 0x40ea603a⟩,
      ⟨0, 3, extendPacket5 0x20d10a3e⟩,
      ⟨0, 4, extendPacket5 0x40ea⟩,
      ⟨0, 5, extendPacket5 0x11080000⟩,
      ⟨1, 2, extendPacket5 0x630c6060⟩,
      ⟨1, 3, extendPacket5 0x337⟩,
      ⟨1, 4, extendPacket5 0x6060⟩,
      ⟨1, 5, extendPacket5 0x55731d8⟩,
      ⟨2, 3, extendPacket5 0x601030c⟩,
      ⟨2, 5, extendPacket5 0x20b00000⟩,
      ⟨3, 4, extendPacket5 0x30c⟩,
      ⟨3, 5, extendPacket5 0x1108030c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd00c0, extendPacket5 0x2e0040, extendPacket5 0x2a81e00⟩,
      ⟨extendPacket5 0x130008, extendPacket5 0x4b0044, extendPacket5 0x3030780⟩,
      ⟨extendPacket5 0x7000a, extendPacket5 0x63004e, extendPacket5 0x4b1980⟩,
      ⟨extendPacket5 0x5c00c0, extendPacket5 0x640040, extendPacket5 0x1e00000⟩], [
      ⟨0, 1, extendPacket5 0x20b06908⟩,
      ⟨0, 2, extendPacket5 0x616908⟩,
      ⟨0, 3, extendPacket5 0x208a0000⟩,
      ⟨0, 5, extendPacket5 0x5b0000⟩,
      ⟨0, 6, extendPacket5 0x23bd0000⟩,
      ⟨1, 2, extendPacket5 0x208a40b0⟩,
      ⟨1, 3, extendPacket5 0x90920b1⟩,
      ⟨1, 5, extendPacket5 0x5571204⟩,
      ⟨1, 6, extendPacket5 0x50c030c⟩,
      ⟨2, 3, extendPacket5 0x208a268b⟩,
      ⟨2, 5, extendPacket5 0x3a1133⟩,
      ⟨2, 6, extendPacket5 0x23870000⟩,
      ⟨3, 5, extendPacket5 0x3a1133⟩,
      ⟨3, 6, extendPacket5 0x9090909⟩,
      ⟨5, 6, extendPacket5 0x30d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc0001e, extendPacket5 0x400066, extendPacket5 0x1e006180⟩,
      ⟨extendPacket5 0x1100a4, extendPacket5 0x420070, extendPacket5 0x55006018⟩,
      ⟨extendPacket5 0x8006c, extendPacket5 0x440074, extendPacket5 0x4b000198⟩], [
      ⟨0, 1, extendPacket5 0x20b0650c⟩,
      ⟨0, 2, extendPacket5 0x603a⟩,
      ⟨0, 4, extendPacket5 0x4586⟩,
      ⟨1, 2, extendPacket5 0x690820b1⟩,
      ⟨1, 3, extendPacket5 0x601⟩,
      ⟨1, 5, extendPacket5 0x11320000⟩,
      ⟨1, 6, extendPacket5 0x50c030c⟩,
      ⟨2, 4, extendPacket5 0x20b1⟩,
      ⟨2, 5, extendPacket5 0x3b⟩,
      ⟨2, 6, extendPacket5 0x30d0000⟩,
      ⟨3, 4, extendPacket5 0x601⟩,
      ⟨4, 6, extendPacket5 0x30c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e001d, extendPacket5 0x650035, extendPacket5 0x61801089⟩,
      ⟨extendPacket5 0xa4001f, extendPacket5 0x70003f, extendPacket5 0x60181089⟩,
      ⟨extendPacket5 0x6c001d, extendPacket5 0x740035, extendPacket5 0x1980000⟩], [
      ⟨0, 1, extendPacket5 0x630c6001⟩,
      ⟨0, 2, extendPacket5 0x20d1603a⟩,
      ⟨0, 3, extendPacket5 0x3b⟩,
      ⟨0, 6, extendPacket5 0x30d0000⟩,
      ⟨1, 2, extendPacket5 0x605a40b0⟩,
      ⟨1, 3, extendPacket5 0x20b1⟩,
      ⟨1, 4, extendPacket5 0x43860000⟩,
      ⟨1, 5, extendPacket5 0x1108⟩,
      ⟨2, 3, extendPacket5 0x208a⟩,
      ⟨2, 4, extendPacket5 0x20b00000⟩,
      ⟨2, 5, extendPacket5 0x3a0000⟩,
      ⟨3, 5, extendPacket5 0x1108⟩,
      ⟨4, 6, extendPacket5 0x30d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x560003, extendPacket5 0x290053, extendPacket5 0x18061111⟩,
      ⟨extendPacket5 0xa0001, extendPacket5 0x4d0059, extendPacket5 0x18061111⟩], [
      ⟨0, 1, extendPacket5 0x36c0061⟩,
      ⟨0, 2, extendPacket5 0x3a0000⟩,
      ⟨0, 3, extendPacket5 0x610909⟩,
      ⟨0, 4, extendPacket5 0x40ea⟩,
      ⟨0, 5, extendPacket5 0x3560000⟩,
      ⟨0, 6, extendPacket5 0x5b0000⟩,
      ⟨1, 2, extendPacket5 0xa040000⟩,
      ⟨1, 3, extendPacket5 0x9520000⟩,
      ⟨1, 4, extendPacket5 0x40b0⟩,
      ⟨1, 5, extendPacket5 0xc641204⟩,
      ⟨1, 6, extendPacket5 0xc5e030c⟩,
      ⟨2, 3, extendPacket5 0x30d0000⟩,
      ⟨2, 5, extendPacket5 0x11320000⟩,
      ⟨3, 4, extendPacket5 0x3b⟩,
      ⟨3, 5, extendPacket5 0x3371133⟩,
      ⟨3, 6, extendPacket5 0xa040909⟩,
      ⟨5, 6, extendPacket5 0x12050000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x50079, extendPacket5 0x6a0005, extendPacket5 0x28280c21⟩,
      ⟨extendPacket5 0x1c003b, extendPacket5 0x6c0007, extendPacket5 0x2a84c80⟩,
      ⟨extendPacket5 0x9300f1, extendPacket5 0x30009, extendPacket5 0x22224224⟩,
      ⟨extendPacket5 0x5b0039, extendPacket5 0x7000d, extendPacket5 0x8a20285⟩], [
      ⟨0, 1, extendPacket5 0x2ab40c04⟩,
      ⟨0, 2, extendPacket5 0x208a0000⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x2a8e40b0⟩,
      ⟨1, 3, extendPacket5 0xf0820b1⟩,
      ⟨1, 5, extendPacket5 0xf080000⟩,
      ⟨1, 6, extendPacket5 0xa040000⟩,
      ⟨2, 3, extendPacket5 0x208a2386⟩,
      ⟨2, 5, extendPacket5 0x208a0000⟩,
      ⟨2, 6, extendPacket5 0x208a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xd30015, extendPacket5 0xb0071, extendPacket5 0xc212409⟩,
      ⟨extendPacket5 0x880017, extendPacket5 0xc007b, extendPacket5 0x6600004b⟩,
      ⟨extendPacket5 0xe100f3, extendPacket5 0x120003, extendPacket5 0x48302442⟩,
      ⟨extendPacket5 0xa30015, extendPacket5 0x130071, extendPacket5 0x22110000⟩], [
      ⟨0, 1, extendPacket5 0x6908050d⟩,
      ⟨0, 2, extendPacket5 0x60010000⟩,
      ⟨0, 3, extendPacket5 0x6661003b⟩,
      ⟨0, 4, extendPacket5 0x20b0056c⟩,
      ⟨0, 5, extendPacket5 0x660⟩,
      ⟨0, 6, extendPacket5 0x63a⟩,
      ⟨1, 3, extendPacket5 0xf53005a⟩,
      ⟨1, 4, extendPacket5 0x4a8f20eb⟩,
      ⟨1, 5, extendPacket5 0x20eb⟩,
      ⟨1, 6, extendPacket5 0x20eb⟩,
      ⟨2, 3, extendPacket5 0x6010000⟩,
      ⟨3, 5, extendPacket5 0x3b⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x590088, extendPacket5 0xe000c, extendPacket5 0x8c46600⟩,
      ⟨extendPacket5 0x290081, extendPacket5 0x160011, extendPacket5 0x8914411⟩,
      ⟨extendPacket5 0xe30083, extendPacket5 0x1b001b, extendPacket5 0x552211⟩], [
      ⟨0, 1, extendPacket5 0x30d656d⟩,
      ⟨0, 2, extendPacket5 0x610000⟩,
      ⟨0, 3, extendPacket5 0x23bd46b1⟩,
      ⟨0, 4, extendPacket5 0x20d140ea⟩,
      ⟨1, 2, extendPacket5 0x30d6001⟩,
      ⟨1, 3, extendPacket5 0x9090601⟩,
      ⟨1, 4, extendPacket5 0xa0420b1⟩,
      ⟨2, 3, extendPacket5 0x23870601⟩,
      ⟨2, 4, extendPacket5 0x20b00000⟩,
      ⟨3, 4, extendPacket5 0x337063a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
