import Levine.ChartWalshData.SignedPivot4_1283Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 1283 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1283 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 1283 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket7 0x31, extendPacket7 0x5501⟩,
    ⟨extendPacket7 0x52, extendPacket7 0x6042⟩,
    ⟨extendPacket7 0xe4, extendPacket7 0x4408⟩,
    ⟨extendPacket7 0x88, extendPacket7 0x4580⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x50⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x3c20⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x3a00⟩], [
    ⟨16, [
      ⟨extendPacket7 0x21, extendPacket7 0x11, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x1e, extendPacket7 0x210c⟩,
      ⟨extendPacket7 0xe5, extendPacket7 0x35, extendPacket7 0x55⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x4a, extendPacket7 0x942⟩,
      ⟨extendPacket7 0xe1, extendPacket7 0x51, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x55, extendPacket7 0x505⟩], [
      ⟨0, 1, extendPacket7 0x528⟩,
      ⟨0, 2, extendPacket7 0x4422⟩,
      ⟨0, 3, extendPacket7 0x4422⟩,
      ⟨0, 4, extendPacket7 0x528⟩,
      ⟨0, 5, extendPacket7 0x4fb⟩,
      ⟨0, 6, extendPacket7 0x6908⟩,
      ⟨1, 2, extendPacket7 0x6652⟩,
      ⟨1, 3, extendPacket7 0x6328⟩,
      ⟨1, 4, extendPacket7 0x52⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨1, 6, extendPacket7 0x68db⟩,
      ⟨2, 5, extendPacket7 0x4a9⟩,
      ⟨3, 5, extendPacket7 0x52⟩,
      ⟨3, 6, extendPacket7 0xf08⟩,
      ⟨4, 6, extendPacket7 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x31, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x44, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x15, extendPacket7 0x45, extendPacket7 0x909⟩], [
      ⟨0, 1, extendPacket7 0x6781⟩,
      ⟨0, 2, extendPacket7 0x4422⟩,
      ⟨0, 3, extendPacket7 0x5603⟩,
      ⟨0, 6, extendPacket7 0x1801⟩,
      ⟨1, 2, extendPacket7 0x4a9⟩,
      ⟨1, 3, extendPacket7 0x6328⟩,
      ⟨1, 6, extendPacket7 0x6600⟩,
      ⟨2, 3, extendPacket7 0x528⟩,
      ⟨2, 6, extendPacket7 0x1688⟩,
      ⟨3, 6, extendPacket7 0x1709⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4c, extendPacket7 0x2c, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x5a, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0xe0, extendPacket7 0x60, extendPacket7 0x3030⟩], [
      ⟨0, 1, extendPacket7 0x52aa⟩,
      ⟨0, 2, extendPacket7 0x410a⟩,
      ⟨0, 3, extendPacket7 0x1688⟩,
      ⟨0, 4, extendPacket7 0x5782⟩,
      ⟨0, 5, extendPacket7 0x5782⟩,
      ⟨0, 6, extendPacket7 0x6600⟩,
      ⟨1, 2, extendPacket7 0x62fb⟩,
      ⟨1, 3, extendPacket7 0x23f1⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 5, extendPacket7 0x408b⟩,
      ⟨1, 6, extendPacket7 0x62fb⟩,
      ⟨2, 5, extendPacket7 0x52⟩,
      ⟨3, 5, extendPacket7 0x52⟩,
      ⟨3, 6, extendPacket7 0x528⟩,
      ⟨4, 6, extendPacket7 0x4a9⟩,
      ⟨5, 6, extendPacket7 0x4fb⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xeb, extendPacket7 0xb, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x4092⟩], [
      ⟨0, 1, extendPacket7 0x16da⟩,
      ⟨0, 2, extendPacket7 0x13a0⟩,
      ⟨0, 3, extendPacket7 0x52aa⟩,
      ⟨0, 5, extendPacket7 0x13f2⟩,
      ⟨1, 2, extendPacket7 0x6652⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨2, 3, extendPacket7 0x181⟩,
      ⟨2, 5, extendPacket7 0x52⟩,
      ⟨2, 6, extendPacket7 0x3003⟩,
      ⟨3, 5, extendPacket7 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xb6, extendPacket7 0x6, extendPacket7 0x2442⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x31, extendPacket7 0x550⟩,
      ⟨extendPacket7 0xea, extendPacket7 0x3a, extendPacket7 0x2112⟩], [
      ⟨0, 2, extendPacket7 0x4422⟩,
      ⟨0, 3, extendPacket7 0x410a⟩,
      ⟨0, 4, extendPacket7 0x4422⟩,
      ⟨0, 5, extendPacket7 0x4470⟩,
      ⟨1, 2, extendPacket7 0x6652⟩,
      ⟨1, 3, extendPacket7 0x637a⟩,
      ⟨1, 4, extendPacket7 0x62fb⟩,
      ⟨1, 5, extendPacket7 0x62fb⟩,
      ⟨3, 5, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x4b, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x6600⟩,
      ⟨0, 2, extendPacket7 0x45a3⟩,
      ⟨0, 4, extendPacket7 0x45a3⟩,
      ⟨0, 6, extendPacket7 0x6781⟩,
      ⟨1, 2, extendPacket7 0x4422⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 6, extendPacket7 0x408b⟩,
      ⟨2, 3, extendPacket7 0x181⟩,
      ⟨3, 4, extendPacket7 0x181⟩,
      ⟨3, 6, extendPacket7 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xee, extendPacket7 0x5e, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x6b, extendPacket7 0x8a2⟩], [
      ⟨0, 1, extendPacket7 0x2222⟩,
      ⟨0, 2, extendPacket7 0x13a0⟩,
      ⟨0, 3, extendPacket7 0x1688⟩,
      ⟨0, 4, extendPacket7 0x410a⟩,
      ⟨0, 5, extendPacket7 0x410a⟩,
      ⟨0, 6, extendPacket7 0x2d2a⟩,
      ⟨1, 2, extendPacket7 0x2222⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨1, 5, extendPacket7 0x408b⟩,
      ⟨2, 3, extendPacket7 0x181⟩,
      ⟨2, 6, extendPacket7 0x3a23⟩,
      ⟨3, 4, extendPacket7 0x181⟩,
      ⟨3, 5, extendPacket7 0x181⟩,
      ⟨3, 6, extendPacket7 0x1709⟩,
      ⟨4, 6, extendPacket7 0xa20⟩,
      ⟨5, 6, extendPacket7 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0x64, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x75, extendPacket7 0x2828⟩], [
      ⟨0, 1, extendPacket7 0x6600⟩,
      ⟨0, 2, extendPacket7 0x52aa⟩,
      ⟨0, 4, extendPacket7 0x4422⟩,
      ⟨0, 6, extendPacket7 0xa20⟩,
      ⟨1, 2, extendPacket7 0x6600⟩,
      ⟨1, 4, extendPacket7 0x62a9⟩,
      ⟨2, 4, extendPacket7 0x4a9⟩,
      ⟨2, 6, extendPacket7 0x3003⟩,
      ⟨4, 6, extendPacket7 0xa20⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 1283 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1283 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 1283 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283
