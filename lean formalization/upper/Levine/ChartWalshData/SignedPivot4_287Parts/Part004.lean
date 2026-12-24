import Levine.ChartWalshData.SignedPivot4_287Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 287 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 287 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x620082, 0x940094, 0x780078], 5, ![
    ⟨extendPacket0 0xf9001d, extendPacket0 0x25a152a9⟩,
    ⟨extendPacket0 0x98007c, extendPacket0 0x75a402ac⟩,
    ⟨extendPacket0 0xd20028, extendPacket0 0x69027f90⟩,
    ⟨extendPacket0 0x600048, extendPacket0 0x5507ac0⟩,
    ⟨extendPacket0 0xe400d2, extendPacket0 0x77086902⟩], [
    ⟨16, [
      ⟨extendPacket0 0x61001d, extendPacket0 0x30001, extendPacket0 0x50055028⟩,
      ⟨extendPacket0 0x600061, extendPacket0 0x80003, extendPacket0 0x5505005⟩,
      ⟨extendPacket0 0x100e7, extendPacket0 0xb0015, extendPacket0 0x550033⟩,
      ⟨extendPacket0 0xe40086, extendPacket0 0x100016, extendPacket0 0x3300001e⟩,
      ⟨extendPacket0 0x1d001d, extendPacket0 0x110001, extendPacket0 0x42090000⟩,
      ⟨extendPacket0 0x85001d, extendPacket0 0x130001, extendPacket0 0x24090000⟩], [
      ⟨0, 1, extendPacket0 0x3501500f⟩,
      ⟨0, 2, extendPacket0 0x137⟩,
      ⟨0, 3, extendPacket0 0x5770000⟩,
      ⟨0, 4, extendPacket0 0x6300137⟩,
      ⟨1, 2, extendPacket0 0x11f⟩,
      ⟨1, 3, extendPacket0 0x750000⟩,
      ⟨1, 4, extendPacket0 0x5138011f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 287 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 287 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287
