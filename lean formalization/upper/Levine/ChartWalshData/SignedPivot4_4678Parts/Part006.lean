import Levine.ChartWalshData.SignedPivot4_4678Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4678 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4678 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4678 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0xdd00dd00e20085], 7, ![
    ⟨extendPacket3 0xc200c200110062, extendPacket3 0x5602560255417322⟩,
    ⟨extendPacket3 0x31003100d40091, extendPacket3 0x5401540148087121⟩,
    ⟨extendPacket3 0xd400d400080008, extendPacket3 0x480848087f807f80⟩,
    ⟨extendPacket3 0x48004800600040, extendPacket3 0x6b846b8415441404⟩,
    ⟨extendPacket3 0x20002000e20020, extendPacket3 0x140014057420140⟩,
    ⟨extendPacket3 0x50005000700050, extendPacket3 0x1410141015501410⟩,
    ⟨extendPacket3 0xa800a800a000d4, extendPacket3 0x5aa05aa025204808⟩], [
    ⟨16, [
      ⟨extendPacket3 0xf400f40008002a, extendPacket3 0x1400140004000d, extendPacket3 0x484848482a801806⟩,
      ⟨extendPacket3 0x7000700190028, extendPacket3 0x17001700050014, extendPacket3 0x4b004b20c11e00⟩,
      ⟨extendPacket3 0x18001800270002, extendPacket3 0x28002800130019, extendPacket3 0x4b004b000a0a0606⟩,
      ⟨extendPacket3 0x2900290009002a, extendPacket3 0x2a002a002d000d, extendPacket3 0x285028500550000⟩,
      ⟨extendPacket3 0xe000e0026002a, extendPacket3 0x2d002d003a000d, extendPacket3 0x1860186001e0000⟩], [
      ⟨0, 1, extendPacket3 0x402f402f09680000⟩,
      ⟨0, 2, extendPacket3 0x42094209619c0a0a⟩,
      ⟨0, 3, extendPacket3 0x4b704b701b71681⟩,
      ⟨0, 4, extendPacket3 0x557055743be1097⟩,
      ⟨0, 5, extendPacket3 0x402f402f01b70000⟩,
      ⟨1, 2, extendPacket3 0x402f402f4b360000⟩,
      ⟨1, 3, extendPacket3 0x7d507d508df0000⟩,
      ⟨1, 4, extendPacket3 0x557055748540000⟩,
      ⟨1, 5, extendPacket3 0x402f402f08df0000⟩,
      ⟨2, 3, extendPacket3 0x4bc54bc5093f0c1c⟩,
      ⟨2, 4, extendPacket3 0x4803480303350c1c⟩,
      ⟨2, 5, extendPacket3 0x48034803093f0000⟩,
      ⟨3, 4, extendPacket3 0x570494⟩,
      ⟨4, 5, extendPacket3 0x570000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x16001600110008, extendPacket3 0x5000500010004, extendPacket3 0x1e001e0014416600⟩,
      ⟨extendPacket3 0x27002700600022, extendPacket3 0x7000700080009, extendPacket3 0x4803480311446600⟩,
      ⟨extendPacket3 0x11001100700008, extendPacket3 0x12001200200004, extendPacket3 0x5500550005500000⟩,
      ⟨extendPacket3 0xd300d300010008, extendPacket3 0x13001300290004, extendPacket3 0x303030300550000⟩], [
      ⟨0, 1, extendPacket3 0x1420142000000000⟩,
      ⟨0, 2, extendPacket3 0x5a165a160000721d⟩,
      ⟨0, 3, extendPacket3 0x968096811777689⟩,
      ⟨0, 4, extendPacket3 0x523a523a00000000⟩,
      ⟨0, 5, extendPacket3 0x5570000⟩,
      ⟨1, 2, extendPacket3 0x413041300000000⟩,
      ⟨1, 3, extendPacket3 0xa0a0a0a00000000⟩,
      ⟨1, 4, extendPacket3 0x413041300000000⟩,
      ⟨2, 3, extendPacket3 0x1403⟩,
      ⟨3, 5, extendPacket3 0x570000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678
