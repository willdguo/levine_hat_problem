import Levine.ChartWalshData.SignedPivot5_3681Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3681 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3681 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0xe200e200e200e2018100d201510141, 0x11501150115011500e2016500d200d2, 0x1590159015901590038016900640064], 6, ![
    ⟨extendPacket0 0x7900790079007901b4017100080008, extendPacket0 0x298129812981298105282e017f807f80⟩,
    ⟨extendPacket0 0xc800c800c800c801c001a2017101f2, extendPacket0 0x79847984798479847e041b222e011832⟩,
    ⟨extendPacket0 0x22002200220022002a01c001900090, extendPacket0 0x662266226622662219a27e047d140514⟩,
    ⟨extendPacket0 0x68006800680068006800bc01b40071, extendPacket0 0x7cc07cc07cc07cc07cc002a805285601⟩,
    ⟨extendPacket0 0xbc00bc00bc00bc017100e000f200b4, extendPacket0 0x2a802a802a802a82e01064060327d28⟩,
    ⟨extendPacket0 0x1d801d801d801d801d8015001e001e0, extendPacket0 0x19001900190019001907b107e407e40⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb100b100b100b101b400bc00080008, extendPacket0 0x30003000300030001000800010001, extendPacket0 0x5005500550055005052802a855007800⟩,
      ⟨extendPacket0 0x22002200220022002a008201b40146, extendPacket0 0x40004000400040004001600080012, extendPacket0 0x44224422442244221980006605286018⟩,
      ⟨extendPacket0 0x11001100110011001c005c00240024, extendPacket0 0x9000900090009000b0018000c0014, extendPacket0 0x144114411441144104c804c818181818⟩,
      ⟨extendPacket0 0x820082008200820182013201830008, extendPacket0 0xe000e000e000e000e002600120001, extendPacket0 0x660066006600661860060648300000⟩], [
      ⟨0, 1, extendPacket0 0x20472047204720470c0a25684d426001⟩,
      ⟨0, 2, extendPacket0 0x440444044404440409a5061a1e1b1801⟩,
      ⟨0, 3, extendPacket0 0x2047204720472047044d06301d400000⟩,
      ⟨0, 4, extendPacket0 0x61a48157800⟩,
      ⟨0, 5, extendPacket0 0x70800000000⟩,
      ⟨1, 2, extendPacket0 0x60f660f660f660f600f80138061a01b0⟩,
      ⟨1, 3, extendPacket0 0x10441044104410441801027501a60000⟩,
      ⟨1, 4, extendPacket0 0x25f0000018c⟩,
      ⟨1, 5, extendPacket0 0x224a00000000⟩,
      ⟨2, 3, extendPacket0 0x24f224f224f224f200f80000002a0000⟩,
      ⟨2, 4, extendPacket0 0x25f01b0002a⟩,
      ⟨2, 5, extendPacket0 0x34d00000000⟩,
      ⟨3, 4, extendPacket0 0x2fd01b00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4a004a004a004a00360142002c0183, extendPacket0 0xc000c000c000c000f0012000d000a, extendPacket0 0x10c210c210c210c2120c112203300033⟩,
      ⟨extendPacket0 0x3300330033003300b10021018b018b, extendPacket0 0xd000d000d000d001200210013000b, extendPacket0 0x12211221122112215005111100330033⟩,
      ⟨extendPacket0 0xbc00bc00bc00bc0133004300130183, extendPacket0 0x10001000100010001c00270016000a, extendPacket0 0x2a802a802a802a84242003303030000⟩,
      ⟨extendPacket0 0x8f008f008f008f01470142002c0183, extendPacket0 0x1d001d001d001d001f0012000d000a, extendPacket0 0x4b004b004b004b004b000000000000⟩], [
      ⟨0, 1, extendPacket0 0x500250025002500216242737034d1236⟩,
      ⟨0, 2, extendPacket0 0x460e460e460e460e00d21249035b0000⟩,
      ⟨0, 3, extendPacket0 0x44204420442044200d200000a041801⟩,
      ⟨0, 4, extendPacket0 0x206d206d206d206d044d0000035b0000⟩,
      ⟨1, 2, extendPacket0 0x52ff0722035b0000⟩,
      ⟨1, 3, extendPacket0 0x52d5000001a61ac0⟩,
      ⟨1, 4, extendPacket0 0x160e112e00000000⟩,
      ⟨1, 5, extendPacket0 0x313b00000000⟩,
      ⟨2, 3, extendPacket0 0x2200220022002200000000009630000⟩,
      ⟨2, 4, extendPacket0 0x22ba22ba22ba22ba02050000019a0000⟩,
      ⟨2, 5, extendPacket0 0x11200000000⟩,
      ⟨3, 4, extendPacket0 0xdd00dd00dd00dd0205000001b00000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3681 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3681 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3681 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3681
