import Levine.ChartWalshData.SignedPivot4_737Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 737 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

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

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xb7, 0x79], 6, ![
    ⟨extendPacket3 0xfa, extendPacket3 0xa2⟩,
    ⟨extendPacket3 0xb9, extendPacket3 0x32a1⟩,
    ⟨extendPacket3 0x98, extendPacket3 0x67a4⟩,
    ⟨extendPacket3 0x2c, extendPacket3 0x7a8⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7eb0⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x1940⟩], [
    ⟨16, [
      ⟨extendPacket3 0x21, extendPacket3 0x6, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x13, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x15, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x1273⟩,
      ⟨0, 2, extendPacket3 0x4236⟩,
      ⟨1, 2, extendPacket3 0x3f⟩,
      ⟨1, 4, extendPacket3 0x1801⟩,
      ⟨2, 4, extendPacket3 0x4844⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd, extendPacket3 0xe, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x1b, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x1d, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x1273⟩,
      ⟨0, 2, extendPacket3 0x4236⟩,
      ⟨1, 2, extendPacket3 0x3f⟩,
      ⟨1, 4, extendPacket3 0x1801⟩,
      ⟨2, 4, extendPacket3 0x4844⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x43, extendPacket3 0x3, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x8, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x21, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x2f, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x98, extendPacket3 0x4, extendPacket3 0x6600⟩], [
      ⟨0, 1, extendPacket3 0x202a⟩,
      ⟨0, 2, extendPacket3 0x4158⟩,
      ⟨0, 3, extendPacket3 0xa0⟩,
      ⟨0, 5, extendPacket3 0x9f⟩,
      ⟨1, 2, extendPacket3 0x7301⟩,
      ⟨1, 3, extendPacket3 0x2237⟩,
      ⟨1, 5, extendPacket3 0x1051⟩,
      ⟨2, 3, extendPacket3 0x6551⟩,
      ⟨2, 4, extendPacket3 0x1801⟩,
      ⟨2, 5, extendPacket3 0x487b⟩,
      ⟨3, 5, extendPacket3 0x173⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x84, extendPacket3 0x38, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x3c, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x5, extendPacket3 0x6600⟩], [
      ⟨0, 1, extendPacket3 0x2208⟩,
      ⟨0, 2, extendPacket3 0x4408⟩,
      ⟨1, 2, extendPacket3 0x3108⟩,
      ⟨1, 3, extendPacket3 0x2344⟩,
      ⟨1, 4, extendPacket3 0x2208⟩,
      ⟨1, 5, extendPacket3 0x2208⟩,
      ⟨2, 3, extendPacket3 0x4408⟩,
      ⟨2, 4, extendPacket3 0x5459⟩,
      ⟨2, 5, extendPacket3 0x4408⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
