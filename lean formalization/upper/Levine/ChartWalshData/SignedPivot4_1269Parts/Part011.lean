import Levine.ChartWalshData.SignedPivot4_1269Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 1269 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1269 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 1269 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0xab], 7, ![
    ⟨extendPacket6 0x31, extendPacket6 0x5501⟩,
    ⟨extendPacket6 0x6c, extendPacket6 0x188⟩,
    ⟨extendPacket6 0xfa, extendPacket6 0x3d82⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x88, extendPacket6 0x5d90⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x620⟩,
    ⟨extendPacket6 0xa0, extendPacket6 0x2240⟩], [
    ⟨16, [
      ⟨extendPacket6 0x21, extendPacket6 0x9, extendPacket6 0x505⟩,
      ⟨extendPacket6 0x62, extendPacket6 0x1c, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0xb0, extendPacket6 0x48, extendPacket6 0x2244⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x51, extendPacket6 0x2211⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x59, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x65, extendPacket6 0x40a1⟩,
      ⟨extendPacket6 0xf0, extendPacket6 0x68, extendPacket6 0x2424⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x6c, extendPacket6 0x186⟩], [
      ⟨0, 2, extendPacket6 0x60c9⟩,
      ⟨0, 3, extendPacket6 0x410a⟩,
      ⟨0, 4, extendPacket6 0x410a⟩,
      ⟨0, 5, extendPacket6 0x4539⟩,
      ⟨0, 6, extendPacket6 0x4759⟩,
      ⟨1, 2, extendPacket6 0x181⟩,
      ⟨1, 3, extendPacket6 0x181⟩,
      ⟨1, 4, extendPacket6 0x181⟩,
      ⟨2, 3, extendPacket6 0x20d8⟩,
      ⟨2, 4, extendPacket6 0x408b⟩,
      ⟨2, 5, extendPacket6 0x2222⟩,
      ⟨2, 6, extendPacket6 0x2222⟩,
      ⟨3, 4, extendPacket6 0x9a⟩,
      ⟨3, 5, extendPacket6 0x260⟩,
      ⟨4, 6, extendPacket6 0x260⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0x16, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x17, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x22, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x35, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x433⟩,
      ⟨0, 4, extendPacket6 0x9a⟩,
      ⟨0, 5, extendPacket6 0x433⟩,
      ⟨1, 2, extendPacket6 0x11b⟩,
      ⟨1, 4, extendPacket6 0x11b⟩,
      ⟨1, 5, extendPacket6 0x528⟩,
      ⟨2, 5, extendPacket6 0x433⟩,
      ⟨4, 5, extendPacket6 0x433⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x31, extendPacket6 0x1, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2b, extendPacket6 0x1221⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x3c, extendPacket6 0x4422⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x47, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x1192⟩,
      ⟨0, 2, extendPacket6 0x24eb⟩,
      ⟨0, 3, extendPacket6 0x5119⟩,
      ⟨0, 4, extendPacket6 0x410a⟩,
      ⟨0, 5, extendPacket6 0x5379⟩,
      ⟨0, 6, extendPacket6 0x2611⟩,
      ⟨1, 2, extendPacket6 0x5b2⟩,
      ⟨1, 3, extendPacket6 0x181⟩,
      ⟨1, 4, extendPacket6 0x181⟩,
      ⟨1, 5, extendPacket6 0x5b2⟩,
      ⟨1, 6, extendPacket6 0x181⟩,
      ⟨2, 3, extendPacket6 0x9a⟩,
      ⟨2, 4, extendPacket6 0x408b⟩,
      ⟨2, 5, extendPacket6 0x2222⟩,
      ⟨2, 6, extendPacket6 0x9a⟩,
      ⟨3, 5, extendPacket6 0x653⟩,
      ⟨4, 5, extendPacket6 0x4a9⟩,
      ⟨5, 6, extendPacket6 0x2611⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x26, extendPacket6 0x4e, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x4f, extendPacket6 0x348⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x50, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x64, extendPacket6 0x10c2⟩], [
      ⟨0, 1, extendPacket6 0x1108⟩,
      ⟨0, 3, extendPacket6 0x1420⟩,
      ⟨0, 5, extendPacket6 0x1108⟩,
      ⟨0, 6, extendPacket6 0x260⟩,
      ⟨1, 2, extendPacket6 0x5b2⟩,
      ⟨1, 3, extendPacket6 0x181⟩,
      ⟨1, 4, extendPacket6 0x181⟩,
      ⟨1, 5, extendPacket6 0x181⟩,
      ⟨1, 6, extendPacket6 0x260⟩,
      ⟨2, 3, extendPacket6 0x9a⟩,
      ⟨2, 5, extendPacket6 0x268b⟩,
      ⟨3, 6, extendPacket6 0x260⟩,
      ⟨4, 5, extendPacket6 0x6c9⟩,
      ⟨5, 6, extendPacket6 0x2042⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xe, extendPacket6 0x1e, extendPacket6 0x4092⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x23, extendPacket6 0x40a1⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x3d, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x433⟩,
      ⟨0, 2, extendPacket6 0x45a3⟩,
      ⟨0, 3, extendPacket6 0x4539⟩,
      ⟨0, 4, extendPacket6 0x4539⟩,
      ⟨0, 5, extendPacket6 0x410a⟩,
      ⟨1, 2, extendPacket6 0x5b2⟩,
      ⟨1, 3, extendPacket6 0x181⟩,
      ⟨1, 4, extendPacket6 0x5b2⟩,
      ⟨1, 5, extendPacket6 0x5b2⟩,
      ⟨2, 5, extendPacket6 0x433⟩,
      ⟨3, 5, extendPacket6 0x433⟩,
      ⟨4, 5, extendPacket6 0x433⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xb9, extendPacket6 0x11, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x72, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0x25, extendPacket6 0x7b, extendPacket6 0x909⟩,
      ⟨extendPacket6 0xfa, extendPacket6 0x4, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x153b⟩,
      ⟨0, 2, extendPacket6 0x1108⟩,
      ⟨0, 3, extendPacket6 0x11b⟩,
      ⟨0, 4, extendPacket6 0x1192⟩,
      ⟨0, 5, extendPacket6 0x1013⟩,
      ⟨0, 6, extendPacket6 0x1013⟩,
      ⟨1, 3, extendPacket6 0x9a⟩,
      ⟨1, 4, extendPacket6 0x433⟩,
      ⟨1, 5, extendPacket6 0x181⟩,
      ⟨1, 6, extendPacket6 0x181⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x9a⟩,
      ⟨4, 6, extendPacket6 0x9a⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xa9, extendPacket6 0x19, extendPacket6 0x891⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x7a, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0xa7, extendPacket6 0x7, extendPacket6 0x909⟩,
      ⟨extendPacket6 0xea, extendPacket6 0xc, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x153b⟩,
      ⟨0, 2, extendPacket6 0x1089⟩,
      ⟨0, 3, extendPacket6 0x11b⟩,
      ⟨0, 4, extendPacket6 0x1013⟩,
      ⟨0, 5, extendPacket6 0x1108⟩,
      ⟨0, 6, extendPacket6 0x1108⟩,
      ⟨1, 2, extendPacket6 0x4a9⟩,
      ⟨1, 3, extendPacket6 0x9a⟩,
      ⟨1, 4, extendPacket6 0x9a⟩,
      ⟨1, 5, extendPacket6 0x11b⟩,
      ⟨1, 6, extendPacket6 0x11b⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x888⟩,
      ⟨2, 6, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x9a⟩,
      ⟨4, 6, extendPacket6 0x9a⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x5d, extendPacket6 0x3, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0xcb, extendPacket6 0x5, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x96, extendPacket6 0x6, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x88, extendPacket6 0x10, extendPacket6 0x4c80⟩], [
      ⟨0, 1, extendPacket6 0x4a9⟩,
      ⟨0, 2, extendPacket6 0x5c23⟩,
      ⟨0, 4, extendPacket6 0x4422⟩,
      ⟨1, 2, extendPacket6 0x9a⟩,
      ⟨2, 4, extendPacket6 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xe4, extendPacket6 0x12, extendPacket6 0x1818⟩,
      ⟨extendPacket6 0xd5, extendPacket6 0x13, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x43, extendPacket6 0x15, extendPacket6 0x1111⟩], [
      ⟨0, 1, extendPacket6 0x153b⟩,
      ⟨0, 2, extendPacket6 0x5991⟩,
      ⟨0, 4, extendPacket6 0x9a⟩,
      ⟨1, 4, extendPacket6 0x433⟩,
      ⟨2, 4, extendPacket6 0x4011⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269
