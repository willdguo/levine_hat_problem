import Levine.ChartWalshData.SignedPivot4_5736Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5736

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

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x160022], 7, ![
    ⟨extendPacket2 0x210091, extendPacket2 0x50311441⟩,
    ⟨extendPacket2 0x7200d4, extendPacket2 0x72722808⟩,
    ⟨extendPacket2 0xe80088, extendPacket2 0x2a803e80⟩,
    ⟨extendPacket2 0xc000c0, extendPacket2 0x50645064⟩,
    ⟨extendPacket2 0xd400a2, extendPacket2 0x28082202⟩,
    ⟨extendPacket2 0x6000d0, extendPacket2 0x14005070⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0x41004100⟩], [
    ⟨16, [
      ⟨extendPacket2 0xe10088, extendPacket2 0x90004, extendPacket2 0x552a80⟩,
      ⟨extendPacket2 0x90076, extendPacket2 0xd0012, extendPacket2 0xa140a0a⟩,
      ⟨extendPacket2 0x8700fe, extendPacket2 0x130016, extendPacket2 0xa41208a⟩], [
      ⟨0, 1, extendPacket2 0x610000⟩,
      ⟨0, 2, extendPacket2 0x340000⟩,
      ⟨0, 3, extendPacket2 0x610000⟩,
      ⟨0, 4, extendPacket2 0x130000⟩,
      ⟨1, 2, extendPacket2 0x22080888⟩,
      ⟨1, 3, extendPacket2 0x610000⟩,
      ⟨1, 4, extendPacket2 0x2ad52a80⟩,
      ⟨2, 3, extendPacket2 0xa2d0000⟩,
      ⟨2, 4, extendPacket2 0x28020282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe80014, extendPacket2 0x4000a, extendPacket2 0x2a802828⟩,
      ⟨extendPacket2 0x6f0085, extendPacket2 0x17000b, extendPacket2 0x208a2828⟩,
      ⟨extendPacket2 0x660014, extendPacket2 0x1a000a, extendPacket2 0xa0a0000⟩], [
      ⟨0, 1, extendPacket2 0x208a208a⟩,
      ⟨0, 2, extendPacket2 0x8881848⟩,
      ⟨0, 3, extendPacket2 0x1420⟩,
      ⟨0, 4, extendPacket2 0x8880000⟩,
      ⟨1, 2, extendPacket2 0x2820000⟩,
      ⟨1, 3, extendPacket2 0x2820000⟩,
      ⟨1, 4, extendPacket2 0x2a800000⟩,
      ⟨2, 3, extendPacket2 0x1441⟩,
      ⟨2, 4, extendPacket2 0x8880000⟩,
      ⟨3, 4, extendPacket2 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf50019, extendPacket2 0x110005, extendPacket2 0x502820c1⟩,
      ⟨extendPacket2 0x1d006f, extendPacket2 0x150017, extendPacket2 0x502820c1⟩], [
      ⟨0, 1, extendPacket2 0x55⟩,
      ⟨0, 2, extendPacket2 0x55340000⟩,
      ⟨0, 4, extendPacket2 0x55⟩,
      ⟨1, 2, extendPacket2 0x28110282⟩,
      ⟨1, 4, extendPacket2 0x2a802a80⟩,
      ⟨2, 4, extendPacket2 0x22080888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5736 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5736 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5736 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736
