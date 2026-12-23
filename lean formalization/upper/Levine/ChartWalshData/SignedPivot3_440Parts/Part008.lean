import Levine.ChartWalshData.SignedPivot3_440Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 440 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 440 ledger1.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 440 := ⟨ledger1, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x210011, 0x3c003c], 5, ![
    ⟨extendPacket3 0x5a0042, extendPacket3 0x1f926006⟩,
    ⟨extendPacket3 0x4c004c, extendPacket3 0x1980198⟩,
    ⟨extendPacket3 0x180031, extendPacket3 0x7f945401⟩,
    ⟨extendPacket3 0x310028, extendPacket3 0x54017ec0⟩,
    ⟨extendPacket3 0x400068, extendPacket3 0x66078a0⟩], [
    ⟨8, [
      ⟨extendPacket3 0x420042, extendPacket3 0x50001, extendPacket3 0x60066006⟩,
      ⟨extendPacket3 0xc004c, extendPacket3 0x120002, extendPacket3 0x780198⟩,
      ⟨extendPacket3 0x2000e, extendPacket3 0x150003, extendPacket3 0x2244001e⟩,
      ⟨extendPacket3 0x140028, extendPacket3 0x160008, extendPacket3 0x50285280⟩,
      ⟨extendPacket3 0x2b0017, extendPacket3 0x19000f, extendPacket3 0x330303⟩,
      ⟨extendPacket3 0x710073, extendPacket3 0x180005, extendPacket3 0x12213003⟩], [
      ⟨0, 1, extendPacket3 0x1221419d⟩,
      ⟨0, 2, extendPacket3 0x523a1420⟩,
      ⟨0, 3, extendPacket3 0x123f468a⟩,
      ⟨0, 4, extendPacket3 0x7e0000⟩,
      ⟨1, 2, extendPacket3 0x401b4183⟩,
      ⟨1, 3, extendPacket3 0x3a0⟩,
      ⟨1, 4, extendPacket3 0x2460000⟩,
      ⟨2, 3, extendPacket3 0x32ab⟩,
      ⟨2, 4, extendPacket3 0x607f0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4c0019, extendPacket3 0x2000c, extendPacket3 0x1982a80⟩,
      ⟨extendPacket3 0x16002a, extendPacket3 0x30011, extendPacket3 0x140a08a2⟩,
      ⟨extendPacket3 0x180024, extendPacket3 0x40012, extendPacket3 0x4c807800⟩,
      ⟨extendPacket3 0x27001b, extendPacket3 0xb0015, extendPacket3 0x48034803⟩,
      ⟨extendPacket3 0x7d0071, extendPacket3 0xa001c, extendPacket3 0x11111221⟩], [
      ⟨0, 1, extendPacket3 0xe896001⟩,
      ⟨0, 2, extendPacket3 0x8884063⟩,
      ⟨0, 3, extendPacket3 0x5d336001⟩,
      ⟨0, 4, extendPacket3 0x60e9⟩,
      ⟨1, 2, extendPacket3 0x42231420⟩,
      ⟨1, 3, extendPacket3 0xc21⟩,
      ⟨2, 3, extendPacket3 0x44226001⟩,
      ⟨2, 4, extendPacket3 0x50ea⟩,
      ⟨3, 4, extendPacket3 0x1aa9⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x250002, extendPacket3 0x1e0019, extendPacket3 0xc212244⟩,
      ⟨extendPacket3 0x5a006a, extendPacket3 0x10009, extendPacket3 0x1e001806⟩,
      ⟨extendPacket3 0x3f005b, extendPacket3 0xf000d, extendPacket3 0x208a0a41⟩,
      ⟨extendPacket3 0x3d007f, extendPacket3 0x1a001f, extendPacket3 0x2a83003⟩,
      ⟨extendPacket3 0x7f0002, extendPacket3 0x1f0019, extendPacket3 0x30030000⟩], [
      ⟨0, 1, extendPacket3 0x1c382062⟩,
      ⟨0, 2, extendPacket3 0x1e902062⟩,
      ⟨0, 3, extendPacket3 0x18010000⟩,
      ⟨0, 4, extendPacket3 0x8960006⟩,
      ⟨1, 2, extendPacket3 0x2381061⟩,
      ⟨1, 4, extendPacket3 0x1e0000⟩,
      ⟨2, 3, extendPacket3 0xac8⟩,
      ⟨2, 4, extendPacket3 0x22221089⟩,
      ⟨3, 4, extendPacket3 0x16060240⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xe0026, extendPacket3 0x7000b, extendPacket3 0x1861818⟩,
      ⟨extendPacket3 0x290015, extendPacket3 0xc0016, extendPacket3 0x28050909⟩,
      ⟨extendPacket3 0x1a007d, extendPacket3 0x110006, extendPacket3 0x19801111⟩,
      ⟨extendPacket3 0x730026, extendPacket3 0xd000b, extendPacket3 0x30030000⟩], [
      ⟨0, 1, extendPacket3 0x3a60018⟩,
      ⟨0, 2, extendPacket3 0x39851420⟩,
      ⟨0, 3, extendPacket3 0x181f0c21⟩,
      ⟨0, 4, extendPacket3 0x19810000⟩,
      ⟨1, 2, extendPacket3 0x2260018⟩,
      ⟨1, 3, extendPacket3 0x18⟩,
      ⟨1, 4, extendPacket3 0x108⟩,
      ⟨2, 3, extendPacket3 0x1e0888⟩,
      ⟨2, 4, extendPacket3 0x1089⟩,
      ⟨3, 4, extendPacket3 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
