import Levine.ChartWalshData.SignedPivot4_1284Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1284 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1284 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1284 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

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

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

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
    ⟨extendPacket4 0xf1, extendPacket4 0x1001⟩,
    ⟨extendPacket4 0x52, extendPacket4 0x6042⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7e08⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x3a80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x620⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x4500⟩], [
    ⟨16, [
      ⟨extendPacket4 0x42, extendPacket4 0x12, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x62, extendPacket4 0x32, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x9e, extendPacket4 0x210c⟩,
      ⟨extendPacket4 0x11, extendPacket4 0xa1, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x27, extendPacket4 0xa7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x28, extendPacket4 0xa8, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xf0, extendPacket4 0xb0, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0xf4, extendPacket4 0xd4, extendPacket4 0x210c⟩,
      ⟨extendPacket4 0xa, extendPacket4 0xda, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x715b⟩,
      ⟨0, 2, extendPacket4 0x3da3⟩,
      ⟨0, 5, extendPacket4 0x52⟩,
      ⟨0, 7, extendPacket4 0x528⟩,
      ⟨1, 2, extendPacket4 0x590b⟩,
      ⟨1, 3, extendPacket4 0x208a⟩,
      ⟨1, 4, extendPacket4 0x61d2⟩,
      ⟨1, 5, extendPacket4 0x6180⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x1d29⟩,
      ⟨2, 4, extendPacket4 0x2222⟩,
      ⟨2, 5, extendPacket4 0x780⟩,
      ⟨2, 6, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩,
      ⟨3, 6, extendPacket4 0x888⟩,
      ⟨3, 7, extendPacket4 0x528⟩,
      ⟨4, 5, extendPacket4 0x52⟩,
      ⟨5, 7, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x21, extendPacket4 0x91, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0xac, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x1, extendPacket4 0xb1, extendPacket4 0x1414⟩,
      ⟨extendPacket4 0xe, extendPacket4 0xbe, extendPacket4 0x6018⟩,
      ⟨extendPacket4 0xff, extendPacket4 0xbf, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x15, extendPacket4 0xc5, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x5, extendPacket4 0xd5, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xfb, extendPacket4 0xdb, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 2, extendPacket4 0x780⟩,
      ⟨0, 3, extendPacket4 0x2a8⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 7, extendPacket4 0x528⟩,
      ⟨1, 2, extendPacket4 0x6652⟩,
      ⟨1, 3, extendPacket4 0x43f0⟩,
      ⟨1, 4, extendPacket4 0x20d8⟩,
      ⟨1, 5, extendPacket4 0x410a⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨1, 7, extendPacket4 0x528⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨2, 4, extendPacket4 0x1089⟩,
      ⟨2, 5, extendPacket4 0x32f9⟩,
      ⟨2, 6, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x888⟩,
      ⟨4, 5, extendPacket4 0x52⟩,
      ⟨4, 6, extendPacket4 0x2a8⟩,
      ⟨5, 7, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf7, extendPacket4 0x37, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0xf8, extendPacket4 0x38, extendPacket4 0x2d0⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x39, extendPacket4 0x891⟩,
      ⟨extendPacket4 0xfc, extendPacket4 0x5c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x60, extendPacket4 0x60, extendPacket4 0x660⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x6b, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x3051⟩,
      ⟨0, 2, extendPacket4 0x270a⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x52⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x3f0b⟩,
      ⟨1, 3, extendPacket4 0x61d2⟩,
      ⟨1, 4, extendPacket4 0x52⟩,
      ⟨1, 6, extendPacket4 0x52⟩,
      ⟨2, 3, extendPacket4 0x6e88⟩,
      ⟨2, 4, extendPacket4 0x1221⟩,
      ⟨2, 5, extendPacket4 0x2a8⟩,
      ⟨2, 6, extendPacket4 0x1aa9⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩,
      ⟨3, 6, extendPacket4 0xa20⟩,
      ⟨4, 6, extendPacket4 0x2a8⟩,
      ⟨5, 6, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x29, extendPacket4 0x19, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x29, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0xec, extendPacket4 0x4c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0xf3, extendPacket4 0x53, extendPacket4 0x660⟩], [
      ⟨0, 1, extendPacket4 0x20d8⟩,
      ⟨0, 2, extendPacket4 0x25a2⟩,
      ⟨0, 3, extendPacket4 0x2a8⟩,
      ⟨0, 5, extendPacket4 0x52⟩,
      ⟨0, 6, extendPacket4 0x2a8⟩,
      ⟨1, 2, extendPacket4 0x20d8⟩,
      ⟨1, 3, extendPacket4 0x6328⟩,
      ⟨1, 4, extendPacket4 0x20d8⟩,
      ⟨1, 5, extendPacket4 0x20d8⟩,
      ⟨1, 6, extendPacket4 0x2270⟩,
      ⟨2, 3, extendPacket4 0x64a8⟩,
      ⟨2, 4, extendPacket4 0xda0⟩,
      ⟨2, 5, extendPacket4 0xf5a⟩,
      ⟨2, 6, extendPacket4 0x2d2a⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x52⟩,
      ⟨3, 6, extendPacket4 0xda0⟩,
      ⟨4, 6, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf5, extendPacket4 0x65, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x74, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x7d, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0xf6, extendPacket4 0x86, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x87, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x5183⟩,
      ⟨0, 2, extendPacket4 0x888⟩,
      ⟨0, 3, extendPacket4 0x1221⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x10db⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨0, 7, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x1709⟩,
      ⟨1, 4, extendPacket4 0x20d8⟩,
      ⟨1, 5, extendPacket4 0x6180⟩,
      ⟨1, 6, extendPacket4 0x6180⟩,
      ⟨1, 7, extendPacket4 0x64a8⟩,
      ⟨2, 4, extendPacket4 0x388b⟩,
      ⟨2, 5, extendPacket4 0x32ab⟩,
      ⟨2, 6, extendPacket4 0x388b⟩,
      ⟨2, 7, extendPacket4 0x32ab⟩,
      ⟨3, 6, extendPacket4 0xa20⟩,
      ⟨4, 5, extendPacket4 0x52⟩,
      ⟨4, 6, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf9, extendPacket4 0x89, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x98, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0xe0, extendPacket4 0xa0, extendPacket4 0x550⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0xae, extendPacket4 0x4092⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0xca, extendPacket4 0x10c2⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 2, extendPacket4 0x2f82⟩,
      ⟨0, 3, extendPacket4 0x2a8⟩,
      ⟨1, 2, extendPacket4 0x73f3⟩,
      ⟨1, 3, extendPacket4 0x6328⟩,
      ⟨1, 5, extendPacket4 0x61d2⟩,
      ⟨1, 6, extendPacket4 0x52⟩,
      ⟨2, 3, extendPacket4 0x6180⟩,
      ⟨2, 4, extendPacket4 0x1f81⟩,
      ⟨2, 5, extendPacket4 0x2270⟩,
      ⟨2, 6, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x888⟩,
      ⟨3, 7, extendPacket4 0x528⟩,
      ⟨4, 7, extendPacket4 0x528⟩,
      ⟨5, 7, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2c, extendPacket4 0xcc, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0xf2, extendPacket4 0xe2, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x3, extendPacket4 0xe3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x25, extendPacket4 0xf5, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0xfa, extendPacket4 0x1980⟩], [
      ⟨0, 1, extendPacket4 0x3003⟩,
      ⟨0, 2, extendPacket4 0x1d29⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 7, extendPacket4 0x528⟩,
      ⟨1, 2, extendPacket4 0x7981⟩,
      ⟨1, 3, extendPacket4 0x6180⟩,
      ⟨1, 6, extendPacket4 0x2a8⟩,
      ⟨1, 7, extendPacket4 0x6180⟩,
      ⟨2, 3, extendPacket4 0x7ca9⟩,
      ⟨2, 4, extendPacket4 0x2a8⟩,
      ⟨2, 5, extendPacket4 0x2a8⟩,
      ⟨2, 6, extendPacket4 0xa20⟩,
      ⟨2, 7, extendPacket4 0x6180⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩,
      ⟨3, 6, extendPacket4 0xa20⟩,
      ⟨3, 7, extendPacket4 0x528⟩,
      ⟨5, 6, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc8, extendPacket4 0x8, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x16, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x4b, extendPacket4 0x483⟩], [
      ⟨0, 2, extendPacket4 0x3783⟩,
      ⟨0, 3, extendPacket4 0x2a8⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x2802⟩,
      ⟨1, 3, extendPacket4 0x2a8⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x1801⟩,
      ⟨2, 4, extendPacket4 0x1f81⟩,
      ⟨2, 6, extendPacket4 0x3783⟩,
      ⟨3, 6, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x39, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x44, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x660⟩], [
      ⟨0, 1, extendPacket4 0x20d8⟩,
      ⟨0, 2, extendPacket4 0xf08⟩,
      ⟨1, 2, extendPacket4 0x20d8⟩,
      ⟨1, 3, extendPacket4 0x20d8⟩,
      ⟨1, 6, extendPacket4 0x2270⟩,
      ⟨2, 3, extendPacket4 0x888⟩,
      ⟨2, 4, extendPacket4 0x2a8⟩,
      ⟨2, 6, extendPacket4 0x528⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 6, extendPacket4 0xf08⟩,
      ⟨4, 6, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x4d, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0xfa, extendPacket4 0x6a, extendPacket4 0x4092⟩], [
      ⟨0, 1, extendPacket4 0x5183⟩,
      ⟨0, 2, extendPacket4 0x528⟩,
      ⟨0, 3, extendPacket4 0x2a8⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x715b⟩,
      ⟨1, 3, extendPacket4 0x2270⟩,
      ⟨1, 4, extendPacket4 0x20d8⟩,
      ⟨1, 5, extendPacket4 0x6180⟩,
      ⟨1, 6, extendPacket4 0x52⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨2, 4, extendPacket4 0x270a⟩,
      ⟨2, 5, extendPacket4 0x32f9⟩,
      ⟨2, 6, extendPacket4 0x1089⟩,
      ⟨3, 5, extendPacket4 0x52⟩,
      ⟨3, 6, extendPacket4 0x780⟩,
      ⟨4, 5, extendPacket4 0x52⟩,
      ⟨5, 6, extendPacket4 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd, extendPacket4 0x5d, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x64, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x72, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x7b, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x3003⟩,
      ⟨0, 2, extendPacket4 0x352b⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x73a1⟩,
      ⟨1, 3, extendPacket4 0x208a⟩,
      ⟨1, 4, extendPacket4 0x6180⟩,
      ⟨1, 6, extendPacket4 0x2a8⟩,
      ⟨2, 3, extendPacket4 0x32ab⟩,
      ⟨2, 4, extendPacket4 0x32ab⟩,
      ⟨2, 5, extendPacket4 0x2a8⟩,
      ⟨2, 6, extendPacket4 0xa20⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩,
      ⟨3, 6, extendPacket4 0xf08⟩,
      ⟨4, 6, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x81, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x88, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x97, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x23, extendPacket4 0xc3, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 2, extendPacket4 0x3003⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨0, 7, extendPacket4 0x528⟩,
      ⟨1, 2, extendPacket4 0x2222⟩,
      ⟨1, 3, extendPacket4 0x6328⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x3003⟩,
      ⟨2, 4, extendPacket4 0x3783⟩,
      ⟨2, 6, extendPacket4 0x3783⟩,
      ⟨2, 7, extendPacket4 0x780⟩,
      ⟨3, 7, extendPacket4 0x528⟩,
      ⟨4, 7, extendPacket4 0x528⟩,
      ⟨6, 7, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xfe, extendPacket4 0xe, extendPacket4 0x2442⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x42, extendPacket4 0x2442⟩], [
      ⟨1, 2, extendPacket4 0x52⟩,
      ⟨1, 3, extendPacket4 0x52⟩,
      ⟨1, 6, extendPacket4 0x52⟩,
      ⟨2, 3, extendPacket4 0x2222⟩,
      ⟨2, 6, extendPacket4 0x2f82⟩,
      ⟨3, 6, extendPacket4 0xf08⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xfd, extendPacket4 0xed, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x85, extendPacket4 0x15, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0xd7, extendPacket4 0x17, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x24, extendPacket4 0x6018⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x2b, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x51d1⟩,
      ⟨0, 2, extendPacket4 0x32ab⟩,
      ⟨0, 3, extendPacket4 0x1221⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x10db⟩,
      ⟨1, 2, extendPacket4 0x352b⟩,
      ⟨1, 3, extendPacket4 0x637a⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x208a⟩,
      ⟨1, 6, extendPacket4 0x20d8⟩,
      ⟨1, 7, extendPacket4 0x4470⟩,
      ⟨2, 3, extendPacket4 0x3f0b⟩,
      ⟨2, 4, extendPacket4 0x1f81⟩,
      ⟨2, 5, extendPacket4 0x1f81⟩,
      ⟨2, 6, extendPacket4 0x270a⟩,
      ⟨2, 7, extendPacket4 0x468a⟩,
      ⟨3, 5, extendPacket4 0x52⟩,
      ⟨5, 6, extendPacket4 0x52⟩,
      ⟨5, 7, extendPacket4 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xa3, extendPacket4 0x3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x36, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0xc7, extendPacket4 0x7, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xee, extendPacket4 0x1e, extendPacket4 0x2442⟩], [
      ⟨0, 1, extendPacket4 0x20d8⟩,
      ⟨0, 2, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x2222⟩,
      ⟨1, 3, extendPacket4 0x637a⟩,
      ⟨1, 4, extendPacket4 0x52⟩,
      ⟨2, 3, extendPacket4 0x4422⟩,
      ⟨2, 4, extendPacket4 0x25a2⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xc, extendPacket4 0xec, extendPacket4 0x2d0⟩,
      ⟨extendPacket4 0x74, extendPacket4 0x14, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x8a, extendPacket4 0x1a, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0xe7, extendPacket4 0x27, extendPacket4 0xc12⟩], [
      ⟨0, 1, extendPacket4 0x52⟩,
      ⟨0, 2, extendPacket4 0xda0⟩,
      ⟨0, 5, extendPacket4 0x52⟩,
      ⟨1, 2, extendPacket4 0x1fd3⟩,
      ⟨1, 3, extendPacket4 0x2fa⟩,
      ⟨1, 4, extendPacket4 0x52⟩,
      ⟨1, 5, extendPacket4 0x52⟩,
      ⟨2, 3, extendPacket4 0x15a1⟩,
      ⟨2, 4, extendPacket4 0xda0⟩,
      ⟨2, 5, extendPacket4 0xda0⟩,
      ⟨3, 4, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2fa⟩,
      ⟨3, 6, extendPacket4 0x780⟩,
      ⟨3, 7, extendPacket4 0x2a8⟩,
      ⟨5, 6, extendPacket4 0x52⟩,
      ⟨5, 7, extendPacket4 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x13, extendPacket4 0xf3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x64, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x6b, extendPacket4 0xb, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x6180⟩,
      ⟨0, 2, extendPacket4 0xa20⟩,
      ⟨0, 3, extendPacket4 0x1221⟩,
      ⟨0, 4, extendPacket4 0x1089⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨0, 7, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x7981⟩,
      ⟨1, 3, extendPacket4 0x410a⟩,
      ⟨1, 4, extendPacket4 0x208a⟩,
      ⟨1, 5, extendPacket4 0x208a⟩,
      ⟨1, 6, extendPacket4 0x208a⟩,
      ⟨1, 7, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284
