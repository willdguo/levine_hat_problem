import Levine.ChartWalshData.SignedPivot4_3903Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3903 ledger0.rates packet2 = true)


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
def block2 : Section.Block 4 3903 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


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
theorem paid2 : Section.Scores.paid block2 = true :=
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
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0xd200bf], 7, ![
    ⟨extendPacket3 0xb10011, extendPacket3 0x4c215541⟩,
    ⟨extendPacket3 0x540022, extendPacket3 0x7e686602⟩,
    ⟨extendPacket3 0xc800f4, extendPacket3 0x60806708⟩,
    ⟨extendPacket3 0x420040, extendPacket3 0x60620604⟩,
    ⟨extendPacket3 0x200090, extendPacket3 0x641910⟩,
    ⟨extendPacket3 0x5000a0, extendPacket3 0x6101960⟩,
    ⟨extendPacket3 0xc000c8, extendPacket3 0x1f006080⟩], [
    ⟨16, [
      ⟨extendPacket3 0xb10011, extendPacket3 0x10001, extendPacket3 0xc214141⟩,
      ⟨extendPacket3 0x420062, extendPacket3 0x8000a, extendPacket3 0x60606006⟩,
      ⟨extendPacket3 0x1600b4, extendPacket3 0xa000c, extendPacket3 0x140a210c⟩,
      ⟨extendPacket3 0xd0017, extendPacket3 0x17001f, extendPacket3 0x2d004b⟩,
      ⟨extendPacket3 0x620011, extendPacket3 0x180001, extendPacket3 0x60060000⟩,
      ⟨extendPacket3 0x40011, extendPacket3 0x220001, extendPacket3 0x18600000⟩], [
      ⟨0, 1, extendPacket3 0xc3f46eb⟩,
      ⟨0, 2, extendPacket3 0x2f0759⟩,
      ⟨0, 3, extendPacket3 0x61⟩,
      ⟨0, 4, extendPacket3 0x45bd0061⟩,
      ⟨0, 5, extendPacket3 0x9260000⟩,
      ⟨1, 2, extendPacket3 0x2f268b⟩,
      ⟨1, 3, extendPacket3 0x145f4285⟩,
      ⟨1, 4, extendPacket3 0x25bc020e⟩,
      ⟨1, 5, extendPacket3 0x11460000⟩,
      ⟨2, 3, extendPacket3 0x337⟩,
      ⟨2, 4, extendPacket3 0x2f020e⟩,
      ⟨3, 4, extendPacket3 0x2f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e00a0, extendPacket3 0x4e0020, extendPacket3 0x410a1860⟩,
      ⟨extendPacket3 0xb40012, extendPacket3 0x520032, extendPacket3 0x210c0660⟩,
      ⟨extendPacket3 0x5000f, extendPacket3 0x530047, extendPacket3 0x28053480⟩,
      ⟨extendPacket3 0x170018, extendPacket3 0x7b0058, extendPacket3 0x48032a80⟩], [
      ⟨0, 1, extendPacket3 0x1630⟩,
      ⟨0, 2, extendPacket3 0x602e0536⟩,
      ⟨0, 3, extendPacket3 0x9470738⟩,
      ⟨0, 4, extendPacket3 0x45dc0000⟩,
      ⟨0, 5, extendPacket3 0x49ad1108⟩,
      ⟨0, 6, extendPacket3 0x34b4⟩,
      ⟨1, 2, extendPacket3 0x3180000⟩,
      ⟨1, 3, extendPacket3 0x3180601⟩,
      ⟨1, 4, extendPacket3 0x268b0601⟩,
      ⟨1, 5, extendPacket3 0x660⟩,
      ⟨1, 6, extendPacket3 0x2284⟩,
      ⟨2, 3, extendPacket3 0x2f0000⟩,
      ⟨2, 4, extendPacket3 0x1306⟩,
      ⟨2, 6, extendPacket3 0x31821b3⟩,
      ⟨3, 4, extendPacket3 0x208a0909⟩,
      ⟨3, 5, extendPacket3 0x2f0000⟩,
      ⟨3, 6, extendPacket3 0x318208a⟩,
      ⟨4, 5, extendPacket3 0x968⟩,
      ⟨4, 6, extendPacket3 0x3182983⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x460006, extendPacket3 0x2a001e, extendPacket3 0x18180c0c⟩,
      ⟨extendPacket3 0xc000b1, extendPacket3 0x400021, extendPacket3 0x1e000c21⟩,
      ⟨extendPacket3 0xc0005, extendPacket3 0x66002d, extendPacket3 0x618002d⟩], [
      ⟨0, 1, extendPacket3 0xc100000⟩,
      ⟨0, 2, extendPacket3 0x5361709⟩,
      ⟨0, 3, extendPacket3 0xc1043dd⟩,
      ⟨0, 4, extendPacket3 0xd06⟩,
      ⟨0, 5, extendPacket3 0x62e0000⟩,
      ⟨0, 6, extendPacket3 0xa3e0000⟩,
      ⟨1, 2, extendPacket3 0x2f0139⟩,
      ⟨1, 3, extendPacket3 0x17094484⟩,
      ⟨1, 4, extendPacket3 0x909⟩,
      ⟨1, 5, extendPacket3 0x11270601⟩,
      ⟨1, 6, extendPacket3 0x123f0000⟩,
      ⟨2, 4, extendPacket3 0x1a0f⟩,
      ⟨2, 5, extendPacket3 0x3180139⟩,
      ⟨3, 4, extendPacket3 0xb07⟩,
      ⟨3, 5, extendPacket3 0x318026f⟩,
      ⟨4, 5, extendPacket3 0x909⟩,
      ⟨5, 6, extendPacket3 0xa110000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b0046, extendPacket3 0x1d0016, extendPacket3 0x44221818⟩,
      ⟨extendPacket3 0x120014, extendPacket3 0x28002c, extendPacket3 0x44222828⟩,
      ⟨extendPacket3 0x1b0003, extendPacket3 0x1d0033, extendPacket3 0x3030⟩], [
      ⟨0, 1, extendPacket3 0x239224e4⟩,
      ⟨0, 2, extendPacket3 0x65180536⟩,
      ⟨0, 3, extendPacket3 0x4e40ea⟩,
      ⟨0, 4, extendPacket3 0x40ea0830⟩,
      ⟨0, 5, extendPacket3 0x468a1938⟩,
      ⟨1, 2, extendPacket3 0x25bc⟩,
      ⟨1, 3, extendPacket3 0x6001⟩,
      ⟨1, 4, extendPacket3 0x25932b8d⟩,
      ⟨1, 5, extendPacket3 0x61⟩,
      ⟨2, 3, extendPacket3 0x2f0139⟩,
      ⟨2, 4, extendPacket3 0x123f⟩,
      ⟨2, 5, extendPacket3 0x139⟩,
      ⟨3, 4, extendPacket3 0x208a0909⟩,
      ⟨3, 5, extendPacket3 0x2f0061⟩,
      ⟨4, 5, extendPacket3 0x830⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x90022, extendPacket3 0x350002, extendPacket3 0x2a806600⟩,
      ⟨extendPacket3 0x8003c, extendPacket3 0x440044, extendPacket3 0x2a800780⟩,
      ⟨extendPacket3 0x9001e, extendPacket3 0x350046, extendPacket3 0x6180⟩], [
      ⟨0, 1, extendPacket3 0x25bc⟩,
      ⟨0, 2, extendPacket3 0x208a4484⟩,
      ⟨0, 4, extendPacket3 0xc100000⟩,
      ⟨0, 5, extendPacket3 0xf080000⟩,
      ⟨0, 6, extendPacket3 0xc10640e⟩,
      ⟨1, 2, extendPacket3 0x2284⟩,
      ⟨1, 4, extendPacket3 0x6010000⟩,
      ⟨1, 5, extendPacket3 0x6010000⟩,
      ⟨1, 6, extendPacket3 0x6012284⟩,
      ⟨2, 4, extendPacket3 0x208a0000⟩,
      ⟨2, 5, extendPacket3 0x208a0000⟩,
      ⟨2, 6, extendPacket3 0x208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f001b, extendPacket3 0x3f006b, extendPacket3 0x300340a1⟩,
      ⟨extendPacket3 0x13000c, extendPacket3 0x590074, extendPacket3 0x300302a8⟩,
      ⟨extendPacket3 0x1f001d, extendPacket3 0x3f0075, extendPacket3 0x4209⟩], [
      ⟨0, 1, extendPacket3 0x66616661⟩,
      ⟨0, 2, extendPacket3 0x600155ed⟩,
      ⟨0, 3, extendPacket3 0x5780061⟩,
      ⟨0, 4, extendPacket3 0x49e3⟩,
      ⟨0, 5, extendPacket3 0x2f0830⟩,
      ⟨0, 6, extendPacket3 0x60125bc⟩,
      ⟨1, 2, extendPacket3 0x71262485⟩,
      ⟨1, 3, extendPacket3 0x5366001⟩,
      ⟨1, 4, extendPacket3 0x2284⟩,
      ⟨1, 5, extendPacket3 0x31820061⟩,
      ⟨1, 6, extendPacket3 0x34b42485⟩,
      ⟨2, 3, extendPacket3 0x2f0000⟩,
      ⟨2, 4, extendPacket3 0x1306⟩,
      ⟨2, 5, extendPacket3 0x61⟩,
      ⟨2, 6, extendPacket3 0x21b3⟩,
      ⟨3, 5, extendPacket3 0x2f0061⟩,
      ⟨3, 6, extendPacket3 0x2f208a⟩,
      ⟨4, 5, extendPacket3 0x61⟩,
      ⟨4, 6, extendPacket3 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5c0009, extendPacket3 0x460059, extendPacket3 0x1e008c4⟩,
      ⟨extendPacket3 0x1a000a, extendPacket3 0x6c006a, extendPacket3 0x1e008c4⟩], [
      ⟨0, 1, extendPacket3 0x66045dc⟩,
      ⟨0, 3, extendPacket3 0x5784484⟩,
      ⟨0, 4, extendPacket3 0x968⟩,
      ⟨0, 5, extendPacket3 0x9260158⟩,
      ⟨0, 6, extendPacket3 0x62e4484⟩,
      ⟨1, 2, extendPacket3 0x20a50000⟩,
      ⟨1, 3, extendPacket3 0x26c54484⟩,
      ⟨1, 4, extendPacket3 0x2b8d⟩,
      ⟨1, 5, extendPacket3 0x20c42284⟩,
      ⟨1, 6, extendPacket3 0x5364484⟩,
      ⟨2, 3, extendPacket3 0x20a50000⟩,
      ⟨2, 5, extendPacket3 0x208a0000⟩,
      ⟨3, 4, extendPacket3 0x20e⟩,
      ⟨3, 5, extendPacket3 0x20e⟩,
      ⟨3, 6, extendPacket3 0x3180000⟩,
      ⟨4, 5, extendPacket3 0x909⟩,
      ⟨4, 6, extendPacket3 0x208a⟩,
      ⟨5, 6, extendPacket3 0x909208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
