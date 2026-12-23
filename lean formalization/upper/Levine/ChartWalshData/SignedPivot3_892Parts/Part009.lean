import Levine.ChartWalshData.SignedPivot3_892Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 7 2 [0x2b002b00250068], 6, ![
    ⟨extendPacket5 0x31003100120071, extendPacket5 0x5601560166724301⟩,
    ⟨extendPacket5 0x2c002c00310072, extendPacket5 0x4b804b856017032⟩,
    ⟨extendPacket5 0x72007200480064, extendPacket5 0x703270326a806e38⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x14001400140014⟩,
    ⟨extendPacket5 0x28002800640060, extendPacket5 0x7cc07cc06e381640⟩,
    ⟨extendPacket5 0x40004000400048, extendPacket5 0x1500150015006a80⟩], [
    ⟨16, [
      ⟨extendPacket5 0x19001900080015, extendPacket5 0x11001100240005, extendPacket5 0x20c120c119802409⟩,
      ⟨extendPacket5 0x40004001a0013, extendPacket5 0x1200120025000b, extendPacket5 0x78007810c23003⟩,
      ⟨extendPacket5 0x3000300150001, extendPacket5 0x25002500320019, extendPacket5 0x33003309091441⟩,
      ⟨extendPacket5 0x1e001e00070017, extendPacket5 0x2600260033001f, extendPacket5 0x208a208a004b004b⟩], [
      ⟨0, 1, extendPacket5 0x14f614f616c30000⟩,
      ⟨0, 2, extendPacket5 0x250b250b08ca0000⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x54905490f4a0000⟩,
      ⟨0, 5, extendPacket5 0x4043404302950000⟩,
      ⟨1, 2, extendPacket5 0x253f253f0f08208a⟩,
      ⟨1, 3, extendPacket5 0x6001⟩,
      ⟨1, 4, extendPacket5 0x14e814e800001042⟩,
      ⟨1, 5, extendPacket5 0xfc00fc07800000⟩,
      ⟨2, 3, extendPacket5 0x448⟩,
      ⟨2, 4, extendPacket5 0x209420940a030448⟩,
      ⟨2, 5, extendPacket5 0x60016001050b0000⟩,
      ⟨4, 5, extendPacket5 0x5150000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d001d00120016, extendPacket5 0x3000300010006, extendPacket5 0x108910894242140a⟩,
      ⟨extendPacket5 0x90009001d0011, extendPacket5 0x19001900160011, extendPacket5 0x2094209442091441⟩,
      ⟨extendPacket5 0x130013000f0007, extendPacket5 0x2d002d00170017, extendPacket5 0x30033003004b004b⟩,
      ⟨extendPacket5 0xe000e00120016, extendPacket5 0x2e002e00010006, extendPacket5 0x1e001e00000000⟩], [
      ⟨0, 1, extendPacket5 0x5490549604350d7⟩,
      ⟨0, 2, extendPacket5 0x114311434d4a44dd⟩,
      ⟨0, 3, extendPacket5 0x115d115d00000000⟩,
      ⟨0, 4, extendPacket5 0x4aca0000⟩,
      ⟨0, 5, extendPacket5 0x5449544900000000⟩,
      ⟨1, 2, extendPacket5 0x118b118b270a5481⟩,
      ⟨1, 3, extendPacket5 0xfc00fc00000000⟩,
      ⟨1, 4, extendPacket5 0x1195119500001042⟩,
      ⟨1, 5, extendPacket5 0x140a140a00000000⟩,
      ⟨2, 3, extendPacket5 0x34003400000000⟩,
      ⟨2, 4, extendPacket5 0x2094209400000448⟩,
      ⟨2, 5, extendPacket5 0x6001600100000000⟩,
      ⟨3, 4, extendPacket5 0x1e001e00000000⟩,
      ⟨3, 5, extendPacket5 0x1e001e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd000d00020006, extendPacket5 0xb000b0009000e, extendPacket5 0x40a140a10066001e⟩,
      ⟨extendPacket5 0x140014000d0004, extendPacket5 0x1a001a001e0014, extendPacket5 0x48484848002d0078⟩,
      ⟨extendPacket5 0x1a001a001f0002, extendPacket5 0x340034001f001a, extendPacket5 0x8a208a2004b0066⟩,
      ⟨extendPacket5 0x7000700020006, extendPacket5 0x3700370009000e, extendPacket5 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket5 0xfc00fc2277425c⟩,
      ⟨0, 2, extendPacket5 0x55705570f7e4614⟩,
      ⟨0, 3, extendPacket5 0x549054900344242⟩,
      ⟨0, 4, extendPacket5 0x4043404308fe460a⟩,
      ⟨0, 5, extendPacket5 0x4043404300000000⟩,
      ⟨1, 2, extendPacket5 0x5ab05ab270a40bf⟩,
      ⟨1, 3, extendPacket5 0x5ab05ab001e40a1⟩,
      ⟨1, 4, extendPacket5 0x8a208a200004242⟩,
      ⟨1, 5, extendPacket5 0xfc00fc00000000⟩,
      ⟨2, 3, extendPacket5 0x1e001e⟩,
      ⟨2, 4, extendPacket5 0x8400840000002c9⟩,
      ⟨2, 5, extendPacket5 0x405d405d00000000⟩,
      ⟨3, 4, extendPacket5 0x8400840003402d7⟩,
      ⟨4, 5, extendPacket5 0x840084000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c002c000a0003, extendPacket5 0x20002002d0003, extendPacket5 0x4b004b000662222⟩,
      ⟨extendPacket5 0x50005000050012, extendPacket5 0x280028003a0012, extendPacket5 0x14141414002d2222⟩,
      ⟨extendPacket5 0xa000a00170003, extendPacket5 0x3c003c003b0003, extendPacket5 0x19e619e6004b0000⟩,
      ⟨extendPacket5 0x170017000a0003, extendPacket5 0x3f003f002d0003, extendPacket5 0x942094200000000⟩], [
      ⟨0, 1, extendPacket5 0x227720be⟩,
      ⟨0, 2, extendPacket5 0x140a140a0f7e0456⟩,
      ⟨0, 3, extendPacket5 0x340000⟩,
      ⟨0, 4, extendPacket5 0x1c4a1c4a08fe460a⟩,
      ⟨0, 5, extendPacket5 0x450a450a00000000⟩,
      ⟨1, 2, extendPacket5 0x14f614f6270a0000⟩,
      ⟨1, 3, extendPacket5 0x5810581001e0000⟩,
      ⟨1, 4, extendPacket5 0xdf50df50000602b⟩,
      ⟨1, 5, extendPacket5 0x11a111a100000000⟩,
      ⟨2, 3, extendPacket5 0x340034001e0000⟩,
      ⟨2, 5, extendPacket5 0x405d405d00000000⟩,
      ⟨3, 4, extendPacket5 0x1e001e00340000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x72007200180005, extendPacket5 0x40004002c000d, extendPacket5 0x3030303078002828⟩,
      ⟨extendPacket5 0x43004300210014, extendPacket5 0x50005000a001c, extendPacket5 0x33003350055028⟩,
      ⟨extendPacket5 0x21002100690072, extendPacket5 0x90009000e0002, extendPacket5 0x5005500528053030⟩,
      ⟨extendPacket5 0x4e004e00180067, extendPacket5 0xe000e002c0007, extendPacket5 0x6006600600004803⟩,
      ⟨extendPacket5 0x7200720018004b, extendPacket5 0x40004002c0023, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0x51345134768062c8⟩,
      ⟨0, 2, extendPacket5 0x545754574715481d⟩,
      ⟨0, 3, extendPacket5 0x115d115d00000000⟩,
      ⟨0, 5, extendPacket5 0x76804803⟩,
      ⟨1, 2, extendPacket5 0x345634561e097a02⟩,
      ⟨1, 3, extendPacket5 0x34003400007069⟩,
      ⟨1, 4, extendPacket5 0x5234⟩,
      ⟨1, 5, extendPacket5 0x140a4276⟩,
      ⟨2, 3, extendPacket5 0x20762076001e08a2⟩,
      ⟨2, 4, extendPacket5 0x1e⟩,
      ⟨2, 5, extendPacket5 0xa030000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 892 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 892 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 892 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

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

end Levine.ChartWalshPrice.SignedPivot3_892
