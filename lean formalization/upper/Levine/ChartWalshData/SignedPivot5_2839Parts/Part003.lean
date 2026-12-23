import Levine.ChartWalshData.SignedPivot5_2839Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2839


namespace Levine.ChartWalshPrice.SignedPivot5_2839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2839 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2839


namespace Levine.ChartWalshPrice.SignedPivot5_2839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2839 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xc100b1, 0x1aa014a], 7, ![
    ⟨extendPacket0 0x1340174, extendPacket0 0x60486108⟩,
    ⟨extendPacket0 0x2201a2, extendPacket0 0x66427c02⟩,
    ⟨extendPacket0 0x1200151, extendPacket0 0x18244c01⟩,
    ⟨extendPacket0 0x1300030, extendPacket0 0x18300030⟩,
    ⟨extendPacket0 0x510140, extendPacket0 0x54011940⟩,
    ⟨extendPacket0 0xc801e0, extendPacket0 0x7c801b24⟩,
    ⟨extendPacket0 0x1c00108, extendPacket0 0x1b006780⟩], [
    ⟨16, [
      ⟨extendPacket0 0x220025, extendPacket0 0x20005, extendPacket0 0x42420909⟩,
      ⟨extendPacket0 0x140034, extendPacket0 0x50011, extendPacket0 0x48484848⟩,
      ⟨extendPacket0 0x360011, extendPacket0 0x70014, extendPacket0 0xa0a4141⟩], [
      ⟨0, 1, extendPacket0 0x7cb45c4⟩,
      ⟨0, 2, extendPacket0 0x40c1054f⟩,
      ⟨0, 4, extendPacket0 0x444201cc⟩,
      ⟨1, 2, extendPacket0 0x1b0348cc⟩,
      ⟨1, 4, extendPacket0 0x51540d08⟩,
      ⟨2, 4, extendPacket0 0x54f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2839


namespace Levine.ChartWalshPrice.SignedPivot5_2839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2839 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2839 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2839
