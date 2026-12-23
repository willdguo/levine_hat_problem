import Levine.ChartWalshData.SignedPivot3_888Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x28], 6, ![
    ⟨extendPacket5 0x39, extendPacket5 0x2981⟩,
    ⟨extendPacket5 0x3a, extendPacket5 0x1ab2⟩,
    ⟨extendPacket5 0x6c, extendPacket5 0x10b8⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x14⟩,
    ⟨extendPacket5 0x68, extendPacket5 0x68c0⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x1400⟩], [
    ⟨8, [
      ⟨extendPacket5 0x29, extendPacket5 0x9, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x7f, extendPacket5 0xf, extendPacket5 0x210c⟩,
      ⟨extendPacket5 0x45, extendPacket5 0xd, extendPacket5 0x909⟩], [
      ⟨0, 1, extendPacket5 0x2140⟩,
      ⟨0, 2, extendPacket5 0x2041⟩,
      ⟨1, 2, extendPacket5 0x85d⟩,
      ⟨1, 3, extendPacket5 0x34⟩,
      ⟨2, 3, extendPacket5 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x2a, extendPacket5 0xa, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x5, extendPacket5 0x2d, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x3, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x3cc3⟩,
      ⟨0, 2, extendPacket5 0x28d7⟩,
      ⟨0, 3, extendPacket5 0x205f⟩,
      ⟨0, 5, extendPacket5 0x28c9⟩,
      ⟨1, 2, extendPacket5 0xd5⟩,
      ⟨1, 3, extendPacket5 0x143e⟩,
      ⟨1, 5, extendPacket5 0xd5⟩,
      ⟨2, 3, extendPacket5 0x34⟩,
      ⟨3, 5, extendPacket5 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x7b, extendPacket5 0x1b, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x46, extendPacket5 0xe, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x14, extendPacket5 0x1818⟩], [
      ⟨0, 1, extendPacket5 0x1c82⟩,
      ⟨0, 2, extendPacket5 0x896⟩,
      ⟨0, 3, extendPacket5 0x896⟩,
      ⟨1, 2, extendPacket5 0x14df⟩,
      ⟨1, 3, extendPacket5 0x14c1⟩,
      ⟨1, 4, extendPacket5 0x1e⟩,
      ⟨2, 3, extendPacket5 0x1e⟩,
      ⟨2, 4, extendPacket5 0x1e⟩,
      ⟨3, 4, extendPacket5 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x7, extendPacket5 0x17, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x27, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x79, extendPacket5 0x21, extendPacket5 0x1980⟩], [
      ⟨0, 1, extendPacket5 0x29c8⟩,
      ⟨0, 2, extendPacket5 0x942⟩,
      ⟨0, 4, extendPacket5 0x989⟩,
      ⟨0, 5, extendPacket5 0x989⟩,
      ⟨1, 2, extendPacket5 0x14c1⟩,
      ⟨1, 4, extendPacket5 0x2094⟩,
      ⟨1, 5, extendPacket5 0xd5⟩,
      ⟨2, 4, extendPacket5 0x1e⟩,
      ⟨2, 5, extendPacket5 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x17, extendPacket5 0x1f, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x7d, extendPacket5 0x35, extendPacket5 0x198⟩,
      ⟨extendPacket5 0x2b, extendPacket5 0x33, extendPacket5 0x891⟩], [
      ⟨0, 1, extendPacket5 0x1d4⟩,
      ⟨0, 2, extendPacket5 0xd5⟩,
      ⟨0, 3, extendPacket5 0x989⟩,
      ⟨0, 5, extendPacket5 0x989⟩,
      ⟨1, 2, extendPacket5 0x85d⟩,
      ⟨1, 3, extendPacket5 0xe1⟩,
      ⟨1, 5, extendPacket5 0xd5⟩,
      ⟨2, 3, extendPacket5 0x2a⟩,
      ⟨2, 5, extendPacket5 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x14, extendPacket5 0x1c, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x1e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x7a, extendPacket5 0x22, extendPacket5 0x8a2⟩], [
      ⟨0, 1, extendPacket5 0x281c⟩,
      ⟨0, 2, extendPacket5 0x896⟩,
      ⟨0, 3, extendPacket5 0x888⟩,
      ⟨0, 4, extendPacket5 0x888⟩,
      ⟨0, 5, extendPacket5 0x888⟩,
      ⟨1, 2, extendPacket5 0x2a⟩,
      ⟨1, 3, extendPacket5 0x2a⟩,
      ⟨1, 4, extendPacket5 0x2a⟩,
      ⟨1, 5, extendPacket5 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x44, extendPacket5 0x34, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x28, extendPacket5 0x30, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x7e, extendPacket5 0x36, extendPacket5 0x3048⟩], [
      ⟨0, 1, extendPacket5 0x2094⟩,
      ⟨0, 2, extendPacket5 0x2094⟩,
      ⟨1, 2, extendPacket5 0x1c49⟩,
      ⟨1, 4, extendPacket5 0xd5⟩,
      ⟨2, 4, extendPacket5 0x4095⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x42, extendPacket5 0x1a, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x2d, extendPacket5 0x1d, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x13, extendPacket5 0xb, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0xcb⟩,
      ⟨0, 2, extendPacket5 0xd5⟩,
      ⟨0, 3, extendPacket5 0x1e⟩,
      ⟨0, 4, extendPacket5 0x6001⟩,
      ⟨1, 2, extendPacket5 0x1414⟩,
      ⟨1, 3, extendPacket5 0x34⟩,
      ⟨1, 4, extendPacket5 0x549f⟩,
      ⟨2, 3, extendPacket5 0x34⟩,
      ⟨2, 4, extendPacket5 0x4095⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 888 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 888 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 888 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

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

end Levine.ChartWalshPrice.SignedPivot3_888
