import Levine.ChartWalshData.SignedPivot4_3914Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_3914

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xc8], 6, ![
    ⟨extendPacket1 0x22, extendPacket1 0x6602⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x1c18⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x6404⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x6460⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x1d80⟩], [
    ⟨16, [
      ⟨extendPacket1 0xe4, extendPacket1 0x2, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x6, extendPacket1 0xb, extendPacket1 0xc12⟩,
      ⟨extendPacket1 0x17, extendPacket1 0xf, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x7818⟩,
      ⟨0, 2, extendPacket1 0x1447⟩,
      ⟨1, 2, extendPacket1 0x50cf⟩,
      ⟨1, 3, extendPacket1 0x2c19⟩,
      ⟨2, 3, extendPacket1 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4, extendPacket1 0x12, extendPacket1 0x3048⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x16, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x19, extendPacket1 0x2442⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x1d, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x6001⟩,
      ⟨0, 2, extendPacket1 0x1447⟩,
      ⟨1, 2, extendPacket1 0x50cf⟩,
      ⟨1, 3, extendPacket1 0x3400⟩,
      ⟨2, 3, extendPacket1 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x22, extendPacket1 0x1, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0xf1, extendPacket1 0x14, extendPacket1 0x2121⟩,
      ⟨extendPacket1 0xac, extendPacket1 0x2a, extendPacket1 0x408c⟩,
      ⟨extendPacket1 0xae, extendPacket1 0x33, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x35, extendPacket1 0xe, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0x6ad⟩,
      ⟨0, 2, extendPacket1 0x2508⟩,
      ⟨0, 3, extendPacket1 0x4488⟩,
      ⟨0, 4, extendPacket1 0x2224⟩,
      ⟨0, 5, extendPacket1 0x43a4⟩,
      ⟨1, 2, extendPacket1 0x4d81⟩,
      ⟨1, 3, extendPacket1 0x1089⟩,
      ⟨1, 4, extendPacket1 0x4af⟩,
      ⟨2, 3, extendPacket1 0x15a7⟩,
      ⟨2, 4, extendPacket1 0x4af⟩,
      ⟨2, 5, extendPacket1 0xc46⟩,
      ⟨3, 5, extendPacket1 0x4af⟩,
      ⟨4, 5, extendPacket1 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xe0, extendPacket1 0x10, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x88, extendPacket1 0x20, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0xaa, extendPacket1 0x21, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0xf5, extendPacket1 0x6, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0xd3, extendPacket1 0x15, extendPacket1 0x1221⟩], [
      ⟨0, 1, extendPacket1 0x4c00⟩,
      ⟨0, 2, extendPacket1 0x532d⟩,
      ⟨0, 4, extendPacket1 0x66ac⟩,
      ⟨0, 5, extendPacket1 0x23a5⟩,
      ⟨1, 2, extendPacket1 0x15a7⟩,
      ⟨1, 4, extendPacket1 0x1447⟩,
      ⟨1, 5, extendPacket1 0x1426⟩,
      ⟨2, 4, extendPacket1 0x61⟩,
      ⟨2, 5, extendPacket1 0x52e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3914
