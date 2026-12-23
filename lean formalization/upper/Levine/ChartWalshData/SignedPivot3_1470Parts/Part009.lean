import Levine.ChartWalshData.SignedPivot3_1470Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x1f0013], 6, ![
    ⟨extendPacket5 0x710071, extendPacket5 0x48014801⟩,
    ⟨extendPacket5 0x2a0004, extendPacket5 0x1ce27878⟩,
    ⟨extendPacket5 0x540068, extendPacket5 0x60286280⟩,
    ⟨extendPacket5 0x400012, extendPacket5 0x18046632⟩,
    ⟨extendPacket5 0x380040, extendPacket5 0x7ad01804⟩,
    ⟨extendPacket5 0x600060, extendPacket5 0x1d001d00⟩], [
    ⟨16, [
      ⟨extendPacket5 0xf0004, extendPacket5 0x70002, extendPacket5 0x4b0078⟩,
      ⟨extendPacket5 0x9000b, extendPacket5 0x19000d, extendPacket5 0x550033⟩,
      ⟨extendPacket5 0x6000f, extendPacket5 0x1e000f, extendPacket5 0x1e004b⟩], [
      ⟨0, 1, extendPacket5 0x40336079⟩,
      ⟨0, 2, extendPacket5 0x93d690c⟩,
      ⟨0, 3, extendPacket5 0x9170000⟩,
      ⟨0, 4, extendPacket5 0x9170000⟩,
      ⟨1, 2, extendPacket5 0x60014b7c⟩,
      ⟨1, 3, extendPacket5 0x96f02fa⟩,
      ⟨1, 4, extendPacket5 0x29770000⟩,
      ⟨2, 3, extendPacket5 0x93d0000⟩,
      ⟨2, 4, extendPacket5 0x780000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x31000c, extendPacket5 0x90026, extendPacket5 0x50050078⟩,
      ⟨extendPacket5 0x110003, extendPacket5 0x210029, extendPacket5 0x55000033⟩,
      ⟨extendPacket5 0x50007, extendPacket5 0x2d002b, extendPacket5 0x505004b⟩], [
      ⟨0, 1, extendPacket5 0x6079⟩,
      ⟨0, 2, extendPacket5 0x917690c⟩,
      ⟨0, 5, extendPacket5 0x40190000⟩,
      ⟨1, 2, extendPacket5 0x4b7c⟩,
      ⟨1, 3, extendPacket5 0x1d2902fa⟩,
      ⟨1, 5, extendPacket5 0x18010000⟩,
      ⟨2, 3, extendPacket5 0x49240000⟩,
      ⟨2, 5, extendPacket5 0x5020000⟩,
      ⟨3, 5, extendPacket5 0x9170000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4a0019, extendPacket5 0x220005, extendPacket5 0x1e02a80⟩,
      ⟨extendPacket5 0xa0008, extendPacket5 0x2a0024, extendPacket5 0x10c22a80⟩,
      ⟨extendPacket5 0x30019, extendPacket5 0x330005, extendPacket5 0x11220000⟩], [
      ⟨0, 1, extendPacket5 0x4c264986⟩,
      ⟨0, 2, extendPacket5 0x6b8e⟩,
      ⟨0, 3, extendPacket5 0x58180000⟩,
      ⟨0, 5, extendPacket5 0x5020000⟩,
      ⟨1, 2, extendPacket5 0x60014b04⟩,
      ⟨1, 3, extendPacket5 0x18eb0780⟩,
      ⟨1, 4, extendPacket5 0x34260000⟩,
      ⟨1, 5, extendPacket5 0x2c85⟩,
      ⟨2, 3, extendPacket5 0x40330000⟩,
      ⟨2, 5, extendPacket5 0x282⟩,
      ⟨4, 5, extendPacket5 0x5020000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xc007a, extendPacket5 0x34000c, extendPacket5 0x2a804b0⟩,
      ⟨extendPacket5 0x7e0011, extendPacket5 0x60021, extendPacket5 0x208a5500⟩,
      ⟨extendPacket5 0x120076, extendPacket5 0x12002a, extendPacket5 0x22220348⟩,
      ⟨extendPacket5 0xc0075, extendPacket5 0x340003, extendPacket5 0x3048⟩,
      ⟨extendPacket5 0xc001d, extendPacket5 0x340007, extendPacket5 0x40a1⟩,
      ⟨extendPacket5 0xc0012, extendPacket5 0x340008, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0xc0063, extendPacket5 0x340009, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x95f⟩,
      ⟨0, 2, extendPacket5 0x2987⟩,
      ⟨0, 3, extendPacket5 0xc0f⟩,
      ⟨0, 5, extendPacket5 0x4986⟩,
      ⟨1, 2, extendPacket5 0x2a6b94⟩,
      ⟨1, 3, extendPacket5 0xc6d⟩,
      ⟨1, 4, extendPacket5 0x2820000⟩,
      ⟨1, 5, extendPacket5 0xc03ddb⟩,
      ⟨2, 3, extendPacket5 0x2588⟩,
      ⟨2, 4, extendPacket5 0x22080000⟩,
      ⟨2, 5, extendPacket5 0x2a2208⟩,
      ⟨3, 5, extendPacket5 0x518⟩,
      ⟨4, 5, extendPacket5 0x2420000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x2a0016, extendPacket5 0x2000a, extendPacket5 0x8a20a0a⟩,
      ⟨extendPacket5 0x1b007e, extendPacket5 0xb000e, extendPacket5 0x8a2208a⟩,
      ⟨extendPacket5 0x2a0028, extendPacket5 0x20014, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x11ae7800⟩,
      ⟨0, 2, extendPacket5 0x690c⟩,
      ⟨0, 3, extendPacket5 0x58180000⟩,
      ⟨0, 4, extendPacket5 0x588a⟩,
      ⟨1, 2, extendPacket5 0x408b⟩,
      ⟨1, 3, extendPacket5 0x922b05⟩,
      ⟨1, 4, extendPacket5 0x6001⟩,
      ⟨2, 3, extendPacket5 0x40330282⟩,
      ⟨2, 4, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x250059, extendPacket5 0x50015, extendPacket5 0x28280285⟩,
      ⟨extendPacket5 0x14005d, extendPacket5 0xc0017, extendPacket5 0x28280285⟩], [
      ⟨0, 1, extendPacket5 0x113c1801⟩,
      ⟨0, 2, extendPacket5 0x20180000⟩,
      ⟨0, 3, extendPacket5 0x58180000⟩,
      ⟨0, 4, extendPacket5 0x588a⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 4, extendPacket5 0x4986⟩,
      ⟨2, 3, extendPacket5 0x602b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 1470 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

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

end Levine.ChartWalshPrice.SignedPivot3_1470
