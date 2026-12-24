import Levine.ChartWalshData.SignedPivot5_1525Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1525 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1525 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x24002400f400530043003600640041, 0x9800980048001c001c002a00d800bc], 7, ![
    ⟨extendPacket0 0x590059013100390059003901710192, extendPacket0 0x2bc12bc111012a812bc12a8110112042⟩,
    ⟨extendPacket0 0x192019200fa01ac01ac009a00fa01ac, extendPacket0 0x204220421a82418841881bc21a824188⟩,
    ⟨extendPacket0 0x11801180090009a0118017801180118, extendPacket0 0x3b843b8402241bc23b843ac43b843b84⟩,
    ⟨extendPacket0 0x1ac01ac00240020002001ac01ac0128, extendPacket0 0x41884188782800500050418841883bd0⟩,
    ⟨extendPacket0 0x4000400168017800fa004001680059, extendPacket0 0x11001103ac03ac41a8201103ac02bc1⟩,
    ⟨extendPacket0 0x188018801c800800080008001880188, extendPacket0 0x39a039a038b002200220022039a039a0⟩,
    ⟨extendPacket0 0x1000100010001000100010001000100, extendPacket0 0x44004400440044004400440044004400⟩], [
    ⟨16, [
      ⟨extendPacket0 0x670067006a010f006e004e00690084, extendPacket0 0xb000b00060007001e000e0005000a, extendPacket0 0x4803480308a220c16018408c28056018⟩,
      ⟨extendPacket0 0x27002700240019010c010100270067, extendPacket0 0x1b001b00080009002a0015000b0013, extendPacket0 0x3030303282828500078111148034209⟩,
      ⟨extendPacket0 0x240024010200830014000e004e0069, extendPacket0 0x2800280016000d002e001e000e001c, extendPacket0 0x50285028224411113048019860062211⟩,
      ⟨extendPacket0 0x300030087001a004d006d00690084, extendPacket0 0x330033001b0024002f002d0005000a, extendPacket0 0x3300330004b19805028500500000000⟩,
      ⟨extendPacket0 0x6400640069010f006e004e00690084, extendPacket0 0x38003800250007001e000e0005000a, extendPacket0 0x18181818028500000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x918091812cf23a7440820cc10674408⟩,
      ⟨0, 2, extendPacket0 0x1067380402a8004630ed02a8⟩,
      ⟨0, 3, extendPacket0 0x46a046a0105b288d0000448754812064⟩,
      ⟨0, 4, extendPacket0 0x95b095b105b000031d00195000020d9⟩,
      ⟨0, 5, extendPacket0 0xbb00bb01067088822fc008f00000000⟩,
      ⟨1, 2, extendPacket0 0x1a47027102a8200539a72222⟩,
      ⟨1, 3, extendPacket0 0x44a544a51a7b0185000054811b85445b⟩,
      ⟨1, 4, extendPacket0 0x17e017e3003000047ad111c0000445b⟩,
      ⟨1, 5, extendPacket0 0xad00ad108901854408104000000000⟩,
      ⟨2, 3, extendPacket0 0x222210500051000066c42271⟩,
      ⟨2, 4, extendPacket0 0x10891089024600000000000000000053⟩,
      ⟨2, 5, extendPacket0 0x246108902a8004600000000⟩,
      ⟨3, 4, extendPacket0 0x13d013d205800000051011a00000053⟩,
      ⟨3, 5, extendPacket0 0x44a544a5000000000051448700000000⟩,
      ⟨4, 5, extendPacket0 0xad00ad000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1010101004e004e004e00230019008a, extendPacket0 0x150015000e00160016002300110005, extendPacket0 0x11111111600660066006030322110186⟩,
      ⟨extendPacket0 0x1a001a00030023008300c00172000e, extendPacket0 0x22002200230025001900300022000f, extendPacket0 0x11221122300330033003033022220186⟩,
      ⟨extendPacket0 0x1020102004d006d006d00630003008a, extendPacket0 0x260026002d00330027003300230005, extendPacket0 0x660066500550055005003300330000⟩,
      ⟨extendPacket0 0x890089004e004e004e00230019008a, extendPacket0 0x350035000e00160016002300110005, extendPacket0 0x550055000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x21f421f4105b66a566a5000002572037⟩,
      ⟨0, 2, extendPacket0 0x313e313e1067008f20050000208a20d9⟩,
      ⟨0, 3, extendPacket0 0x74370000200500000000208a⟩,
      ⟨0, 4, extendPacket0 0xee00ee00002005008f033d00110000⟩,
      ⟨0, 5, extendPacket0 0x20502050000208a008f02a800ff0000⟩,
      ⟨1, 2, extendPacket0 0x30ae30ae086656a61221000021482037⟩,
      ⟨1, 3, extendPacket0 0x44e600000000000000000180⟩,
      ⟨1, 4, extendPacket0 0x4487011a02a80000⟩,
      ⟨1, 5, extendPacket0 0x2464487448702a803840000⟩,
      ⟨2, 3, extendPacket0 0x280200001089000000002064⟩,
      ⟨2, 4, extendPacket0 0x102410240000100610060000208a0000⟩,
      ⟨2, 5, extendPacket0 0x122112210246005610060000208a0000⟩,
      ⟨3, 4, extendPacket0 0x8f000000000000⟩,
      ⟨3, 5, extendPacket0 0x648200000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x1900190000000560000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8a008a0017006e010f010f008a001a, extendPacket0 0x60006001f001e0013000b00160021, extendPacket0 0x10c210c248486006004b10c218061860⟩,
      ⟨extendPacket0 0x190019008400030017001a006a0014, extendPacket0 0x1100110038002d001700220026002e, extendPacket0 0x20c120c148483003004b10c218061860⟩,
      ⟨extendPacket0 0x4300430017004d010f010f008a001a, extendPacket0 0x230023001f003b0013000b00160021, extendPacket0 0x30033003000050050000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x430043088866a50000115a00002064⟩,
      ⟨0, 2, extendPacket0 0x304030400000008f00510000000038d8⟩,
      ⟨0, 3, extendPacket0 0x44080000000003b200002064⟩,
      ⟨0, 4, extendPacket0 0x20c920c900d220050000000000000000⟩,
      ⟨0, 5, extendPacket0 0x20c920c90000208a00000000000000bd⟩,
      ⟨1, 2, extendPacket0 0x208a208a0a2056a602a8000021483003⟩,
      ⟨1, 3, extendPacket0 0x646c00000000126703840000⟩,
      ⟨1, 4, extendPacket0 0x22cc000003a50000388b0000⟩,
      ⟨1, 5, extendPacket0 0x43004308884487000010cf1a470835⟩,
      ⟨2, 3, extendPacket0 0x44080000000000000000388b⟩,
      ⟨2, 4, extendPacket0 0x27a100601820000012c0000⟩,
      ⟨2, 5, extendPacket0 0x108910890000005600000000024602a8⟩,
      ⟨3, 4, extendPacket0 0x3840000⟩,
      ⟨3, 5, extendPacket0 0x4408000000000000000002a8⟩,
      ⟨4, 5, extendPacket0 0xee00560000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1525 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1525 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1525 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1525
