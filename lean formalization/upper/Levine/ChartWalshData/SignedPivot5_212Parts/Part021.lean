import Levine.ChartWalshData.SignedPivot5_212Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_212

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0xbd00bd00bd00bd003d00bc01e40034], 3, ![
    ⟨extendPacket1 0x830083008300830002000100b30001, extendPacket1 0x36133613361336136666555536075555⟩,
    ⟨extendPacket1 0x1fa01fa01fa01fa010700dc00e400dc, extendPacket1 0x4b204b204b204b2536b029c7d08029c⟩,
    ⟨extendPacket1 0x1d201d201d201d200fb001700a10017, extendPacket1 0x7b227b227b227b2249c74b4f50654b4f⟩], [
    ⟨8, [
      ⟨extendPacket1 0x1fa01fa01fa01fa0002000100120001, extendPacket1 0x20002000200020001000100050001, extendPacket1 0x4b004b004b004b00606141424421414⟩,
      ⟨extendPacket1 0x15101510151015101fc001600450016, extendPacket1 0x50005000500050006000500060005, extendPacket1 0x4830483048304830120c0c122d000c12⟩,
      ⟨extendPacket1 0x2800280028002801fe00ca00f600ca, extendPacket1 0x60006000600060007000700070007, extendPacket1 0x4c804c804c804c80140a180609421806⟩], [
      ⟨0, 1, extendPacket1 0x1160116011601165f0a11227d021801⟩,
      ⟨0, 2, extendPacket1 0x4caa4caa4caa4caa451e14205d881420⟩,
      ⟨1, 2, extendPacket1 0x48be48be48be48be62140d3614500c37⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_212
