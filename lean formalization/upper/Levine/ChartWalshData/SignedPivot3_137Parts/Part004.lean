import Levine.ChartWalshData.SignedPivot3_137Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 137 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x240051001100240024002300230031, 0x18002400240019005a001800550012], 5, ![
    ⟨extendPacket0 0x5900520002001a0051003900310044, extendPacket0 0x3be17752666619e244612aa155216948⟩,
    ⟨extendPacket0 0x1a0008000800510012004400080008, extendPacket0 0x19e27f807f804461666269487f807f80⟩,
    ⟨extendPacket0 0x180011005100180018001800500021, extendPacket0 0x7f84555144617f847f847f8411345525⟩,
    ⟨extendPacket0 0x240024002400240024007a00720072, extendPacket0 0x7808780878087808780808a277227722⟩,
    ⟨extendPacket0 0x400050004000400048004000440040, extendPacket0 0x11301134113011306eb0113069481130⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1a00080008001a0012001f0013001f, extendPacket0 0x20002000200010002000f000d000f, extendPacket0 0x94266002d0009422442048303030483⟩,
      ⟨extendPacket0 0x180011000a00180019001c001b000c, extendPacket0 0x400040003000400110016000f0013, extendPacket0 0x2a80414109424c8020c1078004830780⟩,
      ⟨extendPacket0 0x19000200190011000b0003001c0013, extendPacket0 0x11001100160012001300190016001c, extendPacket0 0x20c1244220c141410483030307800303⟩,
      ⟨extendPacket0 0x30013001b000b0012001f0013001f, extendPacket0 0x130015001700130002000f000d000f, extendPacket0 0x3030303048304830000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x8cb66000da804f3266f0b250b850601⟩,
      ⟨0, 2, extendPacket0 0x2b10414f224b088806320e8900000da3⟩,
      ⟨0, 3, extendPacket0 0x2208050c0033⟩,
      ⟨0, 4, extendPacket0 0x22082409244a01a3042400870d840000⟩,
      ⟨1, 2, extendPacket0 0x2b103120632440804b0091300000e89⟩,
      ⟨1, 3, extendPacket0 0x21220282079a⟩,
      ⟨1, 4, extendPacket0 0x4303120000456e206e000002820282⟩,
      ⟨2, 3, extendPacket0 0x48300000000⟩,
      ⟨2, 4, extendPacket0 0x1a30043000000000000048300000483⟩,
      ⟨3, 4, extendPacket0 0x8700000282⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x20019000200020018001800080008, extendPacket0 0x60006000100050004000400020002, extendPacket0 0x60060a414242224419804b0078004b00⟩,
      ⟨extendPacket0 0x24002c00110009000a000700140017, extendPacket0 0x8000a001400160006000b0014000d, extendPacket0 0x780007804141224408c44b0078004b00⟩,
      ⟨extendPacket0 0x1000a001300020001001800080008, extendPacket0 0x150013001500050015000400020002, extendPacket0 0x50050942030300001144000000000000⟩,
      ⟨extendPacket0 0x1b001b000200020018001800080008, extendPacket0 0x170017000100050004000400020002, extendPacket0 0x48030483000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a070888052004c000704326592c4e02⟩,
      ⟨0, 2, extendPacket0 0x31360547444b260d119c0a0a550045a0⟩,
      ⟨0, 3, extendPacket0 0x30120601000000000000220800004830⟩,
      ⟨0, 4, extendPacket0 0x19440601424a00c500e4000058840000⟩,
      ⟨1, 2, extendPacket0 0x2050b9a0632228e0aad41102d290a0a⟩,
      ⟨1, 3, extendPacket0 0x187000000000000692100000319⟩,
      ⟨1, 4, extendPacket0 0x430b9a000000000225000028020000⟩,
      ⟨2, 3, extendPacket0 0x48030000000000000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x12400430000228e132d000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 137 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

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

end Levine.ChartWalshPrice.SignedPivot3_137
