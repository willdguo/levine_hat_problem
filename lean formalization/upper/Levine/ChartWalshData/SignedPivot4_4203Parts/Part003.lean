import Levine.ChartWalshData.SignedPivot4_4203Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203


namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4203 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203


namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4203 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x3a003a00d1007400ed00d500c400a3], 7, ![
    ⟨extendPacket0 0x31003100c2003100a2001600310031, extendPacket0 0x540154015c2654015f221e0a54015401⟩,
    ⟨extendPacket0 0xb400b4005400820031003100d20054, extendPacket0 0x412841287a285e62540154015c327a28⟩,
    ⟨extendPacket0 0xa200a200e800e8005400e800e800e8, extendPacket0 0x5f225f22448044807a28448044804480⟩,
    ⟨extendPacket0 0x80008000310080006000d400100040, extendPacket0 0x38043804540138040304422c00140244⟩,
    ⟨extendPacket0 0xc000c000c0009400c000c000c00082, extendPacket0 0x3a403a403a4040683a403a403a405e62⟩,
    ⟨extendPacket0 0x700070009000500070009000540050, extendPacket0 0x310031038100250031038107a280250⟩,
    ⟨extendPacket0 0xe800e800e000e000e800e000e000e0, extendPacket0 0x448044803b003b0044803b003b003b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd600d60028006a00650016000b0065, extendPacket0 0x160016001400060006000100070003, extendPacket0 0x244224424c8008a224090a0a0c122409⟩,
      ⟨extendPacket0 0xe300e3007c006800620027002100d6, extendPacket0 0x2500250016000c0011000300090012, extendPacket0 0x33003304c84c804422480314142442⟩,
      ⟨extendPacket0 0x6600660067001600e300d4002a000f, extendPacket0 0x260026001b001200230008000e0017, extendPacket0 0x140a140a004b140a003342241806004b⟩,
      ⟨extendPacket0 0x630063000600140024000d000b0065, extendPacket0 0x2d002d002300180024000e00070003, extendPacket0 0x300330030a0a50286018002d00000000⟩,
      ⟨extendPacket0 0x40004001d006a00650016000b0065, extendPacket0 0x320032002e00060006000100070003, extendPacket0 0x780078420900000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x15f415f46bc1000005bf49d71cbe2216⟩,
      ⟨0, 2, extendPacket0 0xa140a141801000042d5115d4408110b⟩,
      ⟨0, 3, extendPacket0 0x68896889408b00000000034800160348⟩,
      ⟨0, 4, extendPacket0 0x169616964d5200004422000000000483⟩,
      ⟨0, 5, extendPacket0 0x451245126c0a00004656000044220000⟩,
      ⟨1, 2, extendPacket0 0xebd0ebd0483048324cb11531161123f⟩,
      ⟨1, 3, extendPacket0 0x68a368a300001801000040af0ddf0000⟩,
      ⟨1, 4, extendPacket0 0x2a002a0000002a0000000000002108⟩,
      ⟨1, 5, extendPacket0 0x42f342f3000000000595000000000000⟩,
      ⟨2, 3, extendPacket0 0x182b182b115b04830000002400160348⟩,
      ⟨2, 4, extendPacket0 0x1a531a5303484422000000000000002a⟩,
      ⟨2, 5, extendPacket0 0xa3e0a3e00000000223c000044220000⟩,
      ⟨3, 4, extendPacket0 0x2802280207cb002a0000000000000000⟩,
      ⟨3, 5, extendPacket0 0x28022802048300000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x2520252000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x270027006500250005002a001b0014, extendPacket0 0x70007000a0019000e000d000f000a, extendPacket0 0x420942090c210c21050508a208a21860⟩,
      ⟨extendPacket0 0x130013000200610007001b0012006a, extendPacket0 0xd000d001100210017000f00120014, extendPacket0 0x2222222206604411030308a222221860⟩,
      ⟨extendPacket0 0x620062001900e30002002a00280014, extendPacket0 0x140014001c00230019000d0014000a, extendPacket0 0x606060600a410033060600002a800000⟩,
      ⟨extendPacket0 0x6700670065000b0005002a001b0014, extendPacket0 0x1f001f000a0027000e000d000f000a, extendPacket0 0x4b004b000048030000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x442244221fe058a007cb4d5a15e20000⟩,
      ⟨0, 2, extendPacket0 0x180111070483555515c80000⟩,
      ⟨0, 3, extendPacket0 0x3003300315d8180105bf000000000000⟩,
      ⟨0, 4, extendPacket0 0x10471047097040a1000000001c820000⟩,
      ⟨0, 5, extendPacket0 0x4830000000000000000⟩,
      ⟨1, 2, extendPacket0 0x48304830000182b000015d015e21b35⟩,
      ⟨1, 3, extendPacket0 0x2a002a11711ca80595002a0de31b63⟩,
      ⟨1, 4, extendPacket0 0x42d942d900000a64048300003a2b1b35⟩,
      ⟨1, 5, extendPacket0 0x95c0000000000000000⟩,
      ⟨2, 3, extendPacket0 0x18011801115b00000274000004830348⟩,
      ⟨2, 4, extendPacket0 0x182b182b034844220000000026830000⟩,
      ⟨3, 4, extendPacket0 0x2a502a5007cb00000116000000000348⟩,
      ⟨4, 5, extendPacket0 0x3620000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x160016002a0002006700280019002a, extendPacket0 0x600060005000a001f00140015001c, extendPacket0 0xa0a0a0a08a2600648032a800a4108a2⟩,
      ⟨extendPacket0 0x50005001b0059002100190002001b, extendPacket0 0xb000b000d000d002a0016001a001d, extendPacket0 0xc0c0c0c08a2280550052a80066008a2⟩,
      ⟨extendPacket0 0x220022002a0027002600280065002a, extendPacket0 0xc000c00050013003d00140021001c, extendPacket0 0x606060600004803180600000c210000⟩], [
      ⟨0, 1, extendPacket0 0x4408440851d0182b19174d541ca84d02⟩,
      ⟨0, 2, extendPacket0 0x440844085579110776555555114b5180⟩,
      ⟨0, 3, extendPacket0 0x84608461c827d0d0274000000000000⟩,
      ⟨0, 4, extendPacket0 0x40a1751d00001b49002a⟩,
      ⟨0, 5, extendPacket0 0x4c42000004830000⟩,
      ⟨1, 2, extendPacket0 0x4a9f4a9f44221801048315d018015503⟩,
      ⟨1, 3, extendPacket0 0x86c086c15f23d860116000004a90000⟩,
      ⟨1, 4, extendPacket0 0x906048322161fe00000⟩,
      ⟨1, 5, extendPacket0 0x483000009600000⟩,
      ⟨2, 3, extendPacket0 0xa3e0a3e15d821040274000000000000⟩,
      ⟨2, 4, extendPacket0 0x3480000⟩,
      ⟨3, 4, extendPacket0 0x116000003480000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203


namespace Levine.ChartWalshPrice.SignedPivot4_4203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4203 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4203 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4203
