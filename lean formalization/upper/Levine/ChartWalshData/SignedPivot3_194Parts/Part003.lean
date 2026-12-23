import Levine.ChartWalshData.SignedPivot3_194Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_194

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_194


namespace Levine.ChartWalshPrice.SignedPivot3_194

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 194 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_194


namespace Levine.ChartWalshPrice.SignedPivot3_194

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 194 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 7 4 [0x11001100110011001100110011001500150012000600060005000300030011, 0x18001800180018001800180018001b00090009001b001a0019001800190012], 5, ![
    ⟨extendPacket0 0x4200420042004200420042004200310036006400310039005a006300640064, extendPacket0 0x460646064606460646064606460654011f4a594854012b813982120359485948⟩,
    ⟨extendPacket0 0x640064006400640064006400640036003900290036003600550064006b0008, extendPacket0 0x59485948594859485948594859481f4a2b812b851f4a1f4a0d4959486d837f80⟩,
    ⟨extendPacket0 0x39003900390039003900390039007c00740052001800180018001800180073, extendPacket0 0x2b812b812b812b812b812b812b8126cc594c46027f847f847f847f847f841207⟩,
    ⟨extendPacket0 0x20002000200020002000200020002000200020002000200020002000200020, extendPacket0 0x150015001500150015001500150015001500150015001500150015001500150⟩,
    ⟨extendPacket0 0x40004000400040004000400040004000400040004000400040004000400040, extendPacket0 0x2060206020602060206020602060206020602060206020602060206020602060⟩], [
    ⟨16, [
      ⟨extendPacket0 0x420042004200420042004200420007000f001f0007000f000f0007000f0008, extendPacket0 0x1000100010001000100010001000300030007000300030003000300030002, extendPacket0 0x606060606060606060606060606410a3003140a4b00004b34804b0034804b00⟩,
      ⟨extendPacket0 0x1f001f001f001f001f001f001f00110002000d001800170018001800180017, extendPacket0 0x7000700070007000700070007000900150013000400070004000400040005, extendPacket0 0x24092409240924092409240924095500600650284b00004b34804b0034804b00⟩,
      ⟨extendPacket0 0x20002000200020002000200020016000d00120007000f000f0007000f0008, extendPacket0 0x11001100110011001100110011000a00160014000300030003000300030002, extendPacket0 0x6006600660066006600660066006140a50054422000000000000000000000000⟩,
      ⟨extendPacket0 0x1d001d001d001d001d001d001d0007000f001f0007000f000f0007000f0008, extendPacket0 0x16001600160016001600160016000300030007000300030003000300030002, extendPacket0 0x4209420942094209420942094209000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x44084408440844084408440844085002016f62504f14059435b45b1435b45911⟩,
      ⟨0, 2, extendPacket0 0x601060106010601060106010601140a5316567b4402051131b1120811115b90⟩,
      ⟨0, 3, extendPacket0 0x440600000000000000000000000000000000⟩,
      ⟨0, 4, extendPacket0 0x420f420f420f420f420f420f420f000010063029000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x62506250625062506250625062501560633f04020f1101ea0512591125b81208⟩,
      ⟨1, 3, extendPacket0 0x56300000000000000000000000000000000⟩,
      ⟨1, 4, extendPacket0 0x400a400a400a400a400a400a400a000020570078000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x16a00000000000000000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x205920592059205920592059205900000000047a000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_194


namespace Levine.ChartWalshPrice.SignedPivot3_194

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 194 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 194 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_194
