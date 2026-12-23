import Levine.ChartWalshData.SignedPivot4_1482Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1482 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1482 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1482 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0xb1, extendPacket4 0x2401⟩,
    ⟨extendPacket4 0xf2, extendPacket4 0x1e22⟩,
    ⟨extendPacket4 0x24, extendPacket4 0x7828⟩,
    ⟨extendPacket4 0x88, extendPacket4 0xe80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x7810⟩,
    ⟨extendPacket4 0xe0, extendPacket4 0x7840⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x7100⟩], [
    ⟨16, [
      ⟨extendPacket4 0x43, extendPacket4 0x3, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x4, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x19, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x6a, extendPacket4 0x1a, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x1d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x4e, extendPacket4 0x1e, extendPacket4 0x6006⟩], [
      ⟨0, 1, extendPacket4 0x25da⟩,
      ⟨0, 2, extendPacket4 0x2159⟩,
      ⟨0, 3, extendPacket4 0x25da⟩,
      ⟨0, 4, extendPacket4 0x25da⟩,
      ⟨1, 2, extendPacket4 0x7b03⟩,
      ⟨1, 3, extendPacket4 0x1fab⟩,
      ⟨1, 4, extendPacket4 0x175b⟩,
      ⟨2, 3, extendPacket4 0x4b2a⟩,
      ⟨2, 4, extendPacket4 0x4158⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x67, extendPacket4 0x7, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0xd, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0x1212⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x3c5a⟩,
      ⟨0, 2, extendPacket4 0x483⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 5, extendPacket4 0xc59⟩,
      ⟨1, 2, extendPacket4 0x4d2b⟩,
      ⟨1, 3, extendPacket4 0x1d03⟩,
      ⟨1, 5, extendPacket4 0x3480⟩,
      ⟨2, 3, extendPacket4 0x4158⟩,
      ⟨2, 5, extendPacket4 0x8f0⟩,
      ⟨3, 5, extendPacket4 0xa58⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x39, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x28, extendPacket4 0x3480⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x34aa⟩,
      ⟨0, 2, extendPacket4 0x2a⟩,
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨0, 5, extendPacket4 0x2d00⟩,
      ⟨1, 2, extendPacket4 0x1f81⟩,
      ⟨1, 3, extendPacket4 0xa72⟩,
      ⟨1, 4, extendPacket4 0xa72⟩,
      ⟨1, 5, extendPacket4 0x2d00⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨3, 5, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x45, extendPacket4 0x35, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x4c, extendPacket4 0x660⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x4f, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x2222⟩], [
      ⟨0, 1, extendPacket4 0x2b2b⟩,
      ⟨0, 2, extendPacket4 0x25f0⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 4, extendPacket4 0x483⟩,
      ⟨0, 5, extendPacket4 0x2983⟩,
      ⟨0, 6, extendPacket4 0x2159⟩,
      ⟨1, 2, extendPacket4 0x2d2a⟩,
      ⟨1, 3, extendPacket4 0xa72⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨1, 5, extendPacket4 0x4a9⟩,
      ⟨1, 6, extendPacket4 0x25f0⟩,
      ⟨2, 3, extendPacket4 0xa58⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4, extendPacket4 0x64, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x67, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x69, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x4a, extendPacket4 0x7a, extendPacket4 0x10c2⟩], [
      ⟨0, 1, extendPacket4 0xc73⟩,
      ⟨0, 2, extendPacket4 0x4a9⟩,
      ⟨0, 3, extendPacket4 0x483⟩,
      ⟨0, 5, extendPacket4 0x8da⟩,
      ⟨0, 6, extendPacket4 0x8da⟩,
      ⟨1, 2, extendPacket4 0x175b⟩,
      ⟨1, 3, extendPacket4 0x15f3⟩,
      ⟨1, 4, extendPacket4 0x1b02⟩,
      ⟨1, 5, extendPacket4 0x2a8⟩,
      ⟨1, 6, extendPacket4 0x2a8⟩,
      ⟨2, 3, extendPacket4 0xa72⟩,
      ⟨2, 5, extendPacket4 0x8f0⟩,
      ⟨2, 6, extendPacket4 0x8f0⟩,
      ⟨3, 4, extendPacket4 0x282⟩,
      ⟨3, 5, extendPacket4 0xa58⟩,
      ⟨3, 6, extendPacket4 0xa58⟩,
      ⟨4, 6, extendPacket4 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc0, extendPacket4 0x20, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x79, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x81, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x88, extendPacket4 0x780⟩], [
      ⟨0, 1, extendPacket4 0x2a8⟩,
      ⟨0, 2, extendPacket4 0x4172⟩,
      ⟨0, 3, extendPacket4 0x25da⟩,
      ⟨0, 4, extendPacket4 0x25da⟩,
      ⟨0, 6, extendPacket4 0x2d00⟩,
      ⟨0, 7, extendPacket4 0x115a⟩,
      ⟨1, 2, extendPacket4 0x3281⟩,
      ⟨1, 3, extendPacket4 0x1170⟩,
      ⟨1, 4, extendPacket4 0xc59⟩,
      ⟨1, 5, extendPacket4 0x1980⟩,
      ⟨1, 6, extendPacket4 0x2d00⟩,
      ⟨2, 3, extendPacket4 0xa72⟩,
      ⟨2, 5, extendPacket4 0x4982⟩,
      ⟨2, 7, extendPacket4 0x5002⟩,
      ⟨3, 4, extendPacket4 0x282⟩,
      ⟨3, 5, extendPacket4 0x282⟩,
      ⟨3, 6, extendPacket4 0x282⟩,
      ⟨3, 7, extendPacket4 0x13d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x21, extendPacket4 0x91, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0xc8, extendPacket4 0xa8, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0xae, extendPacket4 0x4092⟩,
      ⟨extendPacket4 0x13, extendPacket4 0xb3, extendPacket4 0x1212⟩], [
      ⟨0, 1, extendPacket4 0x3ef2⟩,
      ⟨0, 2, extendPacket4 0x4172⟩,
      ⟨0, 5, extendPacket4 0x8da⟩,
      ⟨0, 7, extendPacket4 0x115a⟩,
      ⟨1, 2, extendPacket4 0x6283⟩,
      ⟨1, 3, extendPacket4 0x1fab⟩,
      ⟨1, 4, extendPacket4 0x1fab⟩,
      ⟨1, 5, extendPacket4 0x2fa8⟩,
      ⟨1, 7, extendPacket4 0x38d9⟩,
      ⟨2, 3, extendPacket4 0x43f0⟩,
      ⟨2, 4, extendPacket4 0x4172⟩,
      ⟨2, 5, extendPacket4 0x4172⟩,
      ⟨3, 5, extendPacket4 0xa58⟩,
      ⟨3, 7, extendPacket4 0x115a⟩,
      ⟨4, 5, extendPacket4 0x8da⟩,
      ⟨4, 7, extendPacket4 0x115a⟩,
      ⟨5, 7, extendPacket4 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0x51, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x56, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x5f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x32ab⟩,
      ⟨0, 2, extendPacket4 0x4a9⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨1, 2, extendPacket4 0x1980⟩,
      ⟨1, 3, extendPacket4 0xc73⟩,
      ⟨1, 6, extendPacket4 0x23f1⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x8f0⟩,
      ⟨3, 6, extendPacket4 0xa58⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2d, extendPacket4 0x7d, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x8b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x46, extendPacket4 0x96, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x15f3⟩,
      ⟨0, 2, extendPacket4 0x4a9⟩,
      ⟨0, 4, extendPacket4 0x483⟩,
      ⟨0, 5, extendPacket4 0x483⟩,
      ⟨0, 6, extendPacket4 0x483⟩,
      ⟨0, 7, extendPacket4 0x483⟩,
      ⟨1, 2, extendPacket4 0x23db⟩,
      ⟨1, 3, extendPacket4 0x15f3⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨1, 5, extendPacket4 0x3628⟩,
      ⟨1, 6, extendPacket4 0x3628⟩,
      ⟨1, 7, extendPacket4 0x3628⟩,
      ⟨2, 3, extendPacket4 0x2a8⟩,
      ⟨2, 5, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x2a⟩,
      ⟨2, 7, extendPacket4 0x2a⟩,
      ⟨3, 4, extendPacket4 0x282⟩,
      ⟨3, 5, extendPacket4 0x282⟩,
      ⟨3, 6, extendPacket4 0x282⟩,
      ⟨3, 7, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x22, extendPacket4 0x32, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x3b, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x25da⟩,
      ⟨0, 2, extendPacket4 0x4172⟩,
      ⟨1, 2, extendPacket4 0x2b01⟩,
      ⟨1, 3, extendPacket4 0xc73⟩,
      ⟨2, 3, extendPacket4 0x4b00⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x12, extendPacket4 0x42, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x4b, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x25da⟩,
      ⟨0, 2, extendPacket4 0x4172⟩,
      ⟨1, 2, extendPacket4 0x2b01⟩,
      ⟨1, 3, extendPacket4 0xc73⟩,
      ⟨2, 3, extendPacket4 0x4b00⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0x74, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x85, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x1980⟩,
      ⟨0, 2, extendPacket4 0x2a⟩,
      ⟨0, 4, extendPacket4 0x25da⟩,
      ⟨0, 5, extendPacket4 0x2d00⟩,
      ⟨0, 6, extendPacket4 0x2d00⟩,
      ⟨0, 7, extendPacket4 0x3480⟩,
      ⟨1, 4, extendPacket4 0xc59⟩,
      ⟨1, 5, extendPacket4 0x2d00⟩,
      ⟨1, 6, extendPacket4 0x2d00⟩,
      ⟨1, 7, extendPacket4 0xc59⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x2a⟩,
      ⟨2, 7, extendPacket4 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2c, extendPacket4 0x8c, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x95, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x3480⟩,
      ⟨0, 2, extendPacket4 0x2a⟩,
      ⟨0, 7, extendPacket4 0x115a⟩,
      ⟨1, 2, extendPacket4 0x2b01⟩,
      ⟨1, 3, extendPacket4 0x1d29⟩,
      ⟨1, 4, extendPacket4 0x15d9⟩,
      ⟨2, 3, extendPacket4 0xa58⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨3, 7, extendPacket4 0x115a⟩,
      ⟨4, 7, extendPacket4 0x115a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe0, extendPacket4 0x40, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x98, extendPacket4 0x7800⟩], [
      ⟨0, 1, extendPacket4 0x3ed8⟩,
      ⟨0, 3, extendPacket4 0x2758⟩,
      ⟨0, 4, extendPacket4 0x25da⟩,
      ⟨0, 6, extendPacket4 0x2d00⟩,
      ⟨0, 7, extendPacket4 0x3480⟩,
      ⟨1, 2, extendPacket4 0x1980⟩,
      ⟨1, 3, extendPacket4 0x1d29⟩,
      ⟨1, 4, extendPacket4 0x1d29⟩,
      ⟨1, 6, extendPacket4 0x3480⟩,
      ⟨1, 7, extendPacket4 0xc59⟩,
      ⟨2, 3, extendPacket4 0x4172⟩,
      ⟨2, 4, extendPacket4 0x4172⟩,
      ⟨2, 6, extendPacket4 0x4982⟩,
      ⟨2, 7, extendPacket4 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3, extendPacket4 0xa3, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x27, extendPacket4 0xa7, extendPacket4 0x303⟩], [
      ⟨0, 2, extendPacket4 0x483⟩,
      ⟨1, 2, extendPacket4 0x3602⟩,
      ⟨1, 7, extendPacket4 0x3029⟩,
      ⟨2, 7, extendPacket4 0x1170⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482
