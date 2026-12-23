import Levine.ChartWalshData.SignedPivot4_2532Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2532 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x310031003100520063005200e10062, 0x520052005200740074002400f60074], 6, ![
    ⟨extendPacket0 0xf400f400f400510051005100d20061, extendPacket0 0x66286628662850415041504178725011⟩,
    ⟨extendPacket0 0x880088008800880088008800c80088, extendPacket0 0x64806480648064806480648061806480⟩,
    ⟨extendPacket0 0x510051005100e200e00012006000e0, extendPacket0 0x50415041504178221e44667205441e44⟩,
    ⟨extendPacket0 0xc200c200c200d000d200d0005100d2, extendPacket0 0x7866786678661e1478721e1450417872⟩,
    ⟨extendPacket0 0xf000f000f000f400f400f4007400f4, extendPacket0 0x1e501e501e506628662866287d286628⟩,
    ⟨extendPacket0 0x800080008000800080008000c00080, extendPacket0 0x1b001b001b001b001b001b001e001b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7c007c007c00d9003900d0001a003b, extendPacket0 0x3000300030003000700080003000b, extendPacket0 0x2a802a802a8144128051e0011220483⟩,
      ⟨extendPacket0 0xd900d900d9003b0032000900310032, extendPacket0 0x6000600060007000c000b000c000c, extendPacket0 0x1441144114414c806006028505050606⟩,
      ⟨extendPacket0 0x2d002d002d00d10014004a002b00db, extendPacket0 0x70007000700210014000e000f000f, extendPacket0 0x10891089108941414848180604830285⟩,
      ⟨extendPacket0 0x36003600360008001f001b00dc003b, extendPacket0 0x9000900090022001f000f0016000b, extendPacket0 0x606060606061980004b048310a40000⟩,
      ⟨extendPacket0 0x4a004a004a00d9003900d0001a003b, extendPacket0 0xa000a000a0003000700080003000b, extendPacket0 0x660066006600000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x47214721472175cb6046114661e01114⟩,
      ⟨0, 2, extendPacket0 0x158b158b158b780009061693352b07d5⟩,
      ⟨0, 3, extendPacket0 0x472747274727078000470016408b0046⟩,
      ⟨0, 4, extendPacket0 0x408b000033600000⟩,
      ⟨0, 5, extendPacket0 0x34d0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x40d840d840d81c8d090607d5274d1687⟩,
      ⟨1, 3, extendPacket0 0x7f007f007f0a0a602b0912408b0013⟩,
      ⟨1, 4, extendPacket0 0x2a000020a00000⟩,
      ⟨1, 5, extendPacket0 0x43870000000000000000⟩,
      ⟨2, 3, extendPacket0 0x40d840d840d80000030c0904018c0013⟩,
      ⟨2, 4, extendPacket0 0x941000000470000⟩,
      ⟨2, 5, extendPacket0 0x18010000000000000000⟩,
      ⟨3, 4, extendPacket0 0x34b000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b001b001b00d000d900d900d20009, extendPacket0 0xe000e000e00080003000300010007, extendPacket0 0x40a140a140a114143480144148302850⟩,
      ⟨extendPacket0 0x400040004003200d20012004b00d2, extendPacket0 0x1100110011000c00080004000b0008, extendPacket0 0x48304830483006063030244248302850⟩,
      ⟨extendPacket0 0xdd00dd00dd0033000b004300d20009, extendPacket0 0x17001700170025000b000500010007, extendPacket0 0x89108910891030304b0300300000000⟩,
      ⟨extendPacket0 0x1b001b001b000100d900d900d20009, extendPacket0 0xe000e000e00290003000300010007, extendPacket0 0x11110000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4b204b204b25500710671470a756012⟩,
      ⟨0, 2, extendPacket0 0x472147214721408b00005543000049d8⟩,
      ⟨0, 3, extendPacket0 0x4e104e104e1169351b400002ab84098⟩,
      ⟨0, 4, extendPacket0 0x4e104e104e100000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x44404440444055000000440500006941⟩,
      ⟨1, 3, extendPacket0 0xdd90dd90dd9000064b5000060466001⟩,
      ⟨1, 4, extendPacket0 0x4980498049800000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x49994999499911070000000000000940⟩,
      ⟨2, 4, extendPacket0 0x43934393439300000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x11070000000000000000⟩,
      ⟨3, 5, extendPacket0 0x3180000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2532 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2532 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532
