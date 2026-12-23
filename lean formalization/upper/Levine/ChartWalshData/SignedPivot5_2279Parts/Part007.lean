import Levine.ChartWalshData.SignedPivot5_2279Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2279 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2279 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2279 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x136, 0x1fa], 7, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x5001⟩,
    ⟨extendPacket2 0x132, extendPacket2 0x3622⟩,
    ⟨extendPacket2 0x158, extendPacket2 0x2ea4⟩,
    ⟨extendPacket2 0xec, extendPacket2 0x2a8⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7eb0⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x500⟩,
    ⟨extendPacket2 0x120, extendPacket2 0x5040⟩], [
    ⟨16, [
      ⟨extendPacket2 0x6a, extendPacket2 0x6, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x1b4, extendPacket2 0xc, extendPacket2 0xc0c⟩,
      ⟨extendPacket2 0x17a, extendPacket2 0x12, extendPacket2 0x4092⟩,
      ⟨extendPacket2 0x1fc, extendPacket2 0x1c, extendPacket2 0x120c⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x37, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x42, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x4b, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x1f3, extendPacket2 0x57, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x516⟩,
      ⟨0, 2, extendPacket2 0x10cf⟩,
      ⟨0, 3, extendPacket2 0x1053⟩,
      ⟨0, 4, extendPacket2 0x4051⟩,
      ⟨0, 5, extendPacket2 0x1053⟩,
      ⟨0, 6, extendPacket2 0x4051⟩,
      ⟨1, 2, extendPacket2 0x1fd3⟩,
      ⟨1, 3, extendPacket2 0x282⟩,
      ⟨1, 4, extendPacket2 0x424f⟩,
      ⟨1, 5, extendPacket2 0x1053⟩,
      ⟨1, 6, extendPacket2 0x570a⟩,
      ⟨2, 3, extendPacket2 0xda0⟩,
      ⟨2, 4, extendPacket2 0x10f1⟩,
      ⟨2, 6, extendPacket2 0x10cf⟩,
      ⟨3, 4, extendPacket2 0x528⟩,
      ⟨4, 5, extendPacket2 0x3e⟩,
      ⟨4, 6, extendPacket2 0x106d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xce, extendPacket2 0x1e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x1f2, extendPacket2 0x22, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x28, extendPacket2 0x528⟩,
      ⟨extendPacket2 0x174, extendPacket2 0x2c, extendPacket2 0x210c⟩,
      ⟨extendPacket2 0x1d0, extendPacket2 0x34, extendPacket2 0x4114⟩,
      ⟨extendPacket2 0xc1, extendPacket2 0x55, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0x1fd, extendPacket2 0x69, extendPacket2 0x4c8⟩], [
      ⟨0, 1, extendPacket2 0x528⟩,
      ⟨0, 2, extendPacket2 0xa2⟩,
      ⟨0, 3, extendPacket2 0x3e⟩,
      ⟨0, 4, extendPacket2 0x3e⟩,
      ⟨0, 5, extendPacket2 0x5002⟩,
      ⟨0, 6, extendPacket2 0x5002⟩,
      ⟨1, 2, extendPacket2 0x1053⟩,
      ⟨1, 3, extendPacket2 0x10cf⟩,
      ⟨1, 4, extendPacket2 0x656f⟩,
      ⟨1, 5, extendPacket2 0x3553⟩,
      ⟨1, 6, extendPacket2 0x5514⟩,
      ⟨2, 3, extendPacket2 0x516⟩,
      ⟨2, 4, extendPacket2 0x10cf⟩,
      ⟨2, 5, extendPacket2 0xa2⟩,
      ⟨2, 6, extendPacket2 0x10f1⟩,
      ⟨3, 4, extendPacket2 0x528⟩,
      ⟨3, 5, extendPacket2 0x3e⟩,
      ⟨3, 6, extendPacket2 0x106d⟩,
      ⟨4, 5, extendPacket2 0x516⟩,
      ⟨4, 6, extendPacket2 0x1053⟩,
      ⟨5, 6, extendPacket2 0x1053⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1d, extendPacket2 0x9, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0x1de, extendPacket2 0xa, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x16, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x21, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x121, extendPacket2 0x35, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x220⟩,
      ⟨0, 2, extendPacket2 0x106d⟩,
      ⟨0, 3, extendPacket2 0x406f⟩,
      ⟨0, 4, extendPacket2 0x106d⟩,
      ⟨0, 5, extendPacket2 0x4051⟩,
      ⟨1, 2, extendPacket2 0x17c7⟩,
      ⟨1, 3, extendPacket2 0x175b⟩,
      ⟨1, 4, extendPacket2 0x17c7⟩,
      ⟨1, 5, extendPacket2 0x106d⟩,
      ⟨2, 5, extendPacket2 0x516⟩,
      ⟨4, 5, extendPacket2 0x528⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xec, extendPacket2 0x8, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x5d, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x63, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x75, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x7c, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x9b, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x10, extendPacket2 0x2a80⟩], [
      ⟨0, 1, extendPacket2 0x7014⟩,
      ⟨0, 2, extendPacket2 0x1879⟩,
      ⟨0, 3, extendPacket2 0x4051⟩,
      ⟨0, 4, extendPacket2 0x503c⟩,
      ⟨0, 6, extendPacket2 0x4051⟩,
      ⟨1, 2, extendPacket2 0x82a⟩,
      ⟨1, 3, extendPacket2 0x220⟩,
      ⟨1, 4, extendPacket2 0x2208⟩,
      ⟨1, 5, extendPacket2 0x307b⟩,
      ⟨1, 6, extendPacket2 0x2016⟩,
      ⟨2, 3, extendPacket2 0x9c⟩,
      ⟨2, 4, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x3e⟩,
      ⟨3, 4, extendPacket2 0x3e⟩,
      ⟨3, 5, extendPacket2 0x3e⟩,
      ⟨3, 6, extendPacket2 0x106d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xe, extendPacket2 0x3e, extendPacket2 0x198⟩,
      ⟨extendPacket2 0xcf, extendPacket2 0x6b, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0xf0, extendPacket2 0x74, extendPacket2 0x550⟩,
      ⟨extendPacket2 0x12f, extendPacket2 0xb, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x5514⟩,
      ⟨0, 2, extendPacket2 0xa2⟩,
      ⟨0, 3, extendPacket2 0x3e⟩,
      ⟨0, 5, extendPacket2 0x1053⟩,
      ⟨0, 6, extendPacket2 0x1053⟩,
      ⟨1, 2, extendPacket2 0x15d9⟩,
      ⟨1, 3, extendPacket2 0x1545⟩,
      ⟨1, 4, extendPacket2 0x15d9⟩,
      ⟨1, 5, extendPacket2 0x157b⟩,
      ⟨1, 6, extendPacket2 0x406f⟩,
      ⟨2, 3, extendPacket2 0x528⟩,
      ⟨2, 4, extendPacket2 0xa2⟩,
      ⟨2, 5, extendPacket2 0xa2⟩,
      ⟨2, 6, extendPacket2 0x1053⟩,
      ⟨3, 4, extendPacket2 0x3e⟩,
      ⟨3, 5, extendPacket2 0x516⟩,
      ⟨3, 6, extendPacket2 0x106d⟩,
      ⟨4, 6, extendPacket2 0x1053⟩,
      ⟨5, 6, extendPacket2 0x516⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279
