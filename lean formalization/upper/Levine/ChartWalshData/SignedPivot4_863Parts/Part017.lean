import Levine.ChartWalshData.SignedPivot4_863Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_863

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 863 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x370033, 0x5800e4], 3, ![
    ⟨extendPacket0 0x30003, extendPacket0 0x33333333⟩,
    ⟨extendPacket0 0x76006a, extendPacket0 0x1f7a1886⟩,
    ⟨extendPacket0 0x57000b, extendPacket0 0x4a7f4cb3⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3000b, extendPacket0 0x10004, extendPacket0 0x30034c80⟩,
      ⟨extendPacket0 0x210008, extendPacket0 0x60005, extendPacket0 0x50054c80⟩,
      ⟨extendPacket0 0x22000b, extendPacket0 0x70004, extendPacket0 0x60060000⟩], [
      ⟨0, 1, extendPacket0 0x70620c62⟩,
      ⟨0, 2, extendPacket0 0x75e754ce⟩,
      ⟨1, 2, extendPacket0 0x21211122⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x570003, extendPacket0 0x40001, extendPacket0 0x48483003⟩,
      ⟨extendPacket0 0x540061, extendPacket0 0x50006, extendPacket0 0x48485005⟩,
      ⟨extendPacket0 0x570062, extendPacket0 0x40007, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x48e93025⟩,
      ⟨0, 2, extendPacket0 0x41206001⟩,
      ⟨1, 2, extendPacket0 0x21211122⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_863
