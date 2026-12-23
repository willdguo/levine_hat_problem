import Levine.ChartWalshData.SignedPivot3_579Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x27, 0x2b], 5, ![
    ⟨extendPacket2 0x71, extendPacket2 0x7e41⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6722⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x2a44⟩,
    ⟨extendPacket2 0x3c, extendPacket2 0x6a8⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x2a50⟩], [
    ⟨8, [
      ⟨extendPacket2 0x40, extendPacket2 0x4, extendPacket2 0x2244⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0xa, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x50, extendPacket2 0x10, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x7c, extendPacket2 0xc, extendPacket2 0xc0c⟩], [
      ⟨0, 1, extendPacket2 0x434b⟩,
      ⟨0, 2, extendPacket2 0x2e43⟩,
      ⟨0, 3, extendPacket2 0x6e40⟩,
      ⟨0, 4, extendPacket2 0x6c5f⟩,
      ⟨1, 2, extendPacket2 0x362⟩,
      ⟨1, 3, extendPacket2 0x230a⟩,
      ⟨2, 3, extendPacket2 0x7f⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x31, extendPacket2 0x5, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x3c, extendPacket2 0x8, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xd, extendPacket2 0x10a4⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x13, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x1, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x5e, extendPacket2 0xe, extendPacket2 0xa0a⟩], [
      ⟨0, 1, extendPacket2 0x3a63⟩,
      ⟨0, 2, extendPacket2 0x4a09⟩,
      ⟨0, 3, extendPacket2 0x1ad6⟩,
      ⟨0, 4, extendPacket2 0x3209⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 3, extendPacket2 0x21f⟩,
      ⟨1, 4, extendPacket2 0x24a⟩,
      ⟨2, 3, extendPacket2 0xdd⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xe, extendPacket2 0x1e, extendPacket2 0x4114⟩,
      ⟨extendPacket2 0x53, extendPacket2 0x3, extendPacket2 0x942⟩,
      ⟨extendPacket2 0x62, extendPacket2 0x6, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x12, extendPacket2 0x4830⟩], [
      ⟨0, 1, extendPacket2 0x102⟩,
      ⟨0, 2, extendPacket2 0x4408⟩,
      ⟨0, 3, extendPacket2 0x6014⟩,
      ⟨0, 4, extendPacket2 0x840⟩,
      ⟨1, 2, extendPacket2 0x523⟩,
      ⟨1, 3, extendPacket2 0x2115⟩,
      ⟨1, 4, extendPacket2 0x128⟩,
      ⟨2, 3, extendPacket2 0x55⟩,
      ⟨2, 4, extendPacket2 0x55⟩,
      ⟨3, 4, extendPacket2 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4e, extendPacket2 0x1a, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x3f, extendPacket2 0x1b, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x1c, extendPacket2 0x618⟩,
      ⟨extendPacket2 0x5d, extendPacket2 0x1d, extendPacket2 0x1818⟩], [
      ⟨0, 1, extendPacket2 0x1c4a⟩,
      ⟨0, 2, extendPacket2 0x1e00⟩,
      ⟨0, 4, extendPacket2 0x614⟩,
      ⟨1, 4, extendPacket2 0x641⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1d, extendPacket2 0x19, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x2, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0xf, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x4003⟩,
      ⟨0, 2, extendPacket2 0x40b⟩,
      ⟨0, 3, extendPacket2 0x4422⟩,
      ⟨0, 4, extendPacket2 0x4003⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 3, extendPacket2 0xa2⟩,
      ⟨2, 3, extendPacket2 0xa2⟩,
      ⟨3, 4, extendPacket2 0xa2⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4d, extendPacket2 0x9, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x32, extendPacket2 0x16, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x17, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x603e⟩,
      ⟨0, 2, extendPacket2 0x625e⟩,
      ⟨0, 3, extendPacket2 0x6274⟩,
      ⟨0, 4, extendPacket2 0x644a⟩,
      ⟨1, 2, extendPacket2 0x260⟩,
      ⟨1, 3, extendPacket2 0x235⟩,
      ⟨1, 4, extendPacket2 0x421⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 579 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 579 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 579 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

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

end Levine.ChartWalshPrice.SignedPivot3_579
