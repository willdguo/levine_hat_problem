import Levine.ChartWalshData.SignedPivot4_3856Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3856 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3856 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856


namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3856 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856


namespace Levine.ChartWalshPrice.SignedPivot4_3856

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

end Levine.ChartWalshPrice.SignedPivot4_3856


namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x18], 7, ![
    ⟨extendPacket1 0x59, extendPacket1 0x2cc1⟩,
    ⟨extendPacket1 0x62, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0x7c, extendPacket1 0x188⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1804⟩,
    ⟨extendPacket1 0xd8, extendPacket1 0x6190⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x600⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x1860⟩], [
    ⟨16, [
      ⟨extendPacket1 0xd8, extendPacket1 0x10, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x21, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x22, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x27, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x86, extendPacket1 0x36, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x3e, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x4a, extendPacket1 0x66⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x52, extendPacket1 0x8a2⟩], [
      ⟨0, 1, extendPacket1 0x4e57⟩,
      ⟨0, 2, extendPacket1 0xfa5⟩,
      ⟨0, 3, extendPacket1 0x1860⟩,
      ⟨0, 4, extendPacket1 0x40ea⟩,
      ⟨0, 5, extendPacket1 0xf8⟩,
      ⟨0, 6, extendPacket1 0x10dc⟩,
      ⟨1, 2, extendPacket1 0x181⟩,
      ⟨1, 4, extendPacket1 0x6001⟩,
      ⟨1, 5, extendPacket1 0x6600⟩,
      ⟨2, 3, extendPacket1 0x8bc⟩,
      ⟨2, 4, extendPacket1 0x181⟩,
      ⟨2, 5, extendPacket1 0x181⟩,
      ⟨3, 4, extendPacket1 0x8bc⟩,
      ⟨3, 5, extendPacket1 0x825⟩,
      ⟨3, 6, extendPacket1 0x825⟩,
      ⟨4, 5, extendPacket1 0x601⟩,
      ⟨4, 6, extendPacket1 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x47, extendPacket1 0x7, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xa4, extendPacket1 0x14, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x550⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x66f8⟩,
      ⟨0, 2, extendPacket1 0x778⟩,
      ⟨0, 3, extendPacket1 0x20eb⟩,
      ⟨0, 4, extendPacket1 0x60f9⟩,
      ⟨1, 2, extendPacket1 0x118⟩,
      ⟨1, 3, extendPacket1 0x2013⟩,
      ⟨1, 4, extendPacket1 0x408b⟩,
      ⟨2, 3, extendPacket1 0x181⟩,
      ⟨2, 4, extendPacket1 0x118⟩,
      ⟨3, 4, extendPacket1 0x99⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3c, extendPacket1 0x24, extendPacket1 0x780⟩,
      ⟨extendPacket1 0xc0, extendPacket1 0x28, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x38, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x4b, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x53, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x6098⟩,
      ⟨0, 3, extendPacket1 0x1801⟩,
      ⟨0, 4, extendPacket1 0x825⟩,
      ⟨1, 3, extendPacket1 0x3812⟩,
      ⟨1, 4, extendPacket1 0x408b⟩,
      ⟨1, 5, extendPacket1 0x6001⟩,
      ⟨1, 6, extendPacket1 0x6001⟩,
      ⟨2, 3, extendPacket1 0x181⟩,
      ⟨2, 4, extendPacket1 0x181⟩,
      ⟨2, 5, extendPacket1 0x601⟩,
      ⟨3, 4, extendPacket1 0x1801⟩,
      ⟨3, 5, extendPacket1 0x1e00⟩,
      ⟨3, 6, extendPacket1 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x60, extendPacket1 0x68, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x6a, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x6c, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x73, extendPacket1 0x2112⟩,
      ⟨extendPacket1 0x44, extendPacket1 0x74, extendPacket1 0x78⟩], [
      ⟨0, 1, extendPacket1 0x26ea⟩,
      ⟨0, 2, extendPacket1 0x660⟩,
      ⟨0, 4, extendPacket1 0x118⟩,
      ⟨1, 2, extendPacket1 0x181⟩,
      ⟨1, 3, extendPacket1 0x2013⟩,
      ⟨1, 4, extendPacket1 0x2013⟩,
      ⟨1, 5, extendPacket1 0x601⟩,
      ⟨1, 6, extendPacket1 0x61⟩,
      ⟨2, 3, extendPacket1 0x118⟩,
      ⟨2, 4, extendPacket1 0x118⟩,
      ⟨3, 6, extendPacket1 0x61⟩,
      ⟨4, 6, extendPacket1 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x46, extendPacket1 0x1e, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x39, extendPacket1 0x55⟩,
      ⟨extendPacket1 0xa0, extendPacket1 0x40, extendPacket1 0x1860⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x4d, extendPacket1 0x2d⟩], [
      ⟨0, 2, extendPacket1 0x8dd⟩,
      ⟨0, 3, extendPacket1 0x1860⟩,
      ⟨0, 4, extendPacket1 0x8dd⟩,
      ⟨0, 5, extendPacket1 0x8dd⟩,
      ⟨0, 6, extendPacket1 0x18f9⟩,
      ⟨1, 2, extendPacket1 0x99⟩,
      ⟨1, 3, extendPacket1 0x1801⟩,
      ⟨1, 4, extendPacket1 0x99⟩,
      ⟨2, 3, extendPacket1 0x1024⟩,
      ⟨2, 4, extendPacket1 0x99⟩,
      ⟨2, 6, extendPacket1 0xf8⟩,
      ⟨3, 4, extendPacket1 0x1024⟩,
      ⟨3, 5, extendPacket1 0x825⟩,
      ⟨3, 6, extendPacket1 0x1024⟩,
      ⟨4, 5, extendPacket1 0x99⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4, extendPacket1 0x54, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x45, extendPacket1 0x6d, extendPacket1 0x2828⟩], [
      ⟨0, 2, extendPacket1 0x208a⟩,
      ⟨0, 3, extendPacket1 0x38ea⟩,
      ⟨0, 4, extendPacket1 0x28ce⟩,
      ⟨0, 5, extendPacket1 0x28ce⟩,
      ⟨0, 6, extendPacket1 0x1024⟩,
      ⟨2, 3, extendPacket1 0x99⟩,
      ⟨2, 4, extendPacket1 0x208a⟩,
      ⟨2, 5, extendPacket1 0x99⟩,
      ⟨3, 6, extendPacket1 0x61⟩,
      ⟨4, 6, extendPacket1 0x61⟩,
      ⟨5, 6, extendPacket1 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1d, extendPacket1 0x75, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x59, extendPacket1 0x1, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x5, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0xd9, extendPacket1 0x9, extendPacket1 0x1441⟩], [
      ⟨0, 2, extendPacket1 0xe24⟩,
      ⟨0, 3, extendPacket1 0x1e61⟩,
      ⟨0, 4, extendPacket1 0x825⟩,
      ⟨0, 5, extendPacket1 0x825⟩,
      ⟨0, 6, extendPacket1 0x1801⟩,
      ⟨2, 3, extendPacket1 0x1801⟩,
      ⟨2, 4, extendPacket1 0x208a⟩,
      ⟨2, 5, extendPacket1 0x99⟩,
      ⟨2, 6, extendPacket1 0x99⟩,
      ⟨3, 4, extendPacket1 0x1801⟩,
      ⟨3, 5, extendPacket1 0x1801⟩,
      ⟨3, 6, extendPacket1 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856
