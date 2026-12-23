import Levine.ChartWalshData.SignedPivot4_543Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 543 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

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

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x55005500fc00ef], 7, ![
    ⟨extendPacket2 0xf200f200510051, extendPacket2 0x7a427a425c415c41⟩,
    ⟨extendPacket2 0xb100b100f200f2, extendPacket2 0x406140617a427a42⟩,
    ⟨extendPacket2 0x88008800240024, extendPacket2 0x6a806a8078487848⟩,
    ⟨extendPacket2 0xf000f000900010, extendPacket2 0x1c241c2415040004⟩,
    ⟨extendPacket2 0x20002000c000c0, extendPacket2 0x3000301c101c10⟩,
    ⟨extendPacket2 0xc400c400600060, extendPacket2 0x6468646809200920⟩,
    ⟨extendPacket2 0x80008000880088, extendPacket2 0x150015006a806a80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x36003600750041, extendPacket2 0x21002100050009, extendPacket2 0xa0a0a0a24091441⟩,
      ⟨extendPacket2 0x75007500460034, extendPacket2 0x220022000e000c, extendPacket2 0x24092409120c4848⟩,
      ⟨extendPacket2 0x4c004c00320047, extendPacket2 0x24002400120017, extendPacket2 0x4c804c824424209⟩,
      ⟨extendPacket2 0x34003400160006, extendPacket2 0x2800280016001e, extendPacket2 0x4848484812121e00⟩,
      ⟨extendPacket2 0x4e004e00010041, extendPacket2 0x2d002d00190009, extendPacket2 0x6006600600550000⟩,
      ⟨extendPacket2 0xd000d00750041, extendPacket2 0x2e002e00050009, extendPacket2 0x285028500000000⟩], [
      ⟨0, 1, extendPacket2 0x6a386a3810547051⟩,
      ⟨0, 2, extendPacket2 0x22432243249f3c3b⟩,
      ⟨0, 3, extendPacket2 0x284728470415408b⟩,
      ⟨0, 4, extendPacket2 0x101f5481⟩,
      ⟨0, 5, extendPacket2 0x3d003d00000000⟩,
      ⟨0, 6, extendPacket2 0xa72⟩,
      ⟨1, 2, extendPacket2 0x408b408b208a02c9⟩,
      ⟨1, 3, extendPacket2 0x8cd08cd129d02c9⟩,
      ⟨1, 4, extendPacket2 0x261d0ce1⟩,
      ⟨1, 5, extendPacket2 0x50c050c00000000⟩,
      ⟨2, 3, extendPacket2 0x7b307b3045e004b⟩,
      ⟨2, 4, extendPacket2 0x415004b⟩,
      ⟨2, 5, extendPacket2 0x3d003d00000000⟩,
      ⟨2, 6, extendPacket2 0xa72⟩,
      ⟨3, 4, extendPacket2 0x4150000⟩,
      ⟨3, 5, extendPacket2 0x4b004b00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7a007a00250075, extendPacket2 0x50005001d0005, extendPacket2 0x10c210c224092409⟩,
      ⟨extendPacket2 0x41004100310031, extendPacket2 0xa000a00210021, extendPacket2 0x4444444455005500⟩,
      ⟨extendPacket2 0x3b003b00440044, extendPacket2 0xf000f00240024, extendPacket2 0x4803480350285028⟩,
      ⟨extendPacket2 0x19001900150015, extendPacket2 0x16001600250025, extendPacket2 0x891089121212121⟩,
      ⟨extendPacket2 0xd000d000250075, extendPacket2 0x180018001d0005, extendPacket2 0x1414141400000000⟩], [
      ⟨0, 1, extendPacket2 0xa4f0a4f2c240000⟩,
      ⟨0, 2, extendPacket2 0x518d518d701e5c3a⟩,
      ⟨0, 3, extendPacket2 0x19cb19cb05310000⟩,
      ⟨0, 4, extendPacket2 0x138413840ce50000⟩,
      ⟨0, 5, extendPacket2 0x5310ce1⟩,
      ⟨1, 2, extendPacket2 0x2f402f400000000⟩,
      ⟨1, 3, extendPacket2 0xdb70db720c10000⟩,
      ⟨1, 4, extendPacket2 0x3d003d2c240000⟩,
      ⟨1, 5, extendPacket2 0x20c120c1⟩,
      ⟨2, 3, extendPacket2 0x57a0000⟩,
      ⟨2, 4, extendPacket2 0x2bf02bf004b0000⟩,
      ⟨2, 5, extendPacket2 0x4b099b⟩,
      ⟨3, 4, extendPacket2 0xdb70db700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x88008800470024, extendPacket2 0x4000400170004, extendPacket2 0x2a802a80004b4848⟩,
      ⟨extendPacket2 0x39003900020032, extendPacket2 0x60006002a0012, extendPacket2 0x20c120c160604242⟩,
      ⟨extendPacket2 0x22002200030016, extendPacket2 0x19001900330016, extendPacket2 0x4242424200330a0a⟩,
      ⟨extendPacket2 0x1b001b00140024, extendPacket2 0x1f001f003c0004, extendPacket2 0x4803480360180000⟩], [
      ⟨0, 1, extendPacket2 0x6a736a7364144618⟩,
      ⟨0, 2, extendPacket2 0x42424242645f4830⟩,
      ⟨0, 3, extendPacket2 0xa390a390d8a0000⟩,
      ⟨0, 4, extendPacket2 0xa040a04449e40c0⟩,
      ⟨0, 5, extendPacket2 0x16f0000⟩,
      ⟨0, 6, extendPacket2 0xa72⟩,
      ⟨1, 2, extendPacket2 0x2820282208a004b⟩,
      ⟨1, 3, extendPacket2 0x4b004b00000000⟩,
      ⟨1, 4, extendPacket2 0x4b004b24d40ce1⟩,
      ⟨1, 5, extendPacket2 0x4b0000⟩,
      ⟨2, 3, extendPacket2 0x4b0000⟩,
      ⟨2, 4, extendPacket2 0x415004b⟩,
      ⟨2, 5, extendPacket2 0x4b0000⟩,
      ⟨2, 6, extendPacket2 0xa72⟩,
      ⟨3, 4, extendPacket2 0x5310000⟩,
      ⟨3, 5, extendPacket2 0x8bb0000⟩,
      ⟨4, 5, extendPacket2 0x1240000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x43004300240022, extendPacket2 0x300030004001a, extendPacket2 0x2222222278004242⟩,
      ⟨extendPacket2 0x2000200330021, extendPacket2 0x90009000b0029, extendPacket2 0x2222222230034141⟩,
      ⟨extendPacket2 0x43004300170003, extendPacket2 0x30003000f0033, extendPacket2 0x48030303⟩], [
      ⟨0, 1, extendPacket2 0x2a8e2a8e4eec4653⟩,
      ⟨0, 2, extendPacket2 0x38650000⟩,
      ⟨0, 3, extendPacket2 0x22432243483008bb⟩,
      ⟨0, 4, extendPacket2 0x408b⟩,
      ⟨0, 5, extendPacket2 0x449a⟩,
      ⟨0, 6, extendPacket2 0xa720000⟩,
      ⟨1, 2, extendPacket2 0x22430000⟩,
      ⟨1, 3, extendPacket2 0x8f008f034800282⟩,
      ⟨1, 4, extendPacket2 0xce1⟩,
      ⟨1, 5, extendPacket2 0xb52⟩,
      ⟨2, 6, extendPacket2 0xa720000⟩,
      ⟨3, 5, extendPacket2 0x99b⟩,
      ⟨4, 5, extendPacket2 0xd8a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 543 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 543 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543
