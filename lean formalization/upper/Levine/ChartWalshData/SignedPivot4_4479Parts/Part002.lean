import Levine.ChartWalshData.SignedPivot4_4479Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479


namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4479 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479


namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4479 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x4801⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6112⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x6318⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6380⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1a20⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1c00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2e, extendPacket0 0x3e, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x5d, extendPacket0 0x120c⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x64, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x6a, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x86, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x88, extendPacket0 0x780⟩], [
      ⟨0, 1, extendPacket0 0x1d4⟩,
      ⟨0, 2, extendPacket0 0x4caa⟩,
      ⟨0, 3, extendPacket0 0x4d60⟩,
      ⟨0, 4, extendPacket0 0x1e⟩,
      ⟨0, 6, extendPacket0 0x4e02⟩,
      ⟨0, 7, extendPacket0 0x588a⟩,
      ⟨1, 2, extendPacket0 0x4141⟩,
      ⟨1, 3, extendPacket0 0x43f7⟩,
      ⟨1, 4, extendPacket0 0x1e⟩,
      ⟨1, 5, extendPacket0 0x1ca⟩,
      ⟨1, 6, extendPacket0 0x5a3c⟩,
      ⟨1, 7, extendPacket0 0x4caa⟩,
      ⟨2, 5, extendPacket0 0x1d4⟩,
      ⟨2, 6, extendPacket0 0x2b6⟩,
      ⟨2, 7, extendPacket0 0xe89⟩,
      ⟨3, 5, extendPacket0 0x1ca⟩,
      ⟨3, 6, extendPacket0 0x15ea⟩,
      ⟨3, 7, extendPacket0 0xdeb⟩,
      ⟨4, 5, extendPacket0 0x1e⟩,
      ⟨4, 6, extendPacket0 0x1696⟩,
      ⟨6, 7, extendPacket0 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x72, extendPacket0 0x2, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0xc8, extendPacket0 0x8, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x62, extendPacket0 0x12, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0xc6, extendPacket0 0x16, extendPacket0 0x1e⟩], [
      ⟨1, 2, extendPacket0 0x2140⟩,
      ⟨1, 3, extendPacket0 0x408b⟩,
      ⟨1, 4, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x1ca⟩,
      ⟨2, 4, extendPacket0 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x19, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0xd1, extendPacket0 0x21, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x27, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x2c, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x32, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x2cab⟩,
      ⟨0, 2, extendPacket0 0x408b⟩,
      ⟨0, 3, extendPacket0 0x1ca⟩,
      ⟨0, 4, extendPacket0 0x1e⟩,
      ⟨1, 2, extendPacket0 0x415f⟩,
      ⟨1, 3, extendPacket0 0x223c⟩,
      ⟨1, 4, extendPacket0 0x415f⟩,
      ⟨1, 5, extendPacket0 0x2140⟩,
      ⟨1, 6, extendPacket0 0xe89⟩,
      ⟨2, 3, extendPacket0 0x1ca⟩,
      ⟨2, 5, extendPacket0 0x362⟩,
      ⟨3, 4, extendPacket0 0x1d4⟩,
      ⟨3, 5, extendPacket0 0x2a8⟩,
      ⟨4, 5, extendPacket0 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf6, extendPacket0 0x26, extendPacket0 0x348⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x29, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x37, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x44, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x4d, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x6001⟩,
      ⟨0, 2, extendPacket0 0x2a8⟩,
      ⟨0, 3, extendPacket0 0xc21⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0xdeb⟩,
      ⟨0, 6, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x23e8⟩,
      ⟨1, 3, extendPacket0 0x2140⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨1, 6, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x1ca⟩,
      ⟨2, 5, extendPacket0 0x2a8⟩,
      ⟨2, 6, extendPacket0 0xe89⟩,
      ⟨3, 5, extendPacket0 0x2a8⟩,
      ⟨3, 6, extendPacket0 0x1688⟩,
      ⟨4, 5, extendPacket0 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x23, extendPacket0 0x63, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x74, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x7a, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x8f, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x98, extendPacket0 0x780⟩], [
      ⟨0, 1, extendPacket0 0x1ca⟩,
      ⟨0, 2, extendPacket0 0xc21⟩,
      ⟨0, 3, extendPacket0 0xdeb⟩,
      ⟨0, 4, extendPacket0 0x4caa⟩,
      ⟨0, 5, extendPacket0 0x408b⟩,
      ⟨0, 6, extendPacket0 0x4223⟩,
      ⟨0, 7, extendPacket0 0x54ab⟩,
      ⟨1, 2, extendPacket0 0x362⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨1, 5, extendPacket0 0x415f⟩,
      ⟨1, 6, extendPacket0 0x557f⟩,
      ⟨1, 7, extendPacket0 0x4d7e⟩,
      ⟨2, 3, extendPacket0 0x2b6⟩,
      ⟨2, 4, extendPacket0 0x362⟩,
      ⟨2, 5, extendPacket0 0x1d4⟩,
      ⟨2, 6, extendPacket0 0x1ab7⟩,
      ⟨2, 7, extendPacket0 0xe97⟩,
      ⟨3, 4, extendPacket0 0x1ca⟩,
      ⟨3, 5, extendPacket0 0x362⟩,
      ⟨4, 6, extendPacket0 0x1420⟩,
      ⟨4, 7, extendPacket0 0xc21⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9, extendPacket0 0x39, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x71, extendPacket0 0x41, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x53, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x5a, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0xdeb⟩,
      ⟨0, 3, extendPacket0 0x1ca⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x4caa⟩,
      ⟨0, 6, extendPacket0 0x4caa⟩,
      ⟨1, 3, extendPacket0 0x208a⟩,
      ⟨1, 4, extendPacket0 0x4141⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨1, 6, extendPacket0 0x7421⟩,
      ⟨2, 4, extendPacket0 0x362⟩,
      ⟨3, 5, extendPacket0 0x2a8⟩,
      ⟨3, 6, extendPacket0 0x2a8⟩,
      ⟨4, 6, extendPacket0 0x1420⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x27, extendPacket0 0x7, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1e, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x43, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x4d7e⟩,
      ⟨0, 2, extendPacket0 0xc3f⟩,
      ⟨0, 6, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x362⟩,
      ⟨1, 3, extendPacket0 0x415f⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨1, 6, extendPacket0 0x4fd6⟩,
      ⟨2, 3, extendPacket0 0x1e⟩,
      ⟨2, 4, extendPacket0 0x1ca⟩,
      ⟨2, 6, extendPacket0 0xe97⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479


namespace Levine.ChartWalshPrice.SignedPivot4_4479

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4479 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4479 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4479
