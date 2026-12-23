import Levine.ChartWalshData.SignedPivot3_551Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x5800580058003e0077005c00110062], 6, ![
    ⟨extendPacket2 0x710071007100710071007100220071, extendPacket2 0x42014201420142014201420167224201⟩,
    ⟨extendPacket2 0x220022002200220022002200640064, extendPacket2 0x6722672267226722672267226f386f38⟩,
    ⟨extendPacket2 0x3c003c003c003c0008003400080008, extendPacket2 0x6a806a806a806a87f8079287f807f80⟩,
    ⟨extendPacket2 0x480048004800400074004800710010, extendPacket2 0x69846984698416046f2c698442010014⟩,
    ⟨extendPacket2 0x500050005000580050005000400022, extendPacket2 0x16101610161069901610161016046722⟩,
    ⟨extendPacket2 0x680068006800680060006800600060, extendPacket2 0x68c068c068c068c0174068c017401740⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2100210021003100080016001d0015, extendPacket2 0x1100110011000900040006000e0003, extendPacket2 0x441144114411500507801e0050282d00⟩,
      ⟨extendPacket2 0x7600760076007c002a007c00130008, extendPacket2 0x2600260026000c0006000c00190004, extendPacket2 0x9420942094210a408a210a430037800⟩,
      ⟨extendPacket2 0x1c001c001c000b0005000d001b0011, extendPacket2 0x2c002c002c00130009000d001d0021, extendPacket2 0x528052805284c800c21028548035500⟩,
      ⟨extendPacket2 0x40004000400150003001500040015, extendPacket2 0x340034003400150013001500220003, extendPacket2 0x4830483048300c2103030c2128280000⟩,
      ⟨extendPacket2 0x1f001f001f003100080016001d0015, extendPacket2 0x3f003f003f000900040006000e0003, extendPacket2 0x4b004b004b00000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x21b021b021b425c02d7000060012802⟩,
      ⟨0, 2, extendPacket2 0x21b021b021b0225094208661866534a⟩,
      ⟨0, 3, extendPacket2 0x21b021b021b505702f102d725a40000⟩,
      ⟨0, 4, extendPacket2 0x41a041a041a408b0601060120a00000⟩,
      ⟨0, 5, extendPacket2 0x40474047404700000000000020a0438a⟩,
      ⟨1, 2, extendPacket2 0x445d445d445d06010ea31854184c2b03⟩,
      ⟨1, 3, extendPacket2 0xf430f430f43000007e1000008880000⟩,
      ⟨1, 4, extendPacket2 0x62b062b062b088801c6060108a20000⟩,
      ⟨1, 5, extendPacket2 0x72d072d072d00000000000008880601⟩,
      ⟨2, 3, extendPacket2 0x8a208a208a210f60942103203050000⟩,
      ⟨2, 4, extendPacket2 0x21b021b021b08a200000866120b0000⟩,
      ⟨2, 5, extendPacket2 0x8a208a208a20000000000000000110a⟩,
      ⟨3, 4, extendPacket2 0x88808880888000000000000468a0000⟩,
      ⟨3, 5, extendPacket2 0x1ca01ca01ca00000000000000000000⟩,
      ⟨4, 5, extendPacket2 0x2d702d702d700000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e001e001e000a000d001b002a001d, extendPacket2 0x600060006002a000d000b00050007, extendPacket2 0x208a208a208a1860002d442208a25028⟩,
      ⟨extendPacket2 0x1b001b001b0014000b002100150005, extendPacket2 0xb000b000b002c00170011000a000b, extendPacket2 0x8a208a208a278000033441128282828⟩,
      ⟨extendPacket2 0x5000500050012000e0003000e0004, extendPacket2 0xd000d000d0032001e001300170022, extendPacket2 0x2828282828286600001e0033208a7800⟩,
      ⟨extendPacket2 0x1e001e001e000c000d001b002a001d, extendPacket2 0x6000600060034000d000b00050007, extendPacket2 0x6600000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x204620462046425c06270725002a2802⟩,
      ⟨0, 2, extendPacket2 0xcc00cc00cc4284000042762828534a⟩,
      ⟨0, 3, extendPacket2 0x2fd435220a00000⟩,
      ⟨0, 4, extendPacket2 0x42844451464e216a0000⟩,
      ⟨0, 5, extendPacket2 0x438a⟩,
      ⟨1, 2, extendPacket2 0x2a002a002a26a1185452440888032b⟩,
      ⟨1, 3, extendPacket2 0x280228022802722008ae062b08882828⟩,
      ⟨1, 4, extendPacket2 0x2a0d52801633002a0000⟩,
      ⟨1, 5, extendPacket2 0x1e00000000000002b03⟩,
      ⟨2, 3, extendPacket2 0x8880888088812d30000000000000000⟩,
      ⟨2, 4, extendPacket2 0x8a20000000001ca0000⟩,
      ⟨2, 5, extendPacket2 0xf2000000000000110a⟩,
      ⟨3, 4, extendPacket2 0x2fd000000000000⟩,
      ⟨3, 5, extendPacket2 0xd80000000000000000⟩,
      ⟨4, 5, extendPacket2 0x1ca0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3c003c003c003c0006000f00080018, extendPacket2 0x4000400040004001a00270004000c, extendPacket2 0x2a802a802a802a81e00208a1e002a80⟩,
      ⟨extendPacket2 0x300030003001e0011001400060019, extendPacket2 0x130013001300060021002c00130025, extendPacket2 0x122112211221208a144128281e002a80⟩,
      ⟨extendPacket2 0x1d001d001d00130019001a00080018, extendPacket2 0x1500150015000b002500320004000c, extendPacket2 0x10891089108922220a4108a200000000⟩], [
      ⟨0, 1, extendPacket2 0x6010601060124760510216a06012802⟩,
      ⟨0, 2, extendPacket2 0x2fd02fd02fd00001b45002a0c6c01ca⟩,
      ⟨0, 3, extendPacket2 0x4652000001ca00000000⟩,
      ⟨0, 4, extendPacket2 0x46464646464600000000000014200000⟩,
      ⟨0, 5, extendPacket2 0x438a⟩,
      ⟨1, 2, extendPacket2 0x2310231023122af0a75002a18660000⟩,
      ⟨1, 3, extendPacket2 0x602b0601282800002b03⟩,
      ⟨1, 4, extendPacket2 0x524c524c524c000015c0010e08a20000⟩,
      ⟨1, 5, extendPacket2 0x601000000006001⟩,
      ⟨2, 3, extendPacket2 0x18720888000001ca⟩,
      ⟨2, 4, extendPacket2 0x12ed12ed12ed00001b450866120b0000⟩,
      ⟨2, 5, extendPacket2 0x1854000000000888⟩,
      ⟨3, 4, extendPacket2 0x1ca00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1900190019000d00140018000c000d, extendPacket2 0x2100210021000d002800180026000f, extendPacket2 0xa410a410a41420960602a80066002a8⟩,
      ⟨extendPacket2 0x7000700070019001c00190002000c, extendPacket2 0x27002700270021002c002100310026, extendPacket2 0x4803480348030a4106602a80066002a8⟩,
      ⟨extendPacket2 0x200020002000700120018000c000d, extendPacket2 0x2a002a002a0027003200180026000f, extendPacket2 0x42424242424248486600000000000000⟩], [
      ⟨0, 1, extendPacket2 0x21b021b021b46784250631c07e1002a⟩,
      ⟨0, 2, extendPacket2 0x40474047404740a100004a10172501ca⟩,
      ⟨0, 3, extendPacket2 0x4290429042900601425001ca00000000⟩,
      ⟨0, 4, extendPacket2 0x7e10000⟩,
      ⟨0, 5, extendPacket2 0xcc00cc00cc408b0000000010c4438a⟩,
      ⟨1, 2, extendPacket2 0x10601060106425c1731524400000000⟩,
      ⟨1, 3, extendPacket2 0x8a208a208a24079245022990000032b⟩,
      ⟨1, 4, extendPacket2 0x8886600336100000000⟩,
      ⟨1, 5, extendPacket2 0x1e001e001e002fd3190229909424829⟩,
      ⟨2, 3, extendPacket2 0x1e001e001e0002a00000000000001ca⟩,
      ⟨2, 4, extendPacket2 0x86600000000⟩,
      ⟨2, 5, extendPacket2 0x8a208a208a2087a2140000009420888⟩,
      ⟨3, 4, extendPacket2 0x1ca00000000⟩,
      ⟨3, 5, extendPacket2 0x1ca01ca01ca00000000088800000000⟩,
      ⟨4, 5, extendPacket2 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x180018001800180017000e00170001, extendPacket2 0x18001800180018003b001e003b0029, extendPacket2 0x1e001e001e001e00004b6006004b0055⟩,
      ⟨extendPacket2 0x6000600060006001f0002001f0009, extendPacket2 0x1e001e001e001e003f002a003f002d, extendPacket2 0x1e001e001e001e00004b6006004b0055⟩], [
      ⟨0, 1, extendPacket2 0x510474000000000⟩,
      ⟨0, 2, extendPacket2 0x3110000032f0301⟩,
      ⟨0, 3, extendPacket2 0x1ca05040000⟩,
      ⟨0, 4, extendPacket2 0x4686464e52800000⟩,
      ⟨0, 5, extendPacket2 0x42981124438a⟩,
      ⟨1, 2, extendPacket2 0x5d005d005d005c403377117002a0301⟩,
      ⟨1, 3, extendPacket2 0x888088808881221000001e000000000⟩,
      ⟨1, 4, extendPacket2 0x12211221122108885280334b00000000⟩,
      ⟨1, 5, extendPacket2 0x3190239708a24b02⟩,
      ⟨2, 3, extendPacket2 0x942094209421221002a01240305001c⟩,
      ⟨2, 4, extendPacket2 0x12211221122109420000000000000000⟩,
      ⟨2, 5, extendPacket2 0x2140000009420942⟩,
      ⟨3, 4, extendPacket2 0x10e468a0000⟩,
      ⟨3, 5, extendPacket2 0x10e00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 551 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 551 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 551 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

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

end Levine.ChartWalshPrice.SignedPivot3_551
