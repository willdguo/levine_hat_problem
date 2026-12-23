import Levine.ChartWalshData.SignedPivot4_3847Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3847 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3847 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3847


namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3847


namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3847 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3847


namespace Levine.ChartWalshPrice.SignedPivot4_3847

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3847 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7980⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0xc04⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0xc10⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x600⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0xc60⟩], [
    ⟨16, [
      ⟨extendPacket0 0x96, extendPacket0 0x16, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x89, extendPacket0 0x29, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x49, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x4c, extendPacket0 0x780⟩,
      ⟨extendPacket0 0xc5, extendPacket0 0x85, extendPacket0 0x2121⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x94, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x43, extendPacket0 0xa3, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x26bf⟩,
      ⟨0, 2, extendPacket0 0x49d7⟩,
      ⟨0, 3, extendPacket0 0x57b6⟩,
      ⟨0, 4, extendPacket0 0xee8⟩,
      ⟨0, 5, extendPacket0 0x51e2⟩,
      ⟨0, 6, extendPacket0 0x16dd⟩,
      ⟨0, 7, extendPacket0 0x19b4⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x6001⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨1, 5, extendPacket0 0x408b⟩,
      ⟨1, 7, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x19b4⟩,
      ⟨2, 4, extendPacket0 0x1e00⟩,
      ⟨2, 6, extendPacket0 0x1e00⟩,
      ⟨2, 7, extendPacket0 0x8dd⟩,
      ⟨3, 5, extendPacket0 0x181⟩,
      ⟨3, 6, extendPacket0 0x181⟩,
      ⟨4, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x42, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x46, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x78, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xdb, extendPacket0 0x8b, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x4, extendPacket0 0xa4, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0xb, extendPacket0 0xab, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x5002⟩,
      ⟨0, 2, extendPacket0 0x5656⟩,
      ⟨0, 3, extendPacket0 0x58be⟩,
      ⟨0, 4, extendPacket0 0x5f0a⟩,
      ⟨0, 5, extendPacket0 0x7d5⟩,
      ⟨0, 6, extendPacket0 0x1108⟩,
      ⟨0, 7, extendPacket0 0x1108⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x208a⟩,
      ⟨1, 4, extendPacket0 0x6001⟩,
      ⟨1, 5, extendPacket0 0x26bf⟩,
      ⟨1, 6, extendPacket0 0x46be⟩,
      ⟨1, 7, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x1835⟩,
      ⟨2, 4, extendPacket0 0x1e00⟩,
      ⟨2, 5, extendPacket0 0x16bc⟩,
      ⟨2, 6, extendPacket0 0x8bc⟩,
      ⟨2, 7, extendPacket0 0x8dd⟩,
      ⟨3, 4, extendPacket0 0x181⟩,
      ⟨3, 5, extendPacket0 0x7b4⟩,
      ⟨3, 6, extendPacket0 0x7b4⟩,
      ⟨3, 7, extendPacket0 0x181⟩,
      ⟨4, 6, extendPacket0 0xe89⟩,
      ⟨5, 6, extendPacket0 0xe89⟩,
      ⟨5, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x86, extendPacket0 0x26, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x9b, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x15, extendPacket0 0xa5, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0xaa, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x60, extendPacket0 0xd0, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x13, extendPacket0 0xd3, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x7109⟩,
      ⟨0, 2, extendPacket0 0x6f09⟩,
      ⟨0, 3, extendPacket0 0x8bc⟩,
      ⟨0, 4, extendPacket0 0x1e61⟩,
      ⟨0, 5, extendPacket0 0x1e61⟩,
      ⟨0, 6, extendPacket0 0x473f⟩,
      ⟨0, 7, extendPacket0 0x46be⟩,
      ⟨1, 2, extendPacket0 0x58be⟩,
      ⟨1, 6, extendPacket0 0x46be⟩,
      ⟨1, 7, extendPacket0 0x40ea⟩,
      ⟨2, 3, extendPacket0 0x1835⟩,
      ⟨2, 4, extendPacket0 0x1e00⟩,
      ⟨2, 5, extendPacket0 0x1e00⟩,
      ⟨2, 7, extendPacket0 0x1089⟩,
      ⟨3, 4, extendPacket0 0x181⟩,
      ⟨3, 5, extendPacket0 0x181⟩,
      ⟨3, 7, extendPacket0 0x61⟩,
      ⟨6, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x99, extendPacket0 0x19, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x31, extendPacket0 0x550⟩,
      ⟨extendPacket0 0x6c, extendPacket0 0x3c, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x3f, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x5637⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x95c⟩,
      ⟨0, 4, extendPacket0 0x1108⟩,
      ⟨0, 5, extendPacket0 0x58df⟩,
      ⟨1, 2, extendPacket0 0x7088⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨1, 5, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x181⟩,
      ⟨2, 4, extendPacket0 0x1089⟩,
      ⟨2, 5, extendPacket0 0x16bc⟩,
      ⟨3, 4, extendPacket0 0x181⟩,
      ⟨3, 5, extendPacket0 0x635⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1c, extendPacket0 0xdc, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xdd, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x12, extendPacket0 0xe2, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x3, extendPacket0 0xe3, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x44, extendPacket0 0xe4, extendPacket0 0x3030⟩], [
      ⟨0, 1, extendPacket0 0x408b⟩,
      ⟨0, 2, extendPacket0 0x408b⟩,
      ⟨0, 3, extendPacket0 0x16dd⟩,
      ⟨0, 4, extendPacket0 0x1e61⟩,
      ⟨0, 5, extendPacket0 0x16dd⟩,
      ⟨0, 7, extendPacket0 0x8bc⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 5, extendPacket0 0x635⟩,
      ⟨1, 6, extendPacket0 0x635⟩,
      ⟨2, 5, extendPacket0 0x635⟩,
      ⟨2, 6, extendPacket0 0x635⟩,
      ⟨3, 6, extendPacket0 0x635⟩,
      ⟨3, 7, extendPacket0 0x61⟩,
      ⟨4, 6, extendPacket0 0xe89⟩,
      ⟨4, 7, extendPacket0 0x61⟩,
      ⟨5, 6, extendPacket0 0xe89⟩,
      ⟨5, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x1, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x47, extendPacket0 0x7, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x8, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x16bc⟩,
      ⟨0, 2, extendPacket0 0x57b6⟩,
      ⟨0, 3, extendPacket0 0x4f83⟩,
      ⟨1, 2, extendPacket0 0x1835⟩,
      ⟨1, 3, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x19b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0xa, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x49, extendPacket0 0x39, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x3e, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0x4f, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x5637⟩,
      ⟨0, 2, extendPacket0 0x5637⟩,
      ⟨0, 4, extendPacket0 0x1835⟩,
      ⟨0, 5, extendPacket0 0x1089⟩,
      ⟨0, 6, extendPacket0 0x1089⟩,
      ⟨1, 2, extendPacket0 0x7834⟩,
      ⟨1, 4, extendPacket0 0x26bf⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x181⟩,
      ⟨2, 4, extendPacket0 0x1835⟩,
      ⟨2, 5, extendPacket0 0x1e00⟩,
      ⟨3, 4, extendPacket0 0x181⟩,
      ⟨3, 5, extendPacket0 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7, extendPacket0 0x47, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0xd6, extendPacket0 0x56, extendPacket0 0x120c⟩,
      ⟨extendPacket0 0xc6, extendPacket0 0x66, extendPacket0 0x1212⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x71, extendPacket0 0x55⟩], [
      ⟨0, 1, extendPacket0 0x20eb⟩,
      ⟨0, 2, extendPacket0 0x20eb⟩,
      ⟨0, 4, extendPacket0 0x8dd⟩,
      ⟨0, 5, extendPacket0 0x58df⟩,
      ⟨1, 4, extendPacket0 0x635⟩,
      ⟨1, 5, extendPacket0 0x46be⟩,
      ⟨2, 4, extendPacket0 0x16bc⟩,
      ⟨2, 5, extendPacket0 0x635⟩,
      ⟨4, 5, extendPacket0 0x635⟩,
      ⟨4, 6, extendPacket0 0xe89⟩,
      ⟨5, 6, extendPacket0 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x48, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x76, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x77, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x79, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x210b⟩,
      ⟨0, 2, extendPacket0 0x29b7⟩,
      ⟨0, 3, extendPacket0 0x181⟩,
      ⟨0, 4, extendPacket0 0x8bc⟩,
      ⟨1, 4, extendPacket0 0x635⟩,
      ⟨2, 4, extendPacket0 0x635⟩,
      ⟨3, 4, extendPacket0 0x7b4⟩,
      ⟨3, 5, extendPacket0 0x181⟩,
      ⟨4, 6, extendPacket0 0xe89⟩,
      ⟨5, 6, extendPacket0 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x4, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x72, extendPacket0 0x32, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x36, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x7088⟩,
      ⟨0, 2, extendPacket0 0x6634⟩,
      ⟨1, 2, extendPacket0 0x2836⟩,
      ⟨1, 4, extendPacket0 0x6001⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨2, 4, extendPacket0 0x1835⟩,
      ⟨2, 5, extendPacket0 0x1e00⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4e, extendPacket0 0x7e, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0xac, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x2, extendPacket0 0xd2, extendPacket0 0x66⟩], [
      ⟨0, 1, extendPacket0 0x7b4⟩,
      ⟨0, 2, extendPacket0 0x4e02⟩,
      ⟨0, 3, extendPacket0 0x4e02⟩,
      ⟨0, 4, extendPacket0 0x10e8⟩,
      ⟨0, 5, extendPacket0 0x40ea⟩,
      ⟨0, 7, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x410a⟩,
      ⟨1, 5, extendPacket0 0x46be⟩,
      ⟨1, 7, extendPacket0 0x40ea⟩,
      ⟨2, 4, extendPacket0 0x16bc⟩,
      ⟨2, 6, extendPacket0 0x8bc⟩,
      ⟨2, 7, extendPacket0 0x10e8⟩,
      ⟨3, 4, extendPacket0 0x635⟩,
      ⟨3, 7, extendPacket0 0x61⟩,
      ⟨4, 5, extendPacket0 0x635⟩,
      ⟨4, 7, extendPacket0 0x635⟩,
      ⟨5, 6, extendPacket0 0x8bc⟩,
      ⟨5, 7, extendPacket0 0x635⟩,
      ⟨6, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42, extendPacket0 0x92, extendPacket0 0x66⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x9a, extendPacket0 0x66⟩], [
      ⟨0, 1, extendPacket0 0x6180⟩,
      ⟨0, 2, extendPacket0 0x2836⟩,
      ⟨0, 3, extendPacket0 0x4e02⟩,
      ⟨1, 3, extendPacket0 0x410a⟩,
      ⟨3, 4, extendPacket0 0x635⟩,
      ⟨3, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5, extendPacket0 0x95, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x9d, extendPacket0 0x2d⟩], [
      ⟨0, 2, extendPacket0 0x19b4⟩,
      ⟨0, 3, extendPacket0 0x1e61⟩,
      ⟨2, 3, extendPacket0 0x1108⟩,
      ⟨3, 4, extendPacket0 0x635⟩,
      ⟨3, 7, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x45, extendPacket0 0xd5, extendPacket0 0x924⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0xda, extendPacket0 0x924⟩], [
      ⟨0, 1, extendPacket0 0x175c⟩,
      ⟨0, 2, extendPacket0 0x1fe0⟩,
      ⟨0, 3, extendPacket0 0x175c⟩,
      ⟨0, 4, extendPacket0 0x8bc⟩,
      ⟨0, 7, extendPacket0 0x8bc⟩,
      ⟨1, 2, extendPacket0 0x1835⟩,
      ⟨1, 4, extendPacket0 0x635⟩,
      ⟨1, 7, extendPacket0 0x61⟩,
      ⟨2, 3, extendPacket0 0x1835⟩,
      ⟨2, 4, extendPacket0 0x635⟩,
      ⟨2, 7, extendPacket0 0x61⟩,
      ⟨3, 4, extendPacket0 0x635⟩,
      ⟨3, 7, extendPacket0 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x70, extendPacket0 0xe0, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0xeb, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0xc, extendPacket0 0xec, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0xed, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x73, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x5, extendPacket0 0x2409⟩], [
      ⟨0, 1, extendPacket0 0x76bd⟩,
      ⟨0, 2, extendPacket0 0x26bf⟩,
      ⟨0, 3, extendPacket0 0x4e02⟩,
      ⟨0, 5, extendPacket0 0x46be⟩,
      ⟨0, 6, extendPacket0 0x46be⟩,
      ⟨0, 7, extendPacket0 0x4e02⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x408b⟩,
      ⟨1, 5, extendPacket0 0x46be⟩,
      ⟨1, 6, extendPacket0 0x408b⟩,
      ⟨1, 7, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x1089⟩,
      ⟨2, 5, extendPacket0 0x16bc⟩,
      ⟨2, 6, extendPacket0 0x16bc⟩,
      ⟨2, 7, extendPacket0 0x10e8⟩,
      ⟨3, 6, extendPacket0 0x635⟩,
      ⟨3, 7, extendPacket0 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3847
