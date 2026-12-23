import Levine.ChartWalshData.SignedPivot4_2742Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742


namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2742 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742


namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2742 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf200f200f200f200f500f2003200f2, 0x1c001c001c001c0099006c006c0065], 6, ![
    ⟨extendPacket0 0xf900f900f900f900d600f100710031, extendPacket0 0x7c857c857c857c85480a030552015505⟩,
    ⟨extendPacket0 0x340034003400340071003400340008, extendPacket0 0x78287828782878285201782878287f80⟩,
    ⟨extendPacket0 0xe200e200e200e200b400e200e200e2, extendPacket0 0x3022302230223022292c302230223022⟩,
    ⟨extendPacket0 0x580058005800580090009000f00034, extendPacket0 0x78907890789078905110511056507828⟩,
    ⟨extendPacket0 0xa000a000a000a00060006000800060, extendPacket0 0x51405140514051400740074051040740⟩,
    ⟨extendPacket0 0xc000c000c000c000c800c800c80090, extendPacket0 0x56005600560056002980298029805110⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3400340034003400b4003400340008, extendPacket0 0x20002000200020004000200020002, extendPacket0 0x5028502850285028210c282828281980⟩,
      ⟨extendPacket0 0xba00ba00ba00ba002400b700120005, extendPacket0 0xc000c000c000c000c000f000c0009, extendPacket0 0x409240924092409278000a0a22220909⟩,
      ⟨extendPacket0 0xbb00bb00bb00bb00b600120026000d, extendPacket0 0x150015001500150011001c000e000b, extendPacket0 0x19e619e619e619e60a0a22220a0a1089⟩,
      ⟨extendPacket0 0x10001000100010011003400340008, extendPacket0 0x190019001900190012000200020002, extendPacket0 0x550055005500555500000000000000⟩,
      ⟨extendPacket0 0x350035003500350002003400340008, extendPacket0 0x1b001b001b001b0015000200020002, extendPacket0 0x9090909090909090606000000000000⟩], [
      ⟨0, 1, extendPacket0 0x581b581b581b581b00001b28122429d3⟩,
      ⟨0, 2, extendPacket0 0x4afe4afe4afe4afe494f002a502820a0⟩,
      ⟨0, 3, extendPacket0 0x4ad44ad44ad44ad40888138a00001160⟩,
      ⟨0, 4, extendPacket0 0xd1c039000000000⟩,
      ⟨1, 2, extendPacket0 0x12711271127112711250782a782a0000⟩,
      ⟨1, 3, extendPacket0 0x2a002a002a002a500239c928280888⟩,
      ⟨1, 4, extendPacket0 0x131b131b131b131b5596309000000000⟩,
      ⟨2, 3, extendPacket0 0xbb00bb00bb00bb208a502800000000⟩,
      ⟨2, 4, extendPacket0 0x16a016a016a016a0594002a00000000⟩,
      ⟨3, 4, extendPacket0 0x1d101d101d101d10000138a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b001b001b001b00130013001300b3, extendPacket0 0x50005000500050007000500150015, extendPacket0 0x4830483048304830303030303030066⟩,
      ⟨extendPacket0 0x2f002f002f002f00370027002700bb, extendPacket0 0x7000700070007000b000700170017, extendPacket0 0x4830483048304830303030303030066⟩], [
      ⟨0, 1, extendPacket0 0x14e114e114e114e10000024102110314⟩,
      ⟨0, 2, extendPacket0 0x1a681a681a681a684013000000000000⟩,
      ⟨0, 3, extendPacket0 0xe000000000000⟩,
      ⟨0, 4, extendPacket0 0x138a⟩,
      ⟨1, 2, extendPacket0 0x1a421a421a421a42524350025002002a⟩,
      ⟨1, 3, extendPacket0 0x24111e100000000⟩,
      ⟨1, 4, extendPacket0 0x11b1114a⟩,
      ⟨2, 3, extendPacket0 0x11cb502800000000⟩,
      ⟨2, 4, extendPacket0 0x50280000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742


namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2742 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2742 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742
