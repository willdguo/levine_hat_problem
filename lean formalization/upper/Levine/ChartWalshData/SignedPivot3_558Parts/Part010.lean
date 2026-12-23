import Levine.ChartWalshData.SignedPivot3_558Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 7 2 [0x2a002a002b0026], 6, ![
    ⟨extendPacket6 0x11001100190011, extendPacket6 0x554155412ac15541⟩,
    ⟨extendPacket6 0x7c007c007c0062, extendPacket6 0x2488248824884502⟩,
    ⟨extendPacket6 0x62006200620008, extendPacket6 0x4502450245027f80⟩,
    ⟨extendPacket6 0x28002800280010, extendPacket6 0x7ec47ec47ec40014⟩,
    ⟨extendPacket6 0x38003800380074, extendPacket6 0x7ed07ed07ed05b08⟩,
    ⟨extendPacket6 0x40004000400040, extendPacket6 0x2220222022202220⟩], [
    ⟨16, [
      ⟨extendPacket6 0x140014001e0019, extendPacket6 0x2a002a00060005, extendPacket6 0x48484848410a20c1⟩,
      ⟨extendPacket6 0x5000500310001, extendPacket6 0x2b002b00090009, extendPacket6 0x2d002d50050055⟩,
      ⟨extendPacket6 0xa000a0017001e, extendPacket6 0x2c002c001f0016, extendPacket6 0x6600660303208a⟩,
      ⟨extendPacket6 0x1b001b000d0006, extendPacket6 0x2d002d002b001a, extendPacket6 0x48034803120c001e⟩], [
      ⟨0, 1, extendPacket6 0x408b408b225d0000⟩,
      ⟨0, 2, extendPacket6 0x40174017473f20e1⟩,
      ⟨0, 3, extendPacket6 0xabc0abc00000055⟩,
      ⟨0, 4, extendPacket6 0x62b0000⟩,
      ⟨0, 5, extendPacket6 0x234023422080000⟩,
      ⟨1, 2, extendPacket6 0x44082383⟩,
      ⟨1, 3, extendPacket6 0xa750a75145f019f⟩,
      ⟨1, 4, extendPacket6 0x7a0⟩,
      ⟨1, 5, extendPacket6 0x234023422080000⟩,
      ⟨2, 3, extendPacket6 0xa750a75450a0000⟩,
      ⟨2, 4, extendPacket6 0x10225a8⟩,
      ⟨2, 5, extendPacket6 0x234023400000000⟩,
      ⟨3, 4, extendPacket6 0x19f⟩,
      ⟨3, 5, extendPacket6 0x10140000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4000400070008, extendPacket6 0x32003200070004, extendPacket6 0x1818181803031e00⟩,
      ⟨extendPacket6 0x15001500090016, extendPacket6 0x33003300190012, extendPacket6 0x909090902851e00⟩,
      ⟨extendPacket6 0x1a001a000e0008, extendPacket6 0x340034001e0004, extendPacket6 0x1122112201860000⟩,
      ⟨extendPacket6 0xb000b00070008, extendPacket6 0x35003500070004, extendPacket6 0x33003300000000⟩], [
      ⟨0, 1, extendPacket6 0x11df11df06e30508⟩,
      ⟨0, 2, extendPacket6 0x1143114303ff140a⟩,
      ⟨0, 3, extendPacket6 0xa200a2002350000⟩,
      ⟨0, 4, extendPacket6 0x9c009c062b1102⟩,
      ⟨0, 5, extendPacket6 0x234023400000000⟩,
      ⟨1, 2, extendPacket6 0x1801⟩,
      ⟨1, 3, extendPacket6 0x550000⟩,
      ⟨1, 4, extendPacket6 0x550055000007a0⟩,
      ⟨2, 3, extendPacket6 0x1570000⟩,
      ⟨2, 4, extendPacket6 0x55005501020a20⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11001100190007, extendPacket6 0x1000100010013, extendPacket6 0x414141412a80004b⟩,
      ⟨extendPacket6 0x1e001e003c000f, extendPacket6 0x6000600220017, extendPacket6 0x410a410a02a8004b⟩,
      ⟨extendPacket6 0xf000f00140007, extendPacket6 0x70007002a0013, extendPacket6 0x4b004b28280000⟩], [
      ⟨0, 1, extendPacket6 0x445d445d08400000⟩,
      ⟨0, 2, extendPacket6 0x450b450b00000041⟩,
      ⟨0, 3, extendPacket6 0x2a800000⟩,
      ⟨0, 5, extendPacket6 0x8400000⟩,
      ⟨1, 2, extendPacket6 0x580058000000323⟩,
      ⟨1, 3, extendPacket6 0xc80000⟩,
      ⟨1, 4, extendPacket6 0x7a0⟩,
      ⟨1, 5, extendPacket6 0x22950000⟩,
      ⟨2, 3, extendPacket6 0xc900c900000000⟩,
      ⟨2, 4, extendPacket6 0x508⟩,
      ⟨3, 5, extendPacket6 0x2600000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x10001000a0017, extendPacket6 0x190019002c001b, extendPacket6 0x5500551122004b⟩,
      ⟨extendPacket6 0xe000e0013001f, extendPacket6 0x1e001e002d001f, extendPacket6 0x1e001e1122004b⟩,
      ⟨extendPacket6 0x1f001f000a0017, extendPacket6 0x1f001f002c001b, extendPacket6 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket6 0x549054926160000⟩,
      ⟨0, 2, extendPacket6 0x41f041f01020041⟩,
      ⟨0, 3, extendPacket6 0x9c009c140a0000⟩,
      ⟨0, 4, extendPacket6 0x9c009c00000000⟩,
      ⟨0, 5, extendPacket6 0x20a00000⟩,
      ⟨1, 2, extendPacket6 0x580058000000323⟩,
      ⟨1, 3, extendPacket6 0x55005500000000⟩,
      ⟨1, 4, extendPacket6 0x550055000007a0⟩,
      ⟨1, 5, extendPacket6 0x22950000⟩,
      ⟨2, 3, extendPacket6 0x9c009c00000000⟩,
      ⟨2, 4, extendPacket6 0x55005500000508⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 558 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 558 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 558 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558
