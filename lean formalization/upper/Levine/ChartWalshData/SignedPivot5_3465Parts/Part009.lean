import Levine.ChartWalshData.SignedPivot5_3465Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3465 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0xa100a100a100a1009300e7004300a4, 0x19e019e019e019e00fd00f801dd01d8], 7, ![
    ⟨extendPacket0 0x1ea01ea01ea01ea0139013100f101b9, extendPacket0 0xc820c820c820c823881470152213e81⟩,
    ⟨extendPacket0 0x1f401f401f401f401fc01ea003401ea, extendPacket0 0x6d086d086d086d0812880c8278280c82⟩,
    ⟨extendPacket0 0x10801080108010801ea010001800108, extendPacket0 0x6d846d846d846d840c82120414046d84⟩,
    ⟨extendPacket0 0x131013101310131010001f40110017c, extendPacket0 0x470147014701470112046d0812101488⟩,
    ⟨extendPacket0 0x110011001100110014801c001620110, extendPacket0 0x12101210121012106ca0152075021210⟩,
    ⟨extendPacket0 0x1480148014801480190011800880140, extendPacket0 0x6ca06ca06ca06ca014106d9079801320⟩,
    ⟨extendPacket0 0x1a001a001a001a0012801a001a001a0, extendPacket0 0x14401440144014406dc0144014401440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e001e001e001e0039003100340027, extendPacket0 0x3000300030003000900050002000f, extendPacket0 0x6180618061806180028505057800410a⟩,
      ⟨extendPacket0 0xe200e200e200e2002f012f001301a1, extendPacket0 0x5000500050005000f000b00150015, extendPacket0 0x60066006600660060483048330034114⟩,
      ⟨extendPacket0 0x39003900390039006c012a0027008e, extendPacket0 0xc000c000c000c002200160017001e, extendPacket0 0x285028502850285061801864803001e⟩,
      ⟨extendPacket0 0x270027002700270086003100340027, extendPacket0 0xf000f000f000f002e00050002000f, extendPacket0 0x303030303030303001e000000000000⟩], [
      ⟨0, 1, extendPacket0 0xa600a600a600a608630fcf185732c2⟩,
      ⟨0, 2, extendPacket0 0x5c405c405c405c4146f141f541210f6⟩,
      ⟨0, 3, extendPacket0 0x773077307730773020c0c610000187e⟩,
      ⟨0, 4, extendPacket0 0x1358749810f6⟩,
      ⟨1, 2, extendPacket0 0x65636563656365631a99029728026125⟩,
      ⟨1, 3, extendPacket0 0x773077307730773020c0092000018f1⟩,
      ⟨1, 4, extendPacket0 0x92280202be⟩,
      ⟨2, 3, extendPacket0 0xa600a600a600a6020c0000000051d6⟩,
      ⟨2, 4, extendPacket0 0x20500004120⟩,
      ⟨2, 5, extendPacket0 0x472000000000000⟩,
      ⟨3, 4, extendPacket0 0x1079⟩,
      ⟨3, 5, extendPacket0 0x67e000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x12f012f012f012f00d3002f00880053, extendPacket0 0xb000b000b000b0005000f00200003, extendPacket0 0x4830483048304833003048319803003⟩,
      ⟨extendPacket0 0x180018001800180016001b0018003f, extendPacket0 0x1400140014001400060017002c001b, extendPacket0 0x3480348034803480140a048319803003⟩,
      ⟨extendPacket0 0x3f003f003f003f012f002f00880053, extendPacket0 0x1b001b001b001b0007000f00200003, extendPacket0 0x30033003300330032409000000000000⟩], [
      ⟨0, 1, extendPacket0 0x24e524e524e524e5381f0d5832440000⟩,
      ⟨0, 2, extendPacket0 0x4c904c904c904c90472000014b00000⟩,
      ⟨0, 3, extendPacket0 0xc6100002a33⟩,
      ⟨0, 4, extendPacket0 0xa600a600a600a60000401924cc2005⟩,
      ⟨0, 6, extendPacket0 0x1c111c111c111c110000000000000000⟩,
      ⟨1, 2, extendPacket0 0x21212121212121210863000008a10000⟩,
      ⟨1, 3, extendPacket0 0x2330233023302330000000921a460807⟩,
      ⟨1, 4, extendPacket0 0x172317231723172300000dca0000008f⟩,
      ⟨1, 6, extendPacket0 0x9230923092309230000000000000000⟩,
      ⟨2, 3, extendPacket0 0x3ba03ba03ba03ba0000000000000000⟩,
      ⟨2, 4, extendPacket0 0x12411241124112410000000000000000⟩,
      ⟨2, 5, extendPacket0 0x1820000⟩,
      ⟨3, 4, extendPacket0 0x10d010d010d010d00004803000012c7⟩,
      ⟨3, 5, extendPacket0 0x1820000⟩,
      ⟨3, 6, extendPacket0 0x15321532153215320000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3465 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3465 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3465 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465
