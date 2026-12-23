import Levine.ChartWalshData.SignedPivot3_565Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x44], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x22, extendPacket3 0x6722⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x144⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x150⟩,
    ⟨extendPacket3 0x74, extendPacket3 0x5d08⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x6, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x31, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x2, extendPacket3 0xa, extendPacket3 0x66⟩], [
      ⟨0, 2, extendPacket3 0x1116⟩,
      ⟨0, 3, extendPacket3 0x5057⟩,
      ⟨1, 2, extendPacket3 0x8aa⟩,
      ⟨1, 3, extendPacket3 0x77⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x13, extendPacket3 0xb, extendPacket3 0x3300⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0xf, extendPacket3 0x4c80⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x19, extendPacket3 0x5500⟩], [
      ⟨0, 1, extendPacket3 0x54dc⟩,
      ⟨0, 2, extendPacket3 0x4400⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x2a88⟩,
      ⟨1, 3, extendPacket3 0x2200⟩,
      ⟨1, 4, extendPacket3 0x541⟩,
      ⟨2, 3, extendPacket3 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa, extendPacket3 0xe, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x1c, extendPacket3 0x1980⟩], [
      ⟨0, 1, extendPacket3 0x10dc⟩,
      ⟨0, 4, extendPacket3 0x1402⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0x541⟩,
      ⟨2, 4, extendPacket3 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x12, extendPacket3 0x12, extendPacket3 0x4242⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x16, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x28, extendPacket3 0xc, extendPacket3 0x5280⟩], [
      ⟨0, 1, extendPacket3 0x5280⟩,
      ⟨0, 2, extendPacket3 0x425c⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x282⟩,
      ⟨1, 3, extendPacket3 0x348⟩,
      ⟨1, 4, extendPacket3 0x348⟩,
      ⟨2, 3, extendPacket3 0x1ca⟩,
      ⟨2, 4, extendPacket3 0x1ca⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 565 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565
