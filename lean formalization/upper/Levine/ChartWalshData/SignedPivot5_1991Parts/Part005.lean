import Levine.ChartWalshData.SignedPivot5_1991Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1991 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1991


namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1991 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x4100410041004101120041006300f1, 0x11201120112011201d400b6011400a6, 0x1f801f801f801f801b900ea00c8004a], 6, ![
    ⟨extendPacket0 0xa400a400a400a401d1011a01b9009a, extendPacket0 0x60086008600860080a415fc2748101c2⟩,
    ⟨extendPacket0 0x9200920092009200920198019801b1, extendPacket0 0x7e427e427e427e427e42218421840b01⟩,
    ⟨extendPacket0 0x280028002800280028012c013201f8, extendPacket0 0x7fd07fd07fd07fd07fd04188201220c4⟩,
    ⟨extendPacket0 0x1d101d101d101d100a401d1006800cc, extendPacket0 0xa410a410a410a4160080a417ec01ec8⟩,
    ⟨extendPacket0 0x8800880088008800e001a0008801a0, extendPacket0 0x67a067a067a067a019605e5067a05e50⟩,
    ⟨extendPacket0 0x19801980198019801f00100016c0100, extendPacket0 0x21842184218421845f44462040984620⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d101d101d101d100e0004901310049, extendPacket0 0x80008000800080010000a00110006, extendPacket0 0xa410a410a410a4118602805122120c1⟩,
      ⟨extendPacket0 0x1e701e701e701e7004401e7002201e7, extendPacket0 0xb000b000b000b0018000d0016000b, extendPacket0 0x140a140a140a140a2828140a6600140a⟩,
      ⟨extendPacket0 0x13c013c013c013c0021000e006b001f, extendPacket0 0x2100210021002100210017001d000f, extendPacket0 0x408c408c408c408c5500619e003334cb⟩,
      ⟨extendPacket0 0x18601860186018601c6007100f40049, extendPacket0 0x27002700270027002a001800220006, extendPacket0 0x1e001e001e001e410a441160180000⟩,
      ⟨extendPacket0 0x490049004900490017001a01e70049, extendPacket0 0x28002800280028002b002100250006, extendPacket0 0x2a802a802a802a80004b1980140a0000⟩,
      ⟨extendPacket0 0x610061006100610065004901310049, extendPacket0 0x2c002c002c002c0039000a00110006, extendPacket0 0x50055005500550052409000000000000⟩,
      ⟨extendPacket0 0xf300f300f300f300e0004901310049, extendPacket0 0x2e002e002e002e0010000a00110006, extendPacket0 0x550055005500550000000000000000⟩,
      ⟨extendPacket0 0x6500650065006500e0004901310049, extendPacket0 0x390039003900390010000a00110006, extendPacket0 0x24092409240924090000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x10411041104110417453299705a80239⟩,
      ⟨0, 2, extendPacket0 0x403a403a403a403a052215a07055205a⟩,
      ⟨0, 3, extendPacket0 0x6057605760576057084058e6028d03b4⟩,
      ⟨0, 4, extendPacket0 0x208a208a208a208a021745db750a0000⟩,
      ⟨0, 5, extendPacket0 0x403a403a403a403a00001981742e0000⟩,
      ⟨1, 2, extendPacket0 0x30cb30cb30cb30cb0000603e00000000⟩,
      ⟨1, 3, extendPacket0 0x263f263f263f263f0461205703a90103⟩,
      ⟨1, 4, extendPacket0 0x6010601060106011640205700000000⟩,
      ⟨1, 5, extendPacket0 0x7ee37ee37ee37ee371710000001a0000⟩,
      ⟨2, 3, extendPacket0 0x4320432043204320143008e0297347a⟩,
      ⟨2, 4, extendPacket0 0x403a00f70000⟩,
      ⟨2, 5, extendPacket0 0x206d206d206d206d00000000001a0000⟩,
      ⟨3, 4, extendPacket0 0x2870287028702870077005301240000⟩,
      ⟨3, 5, extendPacket0 0x530053005300534069000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28002800280028002801d100210011, extendPacket0 0x40004000400040004000800030012, extendPacket0 0x528052805280528052800a4150054141⟩,
      ⟨extendPacket0 0x1e001e001e001e01e700fd00aa0047, extendPacket0 0x7000700070007000b000c0006001b, extendPacket0 0x4092409240924092140a42090186004b⟩,
      ⟨extendPacket0 0x2c002c002c002c001e00f30068000e, extendPacket0 0x11001100110011000e001b0008001d, extendPacket0 0x2a802a802a802a8409228055280410a⟩,
      ⟨extendPacket0 0x1a001a001a001a006c004700030011, extendPacket0 0x12001200120012001c001d00150012, extendPacket0 0x10c210c210c210c20618004b03030000⟩,
      ⟨extendPacket0 0x40004000400040028002200210011, extendPacket0 0x150015001500150004003300030012, extendPacket0 0x780078007800780000600600000000⟩], [
      ⟨0, 1, extendPacket0 0x6237623762376237343a487a11650103⟩,
      ⟨0, 2, extendPacket0 0x206d206d206d206d0000403a20670103⟩,
      ⟨0, 3, extendPacket0 0x227a403a50280000⟩,
      ⟨0, 4, extendPacket0 0x840220740e0⟩,
      ⟨0, 5, extendPacket0 0x8e00000000⟩,
      ⟨1, 2, extendPacket0 0x307f307f307f307f359e000000f70000⟩,
      ⟨1, 3, extendPacket0 0x302c20570000015d⟩,
      ⟨1, 4, extendPacket0 0x1012101210121012240c000001c9406e⟩,
      ⟨1, 5, extendPacket0 0x6130200440730000⟩,
      ⟨2, 3, extendPacket0 0x208a0000028d0239⟩,
      ⟨2, 4, extendPacket0 0x23302330233023302174069208a4209⟩,
      ⟨2, 5, extendPacket0 0x428700000000⟩,
      ⟨3, 4, extendPacket0 0x201a0000028d40e0⟩,
      ⟨3, 5, extendPacket0 0x6073000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1991


namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1991 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1991 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1991


namespace Levine.ChartWalshPrice.SignedPivot5_1991

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1991 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1991
