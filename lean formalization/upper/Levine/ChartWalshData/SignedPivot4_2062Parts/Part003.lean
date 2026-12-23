import Levine.ChartWalshData.SignedPivot4_2062Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2062 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2062 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x110041], 7, ![
    ⟨extendPacket0 0x220022, extendPacket0 0x66426642⟩,
    ⟨extendPacket0 0x8400b4, extendPacket0 0x40784048⟩,
    ⟨extendPacket0 0xc80088, extendPacket0 0x44804780⟩,
    ⟨extendPacket0 0x510020, extendPacket0 0x56410024⟩,
    ⟨extendPacket0 0x200030, extendPacket0 0x240030⟩,
    ⟨extendPacket0 0x400051, extendPacket0 0x3005641⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x38003800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4c0022, extendPacket0 0x60001, extendPacket0 0x4c84242⟩,
      ⟨extendPacket0 0x20088, extendPacket0 0x110004, extendPacket0 0x66000780⟩,
      ⟨extendPacket0 0x4e003c, extendPacket0 0x170006, extendPacket0 0x600604c8⟩,
      ⟨extendPacket0 0x3d001e, extendPacket0 0x1e0007, extendPacket0 0x285410a⟩,
      ⟨extendPacket0 0x1f0022, extendPacket0 0x1f0001, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x2b2d064b⟩,
      ⟨0, 2, extendPacket0 0x2b010303⟩,
      ⟨0, 3, extendPacket0 0x7cb0000⟩,
      ⟨0, 4, extendPacket0 0x2c0000⟩,
      ⟨1, 2, extendPacket0 0x444343c3⟩,
      ⟨1, 3, extendPacket0 0x2c0000⟩,
      ⟨1, 4, extendPacket0 0x4b0000⟩,
      ⟨2, 3, extendPacket0 0x4c80000⟩,
      ⟨2, 4, extendPacket0 0x4830000⟩,
      ⟨3, 4, extendPacket0 0x2c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x220002, extendPacket0 0x10009, extendPacket0 0x42426600⟩,
      ⟨extendPacket0 0x1d001c, extendPacket0 0xe000e, extendPacket0 0x42090780⟩,
      ⟨extendPacket0 0x3f003e, extendPacket0 0xf000f, extendPacket0 0x4b6180⟩], [
      ⟨0, 1, extendPacket0 0x7cb2c81⟩,
      ⟨0, 2, extendPacket0 0x3032fc9⟩,
      ⟨0, 3, extendPacket0 0x43c30000⟩,
      ⟨1, 2, extendPacket0 0x44434243⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2062 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2062 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062
