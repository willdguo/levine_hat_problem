import Levine.ChartWalshData.SignedPivot5_197Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_197

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 197 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_197

namespace Levine.ChartWalshPrice.SignedPivot5_197

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 197 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xf3, 0x99], 7, ![
    ⟨extendPacket0 0x64, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0x171, extendPacket0 0x7e01⟩,
    ⟨extendPacket0 0x1d2, extendPacket0 0x4822⟩,
    ⟨extendPacket0 0x190, extendPacket0 0x2e04⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x7a90⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x7ac0⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x2b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x64, extendPacket0 0x1, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x171, extendPacket0 0x2, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x42, extendPacket0 0xc, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x1326⟩,
      ⟨0, 2, extendPacket0 0x7800⟩,
      ⟨0, 3, extendPacket0 0x6253⟩,
      ⟨1, 2, extendPacket0 0x1e7c⟩,
      ⟨1, 3, extendPacket0 0x750⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0xb, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x26, extendPacket0 0xd, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x17a, extendPacket0 0x14, extendPacket0 0x2222⟩], [
      ⟨0, 1, extendPacket0 0x2208⟩,
      ⟨0, 2, extendPacket0 0x312e⟩,
      ⟨0, 3, extendPacket0 0x2802⟩,
      ⟨0, 4, extendPacket0 0x2802⟩,
      ⟨1, 2, extendPacket0 0x192c⟩,
      ⟨1, 3, extendPacket0 0xa0a⟩,
      ⟨1, 4, extendPacket0 0xa0a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb, extendPacket0 0x16, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x6f, extendPacket0 0x17, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0xe25⟩,
      ⟨0, 2, extendPacket0 0x1906⟩,
      ⟨0, 4, extendPacket0 0x385⟩,
      ⟨1, 2, extendPacket0 0x192c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_197

namespace Levine.ChartWalshPrice.SignedPivot5_197

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 197 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 197 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_197
