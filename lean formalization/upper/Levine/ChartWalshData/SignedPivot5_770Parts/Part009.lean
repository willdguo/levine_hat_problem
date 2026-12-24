import Levine.ChartWalshData.SignedPivot5_770Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 770 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x93003100b20093, 0xa5016200140175, 0x7800e400590038], 6, ![
    ⟨extendPacket0 0x79000801dd0071, extendPacket0 0x2b817f807f895401⟩,
    ⟨extendPacket0 0x11a001100be011a, extendPacket0 0x3f8255516b8a3f82⟩,
    ⟨extendPacket0 0x12c0172013c016c, extendPacket0 0x21884152218c20c8⟩,
    ⟨extendPacket0 0x48007000480068, extendPacket0 0x7ec001547ec07ed0⟩,
    ⟨extendPacket0 0xb0014400a000d8, extendPacket0 0xa145f580a1074c4⟩,
    ⟨extendPacket0 0x14801c001480140, extendPacket0 0x58a02d2058a02720⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11a001101dd011d, extendPacket0 0x2000200010005, extendPacket0 0x1e0050504b0020c1⟩,
      ⟨extendPacket0 0x36006100170019, extendPacket0 0x6000a000f0009, extendPacket0 0xa0a50054b0020c1⟩,
      ⟨extendPacket0 0x4f011301dd011d, extendPacket0 0x7000e00010005, extendPacket0 0x140a005500000000⟩], [
      ⟨0, 1, extendPacket0 0x106200004b4444bc⟩,
      ⟨0, 2, extendPacket0 0x88c051949f004f5⟩,
      ⟨0, 3, extendPacket0 0x5a211394bac046b⟩,
      ⟨1, 2, extendPacket0 0x1420054900002455⟩,
      ⟨1, 3, extendPacket0 0x1e000006440⟩,
      ⟨2, 3, extendPacket0 0x3a7409402bb00c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 770 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 770 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 770 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770
