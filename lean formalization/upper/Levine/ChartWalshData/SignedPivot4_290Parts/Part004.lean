import Levine.ChartWalshData.SignedPivot4_290Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 290 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x5600b700210012, 0xf90028005800b4], 6, ![
    ⟨extendPacket1 0x9200f900d200e1, extendPacket1 0x6d62248168225b05⟩,
    ⟨extendPacket1 0x710052004c0008, extendPacket1 0x5001632202b87f80⟩,
    ⟨extendPacket1 0x500090009800d2, extendPacket1 0x5440b0474846822⟩,
    ⟨extendPacket1 0xa0006c00710064, extendPacket1 0xb1002a850017d28⟩,
    ⟨extendPacket1 0x64004000480040, extendPacket1 0x7d2805407ac00540⟩,
    ⟨extendPacket1 0x8800a8008000a0, extendPacket1 0x748074900b000b10⟩], [
    ⟨16, [
      ⟨extendPacket1 0x21003b00060008, extendPacket1 0x6000700070002, extendPacket1 0x4141442218183300⟩,
      ⟨extendPacket1 0x32003e00040033, extendPacket1 0x9000a00120005, extendPacket1 0x6060410a18183300⟩,
      ⟨extendPacket1 0x15000500060008, extendPacket1 0x12000d00070002, extendPacket1 0x2121052800000000⟩], [
      ⟨0, 1, extendPacket1 0x20cc45b6291c1b5a⟩,
      ⟨0, 2, extendPacket1 0x158000019e13bd0⟩,
      ⟨0, 3, extendPacket1 0x606d246800000000⟩,
      ⟨0, 4, extendPacket1 0x6135000009a40000⟩,
      ⟨1, 2, extendPacket1 0x408b435a20b82811⟩,
      ⟨1, 3, extendPacket1 0x63fa00000000⟩,
      ⟨1, 4, extendPacket1 0x40a1000009bc0000⟩,
      ⟨2, 3, extendPacket1 0x34800000000⟩,
      ⟨2, 4, extendPacket1 0x10890000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 290 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 290 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290
