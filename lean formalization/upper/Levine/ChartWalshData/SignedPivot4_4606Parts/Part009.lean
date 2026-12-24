import Levine.ChartWalshData.SignedPivot4_4606Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 4606 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4606 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 4606 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0xee00ab], 7, ![
    ⟨extendPacket5 0x590031, extendPacket5 0x20815401⟩,
    ⟨extendPacket5 0x520044, extendPacket5 0x6c327238⟩,
    ⟨extendPacket5 0x840092, extendPacket5 0x3c382232⟩,
    ⟨extendPacket5 0x100010, extendPacket5 0x140014⟩,
    ⟨extendPacket5 0xe80040, extendPacket5 0x30c00a40⟩,
    ⟨extendPacket5 0xa00068, extendPacket5 0x45007480⟩,
    ⟨extendPacket5 0xc000a0, extendPacket5 0x4e004500⟩], [
    ⟨16, [
      ⟨extendPacket5 0xb0002c, extendPacket5 0x280022, extendPacket5 0x41140618⟩,
      ⟨extendPacket5 0x160049, extendPacket5 0x460029, extendPacket5 0x140a2094⟩,
      ⟨extendPacket5 0x60028, extendPacket5 0x4e0030, extendPacket5 0x6063480⟩,
      ⟨extendPacket5 0x230047, extendPacket5 0x530047, extendPacket5 0x3003410a⟩,
      ⟨extendPacket5 0x290022, extendPacket5 0x69004c, extendPacket5 0x2856006⟩,
      ⟨extendPacket5 0x220013, extendPacket5 0x6a004d, extendPacket5 0x60063300⟩,
      ⟨extendPacket5 0xc002c, extendPacket5 0x740022, extendPacket5 0x1980000⟩], [
      ⟨0, 1, extendPacket5 0x275f73de⟩,
      ⟨0, 2, extendPacket5 0x1516⟩,
      ⟨0, 3, extendPacket5 0xdf511e⟩,
      ⟨0, 4, extendPacket5 0x10890000⟩,
      ⟨0, 5, extendPacket5 0x204b208a⟩,
      ⟨0, 6, extendPacket5 0x70a0000⟩,
      ⟨1, 2, extendPacket5 0x104822de⟩,
      ⟨1, 3, extendPacket5 0x206122c0⟩,
      ⟨1, 4, extendPacket5 0x37173003⟩,
      ⟨1, 5, extendPacket5 0x1e3249⟩,
      ⟨1, 6, extendPacket5 0x431c175c⟩,
      ⟨2, 3, extendPacket5 0x34001e⟩,
      ⟨2, 4, extendPacket5 0x10890000⟩,
      ⟨2, 5, extendPacket5 0x70a2515⟩,
      ⟨2, 6, extendPacket5 0x7140000⟩,
      ⟨3, 5, extendPacket5 0x714059f⟩,
      ⟨3, 6, extendPacket5 0x1e059f⟩,
      ⟨4, 5, extendPacket5 0x70a0581⟩,
      ⟨5, 6, extendPacket5 0x70a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb0021, extendPacket5 0x30009, extendPacket5 0x331414⟩,
      ⟨extendPacket5 0x670004, extendPacket5 0x170012, extendPacket5 0x4b3030⟩,
      ⟨extendPacket5 0xa10025, extendPacket5 0x19001b, extendPacket5 0x55002d⟩,
      ⟨extendPacket5 0x250068, extendPacket5 0x1d0020, extendPacket5 0x2d3480⟩,
      ⟨extendPacket5 0xb001d, extendPacket5 0x30023, extendPacket5 0x1089⟩], [
      ⟨0, 1, extendPacket5 0x34⟩,
      ⟨0, 2, extendPacket5 0x30c20000⟩,
      ⟨0, 3, extendPacket5 0x208a0581⟩,
      ⟨0, 4, extendPacket5 0x30031089⟩,
      ⟨0, 5, extendPacket5 0x581⟩,
      ⟨1, 2, extendPacket5 0x207f0000⟩,
      ⟨1, 3, extendPacket5 0x206110bd⟩,
      ⟨1, 4, extendPacket5 0x207f208a⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x1e0000⟩,
      ⟨2, 4, extendPacket5 0xc10000⟩,
      ⟨3, 4, extendPacket5 0xc1001e⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x490092, extendPacket5 0x90004, extendPacket5 0x20942222⟩,
      ⟨extendPacket5 0x240050, extendPacket5 0x240018, extendPacket5 0x30300a14⟩,
      ⟨extendPacket5 0x1a0014, extendPacket5 0x32001a, extendPacket5 0x10c22828⟩,
      ⟨extendPacket5 0xa000d, extendPacket5 0x3a002b, extendPacket5 0x66002d⟩,
      ⟨extendPacket5 0x490003, extendPacket5 0x90045, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x2094301d⟩,
      ⟨0, 2, extendPacket5 0x2094059f⟩,
      ⟨0, 3, extendPacket5 0x1e1097⟩,
      ⟨0, 4, extendPacket5 0x208a0000⟩,
      ⟨0, 5, extendPacket5 0x208a3003⟩,
      ⟨0, 6, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x340254⟩,
      ⟨1, 3, extendPacket5 0x207f3257⟩,
      ⟨1, 4, extendPacket5 0x30292aaa⟩,
      ⟨1, 5, extendPacket5 0x3029⟩,
      ⟨1, 6, extendPacket5 0x10a3⟩,
      ⟨2, 4, extendPacket5 0x10970000⟩,
      ⟨2, 5, extendPacket5 0x2515⟩,
      ⟨2, 6, extendPacket5 0x1e⟩,
      ⟨3, 4, extendPacket5 0xdf001e⟩,
      ⟨3, 5, extendPacket5 0x1e001e⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2e00be, extendPacket5 0x1e0026, extendPacket5 0x408c208a⟩,
      ⟨extendPacket5 0x110019, extendPacket5 0x310031, extendPacket5 0x550020c1⟩,
      ⟨extendPacket5 0x10007, extendPacket5 0x390057, extendPacket5 0x505004b⟩,
      ⟨extendPacket5 0x1d00be, extendPacket5 0x450026, extendPacket5 0x10890000⟩], [
      ⟨0, 1, extendPacket5 0x431c301d⟩,
      ⟨0, 2, extendPacket5 0x1089059f⟩,
      ⟨0, 3, extendPacket5 0xdf0000⟩,
      ⟨0, 4, extendPacket5 0x10891508⟩,
      ⟨0, 5, extendPacket5 0x204b1089⟩,
      ⟨0, 6, extendPacket5 0xc11089⟩,
      ⟨1, 2, extendPacket5 0x175c22c0⟩,
      ⟨1, 3, extendPacket5 0x431c0000⟩,
      ⟨1, 4, extendPacket5 0x10893249⟩,
      ⟨1, 5, extendPacket5 0x645d12dd⟩,
      ⟨1, 6, extendPacket5 0x12dd⟩,
      ⟨2, 3, extendPacket5 0x1e0000⟩,
      ⟨2, 4, extendPacket5 0x1089024a⟩,
      ⟨2, 5, extendPacket5 0x5440059f⟩,
      ⟨2, 6, extendPacket5 0x1048001e⟩,
      ⟨3, 5, extendPacket5 0x7140000⟩,
      ⟨4, 5, extendPacket5 0x7cb⟩,
      ⟨4, 6, extendPacket5 0x24a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1b0009, extendPacket5 0xb0039, extendPacket5 0x4830055⟩,
      ⟨extendPacket5 0x2f0026, extendPacket5 0x27005e, extendPacket5 0x483001e⟩,
      ⟨extendPacket5 0x1b0017, extendPacket5 0xb005f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x301d⟩,
      ⟨0, 2, extendPacket5 0xc1059f⟩,
      ⟨0, 3, extendPacket5 0xc1001e⟩,
      ⟨0, 5, extendPacket5 0xc13003⟩,
      ⟨0, 6, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x430222c0⟩,
      ⟨1, 3, extendPacket5 0x70a0034⟩,
      ⟨1, 4, extendPacket5 0x254⟩,
      ⟨1, 5, extendPacket5 0x1e3257⟩,
      ⟨1, 6, extendPacket5 0x12c3⟩,
      ⟨2, 3, extendPacket5 0x34⟩,
      ⟨2, 4, extendPacket5 0x254⟩,
      ⟨2, 5, extendPacket5 0x44162515⟩,
      ⟨3, 5, extendPacket5 0x1e⟩,
      ⟨3, 6, extendPacket5 0x1e⟩,
      ⟨4, 5, extendPacket5 0x24a⟩,
      ⟨4, 6, extendPacket5 0x24a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd002f, extendPacket5 0x4d0067, extendPacket5 0x52800483⟩,
      ⟨extendPacket5 0x28002b, extendPacket5 0x500075, extendPacket5 0x52800483⟩], [
      ⟨0, 1, extendPacket5 0x649c0581⟩,
      ⟨0, 2, extendPacket5 0x10561508⟩,
      ⟨0, 3, extendPacket5 0x208a0000⟩,
      ⟨0, 4, extendPacket5 0x208a1089⟩,
      ⟨0, 6, extendPacket5 0x70a0000⟩,
      ⟨1, 2, extendPacket5 0x3003⟩,
      ⟨1, 3, extendPacket5 0x64690000⟩,
      ⟨1, 4, extendPacket5 0x649c1097⟩,
      ⟨1, 5, extendPacket5 0x2094⟩,
      ⟨2, 3, extendPacket5 0x10620000⟩,
      ⟨2, 4, extendPacket5 0x1097001e⟩,
      ⟨2, 5, extendPacket5 0x2515⟩,
      ⟨2, 6, extendPacket5 0x43020000⟩,
      ⟨3, 6, extendPacket5 0x70a0000⟩,
      ⟨4, 5, extendPacket5 0x581⟩,
      ⟨4, 6, extendPacket5 0x70a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x700b0, extendPacket5 0x770048, extendPacket5 0x410a4114⟩,
      ⟨extendPacket5 0x1c001e, extendPacket5 0x7c0066, extendPacket5 0x528208a⟩,
      ⟨extendPacket5 0x52001a, extendPacket5 0x20074, extendPacket5 0x442201e0⟩,
      ⟨extendPacket5 0x7000a, extendPacket5 0x77007c, extendPacket5 0x66⟩,
      ⟨extendPacket5 0x70044, extendPacket5 0x770002, extendPacket5 0x6018⟩], [
      ⟨0, 1, extendPacket5 0x44165100⟩,
      ⟨0, 2, extendPacket5 0x1e0000⟩,
      ⟨0, 3, extendPacket5 0x4408⟩,
      ⟨0, 5, extendPacket5 0x70a1508⟩,
      ⟨0, 6, extendPacket5 0x4408⟩,
      ⟨1, 2, extendPacket5 0x2a001e⟩,
      ⟨1, 3, extendPacket5 0x260⟩,
      ⟨1, 4, extendPacket5 0x44220000⟩,
      ⟨1, 5, extendPacket5 0x43361089⟩,
      ⟨1, 6, extendPacket5 0x4422301d⟩,
      ⟨2, 3, extendPacket5 0x2a001e⟩,
      ⟨2, 4, extendPacket5 0x1e⟩,
      ⟨2, 5, extendPacket5 0x44162515⟩,
      ⟨2, 6, extendPacket5 0x581⟩,
      ⟨3, 4, extendPacket5 0x254⟩,
      ⟨3, 5, extendPacket5 0x70a001e⟩,
      ⟨3, 6, extendPacket5 0x581⟩,
      ⟨4, 5, extendPacket5 0x581⟩,
      ⟨4, 6, extendPacket5 0x581⟩,
      ⟨5, 6, extendPacket5 0x1508⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606
