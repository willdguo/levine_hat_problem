import Levine.ChartWalshData.SignedPivot4_4491Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4491 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4491 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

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

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0x72, extendPacket3 0x6112⟩,
    ⟨extendPacket3 0xa4, extendPacket3 0x4118⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x4180⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x3820⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x3e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2f, extendPacket3 0xf, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0xc6, extendPacket3 0x16, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0xd8, extendPacket3 0x18, extendPacket3 0x4114⟩,
      ⟨extendPacket3 0xe9, extendPacket3 0x19, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x21, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x31, extendPacket3 0x505⟩], [
      ⟨0, 1, extendPacket3 0x143e⟩,
      ⟨0, 2, extendPacket3 0x143e⟩,
      ⟨0, 3, extendPacket3 0x4141⟩,
      ⟨0, 5, extendPacket3 0x1221⟩,
      ⟨1, 3, extendPacket3 0x2222⟩,
      ⟨1, 4, extendPacket3 0x415f⟩,
      ⟨1, 5, extendPacket3 0x4095⟩,
      ⟨2, 3, extendPacket3 0x1e⟩,
      ⟨2, 4, extendPacket3 0x1e⟩,
      ⟨3, 6, extendPacket3 0x3003⟩,
      ⟨4, 5, extendPacket3 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x72, extendPacket3 0x2, extendPacket3 0x2112⟩,
      ⟨extendPacket3 0xe7, extendPacket3 0x7, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x11, extendPacket3 0x1414⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x12, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x143e⟩,
      ⟨0, 2, extendPacket3 0x143e⟩,
      ⟨0, 4, extendPacket3 0x143e⟩,
      ⟨1, 2, extendPacket3 0x4141⟩,
      ⟨1, 3, extendPacket3 0x415f⟩,
      ⟨1, 4, extendPacket3 0x62b7⟩,
      ⟨2, 3, extendPacket3 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe, extendPacket3 0x1e, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x2c, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x42, extendPacket3 0x32, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0xe6, extendPacket3 0x36, extendPacket3 0x2112⟩], [
      ⟨0, 1, extendPacket3 0x1d4⟩,
      ⟨0, 2, extendPacket3 0x52b4⟩,
      ⟨0, 3, extendPacket3 0x5360⟩,
      ⟨1, 2, extendPacket3 0x1e⟩,
      ⟨1, 3, extendPacket3 0x23e8⟩,
      ⟨2, 4, extendPacket3 0x1e⟩,
      ⟨2, 5, extendPacket3 0x1e⟩,
      ⟨2, 6, extendPacket3 0x3003⟩,
      ⟨3, 4, extendPacket3 0x1d4⟩,
      ⟨3, 5, extendPacket3 0x408b⟩,
      ⟨3, 6, extendPacket3 0x3003⟩,
      ⟨4, 5, extendPacket3 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd9, extendPacket3 0x29, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x45, extendPacket3 0xc21⟩,
      ⟨extendPacket3 0xec, extendPacket3 0x4c, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x64, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0x223c⟩,
      ⟨0, 2, extendPacket3 0x54b5⟩,
      ⟨0, 3, extendPacket3 0x5561⟩,
      ⟨0, 5, extendPacket3 0x7cb⟩,
      ⟨0, 6, extendPacket3 0x7ca9⟩,
      ⟨1, 2, extendPacket3 0x4141⟩,
      ⟨1, 3, extendPacket3 0x4141⟩,
      ⟨1, 5, extendPacket3 0x4095⟩,
      ⟨1, 6, extendPacket3 0x4141⟩,
      ⟨2, 3, extendPacket3 0x1e⟩,
      ⟨2, 5, extendPacket3 0x1ca⟩,
      ⟨3, 5, extendPacket3 0x4141⟩,
      ⟨3, 6, extendPacket3 0x1801⟩,
      ⟨5, 6, extendPacket3 0x13eb⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe2, extendPacket3 0x52, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x55, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x6b, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x74, extendPacket3 0x5028⟩], [
      ⟨0, 1, extendPacket3 0x13eb⟩,
      ⟨0, 2, extendPacket3 0x123f⟩,
      ⟨0, 3, extendPacket3 0x4141⟩,
      ⟨0, 4, extendPacket3 0x123f⟩,
      ⟨0, 5, extendPacket3 0x1221⟩,
      ⟨0, 6, extendPacket3 0xa20⟩,
      ⟨1, 2, extendPacket3 0x4095⟩,
      ⟨1, 3, extendPacket3 0x2222⟩,
      ⟨1, 4, extendPacket3 0x415f⟩,
      ⟨1, 5, extendPacket3 0x1e⟩,
      ⟨2, 4, extendPacket3 0x1d4⟩,
      ⟨2, 5, extendPacket3 0x1e⟩,
      ⟨3, 6, extendPacket3 0x2802⟩,
      ⟨4, 6, extendPacket3 0x1801⟩,
      ⟨5, 6, extendPacket3 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2e, extendPacket3 0x3e, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x44, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5a, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0x5360⟩,
      ⟨0, 3, extendPacket3 0x5360⟩,
      ⟨1, 2, extendPacket3 0x1ca⟩,
      ⟨1, 3, extendPacket3 0x4141⟩,
      ⟨1, 4, extendPacket3 0x23e8⟩,
      ⟨1, 5, extendPacket3 0x62b7⟩,
      ⟨1, 6, extendPacket3 0x3bf7⟩,
      ⟨2, 3, extendPacket3 0x1ca⟩,
      ⟨2, 4, extendPacket3 0x1ca⟩,
      ⟨2, 5, extendPacket3 0x1e⟩,
      ⟨2, 6, extendPacket3 0xa3e⟩,
      ⟨3, 5, extendPacket3 0x408b⟩,
      ⟨3, 6, extendPacket3 0x3be9⟩,
      ⟨4, 6, extendPacket3 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf, extendPacket3 0x2f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x4b, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x1d4⟩,
      ⟨0, 2, extendPacket3 0x54b5⟩,
      ⟨0, 3, extendPacket3 0x5360⟩,
      ⟨0, 5, extendPacket3 0x601⟩,
      ⟨0, 6, extendPacket3 0x601⟩,
      ⟨1, 2, extendPacket3 0x6363⟩,
      ⟨1, 3, extendPacket3 0x637d⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x1ca⟩,
      ⟨2, 3, extendPacket3 0x1d4⟩,
      ⟨2, 6, extendPacket3 0x3003⟩,
      ⟨3, 5, extendPacket3 0x408b⟩,
      ⟨3, 6, extendPacket3 0x31c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x5b, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x1d4⟩,
      ⟨0, 2, extendPacket3 0x54b5⟩,
      ⟨0, 3, extendPacket3 0x5360⟩,
      ⟨0, 5, extendPacket3 0x601⟩,
      ⟨0, 6, extendPacket3 0x601⟩,
      ⟨1, 2, extendPacket3 0x6363⟩,
      ⟨1, 3, extendPacket3 0x637d⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x1ca⟩,
      ⟨2, 3, extendPacket3 0x1d4⟩,
      ⟨2, 6, extendPacket3 0x3003⟩,
      ⟨3, 5, extendPacket3 0x408b⟩,
      ⟨3, 6, extendPacket3 0x31c9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491
