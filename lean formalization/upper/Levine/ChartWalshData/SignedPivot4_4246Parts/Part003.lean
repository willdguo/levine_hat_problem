import Levine.ChartWalshData.SignedPivot4_4246Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4246 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4246 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xb100b100b100770016008600f600b6, 0x3c003c003c004b00fa00ba001a008a], 6, ![
    ⟨extendPacket0 0xda00da00da001900f5003100390031, extendPacket0 0x5f925f925f922ac16a1954012b815401⟩,
    ⟨extendPacket0 0x4c004c004c00f200d200da00d2005a, extendPacket0 0x59805980598215220125f9220121b92⟩,
    ⟨extendPacket0 0xb100b100b100300054001800980098, extendPacket0 0x10011001100101547a0c7f943b943b94⟩,
    ⟨extendPacket0 0x980098009800cc00a00028004400cc, extendPacket0 0x3b943b943b94419845407ec07a184198⟩,
    ⟨extendPacket0 0xe800e800e800e800600068006000e8, extendPacket0 0x38a038a038a038a003207ca0032038a0⟩,
    ⟨extendPacket0 0xa800a800a80080008800cc00a000a8, extendPacket0 0x3ac03ac03ac044003b80419845403ac0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe000e000e00290086001800dc000e, extendPacket0 0xb000b000b000500060004000c000e, extendPacket0 0x208a208a208a0891001e0780408c6018⟩,
      ⟨extendPacket0 0x1500150015001a00870029000e0024, extendPacket0 0x16001600160012000b0005000e0018, extendPacket0 0x24092409240908a2004b0285619e6018⟩,
      ⟨extendPacket0 0x1b001b001b00030001000100b2000e, extendPacket0 0x1d001d001d0013000d000d0012000e, extendPacket0 0x4830483048300330055050521120000⟩], [
      ⟨0, 1, extendPacket0 0x16db16db16db285b405b034802a800f0⟩,
      ⟨0, 2, extendPacket0 0x10971097109708d150df0000216a5070⟩,
      ⟨0, 3, extendPacket0 0x34f934f934f9000041a8048922220000⟩,
      ⟨0, 4, extendPacket0 0x1e001e001e28ab0000000003485080⟩,
      ⟨0, 5, extendPacket0 0x1164000000000000⟩,
      ⟨1, 2, extendPacket0 0x1079107910790059001e0000001e1089⟩,
      ⟨1, 3, extendPacket0 0x25802580258000040560110427b4ad9⟩,
      ⟨1, 4, extendPacket0 0x1e001e001e209400000000200f301d⟩,
      ⟨2, 3, extendPacket0 0x30033003300300004045001e00000258⟩,
      ⟨2, 4, extendPacket0 0x208a⟩,
      ⟨3, 4, extendPacket0 0x208a208a208a00000000000003560888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246


namespace Levine.ChartWalshPrice.SignedPivot4_4246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4246 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4246
