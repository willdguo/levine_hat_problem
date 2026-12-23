import Levine.ChartWalshData.SignedPivot4_5736Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5736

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

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x72007200060011], 7, ![
    ⟨extendPacket1 0x31003100f100a2, extendPacket1 0x5025502500412202⟩,
    ⟨extendPacket1 0xd400d400760004, extendPacket1 0x280828080a0a7878⟩,
    ⟨extendPacket1 0xe800e800e800e8, extendPacket1 0x2a802a802a802a80⟩,
    ⟨extendPacket1 0xa200a200c000f1, extendPacket1 0x2202220250640041⟩,
    ⟨extendPacket1 0xd000d000d000c0, extendPacket1 0x5070507050705064⟩,
    ⟨extendPacket1 0x60006000600060, extendPacket1 0x1400140014001400⟩,
    ⟨extendPacket1 0x80008000800080, extendPacket1 0x4100410041004100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31003100090062, extendPacket1 0x10001001d0011, extendPacket1 0x5005500502850066⟩,
      ⟨extendPacket1 0xd000d000f008a, extendPacket1 0x7000700270015, extendPacket1 0x120c120c04830066⟩,
      ⟨extendPacket1 0x85008500060062, extendPacket1 0x230023003a0011, extendPacket1 0x2409240906060000⟩,
      ⟨extendPacket1 0xf300f300090062, extendPacket1 0x290029001d0011, extendPacket1 0x6600660000000000⟩], [
      ⟨0, 1, extendPacket1 0x5000502d72a80⟩,
      ⟨0, 2, extendPacket1 0x1414141400002802⟩,
      ⟨0, 3, extendPacket1 0x5500550014750000⟩,
      ⟨0, 4, extendPacket1 0x610000⟩,
      ⟨0, 5, extendPacket1 0x4111411114410000⟩,
      ⟨1, 2, extendPacket1 0x2208220802822245⟩,
      ⟨1, 3, extendPacket1 0x2d70000⟩,
      ⟨1, 4, extendPacket1 0x2820000⟩,
      ⟨1, 5, extendPacket1 0x1c991c9900000000⟩,
      ⟨2, 3, extendPacket1 0x2208220816960000⟩,
      ⟨2, 4, extendPacket1 0x282002c⟩,
      ⟨2, 5, extendPacket1 0xa0a0a0a16960000⟩,
      ⟨3, 4, extendPacket1 0x14410000⟩,
      ⟨3, 5, extendPacket1 0x1411141114750000⟩,
      ⟨4, 5, extendPacket1 0x14200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe800e800f70066, extendPacket1 0x40004003b0013, extendPacket1 0x2a802a800606001e⟩,
      ⟨extendPacket1 0x7600760069008e, extendPacket1 0xa000a003d0017, extendPacket1 0xa0a0a0a0285001e⟩,
      ⟨extendPacket1 0x9e009e001f0066, extendPacket1 0xe000e003f0013, extendPacket1 0x208a208a04830000⟩], [
      ⟨0, 1, extendPacket1 0x552a80⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x88808880282223c⟩,
      ⟨1, 3, extendPacket1 0x2a802a8000550000⟩,
      ⟨2, 3, extendPacket1 0x282028214140000⟩,
      ⟨2, 4, extendPacket1 0x2c⟩,
      ⟨2, 5, extendPacket1 0x14140000⟩]⟩]⟩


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
theorem packet1_ok : packet1.valid 4 5736 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5736 ledger0.rates packet1 = true)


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
def block1 : Section.Block 4 5736 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736
