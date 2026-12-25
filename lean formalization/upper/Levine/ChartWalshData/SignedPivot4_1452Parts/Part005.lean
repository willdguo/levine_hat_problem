import Levine.ChartWalshData.SignedPivot4_1452Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1452 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452


namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1452 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x76, 0x78], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x7a, extendPacket0 0x10a2⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x2a04⟩,
    ⟨extendPacket0 0x2c, extendPacket0 0x7a8⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x940⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2310⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x1, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x3, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x8, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x12, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x18, extendPacket0 0x4c8⟩], [
      ⟨0, 1, extendPacket0 0x5552⟩,
      ⟨0, 2, extendPacket0 0xa58⟩,
      ⟨0, 3, extendPacket0 0x236⟩,
      ⟨0, 4, extendPacket0 0xd14⟩,
      ⟨1, 3, extendPacket0 0xa0⟩,
      ⟨1, 4, extendPacket0 0x115a⟩,
      ⟨3, 4, extendPacket0 0x159⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x9, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0xfc, extendPacket0 0xc, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x13, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0xfb, extendPacket0 0x17, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x1b, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x4551⟩,
      ⟨0, 2, extendPacket0 0x1616⟩,
      ⟨0, 3, extendPacket0 0x574e⟩,
      ⟨0, 4, extendPacket0 0x4d15⟩,
      ⟨1, 2, extendPacket0 0x1847⟩,
      ⟨1, 3, extendPacket0 0x11fa⟩,
      ⟨1, 4, extendPacket0 0xa0⟩,
      ⟨2, 3, extendPacket0 0x86e⟩,
      ⟨2, 4, extendPacket0 0x844⟩,
      ⟨3, 4, extendPacket0 0x159⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x67, extendPacket0 0xb, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x27, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x2e, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x2a⟩,
      ⟨0, 2, extendPacket0 0x4a59⟩,
      ⟨0, 3, extendPacket0 0x536d⟩,
      ⟨0, 5, extendPacket0 0x5347⟩,
      ⟨1, 3, extendPacket0 0x1003⟩,
      ⟨1, 5, extendPacket0 0x1029⟩,
      ⟨2, 3, extendPacket0 0xa58⟩,
      ⟨3, 5, extendPacket0 0x36f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452


namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1452 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1452 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452


namespace Levine.ChartWalshPrice.SignedPivot4_1452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1452 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1452
