import Levine.ChartWalshData.SignedPivot4_2585Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2585 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2585 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket0 0xe2, extendPacket0 0x7822⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7d38⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6180⟩,
    ⟨extendPacket0 0x71, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x504⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x540⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x5, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x15, extendPacket0 0xa, extendPacket0 0x909⟩,
      ⟨extendPacket0 0xdd, extendPacket0 0xe, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x12, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x1801⟩,
      ⟨0, 2, extendPacket0 0x1cc⟩,
      ⟨0, 4, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x1d4⟩,
      ⟨1, 3, extendPacket0 0x18⟩,
      ⟨1, 4, extendPacket0 0x18⟩,
      ⟨2, 3, extendPacket0 0x13c7⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3f, extendPacket0 0xf, extendPacket0 0x483⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x17, extendPacket0 0x186⟩,
      ⟨extendPacket0 0xd3, extendPacket0 0x19, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x3281⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x52aa⟩,
      ⟨0, 4, extendPacket0 0x32ab⟩,
      ⟨1, 2, extendPacket0 0x2146⟩,
      ⟨1, 3, extendPacket0 0x1221⟩,
      ⟨1, 4, extendPacket0 0x666⟩,
      ⟨2, 3, extendPacket0 0x408b⟩,
      ⟨2, 4, extendPacket0 0x26c6⟩,
      ⟨3, 4, extendPacket0 0x13c7⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b, extendPacket0 0x1d, extendPacket0 0x483⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x35, extendPacket0 0x186⟩,
      ⟨extendPacket0 0xd7, extendPacket0 0x3b, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x3281⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x52aa⟩,
      ⟨0, 4, extendPacket0 0x20a0⟩,
      ⟨0, 5, extendPacket0 0x120b⟩,
      ⟨1, 2, extendPacket0 0x2146⟩,
      ⟨1, 3, extendPacket0 0x1221⟩,
      ⟨1, 4, extendPacket0 0x1e6⟩,
      ⟨1, 5, extendPacket0 0x780⟩,
      ⟨2, 3, extendPacket0 0x408b⟩,
      ⟨2, 4, extendPacket0 0x2146⟩,
      ⟨2, 5, extendPacket0 0x780⟩,
      ⟨3, 4, extendPacket0 0x1cc⟩,
      ⟨3, 5, extendPacket0 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2585 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2585 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585
