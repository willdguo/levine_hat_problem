import Levine.ChartWalshData.SignedPivot4_2603Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2603


namespace Levine.ChartWalshPrice.SignedPivot4_2603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2603 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2603


namespace Levine.ChartWalshPrice.SignedPivot4_2603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2603 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x140014, 0x680028], 6, ![
    ⟨extendPacket0 0xa900a9, extendPacket0 0x18911891⟩,
    ⟨extendPacket0 0x2a002a, extendPacket0 0x19a219a2⟩,
    ⟨extendPacket0 0xc80040, extendPacket0 0x48840504⟩,
    ⟨extendPacket0 0xbc00bc, extendPacket0 0x35a835a8⟩,
    ⟨extendPacket0 0x6000e8, extendPacket0 0x54048c0⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x32003200⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a002a, extendPacket0 0x20002, extendPacket0 0x8a208a2⟩,
      ⟨extendPacket0 0x150015, extendPacket0 0x90009, extendPacket0 0xc210c21⟩,
      ⟨extendPacket0 0x3f003f, extendPacket0 0xb000b, extendPacket0 0x4830483⟩], [
      ⟨0, 1, extendPacket0 0x8070843⟩,
      ⟨0, 3, extendPacket0 0x8a208a2⟩,
      ⟨1, 3, extendPacket0 0x4620426⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2603


namespace Levine.ChartWalshPrice.SignedPivot4_2603

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2603 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2603 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2603
