import Levine.ChartWalshData.SignedPivot4_5736Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5736 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5736 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xb200b2005200c2002200b2003200d2, 0x280028002800180018001400240014], 6, ![
    ⟨extendPacket0 0x910091007900190019004100410021, extendPacket0 0x144114413ec12ac12ac1443144315031⟩,
    ⟨extendPacket0 0xd400d400d4003c005c00e8008800e8, extendPacket0 0x280828082808028816882a803e802a80⟩,
    ⟨extendPacket0 0xc200c200c200c000c000c2001200a2, extendPacket0 0x36023602360250645064360266722202⟩,
    ⟨extendPacket0 0xd000d00028003800a200d400b400c0, extendPacket0 0x507050707ae47af0220228083c085064⟩,
    ⟨extendPacket0 0x40004000d000a2005800a000c000b4, extendPacket0 0x11641164507022026ef0446450643c08⟩,
    ⟨extendPacket0 0xe800e8008000e0008000e0008000e0, extendPacket0 0x2a802a80410055004100550041005500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x910091001600190019004100880083, extendPacket0 0x10001000600010001000100020005, extendPacket0 0x144114410a0a20c12a8044111e000033⟩,
      ⟨extendPacket0 0x160016006f00fc008500830012006b, extendPacket0 0x60006000700060007000500040007, extendPacket0 0x1e001e00208a50282828121266000033⟩,
      ⟨extendPacket0 0xd000d000fc000400fe006b00f50083, extendPacket0 0x80008000a000a000a000700090005, extendPacket0 0x5050505002a83048208a480378000000⟩,
      ⟨extendPacket0 0x400040085001d0062001600880083, extendPacket0 0xa000a000b000b000c000c00020005, extendPacket0 0x78007800282840a122221e0000000000⟩,
      ⟨extendPacket0 0x120012001600190019004100880083, extendPacket0 0xc000c000600010001000100020005, extendPacket0 0x22222222000000000000000000000000⟩,
      ⟨extendPacket0 0x830083001600190019004100880083, extendPacket0 0xd000d000600010001000100020005, extendPacket0 0x330033000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4560456000020131aca4b0f30061139⟩,
      ⟨0, 2, extendPacket0 0x403040328d241d818b05511458c0000⟩,
      ⟨0, 3, extendPacket0 0x147514752cb0202700cc00004d040000⟩,
      ⟨1, 2, extendPacket0 0x2a802a80000000f800f8280222082802⟩,
      ⟨1, 3, extendPacket0 0x68476847000000ad021b28023c050000⟩,
      ⟨1, 4, extendPacket0 0x3305⟩,
      ⟨2, 3, extendPacket0 0x361c361c06515061027a3e8500000000⟩,
      ⟨2, 4, extendPacket0 0x2a80⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5736 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5736 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5736 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736
