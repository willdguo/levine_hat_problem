import Levine.ChartWalshData.SignedPivot3_888Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x120011, 0x280028], 5, ![
    ⟨extendPacket1 0x29002a, extendPacket1 0x29951aa6⟩,
    ⟨extendPacket1 0x6c006c, extendPacket1 0x10b810b8⟩,
    ⟨extendPacket1 0x3a0039, extendPacket1 0x1ab22981⟩,
    ⟨extendPacket1 0x680068, extendPacket1 0x68c068c0⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x14001400⟩], [
    ⟨8, [
      ⟨extendPacket1 0x450013, extendPacket1 0x30005, extendPacket1 0x28283300⟩,
      ⟨extendPacket1 0x130042, extendPacket1 0x50009, extendPacket1 0x30036060⟩,
      ⟨extendPacket1 0x40017, extendPacket1 0xa000f, extendPacket1 0x18184848⟩,
      ⟨extendPacket1 0x2c002c, extendPacket1 0x120012, extendPacket1 0x4b004b0⟩,
      ⟨extendPacket1 0x50006, extendPacket1 0x130013, extendPacket1 0x5051e1e⟩,
      ⟨extendPacket1 0x7f007f, extendPacket1 0x70007, extendPacket1 0x1860186⟩], [
      ⟨0, 1, extendPacket1 0x20bb16f1⟩,
      ⟨0, 2, extendPacket1 0x21951e86⟩,
      ⟨0, 3, extendPacket1 0x8880888⟩,
      ⟨0, 4, extendPacket1 0x15c51e86⟩,
      ⟨1, 2, extendPacket1 0x1c5201ca⟩,
      ⟨1, 3, extendPacket1 0x1c99406a⟩,
      ⟨1, 4, extendPacket1 0x31002a⟩,
      ⟨2, 3, extendPacket1 0x60ca⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x410046, extendPacket1 0x90003, extendPacket1 0x55001e⟩,
      ⟨extendPacket1 0x160004, extendPacket1 0x16000a, extendPacket1 0x140a1818⟩,
      ⟨extendPacket1 0x44002a, extendPacket1 0x1a0001, extendPacket1 0x781806⟩,
      ⟨extendPacket1 0x120046, extendPacket1 0x1c0003, extendPacket1 0x44220000⟩,
      ⟨extendPacket1 0x2d0046, extendPacket1 0xb0003, extendPacket1 0x50050000⟩], [
      ⟨0, 1, extendPacket1 0x1c8714df⟩,
      ⟨0, 2, extendPacket1 0xd020a0⟩,
      ⟨0, 3, extendPacket1 0x40403c08⟩,
      ⟨1, 2, extendPacket1 0x143b08a2⟩,
      ⟨1, 3, extendPacket1 0x48c80018⟩,
      ⟨1, 4, extendPacket1 0x14110000⟩,
      ⟨2, 3, extendPacket1 0x408b0000⟩,
      ⟨3, 4, extendPacket1 0x544a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 888 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 888 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 888 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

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

end Levine.ChartWalshPrice.SignedPivot3_888
