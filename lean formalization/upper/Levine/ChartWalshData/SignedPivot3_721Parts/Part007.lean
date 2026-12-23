import Levine.ChartWalshData.SignedPivot3_721Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x60009], 6, ![
    ⟨extendPacket3 0x110062, extendPacket3 0x55416d02⟩,
    ⟨extendPacket3 0x560034, extendPacket3 0x140a7908⟩,
    ⟨extendPacket3 0x480059, extendPacket3 0x758020c1⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x1640164⟩,
    ⟨extendPacket3 0x300030, extendPacket3 0x1700170⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0xa000a00⟩], [
    ⟨8, [
      ⟨extendPacket3 0x590016, extendPacket3 0x50023, extendPacket3 0x20c10a0a⟩,
      ⟨extendPacket3 0x160019, extendPacket3 0x220024, extendPacket3 0x140a20c1⟩,
      ⟨extendPacket3 0x7000d, extendPacket3 0x23002e, extendPacket3 0x4b005280⟩,
      ⟨extendPacket3 0x4f0044, extendPacket3 0x270032, extendPacket3 0x4830078⟩,
      ⟨extendPacket3 0x410006, extendPacket3 0x39003b, extendPacket3 0x5050606⟩,
      ⟨extendPacket3 0x6002b, extendPacket3 0x3a001d, extendPacket3 0x6064411⟩,
      ⟨extendPacket3 0x170074, extendPacket3 0x3b0022, extendPacket3 0x3033300⟩,
      ⟨extendPacket3 0x690060, extendPacket3 0x150028, extendPacket3 0x21210924⟩,
      ⟨extendPacket3 0x360016, extendPacket3 0x2a0023, extendPacket3 0x18060000⟩,
      ⟨extendPacket3 0x270016, extendPacket3 0x2b0023, extendPacket3 0x42090000⟩,
      ⟨extendPacket3 0x7e0016, extendPacket3 0x2e0023, extendPacket3 0x660000⟩], [
      ⟨0, 1, extendPacket3 0x5494f1c⟩,
      ⟨0, 2, extendPacket3 0x5430e5d⟩,
      ⟨0, 3, extendPacket3 0x51970a5f⟩,
      ⟨0, 4, extendPacket3 0x614b1e⟩,
      ⟨0, 5, extendPacket3 0xa004408⟩,
      ⟨1, 2, extendPacket3 0x1953082⟩,
      ⟨1, 3, extendPacket3 0x4bd1177⟩,
      ⟨1, 4, extendPacket3 0x11e⟩,
      ⟨2, 3, extendPacket3 0x5770081⟩,
      ⟨2, 4, extendPacket3 0x21210055⟩,
      ⟨2, 5, extendPacket3 0x1950a5f⟩,
      ⟨3, 4, extendPacket3 0x610034⟩,
      ⟨3, 5, extendPacket3 0xa610061⟩,
      ⟨4, 5, extendPacket3 0xa3e⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x190059, extendPacket3 0x250004, extendPacket3 0x20c120c1⟩,
      ⟨extendPacket3 0x9000f, extendPacket3 0x3d0007, extendPacket3 0x5504c8⟩,
      ⟨extendPacket3 0x4e0042, extendPacket3 0x3e0009, extendPacket3 0x61806060⟩,
      ⟨extendPacket3 0x280014, extendPacket3 0x2c000a, extendPacket3 0x66002828⟩,
      ⟨extendPacket3 0x6f0062, extendPacket3 0x2f0001, extendPacket3 0x2d2d2d00⟩,
      ⟨extendPacket3 0x61006d, extendPacket3 0x310006, extendPacket3 0xc214141⟩,
      ⟨extendPacket3 0x260059, extendPacket3 0x320004, extendPacket3 0x6180000⟩], [
      ⟨0, 1, extendPacket3 0x445d6e09⟩,
      ⟨0, 2, extendPacket3 0x483659c⟩,
      ⟨0, 3, extendPacket3 0x4e26b21⟩,
      ⟨0, 4, extendPacket3 0x45f60000⟩,
      ⟨1, 2, extendPacket3 0x489019f⟩,
      ⟨1, 3, extendPacket3 0x4dc012a⟩,
      ⟨1, 4, extendPacket3 0x4bd0000⟩,
      ⟨1, 5, extendPacket3 0xa000000⟩,
      ⟨2, 3, extendPacket3 0x20802140⟩,
      ⟨2, 4, extendPacket3 0x20b40000⟩,
      ⟨2, 5, extendPacket3 0xa000000⟩,
      ⟨3, 4, extendPacket3 0x340000⟩,
      ⟨3, 5, extendPacket3 0xa000000⟩,
      ⟨4, 5, extendPacket3 0xa000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x560056, extendPacket3 0x20003, extendPacket3 0x140a140a⟩,
      ⟨extendPacket3 0x47001b, extendPacket3 0x3000d, extendPacket3 0x41410c21⟩,
      ⟨extendPacket3 0x1004d, extendPacket3 0x19000e, extendPacket3 0x55002d⟩,
      ⟨extendPacket3 0x760004, extendPacket3 0xa0012, extendPacket3 0x11221818⟩,
      ⟨extendPacket3 0x670076, extendPacket3 0xb000b, extendPacket3 0x2d0066⟩,
      ⟨extendPacket3 0x210066, extendPacket3 0x110013, extendPacket3 0x44110078⟩], [
      ⟨0, 1, extendPacket3 0x44081e00⟩,
      ⟨0, 2, extendPacket3 0xe5d⟩,
      ⟨0, 3, extendPacket3 0x11220f77⟩,
      ⟨0, 4, extendPacket3 0x44020b14⟩,
      ⟨1, 2, extendPacket3 0x14b⟩,
      ⟨1, 3, extendPacket3 0x5f014b⟩,
      ⟨1, 4, extendPacket3 0x1122⟩,
      ⟨2, 3, extendPacket3 0x11e⟩,
      ⟨3, 4, extendPacket3 0x550061⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x480012, extendPacket3 0x40031, extendPacket3 0x61804242⟩,
      ⟨extendPacket3 0x1e004b, extendPacket3 0x60035, extendPacket3 0x208a0483⟩,
      ⟨extendPacket3 0x46001d, extendPacket3 0x1a0036, extendPacket3 0x1e4209⟩,
      ⟨extendPacket3 0x790009, extendPacket3 0xd003c, extendPacket3 0x21212ad5⟩,
      ⟨extendPacket3 0x3e0039, extendPacket3 0xe002c, extendPacket3 0x60062805⟩,
      ⟨extendPacket3 0x770026, extendPacket3 0x130033, extendPacket3 0x330618⟩], [
      ⟨0, 1, extendPacket3 0x44574408⟩,
      ⟨0, 2, extendPacket3 0x24034597⟩,
      ⟨0, 3, extendPacket3 0x45a32a60⟩,
      ⟨0, 4, extendPacket3 0x4b72a35⟩,
      ⟨1, 2, extendPacket3 0x489014b⟩,
      ⟨1, 3, extendPacket3 0x4e80061⟩,
      ⟨1, 4, extendPacket3 0x4890034⟩,
      ⟨2, 3, extendPacket3 0x34208a⟩,
      ⟨2, 4, extendPacket3 0x55⟩,
      ⟨3, 4, extendPacket3 0x340055⟩,
      ⟨3, 5, extendPacket3 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x8004f, extendPacket3 0x240027, extendPacket3 0x780140a⟩,
      ⟨extendPacket3 0x500050, extendPacket3 0x380038, extendPacket3 0xa140a14⟩,
      ⟨extendPacket3 0x180036, extendPacket3 0x3c002b, extendPacket3 0x7801806⟩,
      ⟨extendPacket3 0x60006f, extendPacket3 0x28002f, extendPacket3 0x9240528⟩,
      ⟨extendPacket3 0x700070, extendPacket3 0x300030, extendPacket3 0x3300330⟩], [
      ⟨0, 1, extendPacket3 0xb14⟩,
      ⟨0, 2, extendPacket3 0x11e⟩,
      ⟨0, 3, extendPacket3 0x5220f16⟩,
      ⟨0, 4, extendPacket3 0x5220b20⟩,
      ⟨1, 2, extendPacket3 0x1116⟩,
      ⟨1, 3, extendPacket3 0x103c⟩,
      ⟨2, 3, extendPacket3 0x1a1012a⟩,
      ⟨2, 4, extendPacket3 0x1a10000⟩,
      ⟨3, 4, extendPacket3 0x340034⟩,
      ⟨3, 5, extendPacket3 0xa0a⟩,
      ⟨4, 5, extendPacket3 0xa000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xf000b, extendPacket3 0x70015, extendPacket3 0x4c840a1⟩,
      ⟨extendPacket3 0xe0049, extendPacket3 0x1e001c, extendPacket3 0x61802094⟩,
      ⟨extendPacket3 0x660079, extendPacket3 0x12000c, extendPacket3 0x5282121⟩,
      ⟨extendPacket3 0x780072, extendPacket3 0x140019, extendPacket3 0x60604114⟩], [
      ⟨0, 1, extendPacket3 0x44080000⟩,
      ⟨0, 2, extendPacket3 0x1c04195⟩,
      ⟨0, 3, extendPacket3 0x44026035⟩,
      ⟨0, 4, extendPacket3 0x1c02115⟩,
      ⟨1, 2, extendPacket3 0x24090000⟩,
      ⟨1, 3, extendPacket3 0x610000⟩,
      ⟨1, 4, extendPacket3 0x4890000⟩,
      ⟨2, 3, extendPacket3 0x25c320df⟩,
      ⟨2, 4, extendPacket3 0x1a10055⟩,
      ⟨3, 4, extendPacket3 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x490046, extendPacket3 0x1d001b, extendPacket3 0x55001e⟩,
      ⟨extendPacket3 0x1f001f, extendPacket3 0x1f001f, extendPacket3 0x30483003⟩,
      ⟨extendPacket3 0x2e0024, extendPacket3 0x16001a, extendPacket3 0x60186018⟩,
      ⟨extendPacket3 0x71007d, extendPacket3 0x29001e, extendPacket3 0x50055005⟩], [
      ⟨0, 1, extendPacket3 0x50081008⟩,
      ⟨0, 2, extendPacket3 0x7117611f⟩,
      ⟨0, 3, extendPacket3 0x45c20034⟩,
      ⟨0, 4, extendPacket3 0x50570034⟩,
      ⟨0, 5, extendPacket3 0x50570000⟩,
      ⟨1, 3, extendPacket3 0x4e80000⟩,
      ⟨1, 4, extendPacket3 0x340000⟩,
      ⟨2, 3, extendPacket3 0x2115011e⟩,
      ⟨3, 4, extendPacket3 0x550000⟩,
      ⟨3, 5, extendPacket3 0x550000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x110002, extendPacket3 0x10029, extendPacket3 0x14416060⟩,
      ⟨extendPacket3 0x310069, extendPacket3 0x90014, extendPacket3 0x50052121⟩,
      ⟨extendPacket3 0x68007b, extendPacket3 0xc0025, extendPacket3 0x44444141⟩], [
      ⟨0, 2, extendPacket3 0x44026001⟩,
      ⟨0, 3, extendPacket3 0x14556001⟩,
      ⟨0, 4, extendPacket3 0x2121⟩,
      ⟨0, 5, extendPacket3 0x2115⟩,
      ⟨2, 3, extendPacket3 0x550000⟩,
      ⟨2, 4, extendPacket3 0x61⟩,
      ⟨2, 5, extendPacket3 0x55⟩,
      ⟨3, 4, extendPacket3 0x61⟩,
      ⟨3, 5, extendPacket3 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 721 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 721 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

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

end Levine.ChartWalshPrice.SignedPivot3_721
