import Levine.ChartWalshData.SignedPivot5_2727Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_2727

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

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0x730066, 0xcd00d8], 7, ![
    ⟨extendPacket3 0x1910191, extendPacket3 0x42414241⟩,
    ⟨extendPacket3 0x1b40022, extendPacket3 0x6f486642⟩,
    ⟨extendPacket3 0x220100, extendPacket3 0x66421604⟩,
    ⟨extendPacket3 0x1d001b4, extendPacket3 0x17506f48⟩,
    ⟨extendPacket3 0x1e001e0, extendPacket3 0x17601760⟩,
    ⟨extendPacket3 0x1000090, extendPacket3 0x16040110⟩,
    ⟨extendPacket3 0x1880188, extendPacket3 0x68806880⟩], [
    ⟨16, [
      ⟨extendPacket3 0x460091, extendPacket3 0xe0005, extendPacket3 0xa0a1441⟩,
      ⟨extendPacket3 0x540001, extendPacket3 0x120025, extendPacket3 0x28280550⟩,
      ⟨extendPacket3 0x530023, extendPacket3 0x150027, extendPacket3 0x22221111⟩], [
      ⟨0, 1, extendPacket3 0x26f00601⟩,
      ⟨0, 2, extendPacket3 0x43e066a⟩,
      ⟨0, 3, extendPacket3 0x438c0000⟩,
      ⟨0, 4, extendPacket3 0x37c0000⟩,
      ⟨0, 5, extendPacket3 0x22f⟩,
      ⟨1, 2, extendPacket3 0x293a1260⟩,
      ⟨1, 3, extendPacket3 0x584c0000⟩,
      ⟨1, 4, extendPacket3 0x18bc0000⟩,
      ⟨1, 5, extendPacket3 0x57d⟩,
      ⟨2, 3, extendPacket3 0x1430000⟩,
      ⟨2, 4, extendPacket3 0x7b0000⟩,
      ⟨2, 5, extendPacket3 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x250025, extendPacket3 0x30009, extendPacket3 0x9090909⟩,
      ⟨extendPacket3 0x70007, extendPacket3 0x7000b, extendPacket3 0x9090909⟩], [
      ⟨0, 1, extendPacket3 0x5060601⟩,
      ⟨0, 2, extendPacket3 0x445066a⟩,
      ⟨0, 3, extendPacket3 0x41c80000⟩,
      ⟨1, 2, extendPacket3 0x8881260⟩,
      ⟨1, 3, extendPacket3 0x60010888⟩,
      ⟨1, 4, extendPacket3 0x111c⟩,
      ⟨2, 3, extendPacket3 0x21c90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x410053, extendPacket3 0x90013, extendPacket3 0x11112222⟩,
      ⟨extendPacket3 0x6300c2, extendPacket3 0xd0016, extendPacket3 0x11112222⟩], [
      ⟨0, 1, extendPacket3 0x506208a⟩,
      ⟨0, 2, extendPacket3 0x445066a⟩,
      ⟨0, 3, extendPacket3 0x41c80516⟩,
      ⟨0, 4, extendPacket3 0x138⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 3, extendPacket3 0x60010000⟩,
      ⟨2, 3, extendPacket3 0x31fd0000⟩,
      ⟨2, 4, extendPacket3 0x6b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2727 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2727 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2727 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727
