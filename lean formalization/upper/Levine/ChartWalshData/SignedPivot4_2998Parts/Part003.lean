import Levine.ChartWalshData.SignedPivot4_2998Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998


namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2998 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998


namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2998 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x5e005e005e005e005100e100f40096], 7, ![
    ⟨extendPacket0 0xd100d100d100d100a20062003100d1, extendPacket0 0x47414741474147417702650255214741⟩,
    ⟨extendPacket0 0x62006200620062007400b4006200a2, extendPacket0 0x65026502650265027b08690865027702⟩,
    ⟨extendPacket0 0xb400b400b400b4000800c800c80008, extendPacket0 0x69086908690869087f806d806d807f80⟩,
    ⟨extendPacket0 0x80008000800080001100a000a00040, extendPacket0 0x11041104110411045541116411640304⟩,
    ⟨extendPacket0 0x200020002000200020003100b40020, extendPacket0 0x600060006000600060552169080060⟩,
    ⟨extendPacket0 0x50005000500050005000b000900074, extendPacket0 0x3100310031003100310117011107b08⟩,
    ⟨extendPacket0 0xc800c800c800c8008000c000c00090, extendPacket0 0x6d806d806d806d801104120012001110⟩], [
    ⟨16, [
      ⟨extendPacket0 0x93009300930093000800a000a0008a, extendPacket0 0x130013001300130004000800080016, extendPacket0 0x22222222222222224b001144114408a2⟩,
      ⟨extendPacket0 0xa000a000a000a00011005300910013, extendPacket0 0x18001800180018000800110009001b, extendPacket0 0x11441144114411444141300344442121⟩,
      ⟨extendPacket0 0xc200c200c200c2008a004d00c200ca, extendPacket0 0x1a001a001a001a00150016000a001e, extendPacket0 0x442244224422442208a240a1600601e0⟩,
      ⟨extendPacket0 0x13001300130013005c0091000a004f, extendPacket0 0x1b001b001b001b00160018000e002f, extendPacket0 0x330033003300330004c844440186004b⟩,
      ⟨extendPacket0 0x8100810081008100930025002f0014, extendPacket0 0x210021002100210019001a00170038, extendPacket0 0x441144114411441122222d0034802828⟩,
      ⟨extendPacket0 0x10001000100010045001a00a0008a, extendPacket0 0x29002900290029001a002500080016, extendPacket0 0x55005500550055240908a200000000⟩], [
      ⟨0, 1, extendPacket0 0x47864786478647862c816d95770831ee⟩,
      ⟨0, 2, extendPacket0 0x4692408b16961105⟩,
      ⟨0, 3, extendPacket0 0x52ff52ff52ff52ff4692770813ce04e2⟩,
      ⟨0, 4, extendPacket0 0x45f645f645f645f60305019f16960061⟩,
      ⟨0, 5, extendPacket0 0x40ea40ea40ea40ea000001aa0000019f⟩,
      ⟨1, 2, extendPacket0 0x19f0d9428020000⟩,
      ⟨1, 3, extendPacket0 0x3592359235923592057d092224090483⟩,
      ⟨1, 4, extendPacket0 0x9170da12c8101fe⟩,
      ⟨1, 5, extendPacket0 0x70d070d070d070d0000092200002d1e⟩,
      ⟨2, 3, extendPacket0 0x529019f0888⟩,
      ⟨2, 4, extendPacket0 0x61019f04830000⟩,
      ⟨2, 5, extendPacket0 0x1aa00000c0b⟩,
      ⟨3, 4, extendPacket0 0x1fe01fe01fe01fe0061127400000061⟩,
      ⟨3, 5, extendPacket0 0x19f019f019f019f000001aa00000000⟩,
      ⟨4, 5, extendPacket0 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x27002700270027001900c200140008, extendPacket0 0x17001700170017000c000900180004, extendPacket0 0x42094209420942092a80600660602d00⟩,
      ⟨extendPacket0 0xc500c500c500c50028001400250091, extendPacket0 0x1d001d001d001d0014000a00190009, extendPacket0 0x5050505050505056600780024094444⟩,
      ⟨extendPacket0 0x6000600060006004d000a004700c2, extendPacket0 0x2e002e002e002e001e000d001b001a, extendPacket0 0x1e001e001e001e10891806004b6006⟩,
      ⟨extendPacket0 0x70007000700070002400c200a10007, extendPacket0 0x300030003000300022000900210023, extendPacket0 0x3300330033003301818000044110942⟩,
      ⟨extendPacket0 0x12001200120012004100c200c30008, extendPacket0 0x320032003200320028000900230004, extendPacket0 0x44224422442244224411000000330000⟩], [
      ⟨0, 1, extendPacket0 0x57d057d057d057d00006001330040ea⟩,
      ⟨0, 2, extendPacket0 0x429a429a429a429a551809170000051c⟩,
      ⟨0, 3, extendPacket0 0x19f019f019f019f7708330040ea01fe⟩,
      ⟨0, 4, extendPacket0 0x7708000045b24114⟩,
      ⟨0, 5, extendPacket0 0x47864786478647864408000040ae0976⟩,
      ⟨1, 2, extendPacket0 0x4830483048304830888091700002115⟩,
      ⟨1, 3, extendPacket0 0x25962596259625960b8d330004e22596⟩,
      ⟨1, 4, extendPacket0 0x1fe01fe01fe01fe019f0000019f208a⟩,
      ⟨1, 5, extendPacket0 0x2110211021102111998000016960917⟩,
      ⟨2, 3, extendPacket0 0x208a208a208a208a0305121500000000⟩,
      ⟨2, 4, extendPacket0 0x19f019f019f019f019f000000000000⟩,
      ⟨2, 5, extendPacket0 0x19f019f019f019f0000000000000917⟩,
      ⟨3, 4, extendPacket0 0x19f019f019f019f019f00000000019f⟩,
      ⟨3, 5, extendPacket0 0x19f019f019f019f019f000000000000⟩,
      ⟨4, 5, extendPacket0 0x19f019f019f019f0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x700070007000700c700c80053000f, extendPacket0 0x7000700070007000b000400030027, extendPacket0 0x4803480348034803004b61803003004b⟩,
      ⟨extendPacket0 0x4200420042004200cf001e00c80047, extendPacket0 0x12001200120012000f00070004002b, extendPacket0 0x4422442244224422004b61806180004b⟩,
      ⟨extendPacket0 0x4500450045004500c700c8004d000f, extendPacket0 0x15001500150015000b000400150027, extendPacket0 0x24092409240924090000000010890000⟩,
      ⟨extendPacket0 0x1400140014001400c700c8001e000f, extendPacket0 0x1c001c001c001c000b000400160027, extendPacket0 0x282828282828282800000000410a0000⟩], [
      ⟨0, 1, extendPacket0 0x25f725f725f725f70d946d95738b0000⟩,
      ⟨0, 2, extendPacket0 0x4d7e4d7e4d7e4d7e091708881a9d0061⟩,
      ⟨0, 3, extendPacket0 0x4e204e204e204e20000000000000061⟩,
      ⟨0, 4, extendPacket0 0x408b408b408b408b000000005b890000⟩,
      ⟨1, 2, extendPacket0 0x917091709170917051c048328020917⟩,
      ⟨1, 3, extendPacket0 0x24092409240924090000000000000483⟩,
      ⟨1, 4, extendPacket0 0x1fe01fe01fe01fe000000000c0b0000⟩,
      ⟨1, 5, extendPacket0 0xd94⟩,
      ⟨2, 3, extendPacket0 0x8880888088808880061000000000c0b⟩,
      ⟨2, 4, extendPacket0 0x9760976097609760000000004830000⟩,
      ⟨2, 5, extendPacket0 0x51c⟩,
      ⟨3, 4, extendPacket0 0x610061006100610000000000000000⟩,
      ⟨3, 5, extendPacket0 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998


namespace Levine.ChartWalshPrice.SignedPivot4_2998

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2998 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2998 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2998
