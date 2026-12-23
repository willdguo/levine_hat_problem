import Levine.ChartWalshData.SignedPivot4_2036Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2036 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2036 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x78], 7, ![
    ⟨extendPacket0 0xd1, extendPacket0 0x7001⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x4302⟩,
    ⟨extendPacket0 0xfc, extendPacket0 0x2288⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2404⟩,
    ⟨extendPacket0 0x98, extendPacket0 0x5b90⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x5ba0⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x5ac0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0x25, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x28, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x2d, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x36, extendPacket0 0x2e, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x36, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x5278⟩,
      ⟨0, 2, extendPacket0 0x5278⟩,
      ⟨0, 3, extendPacket0 0x4477⟩,
      ⟨0, 4, extendPacket0 0x680e⟩,
      ⟨1, 2, extendPacket0 0x41b9⟩,
      ⟨1, 3, extendPacket0 0x6336⟩,
      ⟨1, 4, extendPacket0 0x4803⟩,
      ⟨2, 3, extendPacket0 0x2673⟩,
      ⟨2, 4, extendPacket0 0x1ca⟩,
      ⟨3, 4, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x51, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x98, extendPacket0 0x10, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x2b, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x2277⟩,
      ⟨0, 2, extendPacket0 0x282⟩,
      ⟨0, 3, extendPacket0 0x5406⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x200d⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x200d⟩,
      ⟨1, 4, extendPacket0 0x282⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨2, 3, extendPacket0 0x686⟩,
      ⟨2, 4, extendPacket0 0x282⟩,
      ⟨2, 5, extendPacket0 0x282⟩,
      ⟨3, 4, extendPacket0 0x404⟩,
      ⟨3, 5, extendPacket0 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x18, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x9b, extendPacket0 0x23, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x33, extendPacket0 0x1122⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x35, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x1339⟩,
      ⟨0, 2, extendPacket0 0x42f1⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x4803⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x3b0⟩,
      ⟨1, 3, extendPacket0 0x4141⟩,
      ⟨1, 4, extendPacket0 0xa0a⟩,
      ⟨1, 5, extendPacket0 0x41b9⟩,
      ⟨2, 4, extendPacket0 0x282⟩,
      ⟨2, 5, extendPacket0 0x132⟩,
      ⟨3, 4, extendPacket0 0x888⟩,
      ⟨4, 5, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x33, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x5, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x6, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x120b⟩,
      ⟨0, 2, extendPacket0 0x728d⟩,
      ⟨1, 2, extendPacket0 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9e, extendPacket0 0xe, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x1b, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x35, extendPacket0 0x1d, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x433b⟩,
      ⟨0, 2, extendPacket0 0x2277⟩,
      ⟨0, 3, extendPacket0 0x607e⟩,
      ⟨0, 4, extendPacket0 0x6086⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x460d⟩,
      ⟨1, 4, extendPacket0 0x43c3⟩,
      ⟨2, 3, extendPacket0 0x2673⟩,
      ⟨2, 4, extendPacket0 0x282⟩,
      ⟨3, 4, extendPacket0 0x200d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9d, extendPacket0 0x3d, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x41, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x44, extendPacket0 0x3048⟩], [
      ⟨0, 2, extendPacket0 0x200d⟩,
      ⟨0, 3, extendPacket0 0x1071⟩,
      ⟨0, 4, extendPacket0 0x1089⟩,
      ⟨0, 5, extendPacket0 0x1089⟩,
      ⟨0, 6, extendPacket0 0x1071⟩,
      ⟨2, 3, extendPacket0 0xf8⟩,
      ⟨2, 4, extendPacket0 0x1ca⟩,
      ⟨2, 5, extendPacket0 0x1ca⟩,
      ⟨2, 6, extendPacket0 0xf8⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x42, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x47, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x99, extendPacket0 0x49, extendPacket0 0xa41⟩], [
      ⟨0, 1, extendPacket0 0x213f⟩,
      ⟨0, 2, extendPacket0 0x4073⟩,
      ⟨0, 3, extendPacket0 0x4073⟩,
      ⟨0, 4, extendPacket0 0x888⟩,
      ⟨0, 6, extendPacket0 0xf8⟩,
      ⟨1, 2, extendPacket0 0x6336⟩,
      ⟨1, 3, extendPacket0 0x4209⟩,
      ⟨1, 4, extendPacket0 0x888⟩,
      ⟨1, 6, extendPacket0 0xf8⟩,
      ⟨3, 4, extendPacket0 0x888⟩,
      ⟨3, 6, extendPacket0 0xf8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2036 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2036 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2036 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036
