import Levine.ChartWalshData.SignedPivot4_1031Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1031 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1031 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1031 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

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

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x820082, 0x550035], 6, ![
    ⟨extendPacket2 0x310051, extendPacket2 0x55015051⟩,
    ⟨extendPacket2 0x80048, extendPacket2 0x7f807a80⟩,
    ⟨extendPacket2 0x500030, extendPacket2 0x5040054⟩,
    ⟨extendPacket2 0x200024, extendPacket2 0x507828⟩,
    ⟨extendPacket2 0x640040, extendPacket2 0x7d280500⟩,
    ⟨extendPacket2 0xf200b2, extendPacket2 0x4b024e02⟩], [
    ⟨16, [
      ⟨extendPacket2 0x80019, extendPacket2 0x20003, extendPacket2 0x19802a80⟩,
      ⟨extendPacket2 0x140008, extendPacket2 0x1c0012, extendPacket2 0x18180780⟩,
      ⟨extendPacket2 0x1c00fa, extendPacket2 0x1e0022, extendPacket2 0x1983480⟩,
      ⟨extendPacket2 0xd700de, extendPacket2 0x3d002a, extendPacket2 0x6608a2⟩,
      ⟨extendPacket2 0xdf00d6, extendPacket2 0x3f0038, extendPacket2 0x661122⟩], [
      ⟨0, 1, extendPacket2 0x11062a80⟩,
      ⟨0, 3, extendPacket2 0x11060000⟩,
      ⟨0, 4, extendPacket2 0x11060000⟩,
      ⟨1, 2, extendPacket2 0x198c0000⟩,
      ⟨1, 3, extendPacket2 0x8da10a1⟩,
      ⟨1, 4, extendPacket2 0xbaf1f83⟩,
      ⟨1, 5, extendPacket2 0x5023503⟩,
      ⟨3, 4, extendPacket2 0xda0⟩,
      ⟨3, 5, extendPacket2 0x1d01⟩,
      ⟨4, 5, extendPacket2 0x7800502⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110048, extendPacket2 0x90002, extendPacket2 0x11115280⟩,
      ⟨extendPacket2 0x190011, extendPacket2 0xb0011, extendPacket2 0x8915500⟩,
      ⟨extendPacket2 0xd200d3, extendPacket2 0x280025, extendPacket2 0x9420606⟩,
      ⟨extendPacket2 0xda00db, extendPacket2 0x2a0037, extendPacket2 0x10c20186⟩], [
      ⟨0, 1, extendPacket2 0x1a81109c⟩,
      ⟨0, 4, extendPacket2 0x409e⟩,
      ⟨0, 5, extendPacket2 0x13845280⟩,
      ⟨1, 2, extendPacket2 0x297⟩,
      ⟨1, 3, extendPacket2 0x500000⟩,
      ⟨1, 4, extendPacket2 0x158b⟩,
      ⟨1, 5, extendPacket2 0x88a5782⟩,
      ⟨2, 4, extendPacket2 0x517⟩,
      ⟨4, 5, extendPacket2 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x280029, extendPacket2 0xa0007, extendPacket2 0x7802805⟩,
      ⟨extendPacket2 0xa20078, extendPacket2 0x240006, extendPacket2 0x6062094⟩,
      ⟨extendPacket2 0xaa0059, extendPacket2 0x260013, extendPacket2 0x1860891⟩], [
      ⟨0, 1, extendPacket2 0x5022088⟩,
      ⟨0, 2, extendPacket2 0x5020015⟩,
      ⟨0, 3, extendPacket2 0x5020000⟩,
      ⟨0, 4, extendPacket2 0x15⟩,
      ⟨1, 2, extendPacket2 0x18f088a⟩,
      ⟨1, 3, extendPacket2 0x2820000⟩,
      ⟨1, 4, extendPacket2 0x88a⟩,
      ⟨1, 5, extendPacket2 0x2820000⟩,
      ⟨2, 5, extendPacket2 0x7800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031
