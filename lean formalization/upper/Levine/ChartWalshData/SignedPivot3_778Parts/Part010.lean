import Levine.ChartWalshData.SignedPivot3_778Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x28], 6, ![
    ⟨extendPacket6 0x11, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x42, extendPacket6 0x3802⟩,
    ⟨extendPacket6 0x54, extendPacket6 0x2608⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x5e64⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x5e70⟩,
    ⟨extendPacket6 0x68, extendPacket6 0x2080⟩], [
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x2, extendPacket6 0xa, extendPacket6 0x4242⟩], [
      ⟨0, 1, extendPacket6 0x5103⟩,
      ⟨0, 2, extendPacket6 0x1717⟩,
      ⟨0, 3, extendPacket6 0x544a⟩,
      ⟨1, 2, extendPacket6 0x1017⟩,
      ⟨1, 3, extendPacket6 0x1042⟩,
      ⟨2, 3, extendPacket6 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x13, extendPacket6 0xb, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x14, extendPacket6 0xc, extendPacket6 0x2828⟩], [
      ⟨0, 1, extendPacket6 0x208a⟩,
      ⟨0, 3, extendPacket6 0x228⟩,
      ⟨1, 2, extendPacket6 0x208a⟩,
      ⟨1, 3, extendPacket6 0x822⟩,
      ⟨2, 3, extendPacket6 0x228⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x5, extendPacket6 0xd, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x12, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x13, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x25c3⟩,
      ⟨0, 2, extendPacket6 0x1143⟩,
      ⟨0, 3, extendPacket6 0x136b⟩,
      ⟨0, 4, extendPacket6 0x1143⟩,
      ⟨1, 2, extendPacket6 0x3480⟩,
      ⟨1, 3, extendPacket6 0x30c8⟩,
      ⟨1, 4, extendPacket6 0x30a9⟩,
      ⟨2, 3, extendPacket6 0x61⟩,
      ⟨3, 4, extendPacket6 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 778 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778
