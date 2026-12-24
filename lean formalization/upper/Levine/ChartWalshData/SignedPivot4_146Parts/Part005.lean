import Levine.ChartWalshData.SignedPivot4_146Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 146 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 146 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0x410041004100410041004100410041002100a100a100410021004100410041, 0xe600e600e600e600e600e600e600e6007600e200120012007200e200f200b2, 0x180018001800180018001800180018001800f800f800280018001800180018], 5, ![
    ⟨extendPacket0 0x9a009a009a009a009a009a009a009a009a00a400ec00ac008400a400a400a4, extendPacket0 0x79c279c279c279c279c279c279c279c279c21848668867c81858184818481848⟩,
    ⟨extendPacket0 0x1800180018001800180018001800180058001800520092009a0018001a001a, extendPacket0 0x7f847f847f847f847f847f847f847f847ec47f846722064279c27f8419e219e2⟩,
    ⟨extendPacket0 0x24002400240024002400240024002400390079006100280039009a00980098, extendPacket0 0x786878687868786878687868786878682ac12b8154057f902ac179c21fa41fa4⟩,
    ⟨extendPacket0 0x79007900790079007900790079007900c40052004800690058007900f90079, extendPacket0 0x2b812b812b812b812b812b812b812b81191867227ec02b857ec42b814ba12b81⟩,
    ⟨extendPacket0 0xa000a000a000a000a000a000a000a0008000a000a00080008000a000a000a0, extendPacket0 0x6030603060306030603060306030603060206030603060206020603060306030⟩], [
    ⟨16, [
      ⟨extendPacket0 0x180018001800180018001800180018003900180033003e001e003e001a001a, extendPacket0 0x2000200020002000200020002000200040002000600030003000500020002, extendPacket0 0x2a802a802a802a802a802a802a802a800a4178002222410a2112208a01e001e0⟩,
      ⟨extendPacket0 0x820082008200820082008200820082000600610048002800390004003c003c, extendPacket0 0x30003000300030003000300030003000b0006000800040004001100050005, extendPacket0 0x60606060606060606060606060606061e005005660007800a41304801e001e0⟩,
      ⟨extendPacket0 0x240024002400240024002400240024003f004a004c002c0027003a001a001a, extendPacket0 0x40004000400040004000400040004000f000a001100110007001400020002, extendPacket0 0x484848484848484848484848484848480483180604b004c8030310c200000000⟩,
      ⟨extendPacket0 0x610061006100610061006100610061001a0033001e00120004003e001a001a, extendPacket0 0xa000a000a000a000a000a000a000a0011000e001300120011000500020002, extendPacket0 0x5005500550055005500550055005500510c23003409242422850000000000000⟩,
      ⟨extendPacket0 0x450045004500450045004500450045003900180033003e001e003e001a001a, extendPacket0 0xe000e000e000e000e000e000e000e00040002000600030003000500020002, extendPacket0 0x2409240924092409240924092409240900000000000000000000000000000000⟩,
      ⟨extendPacket0 0x3a003a003a003a003a003a003a003a003900180033003e001e003e001a001a, extendPacket0 0x11001100110011001100110011001100040002000600030003000500020002, extendPacket0 0x10c210c210c210c210c210c210c210c200000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5cd65cd65cd65cd65cd65cd65cd65cd61a830000628301ca00d0000009c509c5⟩,
      ⟨0, 2, extendPacket0 0x6844684468446844684468446844684408cf000022100dc11a83184b08720873⟩,
      ⟨0, 3, extendPacket0 0x7240724072407240724072407240724018860000660068100000188600000000⟩,
      ⟨0, 4, extendPacket0 0x10c310c310c310c310c310c310c310c310ce00004422664a0817004a00000000⟩,
      ⟨1, 2, extendPacket0 0x4c904c904c904c904c904c904c904c906016106003202c87347281809b809b9⟩,
      ⟨1, 3, extendPacket0 0x40404040404040404040404040404040242291d000000000000780000000000⟩,
      ⟨1, 4, extendPacket0 0x32004a0000000000000000⟩,
      ⟨2, 3, extendPacket0 0xcd00cd00cd00cd00cd00cd00cd00cd00470107000000000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x604e004a00000000⟩,
      ⟨3, 4, extendPacket0 0x60980000608600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 146 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 146 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 146 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146
