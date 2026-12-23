import Levine.ChartWalshData.SignedPivot3_1310Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x710032, 0x4e007c], 5, ![
    ⟨extendPacket1 0x620079, extendPacket1 0x37467ba1⟩,
    ⟨extendPacket1 0x3c003c, extendPacket1 0x6880688⟩,
    ⟨extendPacket1 0x11002a, extendPacket1 0x550118c2⟩,
    ⟨extendPacket1 0x580030, extendPacket1 0x2fd00170⟩,
    ⟨extendPacket1 0x680048, extendPacket1 0x2ea02f84⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6000c, extendPacket1 0xb000a, extendPacket1 0x1e02a8⟩,
      ⟨extendPacket1 0xa000d, extendPacket1 0x110013, extendPacket1 0x6602a8⟩,
      ⟨extendPacket1 0xc000c, extendPacket1 0x1a000a, extendPacket1 0x780000⟩], [
      ⟨0, 1, extendPacket1 0x26e0d1e⟩,
      ⟨0, 2, extendPacket1 0x2d0⟩,
      ⟨0, 3, extendPacket1 0x2d6026e⟩,
      ⟨0, 4, extendPacket1 0xbe0630⟩,
      ⟨1, 2, extendPacket1 0xa85⟩,
      ⟨1, 3, extendPacket1 0x282008f⟩,
      ⟨1, 4, extendPacket1 0xb8019a⟩,
      ⟨3, 4, extendPacket1 0xb80000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x620074, extendPacket1 0x10012, extendPacket1 0x2244210c⟩,
      ⟨extendPacket1 0x730001, extendPacket1 0x50019, extendPacket1 0x60065005⟩,
      ⟨extendPacket1 0x2d0079, extendPacket1 0x60001, extendPacket1 0x42097800⟩,
      ⟨extendPacket1 0x4f0045, extendPacket1 0x70003, extendPacket1 0x4b0909⟩], [
      ⟨0, 1, extendPacket1 0x37b288d⟩,
      ⟨0, 2, extendPacket1 0x625d0000⟩,
      ⟨0, 3, extendPacket1 0x508d⟩,
      ⟨0, 4, extendPacket1 0x719d⟩,
      ⟨1, 2, extendPacket1 0x41120000⟩,
      ⟨1, 4, extendPacket1 0x8f⟩,
      ⟨3, 4, extendPacket1 0x8f⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x49002a, extendPacket1 0xc0004, extendPacket1 0x89110c2⟩,
      ⟨extendPacket1 0x2b0016, extendPacket1 0xd0006, extendPacket1 0x8911e00⟩,
      ⟨extendPacket1 0x49006f, extendPacket1 0xc0007, extendPacket1 0x2442⟩,
      ⟨extendPacket1 0x490049, extendPacket1 0xc0009, extendPacket1 0x2a80⟩], [
      ⟨0, 1, extendPacket1 0x5903e00⟩,
      ⟨0, 2, extendPacket1 0x6012ad2⟩,
      ⟨0, 3, extendPacket1 0x8302a80⟩,
      ⟨1, 2, extendPacket1 0x7120052⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1310 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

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

end Levine.ChartWalshPrice.SignedPivot3_1310
