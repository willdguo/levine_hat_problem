import Levine.ChartWalshData.SignedPivot3_1373Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 7 2 [0x5c005c007d0079], 6, ![
    ⟨extendPacket6 0x19001900520052, extendPacket6 0x2a812a8122022202⟩,
    ⟨extendPacket6 0x5200520011004c, extendPacket6 0x22022202550143c8⟩,
    ⟨extendPacket6 0x44004400440011, extendPacket6 0x3c483c483c485501⟩,
    ⟨extendPacket6 0x68006800600060, extendPacket6 0x3a843a8445044504⟩,
    ⟨extendPacket6 0x38003800300030, extendPacket6 0x7ee07ee001600160⟩,
    ⟨extendPacket6 0x70007000780078, extendPacket6 0x455045503ad03ad0⟩], [
    ⟨16, [
      ⟨extendPacket6 0x1900190005000f, extendPacket6 0x10001001e0007, extendPacket6 0x2a802a800505004b⟩,
      ⟨extendPacket6 0xf000f003c0006, extendPacket6 0x700070024002b, extendPacket6 0x304830480618001e⟩,
      ⟨extendPacket6 0x3a003a00090009, extendPacket6 0xa000a002a002c, extendPacket6 0x1806180602850055⟩,
      ⟨extendPacket6 0x7c007c000e000f, extendPacket6 0x140014002d0007, extendPacket6 0x2a802a801980000⟩,
      ⟨extendPacket6 0x200020005000f, extendPacket6 0x1a001a001e0007, extendPacket6 0x66006600000000⟩], [
      ⟨0, 1, extendPacket6 0x2208220827202270⟩,
      ⟨0, 2, extendPacket6 0x325c325c040d0337⟩,
      ⟨0, 3, extendPacket6 0x888088822080337⟩,
      ⟨0, 5, extendPacket6 0x90021a⟩,
      ⟨1, 2, extendPacket6 0x82d082d2147034f⟩,
      ⟨1, 3, extendPacket6 0x528034f⟩,
      ⟨1, 4, extendPacket6 0x2270227040d0000⟩,
      ⟨1, 5, extendPacket6 0x4e5235d⟩,
      ⟨2, 3, extendPacket6 0x10f110f1213f012d⟩,
      ⟨2, 4, extendPacket6 0x78007800000000⟩,
      ⟨2, 5, extendPacket6 0x2820155⟩,
      ⟨3, 4, extendPacket6 0xa500a5015d0000⟩,
      ⟨3, 5, extendPacket6 0x15d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x50005000070002, extendPacket6 0x18001800070019, extendPacket6 0x4444444442426060⟩,
      ⟨extendPacket6 0x70007000500004, extendPacket6 0x20002000180032, extendPacket6 0x550055044446060⟩,
      ⟨extendPacket6 0xe000e00020002, extendPacket6 0x2e002e00190019, extendPacket6 0x4114411406060000⟩], [
      ⟨0, 1, extendPacket6 0x888088843326205⟩,
      ⟨0, 2, extendPacket6 0x6670000⟩,
      ⟨0, 3, extendPacket6 0x888088803372208⟩,
      ⟨0, 4, extendPacket6 0x888088802120078⟩,
      ⟨0, 5, extendPacket6 0x888088800002208⟩,
      ⟨1, 2, extendPacket6 0x855085544701414⟩,
      ⟨1, 3, extendPacket6 0xa500a544084612⟩,
      ⟨1, 4, extendPacket6 0x40484048440800e0⟩,
      ⟨1, 5, extendPacket6 0x110011000005206⟩,
      ⟨2, 3, extendPacket6 0xc150c1505500000⟩,
      ⟨2, 4, extendPacket6 0xc150c1505500000⟩,
      ⟨2, 5, extendPacket6 0x4d354d3500000000⟩,
      ⟨3, 4, extendPacket6 0xdd00dd00000078⟩,
      ⟨3, 5, extendPacket6 0x1b501b500000000⟩,
      ⟨4, 5, extendPacket6 0x40484048000000e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xd000d000b000d, extendPacket6 0x1d001d0033001e, extendPacket6 0x5005500504b040a1⟩,
      ⟨extendPacket6 0x10001000c000b, extendPacket6 0x29002900340035, extendPacket6 0x5005500504b040a1⟩], [
      ⟨0, 1, extendPacket6 0x41c0⟩,
      ⟨0, 2, extendPacket6 0x85508550475012d⟩,
      ⟨0, 3, extendPacket6 0x888088800000000⟩,
      ⟨0, 4, extendPacket6 0xdd00dd00780078⟩,
      ⟨0, 5, extendPacket6 0xa500a500900000⟩,
      ⟨1, 2, extendPacket6 0x5500405⟩,
      ⟨1, 3, extendPacket6 0x4490⟩,
      ⟨1, 4, extendPacket6 0x7800e0⟩,
      ⟨1, 5, extendPacket6 0x9041c0⟩,
      ⟨2, 3, extendPacket6 0x855085500001011⟩,
      ⟨2, 4, extendPacket6 0x1054105401250000⟩,
      ⟨2, 5, extendPacket6 0x506450640090012d⟩,
      ⟨3, 4, extendPacket6 0xdd00dd00000078⟩,
      ⟨3, 5, extendPacket6 0xa500a500001069⟩,
      ⟨4, 5, extendPacket6 0x40484048000000e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x51005100430011, extendPacket6 0x31003100030004, extendPacket6 0x1111111133005500⟩,
      ⟨extendPacket6 0x300030044007c, extendPacket6 0x33003300040012, extendPacket6 0x3030303304802a8⟩,
      ⟨extendPacket6 0xc000c0016001e, extendPacket6 0x34003400050003, extendPacket6 0x61806181e006180⟩,
      ⟨extendPacket6 0x16001600550043, extendPacket6 0x6000600060005, extendPacket6 0x140a140a09093300⟩,
      ⟨extendPacket6 0x5100510021001c, extendPacket6 0x3100310012001a, extendPacket6 0x14410528⟩], [
      ⟨0, 1, extendPacket6 0x202f202f272063b0⟩,
      ⟨0, 2, extendPacket6 0x3ad43ad42a103334⟩,
      ⟨0, 4, extendPacket6 0xa0a0a0a00000000⟩,
      ⟨0, 5, extendPacket6 0xa720a7200000000⟩,
      ⟨1, 2, extendPacket6 0x343b343b0c6d4470⟩,
      ⟨1, 3, extendPacket6 0x78⟩,
      ⟨1, 4, extendPacket6 0x25f025f10190282⟩,
      ⟨1, 5, extendPacket6 0x34f034f00000000⟩,
      ⟨2, 3, extendPacket6 0x528⟩,
      ⟨2, 4, extendPacket6 0x1c9c1c9c05500550⟩,
      ⟨2, 5, extendPacket6 0x1c391c3900000000⟩,
      ⟨3, 4, extendPacket6 0x78⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x4400440011004c, extendPacket6 0x4000400020002, extendPacket6 0x3048304855000348⟩,
      ⟨extendPacket6 0x5d005d0032005d, extendPacket6 0x5000500090006, extendPacket6 0x14411441660004c8⟩,
      ⟨extendPacket6 0x35003500240032, extendPacket6 0xd000d000c0009, extendPacket6 0x2409240930480606⟩,
      ⟨extendPacket6 0x4400440076003d, extendPacket6 0x40004000d000e, extendPacket6 0x410a0285⟩,
      ⟨extendPacket6 0x44004400730013, extendPacket6 0x400040013001d, extendPacket6 0x42420303⟩], [
      ⟨0, 1, extendPacket6 0x43320000⟩,
      ⟨0, 2, extendPacket6 0x780078246f061f⟩,
      ⟨0, 3, extendPacket6 0x300330030212012d⟩,
      ⟨0, 4, extendPacket6 0x212021a⟩,
      ⟨1, 2, extendPacket6 0x5064061f⟩,
      ⟨1, 3, extendPacket6 0x52803d7⟩,
      ⟨1, 4, extendPacket6 0x44080000⟩,
      ⟨2, 3, extendPacket6 0x438043810611414⟩,
      ⟨2, 4, extendPacket6 0x5500155⟩,
      ⟨3, 5, extendPacket6 0x1069⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x6800680023002c, extendPacket6 0x80008000b000a, extendPacket6 0x2a802a80300304c8⟩,
      ⟨extendPacket6 0x7e007e00350062, extendPacket6 0xe000e000e0011, extendPacket6 0x208a208a28052222⟩,
      ⟨extendPacket6 0x67006700670073, extendPacket6 0xf000f000f0015, extendPacket6 0xa0a0a0a0a0a4422⟩,
      ⟨extendPacket6 0x68006800460078, extendPacket6 0x80008001d0020, extendPacket6 0x120c02d0⟩,
      ⟨extendPacket6 0x68006800230034, extendPacket6 0x80008000b0022, extendPacket6 0x6018⟩], [
      ⟨0, 1, extendPacket6 0x2820282232d4120⟩,
      ⟨0, 2, extendPacket6 0x888088828020732⟩,
      ⟨0, 3, extendPacket6 0x1250000⟩,
      ⟨0, 4, extendPacket6 0x22082208⟩,
      ⟨0, 5, extendPacket6 0x2208⟩,
      ⟨1, 2, extendPacket6 0x2a252a25307b4342⟩,
      ⟨1, 3, extendPacket6 0x113c05c8⟩,
      ⟨1, 4, extendPacket6 0x11440000⟩,
      ⟨1, 5, extendPacket6 0x60ff⟩,
      ⟨2, 3, extendPacket6 0x10610528⟩,
      ⟨2, 4, extendPacket6 0x201a4470⟩,
      ⟨3, 4, extendPacket6 0x15d0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 1373 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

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

end Levine.ChartWalshPrice.SignedPivot3_1373
