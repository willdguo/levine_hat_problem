import Levine.ChartWalshData.SignedPivot4_4071Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4071 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4071 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x47004700410048], 7, ![
    ⟨extendPacket0 0xd100d100a20011, extendPacket0 0x4941494170025541⟩,
    ⟨extendPacket0 0x620062003400a2, extendPacket0 0x6c026c0278087002⟩,
    ⟨extendPacket0 0x88008800880034, extendPacket0 0x6980698069807808⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x64006400640064⟩,
    ⟨extendPacket0 0x30003000300030, extendPacket0 0x70007000700070⟩,
    ⟨extendPacket0 0xf400f400d10048, extendPacket0 0x6408640849417580⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x1600160016001600⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd100d100340005, extendPacket0 0x100010002000d, extendPacket0 0x414141417800002d⟩,
      ⟨extendPacket0 0x8800880088004d, extendPacket0 0x400040004002d, extendPacket0 0x618061806180002d⟩,
      ⟨extendPacket0 0x420042002a0005, extendPacket0 0xa000a0005000d, extendPacket0 0x2424242419800000⟩,
      ⟨extendPacket0 0x1b001b00340005, extendPacket0 0xf000f0002000d, extendPacket0 0x483048300000000⟩,
      ⟨extendPacket0 0x47004700340005, extendPacket0 0x2300230002000d, extendPacket0 0x4b004b00000000⟩,
      ⟨extendPacket0 0x5000500340005, extendPacket0 0x2900290002000d, extendPacket0 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket0 0x49dc49dc52810000⟩,
      ⟨0, 2, extendPacket0 0x498949895b893380⟩,
      ⟨0, 3, extendPacket0 0x936093600000000⟩,
      ⟨0, 5, extendPacket0 0x46d446d400003201⟩,
      ⟨1, 2, extendPacket0 0x2f822f8228030000⟩,
      ⟨1, 3, extendPacket0 0x2e372e3700000000⟩,
      ⟨1, 5, extendPacket0 0x408b408b00000000⟩,
      ⟨2, 3, extendPacket0 0x181018100000000⟩,
      ⟨2, 5, extendPacket0 0x130a⟩,
      ⟨3, 5, extendPacket0 0x63e063e00000034⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb000b00140004, extendPacket0 0x170017000a0014, extendPacket0 0x483048318600078⟩,
      ⟨extendPacket0 0x1e001e000a004c, extendPacket0 0x260026000d0034, extendPacket0 0x208a208a18600078⟩,
      ⟨extendPacket0 0x15001500140004, extendPacket0 0x310031000a0014, extendPacket0 0x2409240900000000⟩], [
      ⟨0, 1, extendPacket0 0x2e032e0332800000⟩,
      ⟨0, 2, extendPacket0 0x88308833a093380⟩,
      ⟨0, 3, extendPacket0 0x610000⟩,
      ⟨0, 4, extendPacket0 0x902090200000000⟩,
      ⟨0, 5, extendPacket0 0x78b078b00003254⟩,
      ⟨1, 2, extendPacket0 0x2809280928030000⟩,
      ⟨1, 3, extendPacket0 0x610000⟩,
      ⟨1, 4, extendPacket0 0x2e032e0300000000⟩,
      ⟨1, 5, extendPacket0 0x60a060a00000000⟩,
      ⟨2, 3, extendPacket0 0x610000⟩,
      ⟨2, 4, extendPacket0 0x181018100000000⟩,
      ⟨2, 5, extendPacket0 0x78b078b0000130a⟩,
      ⟨4, 5, extendPacket0 0x60a060a00000034⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4071 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4071 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4071 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071
