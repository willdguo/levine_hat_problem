import Levine.ChartWalshData.SignedPivot4_4484Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4484


namespace Levine.ChartWalshPrice.SignedPivot4_4484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4484 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4484


namespace Levine.ChartWalshPrice.SignedPivot4_4484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4484 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x32], 7, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0xc4, extendPacket0 0x5458⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5580⟩,
    ⟨extendPacket0 0x52, extendPacket0 0x6052⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x154⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x2c20⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4c, extendPacket0 0x6, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x96, extendPacket0 0xa, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0xb8, extendPacket0 0x14, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x1e, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x1420⟩,
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨0, 3, extendPacket0 0x1420⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x1e⟩,
      ⟨1, 3, extendPacket0 0x4a9⟩,
      ⟨1, 4, extendPacket0 0x4b7⟩,
      ⟨2, 3, extendPacket0 0x4b7⟩,
      ⟨3, 4, extendPacket0 0x23a6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0xf, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x1f, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x2c, extendPacket0 0x10c2⟩], [
      ⟨0, 1, extendPacket0 0x1470⟩,
      ⟨0, 2, extendPacket0 0x45a6⟩,
      ⟨0, 3, extendPacket0 0x4422⟩,
      ⟨0, 4, extendPacket0 0x533⟩,
      ⟨1, 2, extendPacket0 0x4b7⟩,
      ⟨1, 3, extendPacket0 0x4b7⟩,
      ⟨1, 4, extendPacket0 0x4f9⟩,
      ⟨1, 5, extendPacket0 0x50⟩,
      ⟨2, 3, extendPacket0 0x4111⟩,
      ⟨2, 5, extendPacket0 0x1089⟩,
      ⟨3, 4, extendPacket0 0x19a⟩,
      ⟨3, 5, extendPacket0 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x11, extendPacket0 0x5500⟩], [
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨0, 3, extendPacket0 0x443c⟩,
      ⟨0, 4, extendPacket0 0x5198⟩,
      ⟨2, 3, extendPacket0 0x443c⟩,
      ⟨2, 4, extendPacket0 0x533⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4484


namespace Levine.ChartWalshPrice.SignedPivot4_4484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4484 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4484 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4484
