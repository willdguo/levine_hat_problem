import Levine.ChartWalshData.SignedPivot4_1263Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1263 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1263 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1263 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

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

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xc], 7, ![
    ⟨extendPacket4 0x31, extendPacket4 0x5501⟩,
    ⟨extendPacket4 0xb2, extendPacket4 0x7f02⟩,
    ⟨extendPacket4 0x6c, extendPacket4 0x188⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x1f10⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x620⟩,
    ⟨extendPacket4 0xe0, extendPacket4 0x1f40⟩], [
    ⟨16, [
      ⟨extendPacket4 0x21, extendPacket4 0x9, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x25, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x3a, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x3b, extendPacket4 0x33⟩,
      ⟨extendPacket4 0xd1, extendPacket4 0x41, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0xbd, extendPacket4 0x45, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x51, extendPacket4 0x5050⟩], [
      ⟨0, 1, extendPacket4 0x4003⟩,
      ⟨0, 2, extendPacket4 0x4470⟩,
      ⟨0, 3, extendPacket4 0x1053⟩,
      ⟨0, 4, extendPacket4 0x5423⟩,
      ⟨0, 5, extendPacket4 0x272⟩,
      ⟨0, 6, extendPacket4 0x5222⟩,
      ⟨1, 2, extendPacket4 0xc21⟩,
      ⟨1, 4, extendPacket4 0x4158⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨1, 6, extendPacket4 0x329⟩,
      ⟨2, 5, extendPacket4 0x15b⟩,
      ⟨2, 6, extendPacket4 0x329⟩,
      ⟨3, 4, extendPacket4 0x15b⟩,
      ⟨4, 5, extendPacket4 0x15b⟩,
      ⟨4, 6, extendPacket4 0x15b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb2, extendPacket4 0x2, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x16, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0xbc, extendPacket4 0x1c, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x2d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0xbf, extendPacket4 0x2f, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x601⟩,
      ⟨0, 2, extendPacket4 0x4470⟩,
      ⟨0, 5, extendPacket4 0x75a⟩,
      ⟨1, 2, extendPacket4 0xf08⟩,
      ⟨1, 3, extendPacket4 0xb7b⟩,
      ⟨1, 4, extendPacket4 0x4b78⟩,
      ⟨1, 5, extendPacket4 0x528⟩,
      ⟨2, 3, extendPacket4 0x15b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x47, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x4e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x59, extendPacket4 0x550⟩,
      ⟨extendPacket4 0xb3, extendPacket4 0x5b, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0xa0, extendPacket4 0x60, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x62, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x3b2a⟩,
      ⟨0, 2, extendPacket4 0x55f0⟩,
      ⟨0, 3, extendPacket4 0x4470⟩,
      ⟨0, 4, extendPacket4 0x528⟩,
      ⟨0, 5, extendPacket4 0x5050⟩,
      ⟨0, 6, extendPacket4 0x272⟩,
      ⟨1, 2, extendPacket4 0x2603⟩,
      ⟨1, 3, extendPacket4 0x909⟩,
      ⟨1, 4, extendPacket4 0x2850⟩,
      ⟨1, 5, extendPacket4 0xd7a⟩,
      ⟨2, 3, extendPacket4 0x1d3⟩,
      ⟨2, 6, extendPacket4 0x272⟩,
      ⟨5, 6, extendPacket4 0x15b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x17, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x24, extendPacket4 0x528⟩,
      ⟨extendPacket4 0xb1, extendPacket4 0x31, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x33, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x1709⟩,
      ⟨0, 2, extendPacket4 0x1108⟩,
      ⟨0, 4, extendPacket4 0x1108⟩,
      ⟨0, 5, extendPacket4 0x432a⟩,
      ⟨1, 2, extendPacket4 0x15b⟩,
      ⟨1, 4, extendPacket4 0x4271⟩,
      ⟨1, 5, extendPacket4 0x272⟩,
      ⟨2, 4, extendPacket4 0x329⟩,
      ⟨2, 5, extendPacket4 0x329⟩,
      ⟨4, 5, extendPacket4 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1f, extendPacket4 0x4f, extendPacket4 0x2442⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x63, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x6a, extendPacket4 0x660⟩], [
      ⟨0, 5, extendPacket4 0x528⟩,
      ⟨0, 6, extendPacket4 0x272⟩,
      ⟨1, 2, extendPacket4 0x2603⟩,
      ⟨1, 3, extendPacket4 0x2002⟩,
      ⟨1, 5, extendPacket4 0x2002⟩,
      ⟨2, 6, extendPacket4 0x272⟩,
      ⟨3, 5, extendPacket4 0x272⟩,
      ⟨5, 6, extendPacket4 0x15b⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1c, extendPacket4 0x7c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x7d, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0xef, extendPacket4 0x7, extendPacket4 0x909⟩,
      ⟨extendPacket4 0xa2, extendPacket4 0xa, extendPacket4 0x4b00⟩], [
      ⟨0, 1, extendPacket4 0x4d79⟩,
      ⟨0, 2, extendPacket4 0x44f8⟩,
      ⟨0, 3, extendPacket4 0x15b⟩,
      ⟨0, 4, extendPacket4 0x4003⟩,
      ⟨0, 5, extendPacket4 0x452b⟩,
      ⟨0, 6, extendPacket4 0x4003⟩,
      ⟨1, 2, extendPacket4 0xf08⟩,
      ⟨1, 3, extendPacket4 0x909⟩,
      ⟨1, 4, extendPacket4 0x329⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨1, 6, extendPacket4 0x329⟩,
      ⟨2, 3, extendPacket4 0x15b⟩,
      ⟨2, 4, extendPacket4 0x329⟩,
      ⟨2, 5, extendPacket4 0x15b⟩,
      ⟨2, 6, extendPacket4 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xc, extendPacket4 0x74, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0xbe, extendPacket4 0x76, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0xde, extendPacket4 0x6, extendPacket4 0x2a80⟩], [
      ⟨0, 4, extendPacket4 0x432a⟩,
      ⟨0, 6, extendPacket4 0x432a⟩,
      ⟨1, 2, extendPacket4 0x88⟩,
      ⟨1, 4, extendPacket4 0x6a21⟩,
      ⟨1, 5, extendPacket4 0x2b79⟩,
      ⟨1, 6, extendPacket4 0x6a21⟩,
      ⟨2, 4, extendPacket4 0x3a1⟩,
      ⟨2, 5, extendPacket4 0x1d3⟩,
      ⟨2, 6, extendPacket4 0x3a1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263
