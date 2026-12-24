import Levine.ChartWalshData.SignedPivot4_4675Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4675 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4675 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4675 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x18001a00160057], 7, ![
    ⟨extendPacket2 0x39003900610031, extendPacket2 0x2b812b8140115401⟩,
    ⟨extendPacket2 0xc200dc009200c2, extendPacket2 0x5002318844125002⟩,
    ⟨extendPacket2 0xdc00ca00080008, extendPacket2 0x31882f827f807f80⟩,
    ⟨extendPacket2 0x40004000400094, extendPacket2 0x1404140414045a0c⟩,
    ⟨extendPacket2 0x20002000200020, extendPacket2 0x140014001400140⟩,
    ⟨extendPacket2 0x58005800d40050, extendPacket2 0x6b906b904e081410⟩,
    ⟨extendPacket2 0xa000a000a000a0, extendPacket2 0x2320232023202320⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1e00ca00410008, extendPacket2 0x6000400110004, extendPacket2 0x61802d0041412d00⟩,
      ⟨extendPacket2 0x270016002800c4, extendPacket2 0x7000600140028, extendPacket2 0xa0a0a0a4c800c0c⟩,
      ⟨extendPacket2 0x19002f000100cc, extendPacket2 0x1100070019002c, extendPacket2 0x20c104830550210c⟩,
      ⟨extendPacket2 0x60001900090008, extendPacket2 0x180011001d0004, extendPacket2 0x114420c108910000⟩,
      ⟨extendPacket2 0x1800c500410008, extendPacket2 0x28001300110004, extendPacket2 0x1e00034800000000⟩,
      ⟨extendPacket2 0x2100ca00410008, extendPacket2 0x29000400110004, extendPacket2 0x4411000000000000⟩,
      ⟨extendPacket2 0x600ca00410008, extendPacket2 0x2e000400110004, extendPacket2 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket2 0x6b72181f00000000⟩,
      ⟨0, 2, extendPacket2 0x3b6e23734c8d1406⟩,
      ⟨0, 3, extendPacket2 0x1eb3140a00130000⟩,
      ⟨0, 4, extendPacket2 0x21d9229300000000⟩,
      ⟨0, 5, extendPacket2 0xab9000000001406⟩,
      ⟨1, 2, extendPacket2 0x5085049d14190000⟩,
      ⟨1, 3, extendPacket2 0x100e000014190000⟩,
      ⟨1, 4, extendPacket2 0x17b00000000⟩,
      ⟨1, 5, extendPacket2 0x4012000000000000⟩,
      ⟨2, 3, extendPacket2 0x100e00000888395f⟩,
      ⟨2, 5, extendPacket2 0x99000000002b60⟩,
      ⟨3, 4, extendPacket2 0x1177000001e00000⟩,
      ⟨3, 5, extendPacket2 0x50850000000016a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc5005600080006, extendPacket2 0x15000e0004002a, extendPacket2 0xa410a0a4c80001e⟩,
      ⟨extendPacket2 0xc400c40021000e, extendPacket2 0x2c002a0009002e, extendPacket2 0xa140a144411001e⟩,
      ⟨extendPacket2 0xc3000e00290006, extendPacket2 0x3b002e000d002a, extendPacket2 0x55001e08910000⟩], [
      ⟨0, 1, extendPacket2 0x179000000000000⟩,
      ⟨0, 2, extendPacket2 0x11770a204c8d1406⟩,
      ⟨0, 3, extendPacket2 0x1b57000040980000⟩,
      ⟨0, 4, extendPacket2 0xa20000000000000⟩,
      ⟨0, 5, extendPacket2 0xb590a2000001406⟩,
      ⟨1, 2, extendPacket2 0x508512a414191406⟩,
      ⟨1, 3, extendPacket2 0x501c000014190000⟩,
      ⟨1, 4, extendPacket2 0x179000000000000⟩,
      ⟨1, 5, extendPacket2 0x9902a800005481⟩,
      ⟨2, 3, extendPacket2 0x1097100c0888000c⟩,
      ⟨2, 4, extendPacket2 0x1177000000000000⟩,
      ⟨2, 5, extendPacket2 0x4012009b00004416⟩,
      ⟨3, 4, extendPacket2 0x1177000000000000⟩,
      ⟨3, 5, extendPacket2 0x408b000000000000⟩,
      ⟨4, 5, extendPacket2 0x179000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7006000060026, extendPacket2 0x170018002a003a, extendPacket2 0x4b1144001e001e⟩,
      ⟨extendPacket2 0x10018000e002e, extendPacket2 0x390028002e003e, extendPacket2 0x551980001e001e⟩,
      ⟨extendPacket2 0x2600cb00060026, extendPacket2 0x3e003d002a003a, extendPacket2 0x1e08c400000000⟩], [
      ⟨0, 1, extendPacket2 0x117712a400000000⟩,
      ⟨0, 2, extendPacket2 0x179096800001406⟩,
      ⟨0, 3, extendPacket2 0x1177100c00000000⟩,
      ⟨0, 4, extendPacket2 0x96800000000⟩,
      ⟨0, 5, extendPacket2 0x179000000001406⟩,
      ⟨1, 2, extendPacket2 0x508512a400131406⟩,
      ⟨1, 3, extendPacket2 0x100e000000000000⟩,
      ⟨1, 4, extendPacket2 0x179109700000000⟩,
      ⟨1, 5, extendPacket2 0x1097000000005481⟩,
      ⟨2, 3, extendPacket2 0x100e100c0626000c⟩,
      ⟨2, 4, extendPacket2 0x1e001e000000000⟩,
      ⟨2, 5, extendPacket2 0x501c0000140a4416⟩,
      ⟨3, 4, extendPacket2 0x179000000000000⟩,
      ⟨3, 5, extendPacket2 0x100c16a20000⟩,
      ⟨4, 5, extendPacket2 0x1e001e000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675
