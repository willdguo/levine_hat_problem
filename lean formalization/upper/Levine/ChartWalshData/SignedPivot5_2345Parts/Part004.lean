import Levine.ChartWalshData.SignedPivot5_2345Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2345 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345


namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2345 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x12, 0x175], 7, ![
    ⟨extendPacket0 0x1e1, extendPacket0 0xc05⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x2680⟩,
    ⟨extendPacket0 0x112, extendPacket0 0x3242⟩,
    ⟨extendPacket0 0x184, extendPacket0 0x2048⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x5860⟩,
    ⟨extendPacket0 0x80, extendPacket0 0xc10⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x5900⟩], [
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x3, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xda, extendPacket0 0x6, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0xa, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x177, extendPacket0 0xd, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x15e, extendPacket0 0xe, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x2fa8⟩,
      ⟨0, 2, extendPacket0 0x1e00⟩,
      ⟨0, 3, extendPacket0 0xda0⟩,
      ⟨1, 2, extendPacket0 0x3340⟩,
      ⟨1, 3, extendPacket0 0x2471⟩,
      ⟨2, 3, extendPacket0 0x13ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x153, extendPacket0 0x15, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x17a, extendPacket0 0x16, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0xf22⟩,
      ⟨0, 2, extendPacket0 0x282⟩,
      ⟨0, 4, extendPacket0 0x4120⟩,
      ⟨1, 2, extendPacket0 0x6a⟩,
      ⟨1, 4, extendPacket0 0x487b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345


namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2345 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2345 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345


namespace Levine.ChartWalshPrice.SignedPivot5_2345

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2345 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2345
