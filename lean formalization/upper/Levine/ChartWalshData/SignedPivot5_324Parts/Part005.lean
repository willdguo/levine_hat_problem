import Levine.ChartWalshData.SignedPivot5_324Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_324

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 324 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_324


namespace Levine.ChartWalshPrice.SignedPivot5_324

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 324 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x11101110111002101a1002101a101a1, 0x1fa01fa00ea01b401fa007601f6005a], 7, ![
    ⟨extendPacket0 0x6400640064015200ec0012001200ec, extendPacket0 0x7808780878087e020488666266620488⟩,
    ⟨extendPacket0 0x15201520152018801da0188018801da, extendPacket0 0x7e027e027e0264800282648064800282⟩,
    ⟨extendPacket0 0x31003100b101100198005000500198, extendPacket0 0x55415541564118046484006400646484⟩,
    ⟨extendPacket0 0xa000a000a001b101b100b101b10039, extendPacket0 0x310031003104e414e4156414e412ac1⟩,
    ⟨extendPacket0 0xc000c000c0004001c80144016401c8, extendPacket0 0x36003600360006064e06018600864e0⟩,
    ⟨extendPacket0 0x880088008801440120008001200120, extendPacket0 0x7c807c807c8060181810030018101810⟩,
    ⟨extendPacket0 0x1100110011001800180010001800180, extendPacket0 0x1804180418041b001b0018001b001b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x910091008800420012003f00390042, extendPacket0 0xc000c002000050012001f000a0006, extendPacket0 0x14411441348066002222048320c16600⟩,
      ⟨extendPacket0 0x400040028009800950092002b0012, extendPacket0 0x1900190028000600190021000b0012, extendPacket0 0x1818181819804c802409442204832222⟩,
      ⟨extendPacket0 0x350035004c009a010d01080091002b, extendPacket0 0x1d001d00290013001d00220028001a, extendPacket0 0x9090909019808a202a8618014414422⟩,
      ⟨extendPacket0 0x103010300990002003b002300830042, extendPacket0 0x1e001e002c0015001e002900290006, extendPacket0 0x3300330285022220483212130030000⟩,
      ⟨extendPacket0 0x280028002c00420012003f00390042, extendPacket0 0x280028003100050012001f000a0006, extendPacket0 0x780078004c800000000000000000000⟩,
      ⟨extendPacket0 0x11a011a008800420012003f00390042, extendPacket0 0x320032002000050012001f000a0006, extendPacket0 0x1e001e0000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6b0408b078067c6208a0780⟩,
      ⟨0, 2, extendPacket0 0x108f108f2a5604832409030300000483⟩,
      ⟨0, 3, extendPacket0 0x131013139bb3c08006107a62d180780⟩,
      ⟨0, 4, extendPacket0 0x18011801088e2e0d0061004700000483⟩,
      ⟨0, 5, extendPacket0 0x3033c4f0000⟩,
      ⟨1, 2, extendPacket0 0xd3c0d3c00000483270a048300002409⟩,
      ⟨1, 3, extendPacket0 0x13101310b8d2468074f20cd244e208a⟩,
      ⟨1, 4, extendPacket0 0xadd0add0b8d04e20061048300000000⟩,
      ⟨1, 5, extendPacket0 0x6b106b1000000000000078000000000⟩,
      ⟨2, 3, extendPacket0 0x5b205b20252186020eb030300004388⟩,
      ⟨2, 4, extendPacket0 0x7e107e1025200610061000000006001⟩,
      ⟨3, 4, extendPacket0 0x6100610000000000ae0047000003ac⟩,
      ⟨3, 5, extendPacket0 0x4830483000000000000030300000000⟩,
      ⟨4, 5, extendPacket0 0x4e204e2048300000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x310031006400e30042001200120097, extendPacket0 0x4000400010009000600010001000f, extendPacket0 0x41414141780030036006222222224848⟩,
      ⟨extendPacket0 0x1070107001100390087004200420124, extendPacket0 0x70007000c000a000b000500050011, extendPacket0 0x3480348505020c14803060606066060⟩,
      ⟨extendPacket0 0x95009500150150002901d801d80085, extendPacket0 0x15001500150014000c00060006001d, extendPacket0 0xc210c21282818602805242424242828⟩,
      ⟨extendPacket0 0x8800880004003b0042001200120097, extendPacket0 0x2000200019001f000600010001000f, extendPacket0 0x4c804c80007808a20000000000000000⟩,
      ⟨extendPacket0 0x2c002c006400e30042001200120097, extendPacket0 0x31003100010009000600010001000f, extendPacket0 0x2a802a8000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xc0d0c0d00002a8e03032409240903ac⟩,
      ⟨0, 2, extendPacket0 0x41db41db72dc1c82000023af23af0000⟩,
      ⟨0, 3, extendPacket0 0x5ab900614a37000000000362⟩,
      ⟨0, 4, extendPacket0 0x88e088e280416e700000000000000ce⟩,
      ⟨0, 5, extendPacket0 0x408b408b000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xd3c0d3c0adc04832327002600264388⟩,
      ⟨1, 3, extendPacket0 0xb8d030309bf000000000970⟩,
      ⟨1, 4, extendPacket0 0x6d006d0015104e20000000000000000⟩,
      ⟨1, 5, extendPacket0 0xc0d0c0d000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x13018606abd000000006302⟩,
      ⟨2, 4, extendPacket0 0x6b106b10362000000000000000040ea⟩,
      ⟨2, 5, extendPacket0 0x1500150000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x23303620000000000000970⟩,
      ⟨3, 5, extendPacket0 0x3030303000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x4e204e2000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4c004c003900160016010600850039, extendPacket0 0x2900290024002100230015001c0008, extendPacket0 0x198019820c10c12140a0618002d20c1⟩,
      ⟨extendPacket0 0x190019010f01060091009c010d010f, extendPacket0 0x2c002c0027002500280016001e000b, extendPacket0 0x891089120c1001e144104b0002d20c1⟩,
      ⟨extendPacket0 0x480048003901dc003f002d00850039, extendPacket0 0x30003000240026002f001e001c0008, extendPacket0 0x1980198000000c0c004b02a800000000⟩,
      ⟨extendPacket0 0x1d001d003900160016010600850039, extendPacket0 0x3500350024002100230015001c0008, extendPacket0 0x10891089000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x36b524090780034424090780⟩,
      ⟨0, 2, extendPacket0 0x108f108f1a532d0e408b000000000000⟩,
      ⟨0, 3, extendPacket0 0x9bf09bf000000004e7b272c44082347⟩,
      ⟨0, 4, extendPacket0 0x88e088e000000000000001864c50000⟩,
      ⟨0, 5, extendPacket0 0x48324091801000000000000⟩,
      ⟨0, 6, extendPacket0 0x483000000000000⟩,
      ⟨1, 2, extendPacket0 0xabc0abc146d09070483000000262409⟩,
      ⟨1, 3, extendPacket0 0x74f04c424090061⟩,
      ⟨1, 4, extendPacket0 0x1824090000⟩,
      ⟨1, 5, extendPacket0 0x6b024091801000000000000⟩,
      ⟨1, 6, extendPacket0 0xabc000000000000⟩,
      ⟨2, 3, extendPacket0 0x1310131000000000061000000000000⟩,
      ⟨2, 4, extendPacket0 0x3030303000000000000000000000000⟩,
      ⟨2, 5, extendPacket0 0xe3e20920000000000000000⟩,
      ⟨3, 4, extendPacket0 0x208a60460000⟩,
      ⟨3, 6, extendPacket0 0x163e000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_324


namespace Levine.ChartWalshPrice.SignedPivot5_324

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 324 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 324 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_324


namespace Levine.ChartWalshPrice.SignedPivot5_324

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 324 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_324
