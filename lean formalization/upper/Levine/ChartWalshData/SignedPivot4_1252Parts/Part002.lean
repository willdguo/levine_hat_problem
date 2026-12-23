import Levine.ChartWalshData.SignedPivot4_1252Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1252 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1252 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x54, 0x79], 6, ![
    ⟨extendPacket0 0x52, extendPacket0 0x6042⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x5821⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x624⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x74d0⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7e08⟩,
    ⟨extendPacket0 0x80, extendPacket0 0xb00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb, extendPacket0 0xb, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x9, extendPacket0 0xe, extendPacket0 0x285⟩,
      ⟨extendPacket0 0xd0, extendPacket0 0x24, extendPacket0 0x924⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x28, extendPacket0 0x780⟩], [
      ⟨0, 1, extendPacket0 0x909⟩,
      ⟨0, 2, extendPacket0 0x4470⟩,
      ⟨0, 5, extendPacket0 0x4049⟩,
      ⟨1, 2, extendPacket0 0x4937⟩,
      ⟨1, 3, extendPacket0 0xda0⟩,
      ⟨1, 5, extendPacket0 0x4a1e⟩,
      ⟨2, 3, extendPacket0 0x3ce⟩,
      ⟨2, 5, extendPacket0 0x735⟩,
      ⟨3, 5, extendPacket0 0x3ce⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2, extendPacket0 0x5, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x23, extendPacket0 0x23, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x26, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x77⟩,
      ⟨0, 2, extendPacket0 0x472e⟩,
      ⟨0, 5, extendPacket0 0x4317⟩,
      ⟨1, 2, extendPacket0 0x4317⟩,
      ⟨1, 3, extendPacket0 0x44e⟩,
      ⟨1, 5, extendPacket0 0x403e⟩,
      ⟨2, 5, extendPacket0 0x735⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1252 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1252 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252
