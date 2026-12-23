import Levine.ChartWalshData.SignedPivot3_966Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x22], 6, ![
    ⟨extendPacket3 0x51, extendPacket3 0x41⟩,
    ⟨extendPacket3 0x4, extendPacket3 0x7878⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x2a80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x3022⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x5500⟩], [
    ⟨8, [
      ⟨extendPacket3 0x41, extendPacket3 0x9, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x58, extendPacket3 0xc, extendPacket3 0x2094⟩,
      ⟨extendPacket3 0x5c, extendPacket3 0xe, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x1b, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x3e, extendPacket3 0x1e, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x49e3⟩,
      ⟨0, 3, extendPacket3 0x1c⟩,
      ⟨0, 4, extendPacket3 0x63⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 4, extendPacket3 0x55⟩,
      ⟨2, 3, extendPacket3 0x1c⟩,
      ⟨2, 4, extendPacket3 0x2802⟩,
      ⟨3, 4, extendPacket3 0x1c⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x48, extendPacket3 0x4, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x9, extendPacket3 0xd, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x72, extendPacket3 0x18, extendPacket3 0x3030⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x19, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x3a, extendPacket3 0x1c, extendPacket3 0x1806⟩], [
      ⟨0, 2, extendPacket3 0x2c9⟩,
      ⟨0, 3, extendPacket3 0x1c⟩,
      ⟨0, 4, extendPacket3 0x63⟩,
      ⟨1, 2, extendPacket3 0x1143⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x55⟩,
      ⟨2, 3, extendPacket3 0x280⟩,
      ⟨2, 4, extendPacket3 0x2802⟩,
      ⟨3, 4, extendPacket3 0x1c⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11, extendPacket3 0x21, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x24, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x29, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x3b, extendPacket3 0x35, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x32, extendPacket3 0x38, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x19b4⟩,
      ⟨0, 2, extendPacket3 0x49⟩,
      ⟨0, 3, extendPacket3 0x55⟩,
      ⟨0, 4, extendPacket3 0x63⟩,
      ⟨1, 2, extendPacket3 0x1143⟩,
      ⟨1, 3, extendPacket3 0x61e1⟩,
      ⟨1, 4, extendPacket3 0x55⟩,
      ⟨2, 4, extendPacket3 0x2802⟩,
      ⟨3, 4, extendPacket3 0x36⟩,
      ⟨3, 5, extendPacket3 0x500⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4, extendPacket3 0x2, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x7, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x37, extendPacket3 0x13, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x16, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x5028⟩,
      ⟨0, 2, extendPacket3 0x8c1⟩,
      ⟨0, 4, extendPacket3 0x63⟩,
      ⟨1, 2, extendPacket3 0x1143⟩,
      ⟨1, 4, extendPacket3 0x49c9⟩,
      ⟨2, 4, extendPacket3 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x40, extendPacket3 0x20, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x23, extendPacket3 0x528⟩,
      ⟨extendPacket3 0x73, extendPacket3 0x31, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x77, extendPacket3 0x33, extendPacket3 0x140a⟩], [
      ⟨0, 1, extendPacket3 0x5002⟩,
      ⟨0, 5, extendPacket3 0x500⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x1120⟩,
      ⟨4, 5, extendPacket3 0x5028⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x33, extendPacket3 0x11, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x7b, extendPacket3 0x15, extendPacket3 0x10c2⟩], [
      ⟨0, 2, extendPacket3 0x49⟩,
      ⟨0, 4, extendPacket3 0x49⟩,
      ⟨1, 2, extendPacket3 0x1143⟩,
      ⟨2, 4, extendPacket3 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x55, extendPacket3 0x3, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x14, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x7f, extendPacket3 0x17, extendPacket3 0x208a⟩], [
      ⟨0, 2, extendPacket3 0x888⟩,
      ⟨0, 4, extendPacket3 0x2a⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x2828⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xd, extendPacket3 0xf, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x30, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x32, extendPacket3 0x140a⟩], [
      ⟨0, 1, extendPacket3 0x5028⟩,
      ⟨1, 2, extendPacket3 0x5028⟩,
      ⟨1, 3, extendPacket3 0x5028⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x4408⟩,
      ⟨4, 5, extendPacket3 0x5028⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 966 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 966 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 966 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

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

end Levine.ChartWalshPrice.SignedPivot3_966
