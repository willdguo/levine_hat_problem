import Levine.ChartWalshData.SignedPivot3_173Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x180018001800180011001b00190017], 6, ![
    ⟨extendPacket2 0x3900390039003900420031005a0031, extendPacket2 0x2b812b812b812b817606540109825401⟩,
    ⟨extendPacket2 0x5a005a005a005a0064006400640052, extendPacket2 0x9820982098209826948694869487602⟩,
    ⟨extendPacket2 0x640064006400640008005200310008, extendPacket2 0x69486948694869487f80760254017f80⟩,
    ⟨extendPacket2 0x180018001800180031001800180074, extendPacket2 0x7f847f847f847f8454017f847f84694c⟩,
    ⟨extendPacket2 0x200020002000200020002000200020, extendPacket2 0x1500150015001500150015001500150⟩,
    ⟨extendPacket2 0x400040004000400040004000400040, extendPacket2 0x10601060106010601060106010601060⟩], [
    ⟨16, [
      ⟨extendPacket2 0x210021002100210044004a0044001f, extendPacket2 0x90009000900090012000c0012000f, extendPacket2 0x50055005500550056018018660182409⟩,
      ⟨extendPacket2 0x1f001f001f001f000e0011001e0019, extendPacket2 0xf000f000f000f0017001100130015, extendPacket2 0x140a140a140a140a001e4411410a2211⟩,
      ⟨extendPacket2 0x190019001900190011000900090006, extendPacket2 0x1100110011001100180019001c001a, extendPacket2 0x22112211221122114411209428500618⟩,
      ⟨extendPacket2 0x4400440044004400190015001a001f, extendPacket2 0x14001400140014001c00230021000f, extendPacket2 0x60186018601860182211212109420000⟩,
      ⟨extendPacket2 0x6000600060006000200120044001f, extendPacket2 0x1e001e001e001e002100240012000f, extendPacket2 0x6060606060606060606442200000000⟩], [
      ⟨0, 1, extendPacket2 0x31a031a031a031a067f1143408b0601⟩,
      ⟨0, 2, extendPacket2 0x22082208220822080607000009100000⟩,
      ⟨0, 3, extendPacket2 0x460d460d460d460d2208448c091004fb⟩,
      ⟨0, 4, extendPacket2 0x997099709970997067f0407016604f7⟩,
      ⟨0, 5, extendPacket2 0x6074077080e0000⟩,
      ⟨1, 2, extendPacket2 0x1980198019801982208427135320601⟩,
      ⟨1, 3, extendPacket2 0x10241024102410244590636325912471⟩,
      ⟨1, 4, extendPacket2 0x870087008700870000600108762270⟩,
      ⟨1, 5, extendPacket2 0x313511430000⟩,
      ⟨2, 3, extendPacket2 0x50af50af50af50af051b059f0000031a⟩,
      ⟨2, 4, extendPacket2 0x491c491c491c491c0000000000780316⟩,
      ⟨2, 5, extendPacket2 0x47f00000000⟩,
      ⟨3, 4, extendPacket2 0x404040404040404000000fc00780198⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e001e001e001e004a000d00170011, extendPacket2 0x160016001600160005002b000f0011, extendPacket2 0x410a410a410a410a018602a842090550⟩,
      ⟨extendPacket2 0x1000100010001000a00030011000e, extendPacket2 0x19001900190019002500350014001e, extendPacket2 0x5050505050505051806003344112112⟩,
      ⟨extendPacket2 0x1d001d001d001d0015001c00060012, extendPacket2 0x25002500250025002a003a001b0022, extendPacket2 0x42094209420942090909061806182442⟩,
      ⟨extendPacket2 0x2000200020002001d001b00170011, extendPacket2 0x2a002a002a002a002e003d000f0011, extendPacket2 0x6060606060606061089048300000000⟩], [
      ⟨0, 1, extendPacket2 0x19801980198019838a1216a41954404⟩,
      ⟨0, 2, extendPacket2 0x39d039d039d039d2591220804050000⟩,
      ⟨0, 3, extendPacket2 0x47954795479547951420051b000051b0⟩,
      ⟨0, 4, extendPacket2 0x870087008700870000007801980074⟩,
      ⟨0, 5, extendPacket2 0x870087008700870006000000000000⟩,
      ⟨1, 2, extendPacket2 0x408b408b408b408b299a0601047d2112⟩,
      ⟨1, 3, extendPacket2 0x6860686068606860910028240f36283⟩,
      ⟨1, 4, extendPacket2 0x8700870087008700000078011e26f3⟩,
      ⟨1, 5, extendPacket2 0x870087008700870000016400002687⟩,
      ⟨2, 3, extendPacket2 0x483048306010362⟩,
      ⟨2, 4, extendPacket2 0x400c400c400c400c0000007840750a72⟩,
      ⟨2, 5, extendPacket2 0x400c400c400c400c0198007800000316⟩,
      ⟨3, 4, extendPacket2 0x404040404040404000002fa02fa08f0⟩,
      ⟨3, 5, extendPacket2 0x4040404040404040000007800001143⟩,
      ⟨4, 5, extendPacket2 0x16400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1a001a001a001a002c000e00150008, extendPacket2 0x220022002200220026001e00260004, extendPacket2 0x94209420942094202a8001e24094b00⟩,
      ⟨extendPacket2 0x5000500050005000c000a00020017, extendPacket2 0x2d002d002d002d0036002c0029000b, extendPacket2 0x9090909090909090618180666004b00⟩,
      ⟨extendPacket2 0x300030003000300130004000d0008, extendPacket2 0x3300330033003300390032002e0004, extendPacket2 0x330033003300330033181842090000⟩,
      ⟨extendPacket2 0x4000400040004001b000e00150008, extendPacket2 0x34003400340034003d001e00260004, extendPacket2 0x780078007800780483000000000000⟩], [
      ⟨0, 1, extendPacket2 0x80f080f080f080f0601142060014404⟩,
      ⟨0, 2, extendPacket2 0x499b499b499b499b0483502800004e02⟩,
      ⟨0, 3, extendPacket2 0x48034803480348030000502806014590⟩,
      ⟨0, 4, extendPacket2 0xff00ff00ff00ff0078502800000000⟩,
      ⟨0, 5, extendPacket2 0x780078007800780078440800000000⟩,
      ⟨1, 2, extendPacket2 0x1e001e001e001e002824e7a64040f11⟩,
      ⟨1, 3, extendPacket2 0x4a7d22080601⟩,
      ⟨1, 4, extendPacket2 0xff00ff00ff00ff0078480300000000⟩,
      ⟨1, 5, extendPacket2 0x7800780078007801e0400f00000000⟩,
      ⟨2, 3, extendPacket2 0x113b113b113b113b0483000006010910⟩,
      ⟨2, 4, extendPacket2 0x7800780078007802fa027e00000000⟩,
      ⟨2, 5, extendPacket2 0x10241024102410240078040700000000⟩,
      ⟨3, 4, extendPacket2 0x78027e00000000⟩,
      ⟨3, 5, extendPacket2 0x78011c00000000⟩,
      ⟨4, 5, extendPacket2 0x1e0011c00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x700070007000700080007000f0005, extendPacket2 0x70007000700070004000700070029, extendPacket2 0x4b004b004b004b004b004b003480002d⟩,
      ⟨extendPacket2 0x18001800180018001700180018000d, extendPacket2 0x8000800080008000b00080008002d, extendPacket2 0x4b004b004b004b004b004b003480002d⟩], [
      ⟨0, 1, extendPacket2 0x2b182b182b182b180f116d1621944404⟩,
      ⟨0, 2, extendPacket2 0x4a064a064a064a064209660015b80517⟩,
      ⟨0, 3, extendPacket2 0xa0a0a0a0a0a0a0a2208440801984590⟩,
      ⟨1, 2, extendPacket2 0x600160016001600109100f1135322405⟩,
      ⟨1, 3, extendPacket2 0x6d92091021126600⟩,
      ⟨2, 3, extendPacket2 0x4113411341134113000006011420227c⟩,
      ⟨2, 5, extendPacket2 0x74⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b001b001b001b001f001f0004001a, extendPacket2 0x3b003b003b003b000f000f00320026, extendPacket2 0x4b004b004b004b0140a140a48301860⟩,
      ⟨extendPacket2 0x1c001c001c001c00060016000b0014, extendPacket2 0x3c003c003c003c0013001600350038, extendPacket2 0x4b004b004b004b0140a140a48301860⟩], [
      ⟨0, 1, extendPacket2 0x23902390239023902390200e49651420⟩,
      ⟨0, 2, extendPacket2 0x40744074407440743532640609101420⟩,
      ⟨0, 3, extendPacket2 0x440844084408440834aa502800001420⟩,
      ⟨0, 4, extendPacket2 0x91009100910091034aa502809101420⟩,
      ⟨0, 5, extendPacket2 0x780078007800780000000000780000⟩,
      ⟨1, 2, extendPacket2 0x21952195219521952208431551362d15⟩,
      ⟨1, 3, extendPacket2 0x601060106010601208a420900002591⟩,
      ⟨1, 4, extendPacket2 0x78007800780078208a400f09100601⟩,
      ⟨1, 5, extendPacket2 0x780078007800780000000010250074⟩,
      ⟨2, 3, extendPacket2 0x14201420142014200000051b00002802⟩,
      ⟨2, 4, extendPacket2 0x9100910091009100000040700780a06⟩,
      ⟨2, 5, extendPacket2 0x10241024102410240000000000780074⟩,
      ⟨3, 5, extendPacket2 0x1e0⟩,
      ⟨4, 5, extendPacket2 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 173 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
