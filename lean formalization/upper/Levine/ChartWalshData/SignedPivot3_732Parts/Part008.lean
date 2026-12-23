import Levine.ChartWalshData.SignedPivot3_732Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 732 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 732 ledger1.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 732 := ⟨ledger1, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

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

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x430041], 6, ![
    ⟨extendPacket3 0x510022, extendPacket3 0x41416702⟩,
    ⟨extendPacket3 0x340034, extendPacket3 0x79087908⟩,
    ⟨extendPacket3 0x80008, extendPacket3 0x7f807f80⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x1640164⟩,
    ⟨extendPacket3 0x300030, extendPacket3 0x1700170⟩,
    ⟨extendPacket3 0x620051, extendPacket3 0x73024141⟩], [
    ⟨16, [
      ⟨extendPacket3 0x510002, extendPacket3 0x10009, extendPacket3 0x41412222⟩,
      ⟨extendPacket3 0x80014, extendPacket3 0x4000a, extendPacket3 0x4b002828⟩,
      ⟨extendPacket3 0x56000a, extendPacket3 0x22000d, extendPacket3 0xa0a08a2⟩,
      ⟨extendPacket3 0x7001c, extendPacket3 0x23000e, extendPacket3 0x4b02a8⟩], [
      ⟨0, 1, extendPacket3 0x8dd2a80⟩,
      ⟨0, 2, extendPacket3 0x4b1e0282⟩,
      ⟨0, 5, extendPacket3 0x2d70000⟩,
      ⟨1, 2, extendPacket3 0x9170888⟩,
      ⟨1, 5, extendPacket3 0xb950000⟩,
      ⟨2, 5, extendPacket3 0x31d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x40016, extendPacket3 0x120003, extendPacket3 0x50500a0a⟩,
      ⟨extendPacket3 0xc0008, extendPacket3 0x160004, extendPacket3 0x1982a80⟩,
      ⟨extendPacket3 0x41001e, extendPacket3 0x190007, extendPacket3 0x4141208a⟩,
      ⟨extendPacket3 0xf0016, extendPacket3 0x270003, extendPacket3 0x10890000⟩], [
      ⟨0, 1, extendPacket3 0x58892a80⟩,
      ⟨0, 2, extendPacket3 0xb950282⟩,
      ⟨0, 3, extendPacket3 0x610000⟩,
      ⟨0, 4, extendPacket3 0x1ab0000⟩,
      ⟨0, 5, extendPacket3 0x31d0000⟩,
      ⟨1, 2, extendPacket3 0x11150888⟩,
      ⟨1, 3, extendPacket3 0x41410000⟩,
      ⟨1, 4, extendPacket3 0x108a0000⟩,
      ⟨1, 5, extendPacket3 0x199d0000⟩,
      ⟨2, 4, extendPacket3 0x19f0000⟩,
      ⟨2, 5, extendPacket3 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180004, extendPacket3 0x1c0012, extendPacket3 0x4b001860⟩,
      ⟨extendPacket3 0x49001a, extendPacket3 0x1d0015, extendPacket3 0xa411980⟩,
      ⟨extendPacket3 0x42000c, extendPacket3 0x280016, extendPacket3 0x606001e0⟩,
      ⟨extendPacket3 0x130004, extendPacket3 0x290012, extendPacket3 0x21210000⟩], [
      ⟨0, 1, extendPacket3 0x21401395⟩,
      ⟨0, 2, extendPacket3 0x4b4b0888⟩,
      ⟨0, 3, extendPacket3 0x41200000⟩,
      ⟨0, 4, extendPacket3 0x41410000⟩,
      ⟨0, 5, extendPacket3 0x41410000⟩,
      ⟨1, 2, extendPacket3 0x1a82⟩,
      ⟨1, 3, extendPacket3 0x41410000⟩,
      ⟨2, 3, extendPacket3 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x140012, extendPacket3 0xa0011, extendPacket3 0x28284242⟩,
      ⟨extendPacket3 0x450051, extendPacket3 0xb0020, extendPacket3 0x28284141⟩,
      ⟨extendPacket3 0x140047, extendPacket3 0xa0023, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x29c80282⟩,
      ⟨0, 3, extendPacket3 0x41202121⟩,
      ⟨0, 4, extendPacket3 0x43a2⟩,
      ⟨0, 5, extendPacket3 0x43c3⟩,
      ⟨1, 3, extendPacket3 0x41412140⟩,
      ⟨1, 5, extendPacket3 0x55⟩,
      ⟨3, 4, extendPacket3 0x1ca⟩,
      ⟨3, 5, extendPacket3 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1c0006, extendPacket3 0xe001b, extendPacket3 0x2a8001e⟩,
      ⟨extendPacket3 0x4d000e, extendPacket3 0xf001f, extendPacket3 0x2a8001e⟩], [
      ⟨0, 1, extendPacket3 0x1ca0b95⟩,
      ⟨0, 2, extendPacket3 0x2820917⟩,
      ⟨0, 3, extendPacket3 0x41200000⟩,
      ⟨1, 2, extendPacket3 0x31d⟩,
      ⟨1, 3, extendPacket3 0x41410000⟩,
      ⟨2, 3, extendPacket3 0x34⟩,
      ⟨2, 4, extendPacket3 0x34⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732
