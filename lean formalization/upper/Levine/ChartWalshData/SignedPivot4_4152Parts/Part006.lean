import Levine.ChartWalshData.SignedPivot4_4152Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4152 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4152 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4152 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket3 0x62, extendPacket3 0x7802⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x6180⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x64⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x70⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x1e00⟩,
    ⟨extendPacket3 0xd1, extendPacket3 0xc41⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0x7, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x23, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x2e, extendPacket3 0x2a8⟩], [
      ⟨0, 2, extendPacket3 0x208a⟩,
      ⟨0, 5, extendPacket3 0x268b⟩,
      ⟨0, 6, extendPacket3 0x1e00⟩,
      ⟨2, 3, extendPacket3 0x20eb⟩,
      ⟨2, 5, extendPacket3 0x268b⟩,
      ⟨2, 6, extendPacket3 0x654⟩,
      ⟨3, 5, extendPacket3 0xa6a⟩,
      ⟨5, 6, extendPacket3 0x1854⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa, extendPacket3 0xd, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x29, extendPacket3 0x66⟩], [
      ⟨0, 2, extendPacket3 0xa0b⟩,
      ⟨0, 5, extendPacket3 0xc0a⟩,
      ⟨0, 6, extendPacket3 0x1e00⟩,
      ⟨2, 3, extendPacket3 0x34⟩,
      ⟨2, 5, extendPacket3 0xc0a⟩,
      ⟨2, 6, extendPacket3 0x654⟩,
      ⟨3, 5, extendPacket3 0x34⟩,
      ⟨5, 6, extendPacket3 0x1854⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152
