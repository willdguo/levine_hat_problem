import Levine.ChartWalshData.SignedPivot4_2875Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 2875 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2875 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 2875 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x1f], 7, ![
    ⟨extendPacket6 0x11, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x4a, extendPacket6 0x18c2⟩,
    ⟨extendPacket6 0x54, extendPacket6 0x7948⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x144⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x60⟩,
    ⟨extendPacket6 0xf8, extendPacket6 0x38d0⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0x6, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x1d, extendPacket6 0x2d00⟩,
      ⟨extendPacket6 0xac, extendPacket6 0x24, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x64, extendPacket6 0x618⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x6e, extendPacket6 0xa0a⟩], [
      ⟨0, 1, extendPacket6 0xe64⟩,
      ⟨0, 2, extendPacket6 0x6410⟩,
      ⟨0, 3, extendPacket6 0x172⟩,
      ⟨0, 4, extendPacket6 0x161a⟩,
      ⟨0, 5, extendPacket6 0x70c⟩,
      ⟨0, 6, extendPacket6 0x4408⟩,
      ⟨1, 2, extendPacket6 0x1e0⟩,
      ⟨1, 3, extendPacket6 0x172⟩,
      ⟨1, 4, extendPacket6 0x1801⟩,
      ⟨1, 5, extendPacket6 0x28ef⟩,
      ⟨1, 6, extendPacket6 0xe1b⟩,
      ⟨2, 3, extendPacket6 0x2018⟩,
      ⟨2, 4, extendPacket6 0x2115⟩,
      ⟨2, 5, extendPacket6 0xed⟩,
      ⟨2, 6, extendPacket6 0x4477⟩,
      ⟨3, 6, extendPacket6 0x601⟩,
      ⟨5, 6, extendPacket6 0x7f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x4a, extendPacket6 0x2, extendPacket6 0x10c2⟩,
      ⟨extendPacket6 0x71, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0xa, extendPacket6 0x186⟩], [
      ⟨0, 1, extendPacket6 0x1064⟩,
      ⟨0, 3, extendPacket6 0x531f⟩,
      ⟨1, 3, extendPacket6 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6a, extendPacket6 0x12, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0xb1, extendPacket6 0x51, extendPacket6 0x1221⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x63, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x68, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x773⟩,
      ⟨0, 3, extendPacket6 0x172⟩,
      ⟨0, 4, extendPacket6 0x1665⟩,
      ⟨0, 5, extendPacket6 0x1665⟩,
      ⟨1, 2, extendPacket6 0x2115⟩,
      ⟨1, 3, extendPacket6 0x19e1⟩,
      ⟨1, 4, extendPacket6 0x8f7⟩,
      ⟨1, 5, extendPacket6 0x28ef⟩,
      ⟨1, 6, extendPacket6 0xef6⟩,
      ⟨4, 6, extendPacket6 0x67e⟩,
      ⟨5, 6, extendPacket6 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x25, extendPacket6 0xd, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x1a, extendPacket6 0x1806⟩], [
      ⟨0, 1, extendPacket6 0x917⟩,
      ⟨0, 2, extendPacket6 0x1064⟩,
      ⟨0, 3, extendPacket6 0x7f⟩,
      ⟨0, 4, extendPacket6 0x1116⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x1116⟩,
      ⟨1, 4, extendPacket6 0x81a⟩,
      ⟨2, 3, extendPacket6 0x2067⟩,
      ⟨3, 4, extendPacket6 0x10d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2f, extendPacket6 0x17, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x1b, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x1c, extendPacket6 0x7800⟩], [
      ⟨0, 1, extendPacket6 0x5a08⟩,
      ⟨0, 2, extendPacket6 0x6211⟩,
      ⟨0, 3, extendPacket6 0x101b⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x81a⟩,
      ⟨2, 3, extendPacket6 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x9, extendPacket6 0x69, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x73, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x7e, extendPacket6 0x1806⟩], [
      ⟨0, 1, extendPacket6 0x917⟩,
      ⟨0, 2, extendPacket6 0x1064⟩,
      ⟨0, 3, extendPacket6 0x7f⟩,
      ⟨0, 4, extendPacket6 0x101b⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x1116⟩,
      ⟨1, 4, extendPacket6 0x1801⟩,
      ⟨2, 3, extendPacket6 0x2067⟩,
      ⟨2, 4, extendPacket6 0x2115⟩,
      ⟨3, 4, extendPacket6 0x10d⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x45, extendPacket6 0x5, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x72, extendPacket6 0x4422⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x74, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x29, extendPacket6 0x79, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x3b, extendPacket6 0xb, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0xffb⟩,
      ⟨0, 2, extendPacket6 0x4c6d⟩,
      ⟨0, 3, extendPacket6 0x5413⟩,
      ⟨0, 4, extendPacket6 0x551e⟩,
      ⟨0, 5, extendPacket6 0x4408⟩,
      ⟨0, 6, extendPacket6 0x67e⟩,
      ⟨1, 2, extendPacket6 0x2115⟩,
      ⟨1, 3, extendPacket6 0x1893⟩,
      ⟨1, 4, extendPacket6 0x187e⟩,
      ⟨1, 5, extendPacket6 0x2802⟩,
      ⟨1, 6, extendPacket6 0x81a⟩,
      ⟨2, 3, extendPacket6 0x2802⟩,
      ⟨2, 4, extendPacket6 0x216a⟩,
      ⟨2, 5, extendPacket6 0x208a⟩,
      ⟨2, 6, extendPacket6 0x626e⟩,
      ⟨3, 6, extendPacket6 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x17, extendPacket6 0x6f, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x5b, extendPacket6 0x3, extendPacket6 0x4803⟩], [
      ⟨0, 2, extendPacket6 0x601⟩,
      ⟨0, 3, extendPacket6 0x4209⟩,
      ⟨0, 5, extendPacket6 0x4209⟩,
      ⟨0, 6, extendPacket6 0x7f⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x81a⟩,
      ⟨1, 5, extendPacket6 0x2802⟩,
      ⟨1, 6, extendPacket6 0x81a⟩,
      ⟨2, 6, extendPacket6 0x4477⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
