import Levine.ChartWalshData.SignedPivot4_4443Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443


namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4443 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443


namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4443 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0xb200b200b200b200b200b200b200b200b200a200a200b200b200b2006100b1, 0xdd00dd00dd00dd00dd00dd00dd00dd0095005d003d002d0025002400520052], 6, ![
    ⟨extendPacket0 0x3100310031003100310031003100310031001100110031003100d100740074, extendPacket0 0x540154015401540154015401540154015401554155415401540103017f287f28⟩,
    ⟨extendPacket0 0x7c007c007c007c007c007c007c007c000800b4005400740008000800080008, extendPacket0 0xa800a800a800a800a800a800a800a87f8029687e687f287f807f807f807f80⟩,
    ⟨extendPacket0 0x6a006a006a006a006a006a006a006a006200a00040008200820082006200f1, extendPacket0 0x1ea21ea21ea21ea21ea21ea21ea21ea261225104060436223622362261220241⟩,
    ⟨extendPacket0 0xa800a800a800a800a800a800a800a800400082008200400040004000d10042, extendPacket0 0x2e842e842e842e842e842e842e842e8406043622362206040604060403016062⟩,
    ⟨extendPacket0 0x9000900090009000900090009000900074005000b000900074007400700070, extendPacket0 0x505050505050505050505050505050507f280610511050507f287f2807500750⟩,
    ⟨extendPacket0 0xe000e000e000e000e000e000e000e0009000e800e800e800900090008000a0, extendPacket0 0x5700570057005700570057005700570050502880288028805050505050445104⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16001600160016001600160016001600080011000500f60008000800080025, extendPacket0 0x6000600060006000600060006000600020001000700060002000200020025, extendPacket0 0x1e001e001e001e001e001e001e001e0066005500002d410a780007801e00002d⟩,
      ⟨extendPacket0 0x2700270027002700270027002700270071001400230005007100130004002d, extendPacket0 0x70007000700070007000700070007000900060019000b0009000d00110027, extendPacket0 0x480348034803480348034803480348035005502800330528500503031818002d⟩,
      ⟨extendPacket0 0x90009000900090009000900090009000220005002600120005001b000c0025, extendPacket0 0x100010001000100010001000100010000c0007001e00140019000f00130025, extendPacket0 0x5050505050505050505050505050505006060528001e44222805048306180000⟩,
      ⟨extendPacket0 0x9000900090009000900090009000900130011000500f60008000800080025, extendPacket0 0x190019001900190019001900190019000d0001000700060002000200020025, extendPacket0 0x2d002d002d002d002d002d002d002d030030000000000000000000000000000⟩,
      ⟨extendPacket0 0x1f001f001f001f001f001f001f001f00080011000500f60008000800080025, extendPacket0 0x1f001f001f001f001f001f001f001f00020001000700060002000200020025, extendPacket0 0x483048304830483048304830483048300000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x50a650a650a650a650a650a650a650a62206443c101b473a78000189182e032f⟩,
      ⟨0, 2, extendPacket0 0x5b285b285b285b285b285b285b285b28548f54580557141402a4078800000356⟩,
      ⟨0, 3, extendPacket0 0x5890589058905890589058905890589528e0000040f161a4698000000004141⟩,
      ⟨0, 4, extendPacket0 0x5555555555555555555555555555555500000000101b500204a5000016a70000⟩,
      ⟨0, 5, extendPacket0 0x43a1⟩,
      ⟨1, 2, extendPacket0 0x601111430662413b0000048e03280305⟩,
      ⟨1, 3, extendPacket0 0x3a203a203a203a203a203a203a203a236120000062b11392e03078800000000⟩,
      ⟨1, 4, extendPacket0 0x123f04252e03000009130000⟩,
      ⟨1, 5, extendPacket0 0x305⟩,
      ⟨2, 3, extendPacket0 0x3a203a203a203a203a203a203a203a2028c0000020e000010b1000000000000⟩,
      ⟨2, 4, extendPacket0 0x306030603060306030603060306030600000000031f50020000000003280000⟩,
      ⟨3, 4, extendPacket0 0x500050005000500050005000500050000000000000000002a4000000000000⟩,
      ⟨3, 5, extendPacket0 0x4138⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443


namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4443 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4443 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443
