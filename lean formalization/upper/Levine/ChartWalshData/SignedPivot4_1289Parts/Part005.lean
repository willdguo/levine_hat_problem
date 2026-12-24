import Levine.ChartWalshData.SignedPivot4_1289Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1289 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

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

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xd100d100e70011, 0xb400b400790074], 6, ![
    ⟨extendPacket1 0x72007200fa00e2, extendPacket1 0x6012601267821806⟩,
    ⟨extendPacket1 0x8000800390008, extendPacket1 0x7f807f802a817f80⟩,
    ⟨extendPacket1 0x31003100180031, extendPacket1 0x550155017f845501⟩,
    ⟨extendPacket1 0xc400c4002c00c4, extendPacket1 0x648064807a80648⟩,
    ⟨extendPacket1 0x90009000c80080, extendPacket1 0x7814781401b07810⟩,
    ⟨extendPacket1 0xe000e000a800e0, extendPacket1 0x7e607e6007c07e60⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8000800180008, extendPacket1 0x2000200040002, extendPacket1 0x1980198019801980⟩,
      ⟨extendPacket1 0x15001500150015, extendPacket1 0x2c002c000a002c, extendPacket1 0x909090909090909⟩,
      ⟨extendPacket1 0x1d001d000d001d, extendPacket1 0x2e002e000e002e, extendPacket1 0x1089108910891089⟩], [
      ⟨0, 1, extendPacket1 0x1801⟩,
      ⟨0, 2, extendPacket1 0x1810000⟩,
      ⟨0, 3, extendPacket1 0x1811801⟩,
      ⟨0, 5, extendPacket1 0x1801⟩,
      ⟨1, 2, extendPacket1 0x1f811f8118011f81⟩,
      ⟨1, 3, extendPacket1 0x1ca81ca8098404a9⟩,
      ⟨1, 5, extendPacket1 0x1980198000000181⟩,
      ⟨2, 3, extendPacket1 0x780078010db0780⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x170017000b0017, extendPacket1 0x1d001d0013000d, extendPacket1 0x4b004b0033004b⟩,
      ⟨extendPacket1 0x1f001f0013001f, extendPacket1 0x1f001f0017000f, extendPacket1 0x4b004b0033004b⟩], [
      ⟨0, 1, extendPacket1 0x4126412609841132⟩,
      ⟨0, 2, extendPacket1 0x6180618008da1980⟩,
      ⟨1, 2, extendPacket1 0x6001600101811801⟩,
      ⟨1, 3, extendPacket1 0x68006800000068⟩,
      ⟨2, 4, extendPacket1 0x380000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xe200e200e200e2, extendPacket1 0x11001100050001, extendPacket1 0x1806180618061806⟩,
      ⟨extendPacket1 0xe800e800e40031, extendPacket1 0x22002200180004, extendPacket1 0x1e001e006185500⟩,
      ⟨extendPacket1 0x24002400060039, extendPacket1 0x280028001d0006, extendPacket1 0x78007800001e2a80⟩,
      ⟨extendPacket1 0x2c002c00a8002e, extendPacket1 0x2a002a0020000b, extendPacket1 0x2a802a807800186⟩,
      ⟨extendPacket1 0x2000200fa00f5, extendPacket1 0x3100310001000c, extendPacket1 0x2244224461804209⟩,
      ⟨extendPacket1 0xf500f500c300fd, extendPacket1 0xc000c0003000e, extendPacket1 0x4209420948032409⟩,
      ⟨extendPacket1 0x870087003f00e2, extendPacket1 0xd000d001f0001, extendPacket1 0x303030330030000⟩], [
      ⟨0, 1, extendPacket1 0x1124112468041986⟩,
      ⟨0, 2, extendPacket1 0x40a740a728020000⟩,
      ⟨0, 3, extendPacket1 0x20a620a626d90006⟩,
      ⟨0, 4, extendPacket1 0x2802280226d90000⟩,
      ⟨0, 5, extendPacket1 0x40d940d907800000⟩,
      ⟨1, 2, extendPacket1 0x528052818011f81⟩,
      ⟨1, 3, extendPacket1 0x1ca81ca800e762a9⟩,
      ⟨1, 4, extendPacket1 0x1801180100e70000⟩,
      ⟨1, 5, extendPacket1 0x1b401b4000000000⟩,
      ⟨2, 3, extendPacket1 0x5280528103c0780⟩,
      ⟨2, 4, extendPacket1 0x103c0000⟩,
      ⟨3, 4, extendPacket1 0x2c002c000000000⟩,
      ⟨3, 5, extendPacket1 0x2a802a800000000⟩,
      ⟨4, 5, extendPacket1 0x16001600000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x31003100390080, extendPacket1 0x4000400020010, extendPacket1 0x550055002a807800⟩,
      ⟨extendPacket1 0x39003900210062, extendPacket1 0x6000600060011, extendPacket1 0x2a802a8005056006⟩,
      ⟨extendPacket1 0x260026002c0002, extendPacket1 0x19001900080021, extendPacket1 0x606060602a80066⟩,
      ⟨extendPacket1 0x2e002e002a00e8, extendPacket1 0x1b001b00150022, extendPacket1 0x1860186092401e0⟩,
      ⟨extendPacket1 0x43004300f70053, extendPacket1 0x50005000f0015, extendPacket1 0x3003300324091111⟩,
      ⟨extendPacket1 0x4b004b0039005b, extendPacket1 0x7000700020017, extendPacket1 0x4803480300000891⟩], [
      ⟨0, 1, extendPacket1 0x3eb03eb003116180⟩,
      ⟨0, 2, extendPacket1 0x6180618028dd0000⟩,
      ⟨0, 3, extendPacket1 0x6390000⟩,
      ⟨0, 4, extendPacket1 0x1811807⟩,
      ⟨0, 5, extendPacket1 0x6e⟩,
      ⟨1, 2, extendPacket1 0x6781678109840181⟩,
      ⟨1, 3, extendPacket1 0x780078029bb0000⟩,
      ⟨1, 4, extendPacket1 0x796079608e208b2⟩,
      ⟨1, 5, extendPacket1 0x1e9⟩,
      ⟨2, 3, extendPacket1 0x8da0000⟩,
      ⟨2, 4, extendPacket1 0xe71980⟩,
      ⟨3, 4, extendPacket1 0xe70000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb600b6001e0026, extendPacket1 0x9000900190009, extendPacket1 0x244224422112140a⟩,
      ⟨extendPacket1 0xfd00fd00270088, extendPacket1 0xe000e001b0012, extendPacket1 0x20c120c103030780⟩,
      ⟨extendPacket1 0x8f008f00f1004c, extendPacket1 0xf000f0012001a, extendPacket1 0x483048322110198⟩,
      ⟨extendPacket1 0xb600b6001e006a, extendPacket1 0x9000900190013, extendPacket1 0x1212⟩], [
      ⟨0, 1, extendPacket1 0x238f238f2007141a⟩,
      ⟨0, 2, extendPacket1 0x2127212700000000⟩,
      ⟨0, 3, extendPacket1 0x2c002c00290121b⟩,
      ⟨0, 4, extendPacket1 0x29010b3⟩,
      ⟨1, 3, extendPacket1 0x540054021610d9a⟩,
      ⟨1, 4, extendPacket1 0x380601⟩,
      ⟨2, 3, extendPacket1 0x540054000000000⟩,
      ⟨3, 4, extendPacket1 0x2900a1a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
