import Levine.ChartWalshData.SignedPivot4_2544Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544


namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2544 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544


namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2544 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xbc], 7, ![
    ⟨extendPacket0 0xb9, extendPacket0 0x81⟩,
    ⟨extendPacket0 0x6a, extendPacket0 0x1ca2⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x2a8⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x5084⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x2a10⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x500⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2a40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7c, extendPacket0 0x4, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0xb, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x11, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x43, extendPacket0 0x13, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x502⟩,
      ⟨0, 2, extendPacket0 0x272⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0x8f⟩,
      ⟨1, 2, extendPacket0 0xd7a⟩,
      ⟨1, 3, extendPacket0 0xd50⟩,
      ⟨1, 4, extendPacket0 0x382e⟩,
      ⟨2, 3, extendPacket0 0x10a3⟩,
      ⟨2, 4, extendPacket0 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb4, extendPacket0 0xc, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xd, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0x17, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x1c, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x4e, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x10a3⟩,
      ⟨0, 2, extendPacket0 0x258⟩,
      ⟨0, 3, extendPacket0 0x8f⟩,
      ⟨0, 4, extendPacket0 0x2287⟩,
      ⟨1, 2, extendPacket0 0x1089⟩,
      ⟨1, 3, extendPacket0 0x1006⟩,
      ⟨1, 4, extendPacket0 0x30d9⟩,
      ⟨2, 3, extendPacket0 0x12d1⟩,
      ⟨3, 4, extendPacket0 0x620c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x71, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x2d, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x33, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x41, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x56, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x18db⟩,
      ⟨0, 2, extendPacket0 0x258⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0x8f⟩,
      ⟨0, 5, extendPacket0 0x8f⟩,
      ⟨1, 2, extendPacket0 0x125e⟩,
      ⟨1, 3, extendPacket0 0x1089⟩,
      ⟨1, 4, extendPacket0 0x38a1⟩,
      ⟨1, 5, extendPacket0 0x1006⟩,
      ⟨1, 6, extendPacket0 0x8f⟩,
      ⟨2, 3, extendPacket0 0x508d⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x258⟩,
      ⟨2, 6, extendPacket0 0xa0a⟩,
      ⟨3, 5, extendPacket0 0x4004⟩,
      ⟨4, 5, extendPacket0 0x2208⟩,
      ⟨4, 6, extendPacket0 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe, extendPacket0 0x3e, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x47, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x4a, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x4c, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x5b, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x878⟩,
      ⟨0, 2, extendPacket0 0x2fd⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x8f⟩,
      ⟨0, 6, extendPacket0 0x258⟩,
      ⟨1, 2, extendPacket0 0x102c⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2828⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x52ff⟩,
      ⟨2, 4, extendPacket0 0xa20⟩,
      ⟨2, 5, extendPacket0 0x272⟩,
      ⟨2, 6, extendPacket0 0x272⟩,
      ⟨3, 4, extendPacket0 0x8f⟩,
      ⟨3, 5, extendPacket0 0x4004⟩,
      ⟨3, 6, extendPacket0 0x425c⟩,
      ⟨4, 5, extendPacket0 0x2208⟩,
      ⟨4, 6, extendPacket0 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb7, extendPacket0 0x3f, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0xbb, extendPacket0 0x4b, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x54, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x65, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x72, extendPacket0 0x8a2⟩], [
      ⟨0, 1, extendPacket0 0x852⟩,
      ⟨0, 2, extendPacket0 0x258⟩,
      ⟨1, 2, extendPacket0 0x17f9⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2d8f⟩,
      ⟨1, 5, extendPacket0 0x502⟩,
      ⟨1, 6, extendPacket0 0x58d⟩,
      ⟨2, 3, extendPacket0 0x102c⟩,
      ⟨2, 5, extendPacket0 0x2a⟩,
      ⟨2, 6, extendPacket0 0xa0a⟩,
      ⟨3, 4, extendPacket0 0x2287⟩,
      ⟨3, 5, extendPacket0 0x58d⟩,
      ⟨3, 6, extendPacket0 0x8f⟩,
      ⟨4, 5, extendPacket0 0x502⟩,
      ⟨4, 6, extendPacket0 0x2208⟩,
      ⟨5, 6, extendPacket0 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x32, extendPacket0 0x1a, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x22, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x24, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x35, extendPacket0 0x2d00⟩], [
      ⟨0, 1, extendPacket0 0x878⟩,
      ⟨0, 2, extendPacket0 0x272⟩,
      ⟨0, 4, extendPacket0 0x2208⟩,
      ⟨0, 5, extendPacket0 0x502⟩,
      ⟨1, 2, extendPacket0 0xa85⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2802⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨3, 4, extendPacket0 0x2208⟩,
      ⟨4, 5, extendPacket0 0x270a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x27, extendPacket0 0x2f, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0xba, extendPacket0 0x32, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x38, extendPacket0 0x7800⟩], [
      ⟨0, 1, extendPacket0 0x1d7c⟩,
      ⟨0, 2, extendPacket0 0x272⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x502⟩,
      ⟨1, 2, extendPacket0 0x1504⟩,
      ⟨1, 3, extendPacket0 0x5500⟩,
      ⟨1, 4, extendPacket0 0x2da5⟩,
      ⟨2, 3, extendPacket0 0x5002⟩,
      ⟨2, 4, extendPacket0 0xa20⟩,
      ⟨2, 5, extendPacket0 0x502⟩,
      ⟨3, 4, extendPacket0 0x6283⟩,
      ⟨3, 5, extendPacket0 0x502⟩,
      ⟨4, 5, extendPacket0 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544


namespace Levine.ChartWalshPrice.SignedPivot4_2544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2544 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2544 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2544
