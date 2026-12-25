import Levine.ChartWalshData.SignedPivot4_3973Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3973 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x31], 7, ![
    ⟨extendPacket3 0xc2, extendPacket3 0x2062⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7880⟩,
    ⟨extendPacket3 0x51, extendPacket3 0x5241⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x70⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x700⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x4604⟩], [
    ⟨16, [
      ⟨extendPacket3 0x34, extendPacket3 0x2, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x8e, extendPacket3 0x17, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x74, extendPacket3 0x22, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0x70, extendPacket3 0x30, extendPacket3 0x330⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x41, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x91, extendPacket3 0x48, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x4d, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x53, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x3031⟩,
      ⟨0, 3, extendPacket3 0x13df⟩,
      ⟨0, 4, extendPacket3 0x20b8⟩,
      ⟨0, 5, extendPacket3 0x601⟩,
      ⟨0, 6, extendPacket3 0x208a⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 3, extendPacket3 0x1b04⟩,
      ⟨1, 4, extendPacket3 0x1833⟩,
      ⟨1, 5, extendPacket3 0x4b00⟩,
      ⟨1, 6, extendPacket3 0x3b8e⟩,
      ⟨2, 3, extendPacket3 0xb8d⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨2, 5, extendPacket3 0x601⟩,
      ⟨2, 6, extendPacket3 0x888⟩,
      ⟨3, 4, extendPacket3 0x138c⟩,
      ⟨4, 5, extendPacket3 0x337⟩,
      ⟨4, 6, extendPacket3 0x337⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x78, extendPacket3 0x14, extendPacket3 0x4830⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x16, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x24, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x26, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x28, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x3a, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x2851⟩,
      ⟨0, 2, extendPacket3 0x2851⟩,
      ⟨0, 3, extendPacket3 0x20b8⟩,
      ⟨0, 5, extendPacket3 0x20d9⟩,
      ⟨1, 2, extendPacket3 0x688f⟩,
      ⟨1, 3, extendPacket3 0x688f⟩,
      ⟨1, 4, extendPacket3 0x5036⟩,
      ⟨1, 5, extendPacket3 0x6e8e⟩,
      ⟨3, 4, extendPacket3 0x13ed⟩,
      ⟨4, 5, extendPacket3 0x305⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x48, extendPacket3 0x4, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x76, extendPacket3 0x63, extendPacket3 0x942⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x65, extendPacket3 0x186⟩,
      ⟨extendPacket3 0xfc, extendPacket3 0x66, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x69, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x7b, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x20d9⟩,
      ⟨0, 2, extendPacket3 0x8db⟩,
      ⟨0, 3, extendPacket3 0x3334⟩,
      ⟨0, 4, extendPacket3 0x208a⟩,
      ⟨0, 6, extendPacket3 0x305⟩,
      ⟨1, 2, extendPacket3 0x388b⟩,
      ⟨1, 3, extendPacket3 0x13df⟩,
      ⟨1, 4, extendPacket3 0x208a⟩,
      ⟨1, 5, extendPacket3 0x7b03⟩,
      ⟨1, 6, extendPacket3 0x7806⟩,
      ⟨2, 3, extendPacket3 0x356⟩,
      ⟨2, 5, extendPacket3 0x305⟩,
      ⟨3, 4, extendPacket3 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc, extendPacket3 0x36, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x7e, extendPacket3 0x47, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x7a, extendPacket3 0x55, extendPacket3 0x1212⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x5f, extendPacket3 0x3048⟩], [
      ⟨0, 1, extendPacket3 0x10bb⟩,
      ⟨0, 3, extendPacket3 0x3050⟩,
      ⟨0, 4, extendPacket3 0x32⟩,
      ⟨0, 5, extendPacket3 0x20d9⟩,
      ⟨0, 6, extendPacket3 0x20d9⟩,
      ⟨1, 3, extendPacket3 0x138c⟩,
      ⟨1, 4, extendPacket3 0x3031⟩,
      ⟨1, 5, extendPacket3 0x208a⟩,
      ⟨1, 6, extendPacket3 0x208a⟩,
      ⟨3, 4, extendPacket3 0x138c⟩,
      ⟨4, 5, extendPacket3 0x32⟩,
      ⟨4, 6, extendPacket3 0x32⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0xc, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x3048⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x1e, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x2851⟩,
      ⟨0, 2, extendPacket3 0x2851⟩,
      ⟨0, 3, extendPacket3 0x20b8⟩,
      ⟨1, 2, extendPacket3 0x1089⟩,
      ⟨1, 3, extendPacket3 0x1089⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨2, 4, extendPacket3 0x888⟩,
      ⟨3, 4, extendPacket3 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x72, extendPacket3 0x71, extendPacket3 0x2112⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x77, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x8a, extendPacket3 0x5, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x93, extendPacket3 0x9, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0xa7, extendPacket3 0xb, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x32⟩,
      ⟨0, 2, extendPacket3 0x53⟩,
      ⟨0, 3, extendPacket3 0x20b8⟩,
      ⟨0, 4, extendPacket3 0x208a⟩,
      ⟨0, 5, extendPacket3 0x208a⟩,
      ⟨0, 6, extendPacket3 0x208a⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0x8ba⟩,
      ⟨1, 5, extendPacket3 0xb8d⟩,
      ⟨1, 6, extendPacket3 0x888⟩,
      ⟨2, 3, extendPacket3 0x356⟩,
      ⟨2, 4, extendPacket3 0x8ba⟩,
      ⟨2, 5, extendPacket3 0xb8d⟩,
      ⟨2, 6, extendPacket3 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xf6, extendPacket3 0x3, extendPacket3 0x1860⟩,
      ⟨extendPacket3 0xdb, extendPacket3 0xd, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0xe, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x97, extendPacket3 0x1b, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x20eb⟩,
      ⟨0, 2, extendPacket3 0x20eb⟩,
      ⟨0, 3, extendPacket3 0x1089⟩,
      ⟨0, 4, extendPacket3 0x208a⟩,
      ⟨1, 2, extendPacket3 0x388b⟩,
      ⟨1, 3, extendPacket3 0x1852⟩,
      ⟨1, 4, extendPacket3 0x208a⟩,
      ⟨2, 3, extendPacket3 0x53⟩,
      ⟨3, 4, extendPacket3 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xbe, extendPacket3 0x7, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xa3, extendPacket3 0x19, extendPacket3 0x2211⟩,
      ⟨extendPacket3 0xeb, extendPacket3 0x1d, extendPacket3 0x891⟩,
      ⟨extendPacket3 0xb6, extendPacket3 0x23, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x2851⟩,
      ⟨0, 2, extendPacket3 0x2863⟩,
      ⟨0, 5, extendPacket3 0x53⟩,
      ⟨0, 6, extendPacket3 0x20d9⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x6054⟩,
      ⟨1, 4, extendPacket3 0x3003⟩,
      ⟨1, 5, extendPacket3 0x888⟩,
      ⟨1, 6, extendPacket3 0x6302⟩,
      ⟨2, 3, extendPacket3 0x8db⟩,
      ⟨2, 4, extendPacket3 0x8ba⟩,
      ⟨3, 4, extendPacket3 0x138c⟩,
      ⟨3, 5, extendPacket3 0x652⟩,
      ⟨3, 6, extendPacket3 0x45da⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xef, extendPacket3 0xf, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0xc6, extendPacket3 0x13, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x29, extendPacket3 0x1c, extendPacket3 0x891⟩], [
      ⟨0, 1, extendPacket3 0x2830⟩,
      ⟨0, 2, extendPacket3 0x20b8⟩,
      ⟨0, 3, extendPacket3 0x20d9⟩,
      ⟨0, 4, extendPacket3 0x20d9⟩,
      ⟨1, 2, extendPacket3 0x388b⟩,
      ⟨1, 3, extendPacket3 0x388b⟩,
      ⟨1, 4, extendPacket3 0x38b9⟩,
      ⟨2, 4, extendPacket3 0x8ba⟩,
      ⟨3, 4, extendPacket3 0x53⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
