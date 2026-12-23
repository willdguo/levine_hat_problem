import Levine.ChartWalshData.SignedPivot4_5166Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166


namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5166 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166


namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5166 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x1c001c003d0092], 7, ![
    ⟨extendPacket0 0xd900d9006a00d1, extendPacket0 0xc100c114827f41⟩,
    ⟨extendPacket0 0xa200a2001100b4, extendPacket0 0x4102410255415f08⟩,
    ⟨extendPacket0 0x74007400bc0008, extendPacket0 0x7508750820887f80⟩,
    ⟨extendPacket0 0x20002000e800a2, extendPacket0 0x144014454c44102⟩,
    ⟨extendPacket0 0xf800f800300020, extendPacket0 0x54d054d001500144⟩,
    ⟨extendPacket0 0x40004000400040, extendPacket0 0xc200c200c200c20⟩,
    ⟨extendPacket0 0xc000c000c000f0, extendPacket0 0x2a002a002a002b50⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd600d600d6001e, extendPacket0 0x600060005000e, extendPacket0 0x140a140a140a6180⟩,
      ⟨extendPacket0 0x10001001f0045, extendPacket0 0x190019001f0013, extendPacket0 0x55005503480210c⟩,
      ⟨extendPacket0 0xac00ac002a000d, extendPacket0 0x1c001c00210037, extendPacket0 0x2094209408a2408c⟩,
      ⟨extendPacket0 0xe000e0014001e, extendPacket0 0x1e001e002c000e, extendPacket0 0x186018628280000⟩,
      ⟨extendPacket0 0x14001400d6001e, extendPacket0 0x2c002c0005000e, extendPacket0 0x3048304800000000⟩], [
      ⟨0, 1, extendPacket0 0xc400c4142020c4⟩,
      ⟨0, 2, extendPacket0 0x262f20c4⟩,
      ⟨0, 3, extendPacket0 0x1ca01ca1420631c⟩,
      ⟨0, 4, extendPacket0 0x43804381420601a⟩,
      ⟨0, 5, extendPacket0 0xaae40de⟩,
      ⟨1, 2, extendPacket0 0x1018101826f4210e⟩,
      ⟨1, 3, extendPacket0 0x10e010e00000000⟩,
      ⟨1, 4, extendPacket0 0x563056300000353⟩,
      ⟨1, 5, extendPacket0 0x19f⟩,
      ⟨2, 3, extendPacket0 0x157b157b00db0299⟩,
      ⟨2, 4, extendPacket0 0x26302630228602cc⟩,
      ⟨2, 5, extendPacket0 0x331e331e2828019f⟩,
      ⟨3, 4, extendPacket0 0x1ca01ca00000000⟩,
      ⟨3, 5, extendPacket0 0x15b015b0a200000⟩,
      ⟨4, 5, extendPacket0 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1a001a00110016, extendPacket0 0x3200320002000a, extendPacket0 0x942094241411e00⟩,
      ⟨extendPacket0 0x15001500b20013, extendPacket0 0x35003500190039, extendPacket0 0x909090941141221⟩,
      ⟨extendPacket0 0x19001900c9001b, extendPacket0 0x410041001a003d, extendPacket0 0xa410a4100550c21⟩,
      ⟨extendPacket0 0x16001600110016, extendPacket0 0x4600460002000a, extendPacket0 0xa0a0a0a00000000⟩], [
      ⟨0, 1, extendPacket0 0x41141e00⟩,
      ⟨0, 2, extendPacket0 0x15b015b00000973⟩,
      ⟨0, 3, extendPacket0 0x550000⟩,
      ⟨0, 4, extendPacket0 0x46d046d04fc1e00⟩,
      ⟨0, 5, extendPacket0 0xe4d0e4d000013da⟩,
      ⟨0, 6, extendPacket0 0xa750a7500000926⟩,
      ⟨1, 2, extendPacket0 0x10e010e00000000⟩,
      ⟨1, 3, extendPacket0 0x40050000⟩,
      ⟨1, 4, extendPacket0 0x563056345330353⟩,
      ⟨1, 5, extendPacket0 0xf160f1600000000⟩,
      ⟨1, 6, extendPacket0 0xb2e0b2e00000563⟩,
      ⟨2, 4, extendPacket0 0x276b276b00000353⟩,
      ⟨2, 5, extendPacket0 0xe180e1800000536⟩,
      ⟨2, 6, extendPacket0 0xb2e0b2e00000000⟩,
      ⟨3, 4, extendPacket0 0x1ca0000⟩,
      ⟨3, 5, extendPacket0 0x15b015b00000000⟩,
      ⟨4, 5, extendPacket0 0xe4d0e4d00000000⟩,
      ⟨4, 6, extendPacket0 0x2828282800000000⟩,
      ⟨5, 6, extendPacket0 0xc45⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf000f00450008, extendPacket0 0x70007000e0004, extendPacket0 0x4830483210c2d00⟩,
      ⟨extendPacket0 0x1b001b004b0005, extendPacket0 0x2b002b00130033, extendPacket0 0x483048340922d00⟩,
      ⟨extendPacket0 0xf000f000e0008, extendPacket0 0x70007001d0004, extendPacket0 0x619e0000⟩], [
      ⟨0, 1, extendPacket0 0x5362cd4⟩,
      ⟨0, 2, extendPacket0 0x910091008e2d1e⟩,
      ⟨0, 3, extendPacket0 0x910091008e0000⟩,
      ⟨0, 4, extendPacket0 0x4a92e18⟩,
      ⟨0, 5, extendPacket0 0x9100911e002d1e⟩,
      ⟨0, 6, extendPacket0 0x28280000⟩,
      ⟨1, 2, extendPacket0 0x536053640de0000⟩,
      ⟨1, 3, extendPacket0 0x15b015b41140000⟩,
      ⟨1, 4, extendPacket0 0x46d046d05360353⟩,
      ⟨1, 5, extendPacket0 0x10e010e1e000000⟩,
      ⟨1, 6, extendPacket0 0x28280000⟩,
      ⟨2, 3, extendPacket0 0x563056300000000⟩,
      ⟨2, 4, extendPacket0 0x26652665225d0000⟩,
      ⟨3, 4, extendPacket0 0x19f0000⟩,
      ⟨3, 5, extendPacket0 0x15b015b00000000⟩,
      ⟨4, 5, extendPacket0 0xe4d0e4d00000000⟩,
      ⟨4, 6, extendPacket0 0x2828282800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166


namespace Levine.ChartWalshPrice.SignedPivot4_5166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5166 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5166
