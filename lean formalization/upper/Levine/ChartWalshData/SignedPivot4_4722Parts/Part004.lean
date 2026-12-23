import Levine.ChartWalshData.SignedPivot4_4722Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4722 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4722 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4722 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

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

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x540054005e005c], 7, ![
    ⟨extendPacket1 0xc500c500b900b9, extendPacket1 0x7d297d296d816d81⟩,
    ⟨extendPacket1 0x960096006200ea, extendPacket1 0x580a580a712248a2⟩,
    ⟨extendPacket1 0x880088007c007c, extendPacket1 0x3980398010a810a8⟩,
    ⟨extendPacket1 0x34003400480048, extendPacket1 0x792c792c69846984⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x140014001400140⟩,
    ⟨extendPacket1 0xd000d000d000d0, extendPacket1 0x5010501050105010⟩,
    ⟨extendPacket1 0x80008000800080, extendPacket1 0x4600460046004600⟩], [
    ⟨16, [
      ⟨extendPacket1 0x820082002100ea, extendPacket1 0x1a001a00290002, extendPacket1 0x660066141408a2⟩,
      ⟨extendPacket1 0x21002100f0000f, extendPacket1 0x29002900300017, extendPacket1 0x500550055050208a⟩,
      ⟨extendPacket1 0xf000f000010014, extendPacket1 0x3000300039001c, extendPacket1 0x5050505005052828⟩,
      ⟨extendPacket1 0x2b002b001f00ea, extendPacket1 0x370037003f0002, extendPacket1 0x4b004b0004b0000⟩,
      ⟨extendPacket1 0x10001002700ea, extendPacket1 0x39003900470002, extendPacket1 0x505050542090000⟩,
      ⟨extendPacket1 0x80008001300ea, extendPacket1 0x440044004b0002, extendPacket1 0x6180618003030000⟩,
      ⟨extendPacket1 0x220022002100ea, extendPacket1 0x4a004a00290002, extendPacket1 0x6006600600000000⟩], [
      ⟨0, 1, extendPacket1 0x3950395017d12802⟩,
      ⟨0, 2, extendPacket1 0x2fec2fec44160888⟩,
      ⟨0, 3, extendPacket1 0x7220722006012802⟩,
      ⟨0, 4, extendPacket1 0x5a075a0765560888⟩,
      ⟨0, 5, extendPacket1 0x1178117843500000⟩,
      ⟨1, 2, extendPacket1 0x88808880147002a⟩,
      ⟨1, 3, extendPacket1 0x1e00000⟩,
      ⟨1, 4, extendPacket1 0x1ca01ca216a002a⟩,
      ⟨1, 5, extendPacket1 0x10981098002a0000⟩,
      ⟨1, 6, extendPacket1 0x44164416457b0000⟩,
      ⟨2, 3, extendPacket1 0x2a002a⟩,
      ⟨2, 4, extendPacket1 0x8870887016d0000⟩,
      ⟨2, 5, extendPacket1 0x43d243d2002a0000⟩,
      ⟨2, 6, extendPacket1 0x1c501c5062b0000⟩,
      ⟨3, 4, extendPacket1 0x1ca01ca01470000⟩,
      ⟨3, 5, extendPacket1 0x101a0000⟩,
      ⟨3, 6, extendPacket1 0x4416441606010000⟩,
      ⟨4, 5, extendPacket1 0x1c501c5101a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x880088001e0015, extendPacket1 0x4000400060025, extendPacket1 0x19801980208a2409⟩,
      ⟨extendPacket1 0x1e001e002a0021, extendPacket1 0x60006000a0029, extendPacket1 0x410a410a08a24411⟩,
      ⟨extendPacket1 0xbc00bc0014000e, extendPacket1 0xc000c001c002e, extendPacket1 0x408c408c28286018⟩,
      ⟨extendPacket1 0x2a002a001e0015, extendPacket1 0xe000e00060025, extendPacket1 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket1 0x52805280282863d8⟩,
      ⟨0, 2, extendPacket1 0x942094208a21619⟩,
      ⟨0, 3, extendPacket1 0x5bc25bc2208a268b⟩,
      ⟨0, 4, extendPacket1 0x28020000⟩,
      ⟨0, 5, extendPacket1 0x1018⟩,
      ⟨1, 2, extendPacket1 0x94d094d002a1018⟩,
      ⟨1, 3, extendPacket1 0xf000f002a01e0⟩,
      ⟨1, 5, extendPacket1 0x1018⟩,
      ⟨2, 3, extendPacket1 0x1ca01ca002a002a⟩,
      ⟨2, 4, extendPacket1 0x2a0000⟩,
      ⟨2, 5, extendPacket1 0x4217⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x14001400d1002f, extendPacket1 0x18001800190007, extendPacket1 0x2828282805050483⟩,
      ⟨extendPacket1 0xd100d1000a001b, extendPacket1 0x190019001a000b, extendPacket1 0x505050501860483⟩,
      ⟨extendPacket1 0xa000a000b002f, extendPacket1 0x1e001e00230007, extendPacket1 0x924092404830000⟩,
      ⟨extendPacket1 0x15001500d1002f, extendPacket1 0x21002100190007, extendPacket1 0x2409240900000000⟩], [
      ⟨0, 1, extendPacket1 0x4d544d54421701e0⟩,
      ⟨0, 2, extendPacket1 0x968096800000ea3⟩,
      ⟨0, 3, extendPacket1 0x629d629d43dd0601⟩,
      ⟨0, 4, extendPacket1 0x268b268b268b0000⟩,
      ⟨0, 5, extendPacket1 0x268b268b07cb0000⟩,
      ⟨0, 6, extendPacket1 0x1ca0000⟩,
      ⟨1, 2, extendPacket1 0x807⟩,
      ⟨1, 3, extendPacket1 0x250025014701ca⟩,
      ⟨1, 4, extendPacket1 0x20070000⟩,
      ⟨1, 5, extendPacket1 0x1470000⟩,
      ⟨1, 6, extendPacket1 0x4419441945510000⟩,
      ⟨2, 3, extendPacket1 0xf000f00000000⟩,
      ⟨3, 6, extendPacket1 0x44194419449b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb000b00b2002e, extendPacket1 0x2700270022003e, extendPacket1 0x483048321126006⟩,
      ⟨extendPacket1 0x1f001f00150022, extendPacket1 0x3f003f0025004a, extendPacket1 0x483048321216006⟩,
      ⟨extendPacket1 0xb000b002b002e, extendPacket1 0x2700270033003e, extendPacket1 0x330000⟩], [
      ⟨0, 1, extendPacket1 0x968096831d745dc⟩,
      ⟨0, 2, extendPacket1 0x942094220077a82⟩,
      ⟨0, 3, extendPacket1 0x7cb07cb00000000⟩,
      ⟨0, 4, extendPacket1 0xe890e8920076212⟩,
      ⟨0, 5, extendPacket1 0x101a720a⟩,
      ⟨0, 6, extendPacket1 0x208a⟩,
      ⟨1, 2, extendPacket1 0x94d094d01e00807⟩,
      ⟨1, 3, extendPacket1 0x2a002a000001e0⟩,
      ⟨1, 4, extendPacket1 0xf000f3037008f⟩,
      ⟨1, 5, extendPacket1 0x8f⟩,
      ⟨1, 6, extendPacket1 0x4416⟩,
      ⟨2, 3, extendPacket1 0x1ca01ca000000a5⟩,
      ⟨2, 4, extendPacket1 0x887088700000000⟩,
      ⟨3, 4, extendPacket1 0x8f⟩,
      ⟨3, 5, extendPacket1 0x8f⟩,
      ⟨3, 6, extendPacket1 0x8f⟩,
      ⟨4, 5, extendPacket1 0x101a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722
