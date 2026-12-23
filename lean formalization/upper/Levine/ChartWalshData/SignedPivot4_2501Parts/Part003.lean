import Levine.ChartWalshData.SignedPivot4_2501Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501


namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2501 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501


namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2501 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xd800d8003600ff00ea00e200d900eb], 7, ![
    ⟨extendPacket0 0xd900d900b1001100110011008a00d9, extendPacket0 0xc100c17c2155415541554130c200c1⟩,
    ⟨extendPacket0 0x8a008a00e20042005c00a40094005c, extendPacket0 0x30c230c24c22654204c85118514804c8⟩,
    ⟨extendPacket0 0x94009400c8005c004200c800110042, extendPacket0 0x51485148558004c86542558055416542⟩,
    ⟨extendPacket0 0x200020008000e800e80010002000e8, extendPacket0 0x440044292455c455c40014004455c4⟩,
    ⟨extendPacket0 0xf800f80030003000f8004200f800f8, extendPacket0 0x55d055d00050005055d0654255d055d0⟩,
    ⟨extendPacket0 0x680068009400a000a000a0006800a0, extendPacket0 0x7ce07ce051482960296029607ce02960⟩,
    ⟨extendPacket0 0xc000c000c000c000c000c000c000c0, extendPacket0 0x2a002a002a002a002a002a002a002a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x53005300c80011005c0001008a005c, extendPacket0 0x30003000400010002000900010002, extendPacket0 0x300330035500414104c8141410c204c8⟩,
      ⟨extendPacket0 0x1e001e00c90021000f003f001e003f, extendPacket0 0x60006001d00110007001700030017, extendPacket0 0x208a208a00551111004b048361800483⟩,
      ⟨extendPacket0 0x3e003e005c00c90001003e001100c9, extendPacket0 0xe000e002400190019001e00040019, extendPacket0 0x186018604c800555500018641410055⟩,
      ⟨extendPacket0 0x210021000f000a001a0004000f000e, extendPacket0 0x1100110027002a003400220007001e, extendPacket0 0x1111111130031806198018183003001e⟩,
      ⟨extendPacket0 0x10001003e001b000b0015008a005c, extendPacket0 0x190019002e002b0035002300010002, extendPacket0 0x550055018648034803090900000000⟩,
      ⟨extendPacket0 0x1f001f00240011005c0001008a005c, extendPacket0 0x1f001f003800010002000900010002, extendPacket0 0x4b004b601800000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3218321832ab400705cb10ea50020461⟩,
      ⟨0, 2, extendPacket0 0x10891089722001d473680483337f01ab⟩,
      ⟨0, 3, extendPacket0 0xcc00cc6325508e552a15de0000007f⟩,
      ⟨0, 4, extendPacket0 0x167016762f1112204833783000001d4⟩,
      ⟨0, 5, extendPacket0 0x45a35a5d7d57388b00000000⟩,
      ⟨1, 2, extendPacket0 0x22222222018c0000007f0534451104fc⟩,
      ⟨1, 3, extendPacket0 0x1045104500271005000001b70000007f⟩,
      ⟨1, 4, extendPacket0 0x112211220000000000e310950483041e⟩,
      ⟨1, 5, extendPacket0 0x1d401d400000000⟩,
      ⟨2, 3, extendPacket0 0x115d115d01ab0000000001b70000007f⟩,
      ⟨2, 4, extendPacket0 0x1ab01ab0058000000e300000000009d⟩,
      ⟨2, 5, extendPacket0 0x115d01d4041f000000000000⟩,
      ⟨3, 4, extendPacket0 0x7f007f0027007f0000007f00000000⟩,
      ⟨3, 5, extendPacket0 0x7f008c0000000000000000⟩,
      ⟨4, 5, extendPacket0 0x5800000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8a008a00e2005c0011001100e20021, extendPacket0 0x20002000200040001000100210011, extendPacket0 0x10c210c2442204c81441414144225500⟩,
      ⟨extendPacket0 0x1a001a0080000f00e200530004003b, extendPacket0 0x320032000800070024001100320025, extendPacket0 0x19801980092410c24422300360184c80⟩,
      ⟨extendPacket0 0x3a003a003100e2000a008a000b000a, extendPacket0 0x3a003a00090022002c00140035002c, extendPacket0 0x186018605054422186010c2003301e0⟩,
      ⟨extendPacket0 0x190019001b0024001b002e00150004, extendPacket0 0x410041000f003c002d001600360032, extendPacket0 0x2a802a80480378004803618024091860⟩,
      ⟨extendPacket0 0xe000e000e200350011001100e20021, extendPacket0 0x4800480002003d0001000100210011, extendPacket0 0x22442244000028280000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x32d432d40a07662a01d445c040f40000⟩,
      ⟨0, 2, extendPacket0 0x10f610f64e0f45dc36575002261301d4⟩,
      ⟨0, 3, extendPacket0 0x4584500250e10000000011c0⟩,
      ⟨0, 4, extendPacket0 0x552a00007243007f0000⟩,
      ⟨0, 5, extendPacket0 0x1e2a3817000000000b16⟩,
      ⟨0, 6, extendPacket0 0xaec0aec000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x50f012701d40483007f05b5⟩,
      ⟨1, 3, extendPacket0 0x3267326701ab10890000000000001122⟩,
      ⟨1, 4, extendPacket0 0x140a140a000000000000224144770461⟩,
      ⟨1, 5, extendPacket0 0x365736570000007f0483000001d40a20⟩,
      ⟨1, 6, extendPacket0 0x287d287d000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x112211220000015800e3000000000149⟩,
      ⟨2, 4, extendPacket0 0x40f0000336304fc4120⟩,
      ⟨2, 5, extendPacket0 0x1d401d4000001ab0000000000b24f61⟩,
      ⟨3, 4, extendPacket0 0xcc00cc000000000000000000000000⟩,
      ⟨3, 5, extendPacket0 0xa5f0a5f000000f300e300000000106b⟩,
      ⟨3, 6, extendPacket0 0xa5f0a5f000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0xb470b47000001270000000001660a20⟩,
      ⟨5, 6, extendPacket0 0x28022802000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3f003f005300530053002f00c9001e, extendPacket0 0x170017000300030005001f001c0006, extendPacket0 0x24092409300330033003048300556180⟩,
      ⟨extendPacket0 0xe200e2001a001e001e00e2001a0031, extendPacket0 0x220022001600060006003000310009, extendPacket0 0x4422442211226180410a442201e05500⟩,
      ⟨extendPacket0 0x3b003b0025003a0004002a003a002f, extendPacket0 0x2300230021003a003200340039000f, extendPacket0 0x4803480309091980780008a201863480⟩,
      ⟨extendPacket0 0x2500250014002b0015003b002b001e, extendPacket0 0x2500250028003b00330035003d0006, extendPacket0 0x28282828282848030909480300330000⟩], [
      ⟨0, 1, extendPacket0 0x103a103a32ab00001089006301d40000⟩,
      ⟨0, 2, extendPacket0 0x50b150b1112240f4731745c0007f63e0⟩,
      ⟨0, 3, extendPacket0 0x2d2a51a90000054b00cd00e2⟩,
      ⟨0, 4, extendPacket0 0x44f044f140a540d51a9000001190000⟩,
      ⟨0, 5, extendPacket0 0x7f007f23897d575b150b8b00000000⟩,
      ⟨1, 2, extendPacket0 0x1180118112222d122be048300004495⟩,
      ⟨1, 3, extendPacket0 0xf30000000000001122⟩,
      ⟨1, 4, extendPacket0 0x23452345002701270148006300000000⟩,
      ⟨1, 5, extendPacket0 0x287d287d0000040f0148000001d40000⟩,
      ⟨2, 3, extendPacket0 0x52800f3000001ab01667369⟩,
      ⟨2, 4, extendPacket0 0x44f044f050f048322c1006300000000⟩,
      ⟨2, 5, extendPacket0 0xaec0aec000001d4225d01ab007f0000⟩,
      ⟨3, 4, extendPacket0 0x6300000000⟩,
      ⟨3, 5, extendPacket0 0x1ab000000000000007f0000⟩,
      ⟨4, 5, extendPacket0 0x44f044f000000000000048301190000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b001b002a001400140014003e0025, extendPacket0 0x2b002b0006002c002a002a000b0023, extendPacket0 0xc210c21112228282828282861802828⟩,
      ⟨extendPacket0 0x50005000100050005000500310014, extendPacket0 0x2d002d0019002d002b002b000c002a, extendPacket0 0xc210c21111128282828282855002828⟩,
      ⟨extendPacket0 0x1b001b002b001400140014002f0025, extendPacket0 0x2b002b001f002c002a002a000f0023, extendPacket0 0x3300000000000034800000⟩], [
      ⟨0, 1, extendPacket0 0x1045104500273258014801c850b0041e⟩,
      ⟨0, 2, extendPacket0 0x10451045002701580000000027b8263c⟩,
      ⟨0, 3, extendPacket0 0x140a00000000000000000000⟩,
      ⟨0, 4, extendPacket0 0x140a00000000330000000000⟩,
      ⟨0, 5, extendPacket0 0x15860a202c620a2000000a20⟩,
      ⟨1, 2, extendPacket0 0x1d401d4110501d400000000412001d4⟩,
      ⟨1, 3, extendPacket0 0x1ab10890000000000000149⟩,
      ⟨1, 4, extendPacket0 0x5280528007f00000000114104830000⟩,
      ⟨1, 5, extendPacket0 0xa200a2001d400000557000000000000⟩,
      ⟨2, 3, extendPacket0 0x528000000000000000022c0⟩,
      ⟨2, 4, extendPacket0 0x4830483055700000000000000000000⟩,
      ⟨2, 5, extendPacket0 0xa200a20145200000000000000000000⟩,
      ⟨3, 5, extendPacket0 0xa20⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501


namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2501 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2501 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501
