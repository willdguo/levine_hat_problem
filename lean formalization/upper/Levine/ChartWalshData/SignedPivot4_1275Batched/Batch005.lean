import Levine.ChartWalshData.SignedPivot4_1275Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1275 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1275 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1275 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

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

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 8 3 [0x2b002b002b002b002400a700aa0029], 7, ![
    ⟨extendPacket4 0x3100310031003100910031003900fa, extendPacket4 0x55015501550155017f4155012a813582⟩,
    ⟨extendPacket4 0x6c006c006c006c00520072006c006c, extendPacket4 0x1880188018801886042601201880188⟩,
    ⟨extendPacket4 0xf200f200f200f20008000800fa0031, extendPacket4 0x4a024a024a024a027f807f8035825501⟩,
    ⟨extendPacket4 0x100010001000100010001000100010, extendPacket4 0x40004000400040004000400040004⟩,
    ⟨extendPacket4 0x800080008000800064006400880080, extendPacket4 0x2a102a102a102a107e087e0855902a10⟩,
    ⟨extendPacket4 0x400040004000400040004000400040, extendPacket4 0x6200620062006200620062006200620⟩,
    ⟨extendPacket4 0xa800a800a800a8008000a000a000a8, extendPacket4 0x55c055c055c055c02a102a402a4055c0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3100310031003100180021001e0096, extendPacket4 0x1000100010001000c000900160003, extendPacket4 0x5500550055005500078005050198140a⟩,
      ⟨extendPacket4 0xe000e000e000e0026001800270027, extendPacket4 0x1e001e001e001e001a000c00170017, extendPacket4 0x21122112211221120606078003030303⟩,
      ⟨extendPacket4 0xb200b200b200b2002e0029002c002c, extendPacket4 0x24002400240024001e000d00220022, extendPacket4 0x44224422442244220186028502a80780⟩,
      ⟨extendPacket4 0xd000d000d000d00010006000b001d, extendPacket4 0x2b002b002b002b0049001a00350026, extendPacket4 0x12211221122112210055001e00331089⟩,
      ⟨extendPacket4 0x190019001900190009000e001e0096, extendPacket4 0x51005100510051004d001e00160003, extendPacket4 0x22112211221122110055001e00000000⟩], [
      ⟨0, 1, extendPacket4 0x51835183518351830528000002610528⟩,
      ⟨0, 2, extendPacket4 0x247101810000309b⟩,
      ⟨0, 3, extendPacket4 0x514b514b514b514b0000000000000000⟩,
      ⟨0, 4, extendPacket4 0x657b657b657b657b061007c0011a0463⟩,
      ⟨0, 5, extendPacket4 0x546354635463546300000000026136c8⟩,
      ⟨0, 6, extendPacket4 0x408b408b408b408b23e0000000000000⟩,
      ⟨1, 2, extendPacket4 0x41c241c241c241c2209b0012009b0528⟩,
      ⟨1, 4, extendPacket4 0x201020102010201000000000009b0000⟩,
      ⟨1, 5, extendPacket4 0x2320232023202320000000002fa00ca⟩,
      ⟨1, 6, extendPacket4 0x2261000000000000⟩,
      ⟨2, 3, extendPacket4 0x40434043404340430000000000000000⟩,
      ⟨2, 4, extendPacket4 0x60536053605360530181052800002369⟩,
      ⟨2, 5, extendPacket4 0xc730c730c730c730000000002fa014b⟩,
      ⟨2, 6, extendPacket4 0x42b942b942b942b90338000000000000⟩,
      ⟨3, 4, extendPacket4 0x20102010201020100000000000000000⟩,
      ⟨3, 5, extendPacket4 0x2320232023202320000000000000000⟩,
      ⟨4, 5, extendPacket4 0xe410e410e410e410000000002fa2641⟩,
      ⟨4, 6, extendPacket4 0x20102010201020100000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2f002f002f002f0008000800390016, extendPacket4 0x170017001700170004000400010013, extendPacket4 0x483048304830483330007802a80140a⟩,
      ⟨extendPacket4 0x2c002c002c002c001100270005000d, extendPacket4 0x2200220022002200410013002b002e, extendPacket4 0x780078007800780111103030c211089⟩,
      ⟨extendPacket4 0x70007000700070019002f0022000b, extendPacket4 0x4700470047004700450017003c0035, extendPacket4 0x3030303030303032211048322220483⟩,
      ⟨extendPacket4 0x2f002f002f002f00080008000f0016, extendPacket4 0x170017001700170004000400470013, extendPacket4 0x4830000⟩], [
      ⟨0, 1, extendPacket4 0x33864e82be200ca⟩,
      ⟨0, 2, extendPacket4 0x3369678123a3309b⟩,
      ⟨0, 3, extendPacket4 0x2a631108⟩,
      ⟨0, 4, extendPacket4 0x456b456b456b456b0000000000001108⟩,
      ⟨0, 5, extendPacket4 0x4610461046104610000000002a6311c2⟩,
      ⟨0, 6, extendPacket4 0x18101810181018110ca0000009b0000⟩,
      ⟨1, 2, extendPacket4 0x181018101810181215943e2204304a9⟩,
      ⟨1, 3, extendPacket4 0xca⟩,
      ⟨1, 4, extendPacket4 0x18101810181018100000000000000ca⟩,
      ⟨1, 5, extendPacket4 0x18101810181018100000000026100ca⟩,
      ⟨1, 6, extendPacket4 0x2261000000000000⟩,
      ⟨2, 3, extendPacket4 0x432014b⟩,
      ⟨2, 4, extendPacket4 0x4043404340434043000007c020432369⟩,
      ⟨2, 5, extendPacket4 0x46104610461046100000000004320718⟩,
      ⟨2, 6, extendPacket4 0x2320232023202320338000004320000⟩,
      ⟨4, 5, extendPacket4 0x2610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e001e001e001e00120016000e0006, extendPacket4 0x1600160016001600220012001e001b, extendPacket4 0x410a410a410a410a4242121221120c12⟩,
      ⟨extendPacket4 0x1d001d001d001d001a00030015002a, extendPacket4 0x230023002300230026002300230039, extendPacket4 0x420942094209420909421212212108a2⟩,
      ⟨extendPacket4 0x1700170017001700270016001b001b, extendPacket4 0x4f004f004f004f00530012003d003d, extendPacket4 0x3030303030303034b000000003304b0⟩], [
      ⟨0, 1, extendPacket4 0xc800c800c800c80000001202610463⟩,
      ⟨0, 2, extendPacket4 0x456b456b456b456b0918000023a320d8⟩,
      ⟨0, 3, extendPacket4 0x1490149014901490000000022b90000⟩,
      ⟨0, 4, extendPacket4 0x6bf2142022b90000⟩,
      ⟨0, 5, extendPacket4 0x149014901490149410a16c820d8014b⟩,
      ⟨0, 6, extendPacket4 0x1810181018101816de2000000000000⟩,
      ⟨1, 2, extendPacket4 0x1490149014901490043000005b30000⟩,
      ⟨1, 3, extendPacket4 0x1810000⟩,
      ⟨1, 4, extendPacket4 0x1490149014901492261001205b30810⟩,
      ⟨1, 5, extendPacket4 0x1490149014901490000001203e00000⟩,
      ⟨1, 6, extendPacket4 0x2261000000000000⟩,
      ⟨2, 3, extendPacket4 0x2320232023202320000000000000000⟩,
      ⟨2, 4, extendPacket4 0x40434043404340430000064100002012⟩,
      ⟨2, 5, extendPacket4 0x46104610461046100000064102fa0528⟩,
      ⟨2, 6, extendPacket4 0x2320232023202320000000000000000⟩,
      ⟨3, 5, extendPacket4 0x2610000⟩,
      ⟨4, 5, extendPacket4 0x2fa0810⟩,
      ⟨5, 6, extendPacket4 0xe89000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1275 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1275 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1275 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275
