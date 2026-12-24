import Levine.ChartWalshData.SignedPivot4_3854Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3854 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3854 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3854 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x7900790079007900de00b1005f00bd], 7, ![
    ⟨extendPacket1 0x62006200620062005100a20011002a, extendPacket1 0x60026002600260025341752255411982⟩,
    ⟨extendPacket1 0x340034003400340062003400620011, extendPacket1 0x78087808780878086002780860025541⟩,
    ⟨extendPacket1 0x11001100110011003400480034007c, extendPacket1 0x55415541554155417808798078080188⟩,
    ⟨extendPacket1 0xe000e000e000e000e0001100a000e0, extendPacket1 0x15441544154415441544554113441544⟩,
    ⟨extendPacket1 0xb000b000b000b000b0003000f000b8, extendPacket1 0x13501350135013501350007015506cd0⟩,
    ⟨extendPacket1 0x480048004800480048004000480040, extendPacket1 0x79807980798079807980060079800600⟩,
    ⟨extendPacket1 0x8000800080008000c000e000800088, extendPacket1 0x13201320132013201520154413206ca0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e001e001e001e00e000ea00340011, extendPacket1 0x230023002300230008000500040002, extendPacket1 0x208a208a208a208a114408a278001441⟩,
      ⟨extendPacket1 0x4e004e004e004e00010011002a00e0, extendPacket1 0x3b003b003b003b0019000800220008, extendPacket1 0x1860186018601865500144119801144⟩,
      ⟨extendPacket1 0x200020002000200190008004e000e, extendPacket1 0x4900490049004900210024003e001d, extendPacket1 0x222222222222222220c11e0001860186⟩,
      ⟨extendPacket1 0x13001300130013001f00700042001f, extendPacket1 0x4d004d004d004d003f0030004a001f, extendPacket1 0x3030303030303030483066060060483⟩,
      ⟨extendPacket1 0x450045004500450042001b00340011, extendPacket1 0x4e004e004e004e004a004d00040002, extendPacket1 0x2d002d002d002d6006048300000000⟩], [
      ⟨0, 1, extendPacket1 0x10bd10bd10bd10bd3037000011081667⟩,
      ⟨0, 2, extendPacket1 0x31d731d731d731d75183183548560000⟩,
      ⟨0, 3, extendPacket1 0x40de40de40de40de416b116f5472115d⟩,
      ⟨0, 4, extendPacket1 0x208a208a208a208a408b01e010e80000⟩,
      ⟨0, 5, extendPacket1 0x1b548560000⟩,
      ⟨0, 6, extendPacket1 0x1b501b501b501b540de470b40de0000⟩,
      ⟨1, 2, extendPacket1 0x395f395f395f395f50360000280207d5⟩,
      ⟨1, 3, extendPacket1 0x208a208a208a208a642500000000470b⟩,
      ⟨1, 4, extendPacket1 0x3062306230623062208a0000208a076f⟩,
      ⟨1, 5, extendPacket1 0x213f213f213f213f208a1807413e0000⟩,
      ⟨1, 6, extendPacket1 0x213f213f213f213f208a0000208a0000⟩,
      ⟨2, 3, extendPacket1 0x413e413e413e413e047107d530370055⟩,
      ⟨2, 4, extendPacket1 0x16881688168816883062000030620000⟩,
      ⟨2, 5, extendPacket1 0x96809680968096801b5060719800000⟩,
      ⟨2, 6, extendPacket1 0x1e001e001e001e0000001d200000000⟩,
      ⟨3, 4, extendPacket1 0x405040504050405000001e004444064⟩,
      ⟨3, 5, extendPacket1 0x1b501b501b501b5059101d201b50000⟩,
      ⟨3, 6, extendPacket1 0x550055005500550055408b00550000⟩,
      ⟨4, 5, extendPacket1 0x1e001e001e001e001e0060701e00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x110011001100110034004800110047, extendPacket1 0x40004000400040004000400010007, extendPacket1 0x41414141414141417800198055004803⟩,
      ⟨extendPacket1 0x470047004700470007001500f00072, extendPacket1 0x70007000700070007001a00100019, extendPacket1 0x48034803480348034803090905506006⟩,
      ⟨extendPacket1 0xe000e000e000e0004f001d00410049, extendPacket1 0x80008000800080027003e0019001a, extendPacket1 0x11441144114411443003108950502805⟩,
      ⟨extendPacket1 0x60006000600060034004800110047, extendPacket1 0x1b001b001b001b0004000400010007, extendPacket1 0x18061806180618060000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x61b400000000010f⟩,
      ⟨0, 2, extendPacket1 0x50635063506350630000000000000832⟩,
      ⟨0, 3, extendPacket1 0x20df20df20df20df0000000054720987⟩,
      ⟨0, 4, extendPacket1 0x408b408b408b408b0000000055922802⟩,
      ⟨0, 5, extendPacket1 0x1835000000000000⟩,
      ⟨1, 2, extendPacket1 0x48034803480348031835088800004031⟩,
      ⟨1, 3, extendPacket1 0x2857285728572857000019800000010f⟩,
      ⟨1, 4, extendPacket1 0x18601860186018600000180700006001⟩,
      ⟨1, 5, extendPacket1 0x213f108f00000000⟩,
      ⟨2, 3, extendPacket1 0x1e001e001e001e00000018700000000⟩,
      ⟨2, 4, extendPacket1 0x448e448e448e448e0000018700000000⟩,
      ⟨2, 5, extendPacket1 0x18700000000⟩,
      ⟨3, 4, extendPacket1 0x405040504050405000000000411408b⟩,
      ⟨3, 5, extendPacket1 0x18700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x410041004100410006000400470016, extendPacket1 0x1c001c001c001c001e001200070025, extendPacket1 0x50055005500550051806007809090a0a⟩,
      ⟨extendPacket1 0x480048004800480048004c00060007, extendPacket1 0x2000200020002000200016001e0027, extendPacket1 0x7800780078007800198000780a0a410a⟩,
      ⟨extendPacket1 0x18001800180018004e000400170018, extendPacket1 0x38003800380038003e0012001f0038, extendPacket1 0x2a802a802a802a800186000003034b00⟩,
      ⟨extendPacket1 0x90009000900090006000400470016, extendPacket1 0x3c003c003c003c001e001200070025, extendPacket1 0x2850285028502850000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x600160016001600161b41980208a475e⟩,
      ⟨0, 2, extendPacket1 0x28021e0038ea1835⟩,
      ⟨0, 3, extendPacket1 0x60016001600160010000000003910888⟩,
      ⟨0, 4, extendPacket1 0x51830968⟩,
      ⟨0, 5, extendPacket1 0x60016001600160014856000000000635⟩,
      ⟨1, 2, extendPacket1 0x4856485648564856183511080000570c⟩,
      ⟨1, 3, extendPacket1 0x1860186018601860000000000000073a⟩,
      ⟨1, 4, extendPacket1 0x28022802280228020000000060014604⟩,
      ⟨1, 5, extendPacket1 0x3037303730373037408b000000000000⟩,
      ⟨2, 3, extendPacket1 0x1860065208880000⟩,
      ⟨2, 4, extendPacket1 0x52065206520652061860003238ea0000⟩,
      ⟨2, 5, extendPacket1 0x8dd08dd08dd08dd1980000000000635⟩,
      ⟨3, 4, extendPacket1 0x408b⟩,
      ⟨3, 5, extendPacket1 0x5500550055005501b5000000000660⟩,
      ⟨4, 5, extendPacket1 0x1e0000000000660⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x340034003400340049004400480009, extendPacket1 0x2000200020002003900320020003a, extendPacket1 0x78007800780078002805007819802094⟩,
      ⟨extendPacket1 0x170017001700170045000c000f004e, extendPacket1 0x1f001f001f001f004d00360027003d, extendPacket1 0x48034803480348032805007834802094⟩,
      ⟨extendPacket1 0xf000f000f000f0049004400180009, extendPacket1 0x27002700270027003900320038003a, extendPacket1 0x3003300330033003000000002d000000⟩], [
      ⟨0, 1, extendPacket1 0x18351835183518350000198075180000⟩,
      ⟨0, 2, extendPacket1 0x61b461b461b461b451831e004df201b5⟩,
      ⟨0, 3, extendPacket1 0x208a208a208a208a06600000559201b5⟩,
      ⟨0, 4, extendPacket1 0x208a208a208a208a5063000005a42030⟩,
      ⟨0, 5, extendPacket1 0x213f213f213f213f5063000008880000⟩,
      ⟨0, 6, extendPacket1 0x5447000000000000⟩,
      ⟨1, 2, extendPacket1 0x60011108600101e0⟩,
      ⟨1, 3, extendPacket1 0x2802280228022802000000006001413e⟩,
      ⟨1, 4, extendPacket1 0x28022802280228026001000000002030⟩,
      ⟨1, 5, extendPacket1 0x6001000001b50000⟩,
      ⟨1, 6, extendPacket1 0x6001000000000000⟩,
      ⟨2, 3, extendPacket1 0x408b408b408b408b0055065218600055⟩,
      ⟨2, 4, extendPacket1 0x408b408b408b408b1860003228022030⟩,
      ⟨2, 5, extendPacket1 0x18351835183518351835000001b50000⟩,
      ⟨2, 6, extendPacket1 0x1980000000000000⟩,
      ⟨3, 4, extendPacket1 0x24400000000408b⟩,
      ⟨3, 5, extendPacket1 0x55000000000000⟩,
      ⟨3, 6, extendPacket1 0x55000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854
