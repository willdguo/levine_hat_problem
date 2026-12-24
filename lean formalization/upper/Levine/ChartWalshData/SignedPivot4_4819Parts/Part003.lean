import Levine.ChartWalshData.SignedPivot4_4819Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819


namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4819 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819


namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4819 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x1d0034], 7, ![
    ⟨extendPacket0 0xa200f1, extendPacket0 0x6d225801⟩,
    ⟨extendPacket0 0xf10042, extendPacket0 0x58016062⟩,
    ⟨extendPacket0 0x340088, extendPacket0 0x79287580⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0xc040c04⟩,
    ⟨extendPacket0 0x580030, extendPacket0 0x79900150⟩,
    ⟨extendPacket0 0xe000d4, extendPacket0 0xd407468⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0xa000a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x960088, extendPacket0 0x50004, extendPacket0 0x140a5500⟩,
      ⟨extendPacket0 0x560031, extendPacket0 0xd0009, extendPacket0 0x18065005⟩,
      ⟨extendPacket0 0x50001, extendPacket0 0xe0019, extendPacket0 0x2d0505⟩,
      ⟨extendPacket0 0xb0088, extendPacket0 0x130004, extendPacket0 0xc210000⟩], [
      ⟨0, 1, extendPacket0 0xb057088⟩,
      ⟨0, 2, extendPacket0 0x46c3f1a⟩,
      ⟨0, 3, extendPacket0 0xa5f5002⟩,
      ⟨0, 4, extendPacket0 0x46c1089⟩,
      ⟨1, 2, extendPacket0 0xa5f5058⟩,
      ⟨1, 3, extendPacket0 0x145f0000⟩,
      ⟨1, 4, extendPacket0 0xb050000⟩,
      ⟨2, 3, extendPacket0 0x2a0f19⟩,
      ⟨2, 4, extendPacket0 0x1143⟩,
      ⟨3, 4, extendPacket0 0x48c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc50082, extendPacket0 0x6000a, extendPacket0 0x21210066⟩,
      ⟨extendPacket0 0xe000a, extendPacket0 0x1d000e, extendPacket0 0x410a0066⟩,
      ⟨extendPacket0 0x420082, extendPacket0 0x21000a, extendPacket0 0x60600000⟩,
      ⟨extendPacket0 0x870082, extendPacket0 0x27000a, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x2b1f7088⟩,
      ⟨0, 2, extendPacket0 0x61716a04⟩,
      ⟨0, 3, extendPacket0 0x416b0000⟩,
      ⟨0, 4, extendPacket0 0x416b0000⟩,
      ⟨0, 5, extendPacket0 0x6b2e0000⟩,
      ⟨1, 2, extendPacket0 0x2a5072⟩,
      ⟨1, 5, extendPacket0 0xa5f0000⟩,
      ⟨2, 3, extendPacket0 0x2a0a05⟩,
      ⟨2, 4, extendPacket0 0x2a0000⟩,
      ⟨2, 5, extendPacket0 0x15a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x310083, extendPacket0 0xa0013, extendPacket0 0x50050033⟩,
      ⟨extendPacket0 0x14000b, extendPacket0 0x2c0017, extendPacket0 0x50280033⟩,
      ⟨extendPacket0 0x8c0083, extendPacket0 0x340013, extendPacket0 0x780000⟩,
      ⟨extendPacket0 0x890083, extendPacket0 0x3a0013, extendPacket0 0x550000⟩], [
      ⟨0, 1, extendPacket0 0x4f587088⟩,
      ⟨0, 2, extendPacket0 0x4a446001⟩,
      ⟨0, 3, extendPacket0 0x4f580000⟩,
      ⟨0, 4, extendPacket0 0xf690000⟩,
      ⟨0, 5, extendPacket0 0x452d0000⟩,
      ⟨1, 2, extendPacket0 0x1a465072⟩,
      ⟨1, 3, extendPacket0 0x4e020000⟩,
      ⟨1, 4, extendPacket0 0xa5f0000⟩,
      ⟨1, 5, extendPacket0 0x11430000⟩,
      ⟨2, 3, extendPacket0 0x2a0000⟩,
      ⟨2, 4, extendPacket0 0x15a005a⟩,
      ⟨2, 5, extendPacket0 0x1700000⟩,
      ⟨3, 4, extendPacket0 0x51c0000⟩,
      ⟨3, 5, extendPacket0 0x4460000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819


namespace Levine.ChartWalshPrice.SignedPivot4_4819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4819 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4819 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4819
