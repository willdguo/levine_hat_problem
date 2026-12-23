import Levine.ChartWalshData.SignedPivot4_5591Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5591 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5591 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5591 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5591 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xb700b70093008500d700d500c30081, 0x8900890085009b0099009b00180056], 6, ![
    ⟨extendPacket0 0x62006200a100d90062001100590062, extendPacket0 0x69026902403130c16902554124c16902⟩,
    ⟨extendPacket0 0x5900590048002a001100e200fc0008, extendPacket0 0x24c124c17180188255417d021c887f80⟩,
    ⟨extendPacket0 0xe800e8005200200020002000200020, extendPacket0 0x64e464e4687201640164016401640164⟩,
    ⟨extendPacket0 0x3000300020007800f400f400f80034, extendPacket0 0x1700170016470f06308630864f07908⟩,
    ⟨extendPacket0 0x4000400040004000b000b000620070, extendPacket0 0xe000e000e000e001570157069020f70⟩,
    ⟨extendPacket0 0xfc00fc00b400b400c800c800c000d1, extendPacket0 0x1c881c886d086d08658065801a004f41⟩], [
    ⟨16, [
      ⟨extendPacket0 0x810081007200d9001100e200590008, extendPacket0 0xe000e000c00010002000200010002, extendPacket0 0x550055600620c114412d0020c12a80⟩,
      ⟨extendPacket0 0xe300e300e1000a007300e500790014, extendPacket0 0xf000f00110006000300090005000c, extendPacket0 0x28052805441108a23003240921212828⟩,
      ⟨extendPacket0 0x1900190008007800e500160081001c, extendPacket0 0x12001200120008000a000a000d000e, extendPacket0 0xa410a416600606024090a0a414102a8⟩,
      ⟨extendPacket0 0x7b007b0012008b00870007001b0008, extendPacket0 0x1300130014000b000b000b00150002, extendPacket0 0x303030342424803004b030340a10000⟩,
      ⟨extendPacket0 0x700070008900d9001100e200590008, extendPacket0 0x180018001b00010002000200010002, extendPacket0 0x3300330005500000000000000000000⟩,
      ⟨extendPacket0 0x120012007200d9001100e200590008, extendPacket0 0x190019000c00010002000200010002, extendPacket0 0x22222222000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x671e671e603500931044049300002811⟩,
      ⟨0, 2, extendPacket0 0x2a0d2a0d2a8001ca0000000020eb2811⟩,
      ⟨0, 3, extendPacket0 0x2b2b2b2b00556001208a278e00612811⟩,
      ⟨0, 4, extendPacket0 0x2c002c000c360c020000000000990000⟩,
      ⟨0, 5, extendPacket0 0x7040000000000000000⟩,
      ⟨1, 2, extendPacket0 0x4032403221400a0a0000000000000ba1⟩,
      ⟨1, 3, extendPacket0 0x20be20be60264a2604c428880000019f⟩,
      ⟨1, 4, extendPacket0 0x660900000000000000000000⟩,
      ⟨2, 3, extendPacket0 0xd800d8004600610000000000000930⟩,
      ⟨2, 4, extendPacket0 0x610061061b00000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x78400000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x3400340027000000000000412002a5⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x590059004800810096007200850076, extendPacket0 0x200020002000d000900160007000d, extendPacket0 0x20c120c1618000550a0a600628280066⟩,
      ⟨extendPacket0 0xe800e800e9007200e300e80004007e, extendPacket0 0x400040003000e00170024000a000f, extendPacket0 0x60606060212160062805606028280066⟩,
      ⟨extendPacket0 0x8a008a001a00e10006000a00850076, extendPacket0 0x5000500060019001d00260007000d, extendPacket0 0x8a208a201e04411001e006600000000⟩,
      ⟨extendPacket0 0xb000b008100120075007200850076, extendPacket0 0xb000b0009001a001e00160007000d, extendPacket0 0x48034803414124422211000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6ad36ad36035000028dd41140a0a030e⟩,
      ⟨0, 2, extendPacket0 0x6a6a6a6a000021e7086304f220720930⟩,
      ⟨0, 3, extendPacket0 0x6a0b6a0b0061402c2a80000020460000⟩,
      ⟨0, 4, extendPacket0 0x20df083640ea000002a5⟩,
      ⟨0, 5, extendPacket0 0x7040000515200000000⟩,
      ⟨1, 2, extendPacket0 0xd800d801d901fe003400610a0a0965⟩,
      ⟨1, 3, extendPacket0 0x200720074120402c22d700000a0a0000⟩,
      ⟨1, 4, extendPacket0 0x930034208a00000000⟩,
      ⟨1, 5, extendPacket0 0x7040000310600000000⟩,
      ⟨2, 3, extendPacket0 0x614018025d000000610000⟩,
      ⟨2, 4, extendPacket0 0x4c600000000⟩,
      ⟨2, 5, extendPacket0 0x5500000000⟩,
      ⟨3, 4, extendPacket0 0x40180208000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591
