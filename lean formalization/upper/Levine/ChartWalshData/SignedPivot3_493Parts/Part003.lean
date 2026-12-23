import Levine.ChartWalshData.SignedPivot3_493Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 493 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 493 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 7 4 [0x12001200120043005100210011001100110051002300420042001100210011, 0x1800180018001400120042003c003a000a0058000500240055007400240042], 5, ![
    ⟨extendPacket0 0x21002100210075002400040042004400440052007500110031000200520024, extendPacket0 0x5415541554150239793878784826563856384832023955415401666648327938⟩,
    ⟨extendPacket0 0x440044004400080008000800240022002a0024000800080008006800080008, extendPacket0 0x5638563856387f807f807f807938672618a679387f807f807f8050807f807f80⟩,
    ⟨extendPacket0 0x3a003a003a0034004100100031003100310039001000100034003100100031, extendPacket0 0x18b218b218b2792c7b1500145401540154012b8100140014792c540100145401⟩,
    ⟨extendPacket0 0x40004000400020002000310040004000400020003200240020004400750020, extendPacket0 0x2e402e402e400140014054012e402e402e400140673279380140563802390140⟩,
    ⟨extendPacket0 0x60006000600076005200520068006800600070004000520052006000400042, extendPacket0 0x2f002f002f00310a48324832508050802f002f142e40483248322f002e404826⟩], [
    ⟨16, [
      ⟨extendPacket0 0x210021002100080024000400240022001b0024000800080008002c00080008, extendPacket0 0x1000100010002000100010002000200060002000200020002000a00020002, extendPacket0 0x14141414141466003030780060186006480360182a8007802d0002a866002d00⟩,
      ⟨extendPacket0 0x65006500650014000800080002000400040022002500010005001d00120015, extendPacket0 0x300030003000c000200020009000900090011001500050005000e00110005, extendPacket0 0x2d002d002d606033002a806006601878006006280505052d0002a866002d00⟩,
      ⟨extendPacket0 0x1b001b001b001c000c002100260026001f0006002d00090008002c00080008, extendPacket0 0x500050005000e000b000c000b000b000f0013001700070002000a00020002, extendPacket0 0x442244224422052800785005001e001e3003001e028502850000000000000000⟩,
      ⟨extendPacket0 0x40004000400030013002900240022001b0024000800080008002c00080008, extendPacket0 0xa000a000a00110014000e0002000200060002000200020002000a00020002, extendPacket0 0x6018601860180303030302850000000000000000000000000000000000000000⟩,
      ⟨extendPacket0 0x1f001f001f00170017000400240022001b0024000800080008002c00080008, extendPacket0 0xf000f000f001d001d00010002000200060002000200020002000a00020002, extendPacket0 0x300330033003004b004b00000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x537e537e537e036239683c1430df42df5002614a2cd70e8b3c0655096c403943⟩,
      ⟨0, 2, extendPacket0 0x55615561556101c901c9500250280000556100000000050815c0530800003dc2⟩,
      ⟨0, 3, extendPacket0 0x721172117211034708a14c8040a162834c02000000000d820000000000000000⟩,
      ⟨0, 4, extendPacket0 0x2a4088b0000000000000000415906160000000000004a810000⟩,
      ⟨1, 2, extendPacket0 0x36203620362654b0348029e44e00000096800002ad6029e3943458000001408⟩,
      ⟨1, 3, extendPacket0 0x1b001b001b660309421a83243b220e28020000000005160000000000000000⟩,
      ⟨1, 4, extendPacket0 0xa110000000000000000200d29800000000000002e030000⟩,
      ⟨2, 3, extendPacket0 0x221322132213000001c900000000000024090000000000000000002a00000000⟩,
      ⟨2, 4, extendPacket0 0x2a000000000000000000000000000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x1c601d200000000000000000000019500000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 493 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 493 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_493
