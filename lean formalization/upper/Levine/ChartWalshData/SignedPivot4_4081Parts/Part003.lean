import Levine.ChartWalshData.SignedPivot4_4081Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4081 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4081 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x57005700570057005e005800560051], 7, ![
    ⟨extendPacket0 0x1100110011001100d100d100d10022, extendPacket0 0x55415541554155414a414a414a416602⟩,
    ⟨extendPacket0 0xe200e200e200e200e2002200e200f4, extendPacket0 0x79027902790279027902660279026708⟩,
    ⟨extendPacket0 0x8000800080008003400f400080008, extendPacket0 0x7f807f807f807f80780867087f807f80⟩,
    ⟨extendPacket0 0x800080008000800080008000800011, extendPacket0 0x15041504150415041504150415045541⟩,
    ⟨extendPacket0 0x340034003400340050005000340080, extendPacket0 0x78087808780878080a100a1078081504⟩,
    ⟨extendPacket0 0x5000500050005000a000a000500050, extendPacket0 0xa100a100a100a10156015600a100a10⟩,
    ⟨extendPacket0 0xa000a000a000a000c800c800a000a0, extendPacket0 0x15601560156015606080608015601560⟩], [
    ⟨16, [
      ⟨extendPacket0 0x110011001100110034002200d1002a, extendPacket0 0x10001000100010004000200010005, extendPacket0 0x5500550055005500780066000a411980⟩,
      ⟨extendPacket0 0x800080008000800140002000f0011, extendPacket0 0x4000400040004002c002a00170008, extendPacket0 0x7f807f807f807f802828222234cb1441⟩,
      ⟨extendPacket0 0x560056005600560012000400bc0019, extendPacket0 0x1a001a001a001a00320034001c000c, extendPacket0 0x140a140a140a140a22222828120c0a41⟩,
      ⟨extendPacket0 0xbc00bc00bc00bc0019001900ba001f, extendPacket0 0x1c001c001c001c004100410026003f, extendPacket0 0x120c120c120c120c2a802a800c120483⟩,
      ⟨extendPacket0 0xba00ba00ba00ba002a003c00d80013, extendPacket0 0x2600260026002600420044002c0059, extendPacket0 0xc120c120c120c121980078020940303⟩,
      ⟨extendPacket0 0xd800d800d800d8001e001e00d1002a, extendPacket0 0x2c002c002c002c0046004600010005, extendPacket0 0x2094209420942094410a410a00000000⟩], [
      ⟨0, 1, extendPacket0 0x110811081108110878342a8020eb0337⟩,
      ⟨0, 2, extendPacket0 0x412c412c412c412c18544ae00ecf1d37⟩,
      ⟨0, 3, extendPacket0 0x502050205020502087a027a0a0a0000⟩,
      ⟨0, 4, extendPacket0 0x5020502050205024ae04ae010cf0000⟩,
      ⟨0, 5, extendPacket0 0x5020502050205020a0a0a0a000004af⟩,
      ⟨0, 6, extendPacket0 0x429a489a0000408b⟩,
      ⟨1, 2, extendPacket0 0xc3f0c3f0c3f0c3f081b042e04a41392⟩,
      ⟨1, 3, extendPacket0 0x2d122d122d122d123480208a348013f3⟩,
      ⟨1, 4, extendPacket0 0x89a089a089a089a6a0b6e25208a0502⟩,
      ⟨1, 5, extendPacket0 0x29b729b729b729b70c3f033729b70000⟩,
      ⟨1, 6, extendPacket0 0x38bf042e00000356⟩,
      ⟨2, 3, extendPacket0 0x89a089a089a089a1108000002911ace⟩,
      ⟨2, 4, extendPacket0 0xa0a0a0a0a0a0a0a0000042e0793029a⟩,
      ⟨2, 5, extendPacket0 0x1a701a701a701a7087a027a04a401ad⟩,
      ⟨2, 6, extendPacket0 0x81b208a00000000⟩,
      ⟨3, 4, extendPacket0 0x1a701a701a701a700000000093d0000⟩,
      ⟨3, 5, extendPacket0 0x33703370337033700610061033701ad⟩,
      ⟨3, 6, extendPacket0 0x408b⟩,
      ⟨4, 5, extendPacket0 0x61006100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1900190019001900d100d100560022, extendPacket0 0x500050005000500010001001a0001, extendPacket0 0x2a802a802a802a800a410a41140a6600⟩,
      ⟨extendPacket0 0x340034003400340007000700010006, extendPacket0 0x100010001000100007000700290033, extendPacket0 0x78007800780078004b4b4b4b14140606⟩,
      ⟨extendPacket0 0x3c003c003c003c005600560006000e, extendPacket0 0x14001400140014000e000e003a0037, extendPacket0 0x780078007800780140a140a001e6006⟩,
      ⟨extendPacket0 0x60006000600060001000100560022, extendPacket0 0x3a003a003a003a00190019001a0001, extendPacket0 0x1e001e001e001e005500550000000000⟩,
      ⟨extendPacket0 0x1700170017001700d100d100560022, extendPacket0 0x3b003b003b003b00010001001a0001, extendPacket0 0x4b004b004b004b000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x783478347834783453f348fb1aa46001⟩,
      ⟨0, 2, extendPacket0 0xd980d980d980d9842fb4df905026a0b⟩,
      ⟨0, 3, extendPacket0 0x140a140a140a140a4d92539801a60000⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 5, extendPacket0 0x55265526552655260000000048106ea4⟩,
      ⟨1, 2, extendPacket0 0x28102810281028101835063500000337⟩,
      ⟨1, 3, extendPacket0 0x45894589458945890502131304a40000⟩,
      ⟨1, 4, extendPacket0 0x281028102810281050a544a518350502⟩,
      ⟨1, 5, extendPacket0 0x53120000⟩,
      ⟨2, 3, extendPacket0 0xd19110800000000⟩,
      ⟨2, 4, extendPacket0 0x2900290029002900000000005020337⟩,
      ⟨2, 5, extendPacket0 0x5020000⟩,
      ⟨3, 4, extendPacket0 0x502110801a60000⟩,
      ⟨4, 5, extendPacket0 0x89b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe000e000e000e0049000600590008, extendPacket0 0x3e003e003e003e0051001e000d0004, extendPacket0 0x600660066006600620c1001e20c14b00⟩,
      ⟨extendPacket0 0x1f001f001f001f0018000500090017, extendPacket0 0x3f003f003f003f0058002d002d003b, extendPacket0 0x30033003300330032d00002d00554b00⟩,
      ⟨extendPacket0 0x14001400140014001f0003000e0008, extendPacket0 0x58005800580058005f0033003e0004, extendPacket0 0x50285028502850280483003320940000⟩,
      ⟨extendPacket0 0x5000500050005000a000600590008, extendPacket0 0x59005900590059006a001e000d0004, extendPacket0 0x2d002d002d002d0942000000000000⟩], [
      ⟨0, 1, extendPacket0 0x70cf70cf70cf70cf3acf044f30244424⟩,
      ⟨0, 2, extendPacket0 0x59195919591959191835071901a64b2c⟩,
      ⟨0, 3, extendPacket0 0x1c601c601c601c60563033701a643bc⟩,
      ⟨0, 4, extendPacket0 0x89a089a089a089a40ea42f11aa44589⟩,
      ⟨0, 5, extendPacket0 0x5183518351835183095c000048714424⟩,
      ⟨0, 6, extendPacket0 0x10af10af10af10af0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x29b7042e04a41b02⟩,
      ⟨1, 3, extendPacket0 0x93d093d093d093d0000042e04a41392⟩,
      ⟨1, 4, extendPacket0 0x4ba744a528110502⟩,
      ⟨1, 5, extendPacket0 0x502027a693c0502⟩,
      ⟨1, 6, extendPacket0 0x414d414d414d414d2891000000000000⟩,
      ⟨2, 3, extendPacket0 0x93d093d093d093d0502050200000a0a⟩,
      ⟨2, 4, extendPacket0 0x71901a60a0a⟩,
      ⟨2, 5, extendPacket0 0x12c01a60a0a⟩,
      ⟨2, 6, extendPacket0 0x2891000000000000⟩,
      ⟨3, 4, extendPacket0 0x33701a60000⟩,
      ⟨3, 5, extendPacket0 0x1a701a701a701a70000012c00000000⟩,
      ⟨3, 6, extendPacket0 0x1c601c601c601c6208a000000000000⟩,
      ⟨4, 5, extendPacket0 0x27a02910000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1c001c001c001c0006001f00080002, extendPacket0 0x5c005c005c005c001e005f00040051, extendPacket0 0x2a802a802a802a80a0a04834b000066⟩,
      ⟨extendPacket0 0xd000d000d000d0013001b0007000a, extendPacket0 0x5d005d005d005d002b006b00130055, extendPacket0 0x2a802a802a802a8030304834b000066⟩,
      ⟨extendPacket0 0x1c001c001c001c0015001f00080002, extendPacket0 0x5c005c005c005c0035005f00040051, extendPacket0 0x909000000000000⟩], [
      ⟨0, 1, extendPacket0 0x95c095c095c095c123f663443bc0635⟩,
      ⟨0, 2, extendPacket0 0x290029002900290123f0635421a0337⟩,
      ⟨0, 3, extendPacket0 0x81b000000000000⟩,
      ⟨0, 4, extendPacket0 0x89a089a089a089a4a81408b48100798⟩,
      ⟨0, 5, extendPacket0 0xa0a021b00000000⟩,
      ⟨0, 6, extendPacket0 0x412c412c412c412c0000621a00000000⟩,
      ⟨1, 2, extendPacket0 0x102e2793093d0337⟩,
      ⟨1, 3, extendPacket0 0x1108000000000000⟩,
      ⟨1, 4, extendPacket0 0x4ba7642f00000502⟩,
      ⟨1, 5, extendPacket0 0x81b279300000000⟩,
      ⟨1, 6, extendPacket0 0x414d414d414d414d0000600100000000⟩,
      ⟨2, 3, extendPacket0 0x1108000000000000⟩,
      ⟨2, 4, extendPacket0 0x3370337⟩,
      ⟨2, 5, extendPacket0 0x81b000000000000⟩,
      ⟨2, 6, extendPacket0 0x229100000061⟩,
      ⟨4, 6, extendPacket0 0x208a00000000⟩,
      ⟨5, 6, extendPacket0 0x208a00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4081 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4081 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081
