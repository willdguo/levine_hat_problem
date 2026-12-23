import Levine.ChartWalshData.SignedPivot4_399Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 399 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 399 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 399 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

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

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x63006300630052009e0055007e0034], 7, ![
    ⟨extendPacket3 0x3100310031007100f100d200f90071, extendPacket3 0x5561556155615421422171223da15421⟩,
    ⟨extendPacket3 0x6400640064002400520031005a00f2, extendPacket3 0x79087908790878486722556118a27112⟩,
    ⟨extendPacket3 0x8800880088008800e4008800ec0088, extendPacket3 0x69806980698069806f08698010886980⟩,
    ⟨extendPacket3 0x100010001000920090005000980030, extendPacket3 0x40004000470621604014469840034⟩,
    ⟨extendPacket3 0xd200d200d200200020002000a80064, extendPacket3 0x71227122712200300030003069b07908⟩,
    ⟨extendPacket3 0x600060006000500040006400c80040, extendPacket3 0x1700170017001440140790868c00140⟩,
    ⟨extendPacket3 0x800080008000800088008000800080, extendPacket3 0x16001600160016006980160016001600⟩], [
    ⟨16, [
      ⟨extendPacket3 0x310031003100e300150031005a0088, extendPacket3 0x10001000100090005000200020004, extendPacket3 0x41414141414124422409414108a26180⟩,
      ⟨extendPacket3 0x8800880088003e004700e30015003b, extendPacket3 0x400040004000e000700030005000f, extendPacket3 0x61806180618061800a0a24420c214c80⟩,
      ⟨extendPacket3 0x4500450045004f00330088004f0015, extendPacket3 0xb000b000b000f000b000400070011, extendPacket3 0xc210c210c2134803003618004832d00⟩,
      ⟨extendPacket3 0xe300e300e300040026003b005a0088, extendPacket3 0x11001100110012000e000f00020004, extendPacket3 0x24422442244278001e00048300000000⟩,
      ⟨extendPacket3 0x5a005a005a003a00150031005a0088, extendPacket3 0x1400140014001c0005000200020004, extendPacket3 0x8a208a208a209420000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x601060106010632060160010faf3480⟩,
      ⟨0, 2, extendPacket3 0x48304830483054b20a87618e0942468a⟩,
      ⟨0, 3, extendPacket3 0x7a907a907a952ce120b01ca1238468a⟩,
      ⟨0, 4, extendPacket3 0x277227722772528000000000000015c0⟩,
      ⟨1, 2, extendPacket3 0x2802280228020942208a07cb00336889⟩,
      ⟨1, 3, extendPacket3 0x913091309132831268b060101f90000⟩,
      ⟨1, 4, extendPacket3 0x28312831283128020000000000003281⟩,
      ⟨2, 3, extendPacket3 0x331a8301ca13c10888⟩,
      ⟨2, 4, extendPacket3 0x19b019b019b090c0000000000000942⟩,
      ⟨3, 4, extendPacket3 0x4e0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3e003e003e00240035005a003b001e, extendPacket3 0x1600160016000200150005000b0016, extendPacket3 0x208a208a208a7800240908a20483208a⟩,
      ⟨extendPacket3 0xf000f000f00880041000a00510025, extendPacket3 0x170017001700040019000d00110019, extendPacket3 0x483048304836180141419804411210c⟩,
      ⟨extendPacket3 0x5100510051001a00130011001e002e, extendPacket3 0x2100210021000c001b00120016001e, extendPacket3 0x44114411441119803003111140920186⟩,
      ⟨extendPacket3 0x40004000400240006004b003b001e, extendPacket3 0x22002200220002001e0017000b0016, extendPacket3 0x6018601860180000001e003300000000⟩], [
      ⟨0, 1, extendPacket3 0x663366336633483005f732f7072761f8⟩,
      ⟨0, 2, extendPacket3 0x1591159115915a0801f912380000534a⟩,
      ⟨0, 3, extendPacket3 0x43d13c114390016⟩,
      ⟨0, 4, extendPacket3 0x268b268b268b0000023c13b746b901ca⟩,
      ⟨0, 5, extendPacket3 0x15911591159100000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x331a331a331a2802268b210500336955⟩,
      ⟨1, 3, extendPacket3 0x1ab036bc0000417220af⟩,
      ⟨1, 4, extendPacket3 0x20b920b920b90000023c000000330888⟩,
      ⟨1, 5, extendPacket3 0x331a331a331a00000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x184020f0888528001dc⟩,
      ⟨2, 4, extendPacket3 0x3300330033120b⟩,
      ⟨3, 4, extendPacket3 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2e002e002e00510012001b002e000b, extendPacket3 0x1e001e001e00110022001f000e0007, extendPacket3 0x208a208a208a44114242048301864411⟩,
      ⟨extendPacket3 0x1f001f001f004b0007000f000b0041, extendPacket3 0x1f001f001f001d0027002700130009, extendPacket3 0x4830483048304830a0a048304834411⟩,
      ⟨extendPacket3 0x3500350035001e0034001b0025000b, extendPacket3 0x2300230023001e002c001f001d0007, extendPacket3 0x24092409240940924848000005050000⟩], [
      ⟨0, 1, extendPacket3 0x1a801a801a808c6434e214007274765⟩,
      ⟨0, 2, extendPacket3 0x1591159115911cb149fa1b0c0727554b⟩,
      ⟨0, 3, extendPacket3 0x6010601060146f740b801ca14d55481⟩,
      ⟨0, 4, extendPacket3 0x268b268b268b12380000018f01260000⟩,
      ⟨0, 5, extendPacket3 0x601060106010000023c090700000000⟩,
      ⟨1, 2, extendPacket3 0x331a331a331a52800b7e21400033121d⟩,
      ⟨1, 3, extendPacket3 0x208a208a208a003301f9060101261238⟩,
      ⟨1, 4, extendPacket3 0x20b920b920b912760000060101260000⟩,
      ⟨1, 5, extendPacket3 0x208a208a208a000001f9060100000000⟩,
      ⟨2, 3, extendPacket3 0x88801ca13c10000⟩,
      ⟨2, 4, extendPacket3 0x330000018f00000000⟩,
      ⟨2, 5, extendPacket3 0x3c5138400000000⟩,
      ⟨3, 4, extendPacket3 0x7d0000000000ec0000⟩,
      ⟨3, 5, extendPacket3 0x1ca000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399
