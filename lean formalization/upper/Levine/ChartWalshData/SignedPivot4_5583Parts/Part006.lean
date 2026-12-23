import Levine.ChartWalshData.SignedPivot4_5583Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5583 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5583 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5583 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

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

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x4e], 7, ![
    ⟨extendPacket3 0x91, extendPacket3 0x4141⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x7902⟩,
    ⟨extendPacket3 0x74, extendPacket3 0x7308⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x164⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x170⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x6180⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket3 0x91, extendPacket3 0x1, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x96, extendPacket3 0x6, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x7, extendPacket3 0x348⟩,
      ⟨extendPacket3 0xd2, extendPacket3 0x12, extendPacket3 0x4830⟩,
      ⟨extendPacket3 0x43, extendPacket3 0x13, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x554b⟩,
      ⟨0, 2, extendPacket3 0x17c8⟩,
      ⟨0, 4, extendPacket3 0x40bf⟩,
      ⟨1, 2, extendPacket3 0x802⟩,
      ⟨1, 4, extendPacket3 0x802⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x44, extendPacket3 0x14, extendPacket3 0x5050⟩,
      ⟨extendPacket3 0xd5, extendPacket3 0x15, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x81, extendPacket3 0x19, extendPacket3 0x4141⟩], [
      ⟨0, 1, extendPacket3 0x15c0⟩,
      ⟨0, 2, extendPacket3 0x4141⟩,
      ⟨0, 3, extendPacket3 0x61⟩,
      ⟨0, 4, extendPacket3 0x34⟩,
      ⟨1, 3, extendPacket3 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0x1f, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x2a, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x2d, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x19f⟩,
      ⟨0, 3, extendPacket3 0x4114⟩,
      ⟨0, 4, extendPacket3 0x61⟩,
      ⟨0, 5, extendPacket3 0x55⟩,
      ⟨1, 2, extendPacket3 0x19f⟩,
      ⟨1, 3, extendPacket3 0x4114⟩,
      ⟨1, 4, extendPacket3 0x1ab⟩,
      ⟨1, 5, extendPacket3 0x140a⟩,
      ⟨2, 3, extendPacket3 0x55⟩,
      ⟨2, 4, extendPacket3 0x1ab⟩,
      ⟨2, 5, extendPacket3 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1a, extendPacket3 0x32, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x8b, extendPacket3 0x33, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0x2942⟩,
      ⟨0, 3, extendPacket3 0x4120⟩,
      ⟨0, 5, extendPacket3 0x208a⟩,
      ⟨1, 3, extendPacket3 0x4141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583
