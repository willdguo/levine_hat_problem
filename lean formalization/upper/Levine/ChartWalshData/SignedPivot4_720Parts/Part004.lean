import Levine.ChartWalshData.SignedPivot4_720Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 720 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 720 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xd5, 0x5b], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x7a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0xb8, extendPacket0 0x73c4⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x50⟩,
    ⟨extendPacket0 0x4c, extendPacket0 0x6c8⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x72a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x1, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x9, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0xa9, extendPacket0 0xd, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x10, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x13, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0xae, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x5002⟩,
      ⟨0, 2, extendPacket0 0x10d5⟩,
      ⟨0, 3, extendPacket0 0x117e⟩,
      ⟨0, 4, extendPacket0 0x4470⟩,
      ⟨1, 2, extendPacket0 0x1257⟩,
      ⟨1, 3, extendPacket0 0xf2⟩,
      ⟨1, 4, extendPacket0 0x5c⟩,
      ⟨2, 3, extendPacket0 0x270⟩,
      ⟨2, 4, extendPacket0 0x2de⟩,
      ⟨3, 4, extendPacket0 0x5c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6c, extendPacket0 0x18, extendPacket0 0x618⟩,
      ⟨extendPacket0 0xa3, extendPacket0 0x2b, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x2e, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x2f, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0xa4, extendPacket0 0x38, extendPacket0 0x6018⟩], [
      ⟨0, 1, extendPacket0 0x5d0c⟩,
      ⟨0, 2, extendPacket0 0x775a⟩,
      ⟨0, 4, extendPacket0 0x5552⟩,
      ⟨0, 5, extendPacket0 0x1480⟩,
      ⟨1, 2, extendPacket0 0x2351⟩,
      ⟨1, 4, extendPacket0 0x10d5⟩,
      ⟨1, 5, extendPacket0 0x1089⟩,
      ⟨2, 4, extendPacket0 0x23a3⟩,
      ⟨2, 5, extendPacket0 0x282⟩,
      ⟨3, 5, extendPacket0 0x5c⟩,
      ⟨4, 5, extendPacket0 0x5c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x1a, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x1b, extendPacket0 0x303⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x26, extendPacket0 0x924⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x35, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x1ab⟩,
      ⟨0, 2, extendPacket0 0x375⟩,
      ⟨0, 3, extendPacket0 0x105⟩,
      ⟨0, 4, extendPacket0 0x117e⟩,
      ⟨0, 5, extendPacket0 0x1ab⟩,
      ⟨1, 2, extendPacket0 0x9f5⟩,
      ⟨1, 3, extendPacket0 0x8ac⟩,
      ⟨1, 4, extendPacket0 0x1879⟩,
      ⟨1, 5, extendPacket0 0x8ac⟩,
      ⟨2, 4, extendPacket0 0xae⟩,
      ⟨3, 4, extendPacket0 0xae⟩,
      ⟨4, 5, extendPacket0 0xae⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720


namespace Levine.ChartWalshPrice.SignedPivot4_720

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 720 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 720 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_720
