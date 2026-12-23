import Levine.ChartWalshData.SignedPivot4_4404Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4404 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4404 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe], 7, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x8a, extendPacket0 0x6982⟩,
    ⟨extendPacket0 0xdc, extendPacket0 0x7188⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x7124⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x600⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x7130⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x11, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x9b, extendPacket0 0x13, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x47, extendPacket0 0x17, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x1a, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0x1f40⟩,
      ⟨0, 2, extendPacket0 0x4095⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x802⟩,
      ⟨1, 3, extendPacket0 0x49c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0xa, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0xb, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0xd, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x19cb⟩,
      ⟨0, 2, extendPacket0 0x1097⟩,
      ⟨0, 3, extendPacket0 0x15e⟩,
      ⟨1, 2, extendPacket0 0x4141⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨2, 3, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x91, extendPacket0 0x9, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0xc7, extendPacket0 0xf, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xcd, extendPacket0 0x15, extendPacket0 0x2409⟩], [
      ⟨0, 1, extendPacket0 0x4095⟩,
      ⟨0, 2, extendPacket0 0x4694⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x601⟩,
      ⟨1, 2, extendPacket0 0x701c⟩,
      ⟨1, 3, extendPacket0 0x30bd⟩,
      ⟨1, 4, extendPacket0 0x2094⟩,
      ⟨2, 3, extendPacket0 0xbe⟩,
      ⟨2, 4, extendPacket0 0x8a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4404 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4404 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4404
