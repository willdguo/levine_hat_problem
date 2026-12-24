import Levine.ChartWalshData.SignedPivot4_4233Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4233 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4233 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4233 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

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

end Levine.ChartWalshPrice.SignedPivot4_4233


namespace Levine.ChartWalshPrice.SignedPivot4_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xe6002300ed006b], 7, ![
    ⟨extendPacket2 0x11003100ea0031, extendPacket2 0x554154010a825401⟩,
    ⟨extendPacket2 0xe200d4003100f4, extendPacket2 0x75026a4854016b08⟩,
    ⟨extendPacket2 0x8000800f400ea, extendPacket2 0x7f807f806b080a82⟩,
    ⟨extendPacket2 0xa0008000a000a8, extendPacket2 0x1104104411046e84⟩,
    ⟨extendPacket2 0xf400e200280028, extendPacket2 0x6b0875027ec07ec0⟩,
    ⟨extendPacket2 0x60004000600060, extendPacket2 0x320026003200320⟩,
    ⟨extendPacket2 0xb0009000b000b8, extendPacket2 0x1110105011106e90⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1e00b100940042, extendPacket2 0x1600090024000c, extendPacket2 0x208a444428286006⟩,
      ⟨extendPacket2 0x8a000f001b0094, extendPacket2 0x260017002b0022, extendPacket2 0x8a2144148032828⟩,
      ⟨extendPacket2 0x2200140005008a, extendPacket2 0x2a002a002e0024, extendPacket2 0x60065028002d08a2⟩,
      ⟨extendPacket2 0x2a00250002000d, extendPacket2 0x2e002b0039002b, extendPacket2 0x1806002d6006408c⟩,
      ⟨extendPacket2 0x2500b100940042, extendPacket2 0x3900090024000c, extendPacket2 0x2d000000000000⟩,
      ⟨extendPacket2 0x2d00b100940042, extendPacket2 0x3d00090024000c, extendPacket2 0x5005000000000000⟩], [
      ⟨0, 1, extendPacket2 0x501c501c0c0b4408⟩,
      ⟨0, 2, extendPacket2 0x4223551d2b540000⟩,
      ⟨0, 3, extendPacket2 0x54e30b1c00d6⟩,
      ⟨0, 4, extendPacket2 0x501c551d062b0000⟩,
      ⟨0, 5, extendPacket2 0x2a854e300000000⟩,
      ⟨1, 2, extendPacket2 0x22224722545d6a21⟩,
      ⟨1, 3, extendPacket2 0x240952b4013c24df⟩,
      ⟨1, 4, extendPacket2 0x208a417500000000⟩,
      ⟨1, 5, extendPacket2 0x222202d4013c6a21⟩,
      ⟨2, 3, extendPacket2 0xc0b0000301d00d6⟩,
      ⟨2, 4, extendPacket2 0x1bf000067160000⟩,
      ⟨2, 5, extendPacket2 0x1bf065700000af6⟩,
      ⟨3, 4, extendPacket2 0x2a80000013c0000⟩,
      ⟨3, 5, extendPacket2 0x2a802d4026a00d6⟩,
      ⟨4, 5, extendPacket2 0x1bf000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110094001e001e, extendPacket2 0x1002200050006, extendPacket2 0x4141282861806180⟩,
      ⟨extendPacket2 0x8002d00190019, extendPacket2 0x4002f00120011, extendPacket2 0x6600408c2a802a80⟩,
      ⟨extendPacket2 0xb100aa00070007, extendPacket2 0x9003400170017, extendPacket2 0x444408a24b004b00⟩,
      ⟨extendPacket2 0x420022001e001e, extendPacket2 0xa003800050006, extendPacket2 0x6006600600000000⟩,
      ⟨extendPacket2 0x70094001e001e, extendPacket2 0x13002200050006, extendPacket2 0x303000000000000⟩], [
      ⟨0, 1, extendPacket2 0x408b52c802a86702⟩,
      ⟨0, 2, extendPacket2 0x440846a028c002a8⟩,
      ⟨0, 3, extendPacket2 0x1fe007c00000000⟩,
      ⟨0, 4, extendPacket2 0x317440802a80000⟩,
      ⟨0, 5, extendPacket2 0x440800000000⟩,
      ⟨1, 2, extendPacket2 0x21350bde671628d4⟩,
      ⟨1, 3, extendPacket2 0x25b6301d00000483⟩,
      ⟨1, 4, extendPacket2 0x317298000006381⟩,
      ⟨1, 5, extendPacket2 0x422300000000⟩,
      ⟨2, 3, extendPacket2 0x1fe00000000⟩,
      ⟨2, 4, extendPacket2 0x3170483671602a8⟩,
      ⟨2, 5, extendPacket2 0x62b00000000⟩,
      ⟨3, 4, extendPacket2 0x1fe00000000⟩,
      ⟨4, 5, extendPacket2 0x7c00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x190008002f002f, extendPacket2 0x5000400070007, extendPacket2 0xa414b0034803480⟩,
      ⟨extendPacket2 0x16000700280028, extendPacket2 0x12001300100010, extendPacket2 0xa0a4b0034803480⟩,
      ⟨extendPacket2 0xf0008002f002f, extendPacket2 0x17000400070007, extendPacket2 0x4b000000000000⟩], [
      ⟨0, 1, extendPacket2 0x20cb4c8016bc3636⟩,
      ⟨0, 2, extendPacket2 0x2802472222e016bc⟩,
      ⟨0, 4, extendPacket2 0x2e9440802a81414⟩,
      ⟨1, 2, extendPacket2 0x9370f21363622f4⟩,
      ⟨1, 4, extendPacket2 0x7940a2014142222⟩,
      ⟨2, 4, extendPacket2 0xf1c0501222202a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4233
