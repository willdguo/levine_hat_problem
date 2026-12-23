import Levine.ChartWalshData.SignedPivot5_3233Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3233 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3233 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x13301e3], 8, ![
    ⟨extendPacket0 0x1710171, extendPacket0 0x24012401⟩,
    ⟨extendPacket0 0x740074, extendPacket0 0x79087908⟩,
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0x620140, extendPacket0 0x67027104⟩,
    ⟨extendPacket0 0x15001a2, extendPacket0 0x71101002⟩,
    ⟨extendPacket0 0x400150, extendPacket0 0x1207110⟩,
    ⟨extendPacket0 0x8000a0, extendPacket0 0x6040640⟩,
    ⟨extendPacket0 0x1600180, extendPacket0 0x71407620⟩], [
    ⟨16, [
      ⟨extendPacket0 0x210008, extendPacket0 0x110004, extendPacket0 0x44115500⟩,
      ⟨extendPacket0 0x290031, extendPacket0 0x150009, extendPacket0 0x8915500⟩,
      ⟨extendPacket0 0x370008, extendPacket0 0x1b0004, extendPacket0 0x48030000⟩,
      ⟨extendPacket0 0x4b0008, extendPacket0 0x1d0004, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x21215002⟩,
      ⟨0, 2, extendPacket0 0x245c245c⟩,
      ⟨0, 3, extendPacket0 0x245c25c0⟩,
      ⟨0, 4, extendPacket0 0x25a60000⟩,
      ⟨1, 2, extendPacket0 0x28537123⟩,
      ⟨1, 3, extendPacket0 0x69737123⟩,
      ⟨1, 4, extendPacket0 0x21210000⟩,
      ⟨2, 3, extendPacket0 0x1fa0000⟩,
      ⟨2, 4, extendPacket0 0x57d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80039, extendPacket0 0x4000d, extendPacket0 0x2a800285⟩,
      ⟨extendPacket0 0x16004d, extendPacket0 0xa000f, extendPacket0 0xa0a0285⟩,
      ⟨extendPacket0 0x1e0039, extendPacket0 0xe000d, extendPacket0 0x208a0000⟩], [
      ⟨0, 1, extendPacket0 0x2121⟩,
      ⟨0, 3, extendPacket0 0x25c0⟩,
      ⟨1, 2, extendPacket0 0x88802e0⟩,
      ⟨1, 3, extendPacket0 0x2ad52835⟩,
      ⟨2, 3, extendPacket0 0x2860c69⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3233 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3233 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233
