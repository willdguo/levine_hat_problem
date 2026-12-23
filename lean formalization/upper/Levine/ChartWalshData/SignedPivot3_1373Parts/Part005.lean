import Levine.ChartWalshData.SignedPivot3_1373Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x140074, 0x680018], 5, ![
    ⟨extendPacket1 0x290061, extendPacket1 0x2be11051⟩,
    ⟨extendPacket1 0x62005a, extendPacket1 0x23625d82⟩,
    ⟨extendPacket1 0x600060, extendPacket1 0x45044504⟩,
    ⟨extendPacket1 0x740038, extendPacket1 0x3d287ee0⟩,
    ⟨extendPacket1 0x480044, extendPacket1 0x3bb03c48⟩], [
    ⟨16, [
      ⟨extendPacket1 0x20001, extendPacket1 0x60005, extendPacket1 0x661111⟩,
      ⟨extendPacket1 0x30003, extendPacket1 0x13000b, extendPacket1 0x331111⟩,
      ⟨extendPacket1 0x10001, extendPacket1 0x150005, extendPacket1 0x550000⟩], [
      ⟨0, 1, extendPacket1 0x1670011⟩,
      ⟨0, 2, extendPacket1 0x4371053⟩,
      ⟨0, 3, extendPacket1 0x14140011⟩,
      ⟨0, 4, extendPacket1 0x11440000⟩,
      ⟨1, 2, extendPacket1 0x11f0528⟩,
      ⟨1, 3, extendPacket1 0x1405⟩,
      ⟨1, 4, extendPacket1 0x3b0000⟩,
      ⟨2, 3, extendPacket1 0x541⟩,
      ⟨2, 4, extendPacket1 0x11f0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x29003a, extendPacket1 0x10006, extendPacket1 0x2a801806⟩,
      ⟨extendPacket1 0x620038, extendPacket1 0x20008, extendPacket1 0x22222a80⟩,
      ⟨extendPacket1 0x740062, extendPacket1 0x8000a, extendPacket1 0x28282222⟩,
      ⟨extendPacket1 0x3f0058, extendPacket1 0xb000c, extendPacket1 0x208a10a4⟩], [
      ⟨0, 1, extendPacket1 0x2820000⟩,
      ⟨0, 3, extendPacket1 0x8880000⟩,
      ⟨1, 2, extendPacket1 0xca6⟩,
      ⟨1, 3, extendPacket1 0x3b3e27⟩,
      ⟨2, 3, extendPacket1 0x42e⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2b0002, extendPacket1 0x7000e, extendPacket1 0x4834422⟩,
      ⟨extendPacket1 0x5d003b, extendPacket1 0x90003, extendPacket1 0x10890483⟩,
      ⟨extendPacket1 0x160059, extendPacket1 0xa0009, extendPacket1 0x140a40a1⟩], [
      ⟨0, 1, extendPacket1 0x8b35423⟩,
      ⟨0, 2, extendPacket1 0x5b91042⟩,
      ⟨0, 3, extendPacket1 0x11ad102b⟩,
      ⟨1, 2, extendPacket1 0x3b5423⟩,
      ⟨1, 3, extendPacket1 0x183a14a7⟩,
      ⟨2, 3, extendPacket1 0x5130069⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1373 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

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

end Levine.ChartWalshPrice.SignedPivot3_1373
