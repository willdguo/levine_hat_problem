import Levine.ChartWalshData.SignedPivot4_5652Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5652 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5652 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652


namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652


namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5652 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652


namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5652 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xe400d200e300f3, 0xda006400f500e5], 6, ![
    ⟨extendPacket0 0x19009100210021, extendPacket0 0x2ac1410156515651⟩,
    ⟨extendPacket0 0x62000800c800c8, extendPacket0 0x6c227f8062806280⟩,
    ⟨extendPacket0 0xa8006200600012, extendPacket0 0x68c46c220a446672⟩,
    ⟨extendPacket0 0x3c00e0009200f4, extendPacket0 0x4e81e0472326668⟩,
    ⟨extendPacket0 0x70007000740060, extendPacket0 0xa500a5072280a44⟩,
    ⟨extendPacket0 0xc000b400c000c0, extendPacket0 0x1d006f281d001d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3c00e0001b0012, extendPacket0 0x80008000f0004, extendPacket0 0x4c81e0008a20660⟩,
      ⟨extendPacket0 0x2e001b0014003c, extendPacket0 0x1a000f0014000a, extendPacket0 0x208a4c80282804c8⟩,
      ⟨extendPacket0 0xa0012002e001d, extendPacket0 0x260014001a000b, extendPacket0 0x10c24242208a02a8⟩,
      ⟨extendPacket0 0x13001a001b0012, extendPacket0 0x270016000f0004, extendPacket0 0x330010c200000000⟩,
      ⟨extendPacket0 0x1800e0001b0012, extendPacket0 0x340008000f0004, extendPacket0 0x780000000000000⟩], [
      ⟨0, 1, extendPacket0 0xb2c089e029c07d8⟩,
      ⟨0, 2, extendPacket0 0x205a458c4b000784⟩,
      ⟨0, 3, extendPacket0 0x2070410202ca07ae⟩,
      ⟨0, 4, extendPacket0 0xb06410202e00000⟩,
      ⟨0, 5, extendPacket0 0x315a000000000000⟩,
      ⟨1, 2, extendPacket0 0x50a5f0a6b8a0039⟩,
      ⟨1, 3, extendPacket0 0x50a1391223c0000⟩,
      ⟨1, 4, extendPacket0 0x296713c1028f0000⟩,
      ⟨1, 5, extendPacket0 0x50a000000000000⟩,
      ⟨2, 3, extendPacket0 0x96b0065⟩,
      ⟨2, 4, extendPacket0 0x96b0000⟩,
      ⟨3, 4, extendPacket0 0x2a0000002a0000⟩,
      ⟨4, 5, extendPacket0 0x50a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190008000f0008, extendPacket0 0x10002001b0022, extendPacket0 0x2a80330004831980⟩,
      ⟨extendPacket0 0x2500130008001a, extendPacket0 0x9000d00220026, extendPacket0 0xc21330007801980⟩,
      ⟨extendPacket0 0x12000800130008, extendPacket0 0x120002002d0022, extendPacket0 0x2222000003030000⟩,
      ⟨extendPacket0 0xb0008000f0008, extendPacket0 0x130002001b0022, extendPacket0 0x483000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2bfb771e25dd2216⟩,
      ⟨0, 2, extendPacket0 0x458c45993640⟩,
      ⟨0, 3, extendPacket0 0x917000020a00000⟩,
      ⟨0, 4, extendPacket0 0xb8b000007b70958⟩,
      ⟨0, 5, extendPacket0 0x79d0c1c⟩,
      ⟨1, 2, extendPacket0 0x72194241029c⟩,
      ⟨1, 3, extendPacket0 0x520331b02b60000⟩,
      ⟨1, 4, extendPacket0 0x2c6d000002a50000⟩,
      ⟨1, 5, extendPacket0 0x78e0000⟩,
      ⟨2, 3, extendPacket0 0x130000⟩,
      ⟨2, 4, extendPacket0 0x958⟩,
      ⟨2, 5, extendPacket0 0x5010518⟩,
      ⟨3, 4, extendPacket0 0x130000⟩,
      ⟨3, 5, extendPacket0 0x5120000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652
