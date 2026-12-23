import Levine.ChartWalshData.SignedPivot4_1252Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1252 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x1d001d007d002d], 7, ![
    ⟨extendPacket1 0xda00da00520052, extendPacket1 0x14c214c260426042⟩,
    ⟨extendPacket1 0xb100b1003900b1, extendPacket1 0x5e015e012a815e01⟩,
    ⟨extendPacket1 0xec00ec00ec0064, extendPacket1 0xa880a880a887e08⟩,
    ⟨extendPacket1 0x98009800980010, extendPacket1 0x7484748474840004⟩,
    ⟨extendPacket1 0x20002000a800a8, extendPacket1 0x50005074d074d0⟩,
    ⟨extendPacket1 0x40004000c80040, extendPacket1 0x620062072a00620⟩,
    ⟨extendPacket1 0x80008000800080, extendPacket1 0xb000b000b000b00⟩], [
    ⟨16, [
      ⟨extendPacket1 0xda00da00870087, extendPacket1 0x1000100070007, extendPacket1 0x10c210c2004b004b⟩,
      ⟨extendPacket1 0x87008700620026, extendPacket1 0x700070019000d, extendPacket1 0x4b004b60060a0a⟩,
      ⟨extendPacket1 0x1f001f00090019, extendPacket1 0xf000f001a0012, extendPacket1 0x483048322440a41⟩,
      ⟨extendPacket1 0x160016001d0087, extendPacket1 0x15001500260007, extendPacket1 0x140a140a42090000⟩], [
      ⟨0, 1, extendPacket1 0x43f043f000ef095b⟩,
      ⟨0, 2, extendPacket1 0x13f213f260ee4360⟩,
      ⟨0, 3, extendPacket1 0x408b408b60ee401b⟩,
      ⟨0, 4, extendPacket1 0x14ae14ae60ee4049⟩,
      ⟨0, 5, extendPacket1 0x60010000⟩,
      ⟨1, 2, extendPacket1 0x8e008e03944a3b⟩,
      ⟨1, 3, extendPacket1 0x4a904a960bc4912⟩,
      ⟨1, 4, extendPacket1 0x234c4a69⟩,
      ⟨1, 5, extendPacket1 0x2a170000⟩,
      ⟨2, 3, extendPacket1 0x23a30329⟩,
      ⟨2, 4, extendPacket1 0x8e008e00000000⟩,
      ⟨2, 5, extendPacket1 0x9090000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2900290039002f, extendPacket1 0xa000a00020017, extendPacket1 0x2a802a802a800483⟩,
      ⟨extendPacket1 0x9000900260009, extendPacket1 0x1a001a000d001a, extendPacket1 0x8c408c41e0020c1⟩,
      ⟨extendPacket1 0x20002001f0012, extendPacket1 0x290029000f0021, extendPacket1 0x2424242434802442⟩,
      ⟨extendPacket1 0x6000600039002f, extendPacket1 0x30003000020017, extendPacket1 0x660066000000000⟩], [
      ⟨0, 1, extendPacket1 0x447044706a9c401b⟩,
      ⟨0, 2, extendPacket1 0x52⟩,
      ⟨0, 3, extendPacket1 0x6474647400006001⟩,
      ⟨0, 4, extendPacket1 0x60c3⟩,
      ⟨0, 5, extendPacket1 0x47504750000201a⟩,
      ⟨1, 2, extendPacket1 0xa202423⟩,
      ⟨1, 3, extendPacket1 0x200420047d28401b⟩,
      ⟨1, 4, extendPacket1 0xd2e0d2e00004360⟩,
      ⟨1, 5, extendPacket1 0x70e070e00000000⟩,
      ⟨2, 3, extendPacket1 0x23a30000⟩,
      ⟨2, 4, extendPacket1 0xc2⟩,
      ⟨3, 4, extendPacket1 0x8e008e000000c2⟩,
      ⟨3, 5, extendPacket1 0x232d232d00000000⟩,
      ⟨4, 5, extendPacket1 0x329032900000742⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2b002b00160024, extendPacket1 0x23002300150024, extendPacket1 0x40a140a1140a5028⟩,
      ⟨extendPacket1 0x1d001d002f002d, extendPacket1 0x2600260017003e, extendPacket1 0x40a140a1140a5028⟩], [
      ⟨0, 1, extendPacket1 0x4785478540362048⟩,
      ⟨0, 2, extendPacket1 0x780078000000000⟩,
      ⟨0, 5, extendPacket1 0x4a904a900004049⟩,
      ⟨1, 2, extendPacket1 0x47854785208a201a⟩,
      ⟨1, 3, extendPacket1 0x57825002⟩,
      ⟨1, 4, extendPacket1 0x5740⟩,
      ⟨1, 5, extendPacket1 0x70e070e00004422⟩,
      ⟨2, 3, extendPacket1 0x23a30329⟩,
      ⟨2, 4, extendPacket1 0x329⟩,
      ⟨2, 5, extendPacket1 0x3a703a700000000⟩,
      ⟨3, 5, extendPacket1 0x329⟩,
      ⟨4, 5, extendPacket1 0x46b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252


namespace Levine.ChartWalshPrice.SignedPivot4_1252

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1252 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1252 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1252
