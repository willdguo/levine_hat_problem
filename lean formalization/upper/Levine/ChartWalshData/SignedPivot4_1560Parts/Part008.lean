import Levine.ChartWalshData.SignedPivot4_1560Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1560 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1560 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1560 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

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

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x2e002e0022002a], 7, ![
    ⟨extendPacket3 0x79007900910079, extendPacket3 0x2081208110412081⟩,
    ⟨extendPacket3 0xf200f20084006c, extendPacket3 0x292229223d680da8⟩,
    ⟨extendPacket3 0x240024004800f2, extendPacket3 0x7828782875802922⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x4000400040004⟩,
    ⟨extendPacket3 0x80008000f20080, extendPacket3 0x4510451029224510⟩,
    ⟨extendPacket3 0x40004000400040, extendPacket3 0xa000a000a000a00⟩,
    ⟨extendPacket3 0xe800e8008000e8, extendPacket3 0x30c030c0451030c0⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2400240005009e, extendPacket3 0x40004000b0006, extendPacket3 0x282828282d00208a⟩,
      ⟨extendPacket3 0xb000b004d0039, extendPacket3 0x130013000f0021, extendPacket3 0x4092409210892a80⟩,
      ⟨extendPacket3 0x290029002e002c, extendPacket3 0x290029001e0022, extendPacket3 0x2850285208a0528⟩,
      ⟨extendPacket3 0xd000d0008004b, extendPacket3 0x2d002d00240035, extendPacket3 0x2d002d1e004422⟩,
      ⟨extendPacket3 0x16001600230027, extendPacket3 0x36003600310037, extendPacket3 0x1212121203034b00⟩,
      ⟨extendPacket3 0xa000a0005009e, extendPacket3 0x4a004a000b0006, extendPacket3 0x1806180600000000⟩,
      ⟨extendPacket3 0x2e002e0005009e, extendPacket3 0x4e004e000b0006, extendPacket3 0x6006600600000000⟩], [
      ⟨0, 1, extendPacket3 0xb320b32352b25a2⟩,
      ⟨0, 2, extendPacket3 0x40d940d901d3208a⟩,
      ⟨0, 3, extendPacket3 0x208a208a10890000⟩,
      ⟨0, 4, extendPacket3 0x2198219800630000⟩,
      ⟨0, 5, extendPacket3 0x2a802a801a83208a⟩,
      ⟨1, 2, extendPacket3 0x2471002a⟩,
      ⟨1, 3, extendPacket3 0xf220000⟩,
      ⟨1, 4, extendPacket3 0x2a412a412fcb4422⟩,
      ⟨1, 5, extendPacket3 0x2b532b5305020a0a⟩,
      ⟨1, 6, extendPacket3 0x2a802a8000000000⟩,
      ⟨2, 3, extendPacket3 0x507a507a00000000⟩,
      ⟨2, 4, extendPacket3 0x5050505004b20502⟩,
      ⟨2, 5, extendPacket3 0x1a681a680a0a0a0a⟩,
      ⟨2, 6, extendPacket3 0x5091509100000000⟩,
      ⟨3, 4, extendPacket3 0x2a0000⟩,
      ⟨3, 5, extendPacket3 0xa0a0a0a00000000⟩,
      ⟨4, 5, extendPacket3 0xb180b180a0a0a0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46004600b200b2, extendPacket3 0x1e001e00300024, extendPacket3 0x140a140a22222222⟩,
      ⟨extendPacket3 0xb200b200260045, extendPacket3 0x220022003a002b, extendPacket3 0x222222220a0a0528⟩,
      ⟨extendPacket3 0x22002200590022, extendPacket3 0x3a003a0045003c, extendPacket3 0x6600660020c16600⟩,
      ⟨extendPacket3 0x600060014004e, extendPacket3 0x3e003e004a003e, extendPacket3 0x1e001e001860410a⟩,
      ⟨extendPacket3 0x250025002f00b2, extendPacket3 0x5d005d00570024, extendPacket3 0x528052810890000⟩,
      ⟨extendPacket3 0x7000700b200b2, extendPacket3 0x67006700300024, extendPacket3 0x4b004b0000000000⟩], [
      ⟨0, 1, extendPacket3 0x138013821590528⟩,
      ⟨0, 2, extendPacket3 0x40184018115a0000⟩,
      ⟨0, 3, extendPacket3 0x10c0208a⟩,
      ⟨0, 4, extendPacket3 0x50205021089208a⟩,
      ⟨0, 5, extendPacket3 0xa0a0a0a00000000⟩,
      ⟨1, 2, extendPacket3 0x2a002a208a002a⟩,
      ⟨1, 3, extendPacket3 0x2b532b530a0a0ac3⟩,
      ⟨1, 4, extendPacket3 0x2f432f432e324ecb⟩,
      ⟨1, 5, extendPacket3 0x11201122aaa0000⟩,
      ⟨1, 6, extendPacket3 0x13801382aaa0000⟩,
      ⟨2, 3, extendPacket3 0x403240320000002a⟩,
      ⟨2, 4, extendPacket3 0x4422442204980502⟩,
      ⟨2, 5, extendPacket3 0x1062106200000000⟩,
      ⟨2, 6, extendPacket3 0x4018401800000000⟩,
      ⟨3, 4, extendPacket3 0x2a0000⟩,
      ⟨3, 5, extendPacket3 0xa0a0a0a⟩,
      ⟨4, 5, extendPacket3 0xa0a⟩,
      ⟨4, 6, extendPacket3 0x502050200000000⟩,
      ⟨5, 6, extendPacket3 0xa0a0a0a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x56005600150015, extendPacket3 0x16001600030003, extendPacket3 0x140a140a09090909⟩,
      ⟨extendPacket3 0x1d001d0048000b, extendPacket3 0x25002500040015, extendPacket3 0x1089108955004803⟩,
      ⟨extendPacket3 0x4b004b0076001e, extendPacket3 0x33003300120016, extendPacket3 0x330033140a410a⟩,
      ⟨extendPacket3 0x4c004c002b0015, extendPacket3 0x54005400150003, extendPacket3 0x1e001e048030000⟩,
      ⟨extendPacket3 0x1000100150015, extendPacket3 0x59005900030003, extendPacket3 0x550055000000000⟩], [
      ⟨0, 1, extendPacket3 0x204b204b11392069⟩,
      ⟨0, 2, extendPacket3 0xeb00eb501900e3⟩,
      ⟨0, 3, extendPacket3 0x208a208a00000000⟩,
      ⟨0, 4, extendPacket3 0x5c305c310a341c3⟩,
      ⟨0, 5, extendPacket3 0x208a208a00000000⟩,
      ⟨0, 6, extendPacket3 0x30c230c200000000⟩,
      ⟨1, 2, extendPacket3 0x2a002a0f222b9a⟩,
      ⟨1, 3, extendPacket3 0x2159215900000000⟩,
      ⟨1, 4, extendPacket3 0x41004100a0a4bc9⟩,
      ⟨1, 5, extendPacket3 0x2173217300000000⟩,
      ⟨1, 6, extendPacket3 0x3029302900000000⟩,
      ⟨2, 4, extendPacket3 0x154a154a44220000⟩,
      ⟨2, 5, extendPacket3 0x1048104800000000⟩,
      ⟨2, 6, extendPacket3 0xc100c100000000⟩,
      ⟨3, 4, extendPacket3 0x410041000000000⟩,
      ⟨3, 6, extendPacket3 0xc100c100000000⟩,
      ⟨4, 5, extendPacket3 0x112011200000000⟩,
      ⟨4, 6, extendPacket3 0x410041000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x390039001d0005, extendPacket3 0x2100210027000b, extendPacket3 0x2a802a8050282828⟩,
      ⟨extendPacket3 0x2300230045001b, extendPacket3 0x630063002b001d, extendPacket3 0x2121212105284830⟩,
      ⟨extendPacket3 0x4a004a0011000e, extendPacket3 0x6a006a0041001e, extendPacket3 0x1e001e055006018⟩,
      ⟨extendPacket3 0x170017001d0005, extendPacket3 0x6f006f0027000b, extendPacket3 0xa410a4100000000⟩], [
      ⟨0, 1, extendPacket3 0x219821980000002a⟩,
      ⟨0, 2, extendPacket3 0x10a310a3000020a0⟩,
      ⟨0, 3, extendPacket3 0xc100c100000000⟩,
      ⟨0, 4, extendPacket3 0x609a⟩,
      ⟨0, 5, extendPacket3 0x10c00000⟩,
      ⟨0, 6, extendPacket3 0x30c230c210c00000⟩,
      ⟨1, 2, extendPacket3 0x11390ae9⟩,
      ⟨1, 3, extendPacket3 0x138013805280000⟩,
      ⟨1, 4, extendPacket3 0x4af9⟩,
      ⟨1, 5, extendPacket3 0xa200a2004d10000⟩,
      ⟨1, 6, extendPacket3 0x44410000⟩,
      ⟨2, 5, extendPacket3 0xa200a20410a0000⟩,
      ⟨2, 6, extendPacket3 0xc100c1410a0000⟩,
      ⟨3, 5, extendPacket3 0xa0a0a0a00000000⟩,
      ⟨5, 6, extendPacket3 0xa0a0a0a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4d004d0018001a, extendPacket3 0xd000d002c0044, extendPacket3 0x108910892a8010c2⟩,
      ⟨extendPacket3 0x1a001a000d000f, extendPacket3 0x420042002f0047, extendPacket3 0x10c210c2528010c2⟩,
      ⟨extendPacket3 0x4700470004001a, extendPacket3 0x47004700420044, extendPacket3 0x4b004b78000000⟩], [
      ⟨0, 1, extendPacket3 0x204b204b0b9020a0⟩,
      ⟨0, 2, extendPacket3 0x30c230c251ca002a⟩,
      ⟨0, 3, extendPacket3 0xc100c110c00000⟩,
      ⟨0, 5, extendPacket3 0x1aca0000⟩,
      ⟨0, 6, extendPacket3 0xc100c110c01040⟩,
      ⟨1, 2, extendPacket3 0x204b204b6bc32043⟩,
      ⟨1, 3, extendPacket3 0x2b530000⟩,
      ⟨1, 5, extendPacket3 0x2b530000⟩,
      ⟨1, 6, extendPacket3 0x108910896bc31040⟩,
      ⟨2, 3, extendPacket3 0x10481048410a0000⟩,
      ⟨2, 5, extendPacket3 0x410a0000⟩,
      ⟨2, 6, extendPacket3 0x10481048410a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2f002f004c000a, extendPacket3 0x1700170046004c, extendPacket3 0x4830483055010c2⟩,
      ⟨extendPacket3 0x1b001b0001001f, extendPacket3 0x1b001b0049004f, extendPacket3 0x40924092055010c2⟩,
      ⟨extendPacket3 0x110011004c000a, extendPacket3 0x5100510046004c, extendPacket3 0x4411441100000000⟩], [
      ⟨0, 1, extendPacket3 0x2061206115c220a0⟩,
      ⟨0, 2, extendPacket3 0x10a310a3115a002a⟩,
      ⟨0, 3, extendPacket3 0x208a208a00000000⟩,
      ⟨0, 6, extendPacket3 0x30033003115a1040⟩,
      ⟨1, 2, extendPacket3 0x5142514214112043⟩,
      ⟨1, 3, extendPacket3 0x2173217304d10000⟩,
      ⟨1, 4, extendPacket3 0x410041000000000⟩,
      ⟨1, 6, extendPacket3 0x3029302901d31040⟩,
      ⟨2, 3, extendPacket3 0x4032403200000000⟩,
      ⟨2, 4, extendPacket3 0x502050200000000⟩,
      ⟨2, 6, extendPacket3 0x4032403211130000⟩,
      ⟨3, 4, extendPacket3 0x112011200000000⟩,
      ⟨3, 6, extendPacket3 0x19a0000⟩,
      ⟨4, 6, extendPacket3 0x410041000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1560 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1560 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1560 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xb0086], 7, ![
    ⟨extendPacket4 0x790031, extendPacket4 0x20815501⟩,
    ⟨extendPacket4 0x2400f2, extendPacket4 0x78282922⟩,
    ⟨extendPacket4 0xba0048, extendPacket4 0x5ca27580⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0x800020, extendPacket4 0x45100050⟩,
    ⟨extendPacket4 0x400040, extendPacket4 0xa000a00⟩,
    ⟨extendPacket4 0xa00084, extendPacket4 0x45403d68⟩], [
    ⟨16, [
      ⟨extendPacket4 0x240031, extendPacket4 0x20001, extendPacket4 0x78005500⟩,
      ⟨extendPacket4 0x1e0001, extendPacket4 0x160019, extendPacket4 0x410a1441⟩,
      ⟨extendPacket4 0x390049, extendPacket4 0x21001d, extendPacket4 0x2a8020c1⟩,
      ⟨extendPacket4 0x1d0008, extendPacket4 0x230024, extendPacket4 0x10896180⟩,
      ⟨extendPacket4 0x30031, extendPacket4 0x350001, extendPacket4 0x3030000⟩], [
      ⟨0, 1, extendPacket4 0x3a092588⟩,
      ⟨0, 2, extendPacket4 0x245b4081⟩,
      ⟨0, 3, extendPacket4 0x1400⟩,
      ⟨0, 4, extendPacket4 0x250b1400⟩,
      ⟨0, 5, extendPacket4 0x410a⟩,
      ⟨1, 2, extendPacket4 0x6ada0528⟩,
      ⟨1, 3, extendPacket4 0x2101⟩,
      ⟨1, 4, extendPacket4 0x6b092101⟩,
      ⟨1, 5, extendPacket4 0x30292101⟩,
      ⟨2, 3, extendPacket4 0x18b⟩,
      ⟨2, 4, extendPacket4 0x18b⟩,
      ⟨2, 5, extendPacket4 0xe72018b⟩,
      ⟨2, 6, extendPacket4 0x72⟩,
      ⟨4, 5, extendPacket4 0xf080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a0048, extendPacket4 0x1c0004, extendPacket4 0x10a46180⟩,
      ⟨extendPacket4 0xe0011, extendPacket4 0x1e0011, extendPacket4 0x1864141⟩,
      ⟨extendPacket4 0x290059, extendPacket4 0x290015, extendPacket4 0x28520c1⟩,
      ⟨extendPacket4 0xd0048, extendPacket4 0x2b0004, extendPacket4 0x10a40000⟩,
      ⟨extendPacket4 0x270048, extendPacket4 0x370004, extendPacket4 0x3030000⟩], [
      ⟨0, 1, extendPacket4 0x10a32588⟩,
      ⟨0, 2, extendPacket4 0x245b4081⟩,
      ⟨0, 3, extendPacket4 0x20090000⟩,
      ⟨0, 4, extendPacket4 0x250b410a⟩,
      ⟨1, 2, extendPacket4 0x3aa00528⟩,
      ⟨1, 3, extendPacket4 0x2a030000⟩,
      ⟨1, 4, extendPacket4 0x3a232101⟩,
      ⟨1, 5, extendPacket4 0x1a000000⟩,
      ⟨2, 3, extendPacket4 0x4520000⟩,
      ⟨2, 4, extendPacket4 0x18b⟩,
      ⟨2, 5, extendPacket4 0xe720000⟩,
      ⟨2, 6, extendPacket4 0x72⟩,
      ⟨3, 4, extendPacket4 0x5020000⟩,
      ⟨3, 5, extendPacket4 0xa0a0000⟩,
      ⟨4, 5, extendPacket4 0xf080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1a0018, extendPacket4 0x44002c, extendPacket4 0x18601980⟩,
      ⟨extendPacket4 0x470019, extendPacket4 0x470035, extendPacket4 0x41410891⟩,
      ⟨extendPacket4 0x2e0041, extendPacket4 0x4e0039, extendPacket4 0x61801111⟩,
      ⟨extendPacket4 0x590018, extendPacket4 0x51002c, extendPacket4 0x20c10000⟩,
      ⟨extendPacket4 0x40018, extendPacket4 0x52002c, extendPacket4 0x18600000⟩], [
      ⟨0, 1, extendPacket4 0x60530f08⟩,
      ⟨0, 2, extendPacket4 0x4d11089⟩,
      ⟨0, 3, extendPacket4 0x208a018b⟩,
      ⟨0, 4, extendPacket4 0x5811102⟩,
      ⟨1, 2, extendPacket4 0x3aa00528⟩,
      ⟨1, 3, extendPacket4 0x40700a20⟩,
      ⟨1, 4, extendPacket4 0x3a230b81⟩,
      ⟨2, 3, extendPacket4 0x478018b⟩,
      ⟨2, 4, extendPacket4 0x1d3⟩,
      ⟨2, 6, extendPacket4 0x72⟩,
      ⟨3, 4, extendPacket4 0x5020058⟩,
      ⟨3, 6, extendPacket4 0x72⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9e0047, extendPacket4 0x60043, extendPacket4 0x208a004b⟩,
      ⟨extendPacket4 0x4d000f, extendPacket4 0xb0047, extendPacket4 0x1089004b⟩,
      ⟨extendPacket4 0x430047, extendPacket4 0x150043, extendPacket4 0x30030000⟩], [
      ⟨0, 1, extendPacket4 0x20092588⟩,
      ⟨0, 2, extendPacket4 0x832101⟩,
      ⟨0, 3, extendPacket4 0x830000⟩,
      ⟨0, 4, extendPacket4 0x20090000⟩,
      ⟨1, 2, extendPacket4 0x100a0502⟩,
      ⟨1, 3, extendPacket4 0x100a0000⟩,
      ⟨1, 4, extendPacket4 0x10200000⟩,
      ⟨2, 4, extendPacket4 0x2a0000⟩,
      ⟨2, 6, extendPacket4 0x58⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x13001f, extendPacket4 0x3d004f, extendPacket4 0x2112004b⟩,
      ⟨extendPacket4 0x4e0007, extendPacket4 0x3e0063, extendPacket4 0x2112004b⟩], [
      ⟨0, 1, extendPacket4 0x20a02588⟩,
      ⟨0, 2, extendPacket4 0x2a2101⟩,
      ⟨0, 3, extendPacket4 0x18b⟩,
      ⟨0, 4, extendPacket4 0x1500000⟩,
      ⟨0, 5, extendPacket4 0x18b⟩,
      ⟨1, 2, extendPacket4 0x830502⟩,
      ⟨1, 3, extendPacket4 0x18b⟩,
      ⟨1, 4, extendPacket4 0x1500000⟩,
      ⟨1, 5, extendPacket4 0x18b⟩,
      ⟨2, 6, extendPacket4 0x58⟩,
      ⟨3, 6, extendPacket4 0x58⟩,
      ⟨5, 6, extendPacket4 0x58⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1560 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1560 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1560 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560
