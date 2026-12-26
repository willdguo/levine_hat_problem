import Levine.ChartWalshData.SignedPivot5_872Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_872

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 872 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x165016500d201dc00690135016400d3], 3, ![
    ⟨extendPacket0 0x20002000101a00002000201a00003, extendPacket0 0x6666666655556e70666666666e703333⟩,
    ⟨extendPacket0 0x80008001b1013301b301b3013301b3, extendPacket0 0xe200e203b2153675d475d4753675d47⟩,
    ⟨extendPacket0 0x101010100c501cb00c700c701cb00c7, extendPacket0 0x35153515224d2393442b442b2393442b⟩], [
    ⟨8, [
      ⟨extendPacket0 0x20002000101a00002000201a00003, extendPacket0 0x10001000100010001000100010001, extendPacket0 0x60606060144160604422224460603300⟩,
      ⟨extendPacket0 0x1810181017400f800c700c500f800c4, extendPacket0 0x60006000600060004000500060005, extendPacket0 0x30303030186060604422224460603300⟩,
      ⟨extendPacket0 0x1830183017501a00002000201a00003, extendPacket0 0x70007000700010001000100010001, extendPacket0 0x505050500c2100000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x45e845e83c6c43e904a904a943e904a9⟩,
      ⟨0, 2, extendPacket0 0x7cd87cd83560336149e3274133612741⟩,
      ⟨1, 2, extendPacket0 0x64a864a80507660024f0243466001221⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_872
