import Levine.ChartWalshData.SignedPivot4_260Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_260

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x72007200720072002e006400910072, 0x1d001d001d001d00000079006e001c], 3, ![
    ⟨extendPacket3 0x50005000500050001000200060001, extendPacket3 0x2d2d2d2d2d2d2d2d555566661e1e5555⟩,
    ⟨extendPacket3 0x8500850085008500c600eb00ed00c3, extendPacket3 0x354d354d354d354d053e5783499d2813⟩,
    ⟨extendPacket3 0x2700270027002700e4003d003900e1, extendPacket3 0x4b5b4b5b4b5b4b5b634852b92ac14e65⟩], [
    ⟨16, [
      ⟨extendPacket3 0x50005000500050022000200060022, extendPacket3 0x10001000100010006000100010006, extendPacket3 0x282828282828282822222442140a2222⟩,
      ⟨extendPacket3 0x270027002700270023003f003f0023, extendPacket3 0x40004000400040007000500050007, extendPacket3 0xa0a0a0a0a0a0a0a22222442140a2222⟩,
      ⟨extendPacket3 0x220022002200220022000200060022, extendPacket3 0x50005000500050006000100010006, extendPacket3 0x22222222222222220000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x48da48da48da48da216a48290a4128a7⟩,
      ⟨0, 2, extendPacket3 0x3ae63ae63ae63ae6231a69435d370ab3⟩,
      ⟨1, 2, extendPacket3 0x82c082c082c082c09d14c240e1c019d⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xa200a200a200a2000100eb00eb0001, extendPacket3 0x60006000600060001000200030001, extendPacket3 0x12121212121212120550550055004444⟩,
      ⟨extendPacket3 0xa700a700a700a700e4003d00d200e1, extendPacket3 0x70007000700070004000400070004, extendPacket3 0x12121212121212120348502855004444⟩,
      ⟨extendPacket3 0xa200a200a200a200e500d600eb0001, extendPacket3 0x60006000600060005000600030001, extendPacket3 0x618052800000000⟩], [
      ⟨0, 1, extendPacket3 0x588a588a588a588a29c80a310a41082d⟩,
      ⟨0, 2, extendPacket3 0x29e029e029e029e066003035c254cd7⟩,
      ⟨1, 2, extendPacket3 0x82c082c082c082c09d15f0a4b06019d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_260
