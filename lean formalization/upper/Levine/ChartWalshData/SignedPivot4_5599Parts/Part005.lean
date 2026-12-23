import Levine.ChartWalshData.SignedPivot4_5599Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5599 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5599 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0x43004300430043004300430043005300530041000600430063004100630061, 0x28002800280028002800280028004500550022005b0018006500b200450022], 6, ![
    ⟨extendPacket0 0x51005100510051005100510051006100b1009400b1005900b1009400510094, extendPacket0 0x414141414141414141414141414140311441380814413ec11441380841413808⟩,
    ⟨extendPacket0 0x9400940094009400940094009400a800a800080016003c00e800a800080008, extendPacket0 0x38083808380838083808380838083e803e807f801e0a06882a803e807f807f80⟩,
    ⟨extendPacket0 0x80008000800080008000800080001200160080008000800080008200800080, extendPacket0 0x406440644064406440644064406466721e0a4064406440644064260240644064⟩,
    ⟨extendPacket0 0x9000900090009000900090009000800080002200d000380056009000220051, extendPacket0 0x407040704070407040704070407040644064670254707ef00a0a407067024141⟩,
    ⟨extendPacket0 0xc200c200c200c200c200c200c200d400d0005100e800c20090007100740062, extendPacket0 0x32023202320232023202320232022c08547041412a803202407040256d087302⟩,
    ⟨extendPacket0 0xa800a800a800a800a800a800a800a000a0009000a000a000e000a000900090, extendPacket0 0x3e803e803e803e803e803e803e80410041004070410041005500410040704070⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5100510051005100510051005100a80049000800f70004000f00a800a20014, extendPacket0 0x10001000100010001000100010002001b0002000f000a000b0002000c0005, extendPacket0 0x41414141414141414141414141412a80028578000606484804832a8006062828⟩,
      ⟨extendPacket0 0x56005600560056005600560056001200f70014000900a70049001600f30045, extendPacket0 0x120012001200120012001200120004001d0005001d001300170005000d000d, extendPacket0 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a2442060678000285004b02850a0a06062828⟩,
      ⟨extendPacket0 0x700070007000700070007000700e1000800a2001f001b00f700be00a20014, extendPacket0 0x1300130013001300130013001300090022000c001f0015001d0007000c0005, extendPacket0 0x4b004b004b004b004b004b004b005507800066048348030606208a00000000⟩,
      ⟨extendPacket0 0xa800a800a800a800a800a800a80049000700aa00f70004000f00a800a20014, extendPacket0 0x20002000200020002000200020000b0025000e000f000a000b0002000c0005, extendPacket0 0x2a802a802a802a802a802a802a80089103030066000000000000000000000000⟩,
      ⟨extendPacket0 0xf900f900f900f900f900f900f900f30049000800f70004000f00a800a20014, extendPacket0 0x21002100210021002100210021000d001b0002000f000a000b0002000c0005, extendPacket0 0x6180618061806180618061806180060600000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x20df20df20df20df20df20df20df0e93049359140055189b0554088844400000⟩,
      ⟨0, 2, extendPacket0 0x460611300200004b4b05012a8041140000⟩,
      ⟨0, 3, extendPacket0 0x45b3298100000888005500000282208a⟩,
      ⟨0, 4, extendPacket0 0x2d702d702d702d702d702d702d7000004a70000044608880501000000000000⟩,
      ⟨0, 5, extendPacket0 0x4396439643964396439643964396000045870000000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x22080000487e0055412002d7028241414141⟩,
      ⟨1, 3, extendPacket0 0xe8043962802000000ad028200000000484a⟩,
      ⟨1, 4, extendPacket0 0x1a801a801a801a801a801a801a800000028200000282108a0282000000000000⟩,
      ⟨1, 5, extendPacket0 0x1802180218021802180218021802000043960000000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x46439600000000414102d7000000004120⟩,
      ⟨2, 4, extendPacket0 0x28200000055435a0000000000000000⟩,
      ⟨2, 5, extendPacket0 0x43960000000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x282000000000000⟩,
      ⟨4, 5, extendPacket0 0x1208120812081208120812081208000000000000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5599 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5599 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599


namespace Levine.ChartWalshPrice.SignedPivot4_5599

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5599 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5599
