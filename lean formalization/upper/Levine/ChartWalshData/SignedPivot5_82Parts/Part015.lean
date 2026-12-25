import Levine.ChartWalshData.SignedPivot5_82Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_82

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 82 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x75], 8, ![
    ⟨extendPacket0 0x152, extendPacket0 0x4202⟩,
    ⟨extendPacket0 0x1f1, extendPacket0 0x7001⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x5a80⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x44⟩,
    ⟨extendPacket0 0x124, extendPacket0 0x5c48⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x50⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x2420⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x2500⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa3, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x29, extendPacket0 0xe, extendPacket0 0x2244⟩,
      ⟨extendPacket0 0xac, extendPacket0 0x14, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x17, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x19, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x61aa⟩,
      ⟨0, 2, extendPacket0 0x4a81⟩,
      ⟨0, 3, extendPacket0 0x40d7⟩,
      ⟨0, 4, extendPacket0 0xf7e⟩,
      ⟨1, 2, extendPacket0 0x73a1⟩,
      ⟨1, 3, extendPacket0 0x61f6⟩,
      ⟨1, 4, extendPacket0 0x1089⟩,
      ⟨2, 3, extendPacket0 0x5c⟩,
      ⟨2, 4, extendPacket0 0x574⟩,
      ⟨3, 4, extendPacket0 0x574⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x26, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0x49, extendPacket0 0x2e, extendPacket0 0x891⟩,
      ⟨extendPacket0 0xcc, extendPacket0 0x34, extendPacket0 0x618⟩,
      ⟨extendPacket0 0x6f, extendPacket0 0x37, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x39, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x31a8⟩,
      ⟨0, 2, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0xdfc⟩,
      ⟨0, 5, extendPacket0 0x5c⟩,
      ⟨1, 2, extendPacket0 0xa0a⟩,
      ⟨1, 3, extendPacket0 0x1089⟩,
      ⟨1, 4, extendPacket0 0x3480⟩,
      ⟨2, 3, extendPacket0 0x888⟩,
      ⟨2, 4, extendPacket0 0x1adf⟩,
      ⟨2, 5, extendPacket0 0x5c⟩,
      ⟨3, 4, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x79, extendPacket0 0x6, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x85, extendPacket0 0x1a, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x5f, extendPacket0 0x1f, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x31, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x408b⟩,
      ⟨0, 2, extendPacket0 0x282⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x4fa9⟩,
      ⟨0, 5, extendPacket0 0x282⟩,
      ⟨1, 2, extendPacket0 0x2b2b⟩,
      ⟨1, 3, extendPacket0 0x61aa⟩,
      ⟨1, 4, extendPacket0 0x61aa⟩,
      ⟨2, 3, extendPacket0 0x888⟩,
      ⟨2, 4, extendPacket0 0xda0⟩,
      ⟨3, 4, extendPacket0 0x888⟩,
      ⟨4, 5, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x188, extendPacket0 0x4, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x102, extendPacket0 0x9, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0x8a, extendPacket0 0xd, extendPacket0 0x10c2⟩], [
      ⟨0, 2, extendPacket0 0x1a83⟩,
      ⟨0, 4, extendPacket0 0x4a81⟩,
      ⟨1, 2, extendPacket0 0x5002⟩,
      ⟨1, 3, extendPacket0 0x5002⟩,
      ⟨1, 4, extendPacket0 0x5002⟩,
      ⟨2, 3, extendPacket0 0x282⟩,
      ⟨2, 4, extendPacket0 0x1257⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_82
