import Levine.ChartWalshData.SignedPivot5_3481Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3481 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3481 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3481 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3481 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x79011100710057], 8, ![
    ⟨extendPacket0 0x16200a201620131, extendPacket0 0x3702600237020501⟩,
    ⟨extendPacket0 0xb4017400b40162, extendPacket0 0x7e0829087e083702⟩,
    ⟨extendPacket0 0xf1000800080008, extendPacket0 0x52017f807f807f80⟩,
    ⟨extendPacket0 0x10000f100f10100, extendPacket0 0x5004520152015004⟩,
    ⟨extendPacket0 0xd000c000d000b4, extendPacket0 0x710070407107e08⟩,
    ⟨extendPacket0 0x800080008000d0, extendPacket0 0x620062006200710⟩,
    ⟨extendPacket0 0xe000e000e00080, extendPacket0 0x740074007400620⟩,
    ⟨extendPacket0 0x1c8011001000120, extendPacket0 0x2880501050045040⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d6000800080008, extendPacket0 0x3000400040004, extendPacket0 0x410a2d0033000780⟩,
      ⟨extendPacket0 0x27005300450031, extendPacket0 0xf0009000a0009, extendPacket0 0x4803300324090505⟩,
      ⟨extendPacket0 0x1e2006a006c0039, extendPacket0 0x2100150016000d, extendPacket0 0x1122180606180285⟩,
      ⟨extendPacket0 0x34003100210008, extendPacket0 0x22001800180004, extendPacket0 0x2828050511110000⟩,
      ⟨extendPacket0 0x13000800080008, extendPacket0 0x2d000400040004, extendPacket0 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7b29094461d50528⟩,
      ⟨0, 2, extendPacket0 0x7088226f360404bb⟩,
      ⟨0, 3, extendPacket0 0x22f1226f75a00528⟩,
      ⟨0, 4, extendPacket0 0x214606010792⟩,
      ⟨0, 5, extendPacket0 0x329000000000000⟩,
      ⟨1, 2, extendPacket0 0x4885000003295919⟩,
      ⟨1, 3, extendPacket0 0x5af1000002fb52b8⟩,
      ⟨1, 4, extendPacket0 0x28021afc0da0⟩,
      ⟨1, 5, extendPacket0 0x1afc000000000000⟩,
      ⟨2, 3, extendPacket0 0x175c000010ce⟩,
      ⟨2, 4, extendPacket0 0x175c095a0000⟩,
      ⟨2, 5, extendPacket0 0x100f000000000000⟩,
      ⟨3, 4, extendPacket0 0x2e502fb0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x45003900290053, extendPacket0 0x6001c001c0003, extendPacket0 0x24092a802a803003⟩,
      ⟨extendPacket0 0x2100220034003f, extendPacket0 0x14002100220037, extendPacket0 0x4411222228283003⟩,
      ⟨extendPacket0 0xb2002a003c0053, extendPacket0 0x19002500260003, extendPacket0 0x600608a202a80000⟩,
      ⟨extendPacket0 0x6003900290053, extendPacket0 0x1b001c001c0003, extendPacket0 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x268b689161d50000⟩,
      ⟨0, 2, extendPacket0 0x62fc409322710329⟩,
      ⟨0, 3, extendPacket0 0x21d862fc67d40000⟩,
      ⟨0, 4, extendPacket0 0x24f0000030050193⟩,
      ⟨0, 5, extendPacket0 0x30050329⟩,
      ⟨1, 2, extendPacket0 0x400d63300888395f⟩,
      ⟨1, 3, extendPacket0 0x400d09440c720000⟩,
      ⟨1, 4, extendPacket0 0x27b23a313a63a76⟩,
      ⟨1, 5, extendPacket0 0x2802180723a3⟩,
      ⟨2, 3, extendPacket0 0x43ba01d20000⟩,
      ⟨2, 4, extendPacket0 0x27b0ba108880000⟩,
      ⟨2, 5, extendPacket0 0x2e502fb1846⟩,
      ⟨3, 4, extendPacket0 0x152000000000000⟩,
      ⟨4, 5, extendPacket0 0xba1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481
