import Levine.ChartWalshData.SignedPivot5_1296Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_1296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0xd500d1], 8, ![
    ⟨extendPacket2 0x720072, extendPacket2 0x66026602⟩,
    ⟨extendPacket2 0x1d100e4, extendPacket2 0x22017f08⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x19001d1, extendPacket2 0x77042201⟩,
    ⟨extendPacket2 0x1000100, extendPacket2 0x70107010⟩,
    ⟨extendPacket2 0x1640190, extendPacket2 0x8087704⟩,
    ⟨extendPacket2 0xc000c0, extendPacket2 0x7400740⟩,
    ⟨extendPacket2 0x1200120, extendPacket2 0x70207020⟩], [
    ⟨16, [
      ⟨extendPacket2 0x720072, extendPacket2 0x10001, extendPacket2 0x66006600⟩,
      ⟨extendPacket2 0x4100e4, extendPacket2 0xa0002, extendPacket2 0x5054b00⟩,
      ⟨extendPacket2 0x330035, extendPacket2 0xb001a, extendPacket2 0x3032d00⟩,
      ⟨extendPacket2 0xe20072, extendPacket2 0x190001, extendPacket2 0x60060000⟩], [
      ⟨0, 1, extendPacket2 0x2c76600⟩,
      ⟨0, 3, extendPacket2 0x67c40000⟩,
      ⟨0, 4, extendPacket2 0x62c60601⟩,
      ⟨1, 2, extendPacket2 0x5020000⟩,
      ⟨1, 3, extendPacket2 0x1c41d36⟩,
      ⟨1, 4, extendPacket2 0x944⟩,
      ⟨2, 4, extendPacket2 0x3030000⟩,
      ⟨3, 4, extendPacket2 0x1c432cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x490008, extendPacket2 0xe0004, extendPacket2 0x2854b00⟩,
      ⟨extendPacket2 0x3b0047, extendPacket2 0xf001b, extendPacket2 0x4834b00⟩,
      ⟨extendPacket2 0xea0008, extendPacket2 0x1d0004, extendPacket2 0x6060000⟩], [
      ⟨0, 1, extendPacket2 0x2c74b35⟩,
      ⟨0, 2, extendPacket2 0x1c44271⟩,
      ⟨0, 3, extendPacket2 0x1c46600⟩,
      ⟨0, 4, extendPacket2 0x4c66001⟩,
      ⟨1, 2, extendPacket2 0x5020944⟩,
      ⟨1, 3, extendPacket2 0x1c41d36⟩,
      ⟨1, 4, extendPacket2 0x944⟩,
      ⟨2, 4, extendPacket2 0x3030000⟩,
      ⟨3, 4, extendPacket2 0x1c432cc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1296
