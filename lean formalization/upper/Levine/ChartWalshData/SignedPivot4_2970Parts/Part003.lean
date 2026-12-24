import Levine.ChartWalshData.SignedPivot4_2970Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970


namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2970 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970


namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2970 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x5c006e006c006d], 7, ![
    ⟨extendPacket0 0x510011001100e2, extendPacket0 0x5641554155412102⟩,
    ⟨extendPacket0 0xa200a200e20051, extendPacket0 0x2202220221025641⟩,
    ⟨extendPacket0 0xb400b400b400b4, extendPacket0 0x3c083c083c083c08⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x4404440444044404⟩,
    ⟨extendPacket0 0x20006000600060, extendPacket0 0x60036003600360⟩,
    ⟨extendPacket0 0x48004800480048, extendPacket0 0x7c807c807c807c80⟩,
    ⟨extendPacket0 0xd0009000900090, extendPacket0 0x4710441044104410⟩], [
    ⟨16, [
      ⟨extendPacket0 0x47001100470019, extendPacket0 0x7000100070022, extendPacket0 0x48481441484820c1⟩,
      ⟨extendPacket0 0x2200070082001e, extendPacket0 0xa000700120025, extendPacket0 0x60603032222208a⟩,
      ⟨extendPacket0 0xf100910027004f, extendPacket0 0x19000900170027, extendPacket0 0x122111440a0a004b⟩,
      ⟨extendPacket0 0x2002200020019, extendPacket0 0x1a000a001a0022, extendPacket0 0x66060660600000⟩,
      ⟨extendPacket0 0x45001100470019, extendPacket0 0x1d000100070022, extendPacket0 0x2409000000000000⟩,
      ⟨extendPacket0 0x48001100470019, extendPacket0 0x20000100070022, extendPacket0 0x7800000000000000⟩], [
      ⟨0, 1, extendPacket0 0x66f00303208a20eb⟩,
      ⟨0, 2, extendPacket0 0x42e7012125342535⟩,
      ⟨0, 3, extendPacket0 0x272155455a20000⟩,
      ⟨0, 4, extendPacket0 0x1666000042d40000⟩,
      ⟨0, 5, extendPacket0 0x5e1a00000000049d⟩,
      ⟨1, 2, extendPacket0 0x2e8c02220123481d⟩,
      ⟨1, 3, extendPacket0 0x229906bf21a90000⟩,
      ⟨1, 4, extendPacket0 0x20eb000000000000⟩,
      ⟨1, 5, extendPacket0 0x2604000000000888⟩,
      ⟨2, 3, extendPacket0 0x1089000054810000⟩,
      ⟨2, 4, extendPacket0 0x49d00000ac90143⟩,
      ⟨2, 5, extendPacket0 0xc15000000004095⟩,
      ⟨3, 4, extendPacket0 0x49d000000610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16001600110002, extendPacket0 0x6000600010019, extendPacket0 0xa0a1e0014416600⟩,
      ⟨extendPacket0 0x82002500910048, extendPacket0 0x12000d00090020, extendPacket0 0x2222280511443480⟩,
      ⟨extendPacket0 0x1400f10025002d, extendPacket0 0x1c0019000d002e, extendPacket0 0x2828122105055280⟩,
      ⟨extendPacket0 0x16004200110002, extendPacket0 0x6001a00010019, extendPacket0 0x242400000000⟩], [
      ⟨0, 1, extendPacket0 0x4fc14140000631c⟩,
      ⟨0, 2, extendPacket0 0x2727c8301232535⟩,
      ⟨0, 3, extendPacket0 0x272141400610000⟩,
      ⟨0, 4, extendPacket0 0x12ab00000000⟩,
      ⟨1, 2, extendPacket0 0x2c9f2a20000072d6⟩,
      ⟨1, 3, extendPacket0 0x2299263500000000⟩,
      ⟨1, 4, extendPacket0 0x27222a800004396⟩,
      ⟨1, 5, extendPacket0 0x42b4⟩,
      ⟨2, 3, extendPacket0 0x888689714147c83⟩,
      ⟨2, 4, extendPacket0 0x8e9000000002554⟩,
      ⟨2, 5, extendPacket0 0x6482⟩,
      ⟨3, 4, extendPacket0 0x61049d00000000⟩,
      ⟨3, 5, extendPacket0 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19004800130007, extendPacket0 0x210020001b0007, extendPacket0 0x20c1348030030909⟩,
      ⟨extendPacket0 0xf004f00480005, extendPacket0 0x2700270020001e, extendPacket0 0x20c1348034800909⟩,
      ⟨extendPacket0 0x190048000f0007, extendPacket0 0x21002000270007, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x61141414140061⟩,
      ⟨0, 2, extendPacket0 0x42e77ce265a10888⟩,
      ⟨0, 3, extendPacket0 0x108921a8⟩,
      ⟨0, 4, extendPacket0 0x108921c9⟩,
      ⟨0, 5, extendPacket0 0x88810890000⟩,
      ⟨1, 2, extendPacket0 0x2604263501230000⟩,
      ⟨1, 3, extendPacket0 0x208a1089⟩,
      ⟨1, 4, extendPacket0 0x208a049d⟩,
      ⟨1, 5, extendPacket0 0x49d049d208a0000⟩,
      ⟨2, 3, extendPacket0 0x388b⟩,
      ⟨2, 4, extendPacket0 0x24300002c9f⟩,
      ⟨2, 5, extendPacket0 0x4095409540950000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970


namespace Levine.ChartWalshPrice.SignedPivot4_2970

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2970 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2970 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2970
