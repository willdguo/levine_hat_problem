import Levine.ChartWalshData.SignedPivot3_1292Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x460051], 6, ![
    ⟨extendPacket1 0x110072, extendPacket1 0x55015702⟩,
    ⟨extendPacket1 0x720054, extendPacket1 0x57024838⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0x200011, extendPacket1 0x1245501⟩,
    ⟨extendPacket1 0x300020, extendPacket1 0x1700124⟩,
    ⟨extendPacket1 0x640050, extendPacket1 0x49483040⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110008, extendPacket1 0x10004, extendPacket1 0x55001e00⟩,
      ⟨extendPacket1 0x80006, extendPacket1 0x40013, extendPacket1 0x1e001e00⟩,
      ⟨extendPacket1 0x640008, extendPacket1 0x200004, extendPacket1 0x48480000⟩,
      ⟨extendPacket1 0x70008, extendPacket1 0x230004, extendPacket1 0x3480000⟩], [
      ⟨0, 1, extendPacket1 0x5ec1⟩,
      ⟨0, 2, extendPacket1 0x1e0a5649⟩,
      ⟨0, 3, extendPacket1 0x5280000⟩,
      ⟨0, 4, extendPacket1 0x6c5649⟩,
      ⟨0, 5, extendPacket1 0x499c0000⟩,
      ⟨1, 2, extendPacket1 0x31d4803⟩,
      ⟨1, 3, extendPacket1 0x5280000⟩,
      ⟨1, 4, extendPacket1 0x6c4803⟩,
      ⟨1, 5, extendPacket1 0x31d0000⟩,
      ⟨2, 5, extendPacket1 0x9170000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19000e, extendPacket1 0x50017, extendPacket1 0x2a806018⟩,
      ⟨extendPacket1 0xf0004, extendPacket1 0x270022, extendPacket1 0x34806018⟩,
      ⟨extendPacket1 0x6000e, extendPacket1 0x3a0017, extendPacket1 0x1e000000⟩], [
      ⟨0, 1, extendPacket1 0x4138⟩,
      ⟨0, 2, extendPacket1 0x1e0a1144⟩,
      ⟨0, 3, extendPacket1 0x14000000⟩,
      ⟨0, 4, extendPacket1 0x14004120⟩,
      ⟨0, 5, extendPacket1 0x7088⟩,
      ⟨1, 2, extendPacket1 0x239d4138⟩,
      ⟨1, 3, extendPacket1 0x3290000⟩,
      ⟨1, 4, extendPacket1 0x3290018⟩,
      ⟨1, 5, extendPacket1 0xb950018⟩,
      ⟨2, 3, extendPacket1 0x9230000⟩,
      ⟨2, 4, extendPacket1 0x923216b⟩,
      ⟨2, 5, extendPacket1 0x29973003⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1000c, extendPacket1 0x190026, extendPacket1 0x550660⟩,
      ⟨extendPacket1 0x90002, extendPacket1 0x1d0031, extendPacket1 0x550660⟩], [
      ⟨0, 1, extendPacket1 0x5665⟩,
      ⟨0, 2, extendPacket1 0x9175649⟩,
      ⟨0, 3, extendPacket1 0x5280000⟩,
      ⟨0, 4, extendPacket1 0x6c5649⟩,
      ⟨0, 5, extendPacket1 0x8d01144⟩,
      ⟨1, 2, extendPacket1 0x4120⟩,
      ⟨1, 3, extendPacket1 0x6010000⟩,
      ⟨1, 4, extendPacket1 0x4120⟩,
      ⟨1, 5, extendPacket1 0x10c3⟩,
      ⟨2, 3, extendPacket1 0x31d0000⟩,
      ⟨2, 4, extendPacket1 0x580000⟩,
      ⟨2, 5, extendPacket1 0x1144⟩,
      ⟨4, 5, extendPacket1 0x10c3⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x540054, extendPacket1 0x300002, extendPacket1 0x48304830⟩,
      ⟨extendPacket1 0xe0011, extendPacket1 0x3e0008, extendPacket1 0x40925500⟩,
      ⟨extendPacket1 0x72002a, extendPacket1 0x20025, extendPacket1 0x550010c2⟩,
      ⟨extendPacket1 0x6b000a, extendPacket1 0x70035, extendPacket1 0x198001e0⟩,
      ⟨extendPacket1 0x520026, extendPacket1 0xa0003, extendPacket1 0x44220c12⟩], [
      ⟨0, 1, extendPacket1 0x41144d33⟩,
      ⟨0, 2, extendPacket1 0x58803003⟩,
      ⟨0, 3, extendPacket1 0x554c⟩,
      ⟨0, 4, extendPacket1 0x5048⟩,
      ⟨0, 5, extendPacket1 0x710f⟩,
      ⟨1, 2, extendPacket1 0x9170000⟩,
      ⟨1, 3, extendPacket1 0x6010000⟩,
      ⟨1, 4, extendPacket1 0x1f34120⟩,
      ⟨1, 5, extendPacket1 0x1c740a7⟩,
      ⟨2, 3, extendPacket1 0x2820000⟩,
      ⟨2, 4, extendPacket1 0x8d001ab⟩,
      ⟨2, 5, extendPacket1 0x8d00000⟩,
      ⟨3, 4, extendPacket1 0x1f30000⟩,
      ⟨3, 5, extendPacket1 0x1f30000⟩,
      ⟨4, 5, extendPacket1 0x10c3⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x310019, extendPacket1 0x9000c, extendPacket1 0x50052a80⟩,
      ⟨extendPacket1 0x280072, extendPacket1 0xc0001, extendPacket1 0x78005500⟩,
      ⟨extendPacket1 0x39005c, extendPacket1 0xd0006, extendPacket1 0x28050618⟩,
      ⟨extendPacket1 0x31002e, extendPacket1 0x90007, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0x31006b, extendPacket1 0x9000d, extendPacket1 0x1980⟩], [
      ⟨0, 1, extendPacket1 0x4f9d⟩,
      ⟨0, 2, extendPacket1 0x7117758c⟩,
      ⟨0, 3, extendPacket1 0x5281144⟩,
      ⟨0, 4, extendPacket1 0x6c0000⟩,
      ⟨0, 5, extendPacket1 0x8d00000⟩,
      ⟨1, 2, extendPacket1 0x2147⟩,
      ⟨1, 3, extendPacket1 0x6010000⟩,
      ⟨2, 3, extendPacket1 0x31d2242⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1292 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1292 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1292 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292
