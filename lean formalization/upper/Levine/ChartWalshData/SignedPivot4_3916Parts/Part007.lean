import Levine.ChartWalshData.SignedPivot4_3916Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3916 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3916 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x120012001200120011001200110031, 0x3c003c003c005d0024003d00580082], 6, ![
    ⟨extendPacket0 0x41004100410041004200c900220034, extendPacket0 0x5351535153515351606244d166027808⟩,
    ⟨extendPacket0 0xe400e400e400e4008800e4006c0008, extendPacket0 0x16181618161816181780161801987f80⟩,
    ⟨extendPacket0 0x720072007200720011007200990011, extendPacket0 0x60126012601260125541601242c15541⟩,
    ⟨extendPacket0 0x400040004000c80040004000c80030, extendPacket0 0x6040604060411840604060411840070⟩,
    ⟨extendPacket0 0xe800e800e800e800e400e800e80040, extendPacket0 0x11e011e011e011e0161811e011e00604⟩,
    ⟨extendPacket0 0x8000800080008000800080008000c2, extendPacket0 0x68006800680068006800680068000862⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb200b200b200e4008800e4006c0008, extendPacket0 0x2c002c002c00020002000200020002, extendPacket0 0xa140a140a1406180780061801981980⟩,
      ⟨extendPacket0 0x560056005600ba001100bb00e80015, extendPacket0 0x2e002e002e000c000400050010000d, extendPacket0 0x18061806180621125500048301e00909⟩,
      ⟨extendPacket0 0x1700170017001f0013001f0002001d, extendPacket0 0x2f002f002f000f000d000f0019000f, extendPacket0 0x3030303030324423003004b00661089⟩,
      ⟨extendPacket0 0x1a001a001a00e80008000c00060008, extendPacket0 0x3400340034001000220012002b0002, extendPacket0 0x11221122112201e02a8002d0001e0000⟩,
      ⟨extendPacket0 0xbf00bf00bf000c001b00e4006c0008, extendPacket0 0x37003700370012002f000200020002, extendPacket0 0x330033003302a84803000000000000⟩], [
      ⟨0, 1, extendPacket0 0x536053605365c26714a4caf021b088a⟩,
      ⟨0, 2, extendPacket0 0x2946618000c000001982⟩,
      ⟨0, 3, extendPacket0 0x17091709170911724840006100001803⟩,
      ⟨0, 4, extendPacket0 0x121012101210356000000c002620000⟩,
      ⟨0, 5, extendPacket0 0x2802000002030000⟩,
      ⟨1, 2, extendPacket0 0x2802280228026412054f4c0e02620181⟩,
      ⟨1, 3, extendPacket0 0x2160216021614811108001b103c0181⟩,
      ⟨1, 4, extendPacket0 0x103210321032007a0000021711c40000⟩,
      ⟨1, 5, extendPacket0 0x2802280228020000028c000000180000⟩,
      ⟨2, 3, extendPacket0 0x1c2001b01e00000⟩,
      ⟨2, 4, extendPacket0 0x3820000⟩,
      ⟨2, 5, extendPacket0 0x4803000002ae0000⟩,
      ⟨3, 4, extendPacket0 0xad0000⟩,
      ⟨3, 5, extendPacket0 0x2802000000ad0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe400e400e40013000200e8001f0004, extendPacket0 0x200020002001d00090010000f0009, extendPacket0 0x618061806183003006601e0004b0078⟩,
      ⟨extendPacket0 0x10001000100b6000a00b70084000c, extendPacket0 0x900090009001e002b00170012000b, extendPacket0 0x5500550055066000066033000780078⟩,
      ⟨extendPacket0 0xe800e800e800b30002000900bf0004, extendPacket0 0x100010001000250009002900370009, extendPacket0 0x1e001e001e04803000002d000330000⟩,
      ⟨extendPacket0 0xc000c000c0016000200e8001f0004, extendPacket0 0x1200120012002600090010000f0009, extendPacket0 0x2a802a802a81e000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x21602160216103600224e0200181108⟩,
      ⟨0, 2, extendPacket0 0x2a100000000000001982⟩,
      ⟨0, 3, extendPacket0 0x75a075a075a5a83000006da02030000⟩,
      ⟨0, 4, extendPacket0 0x356035603565a83000001e002620000⟩,
      ⟨0, 5, extendPacket0 0x5a27002200c002030000⟩,
      ⟨1, 2, extendPacket0 0x4a1106424a1400181850⟩,
      ⟨1, 3, extendPacket0 0x601060106010413050c060110890032⟩,
      ⟨1, 4, extendPacket0 0xbb00bb00bb04130000033710890000⟩,
      ⟨1, 5, extendPacket0 0x2c11030d021700b50000⟩,
      ⟨2, 3, extendPacket0 0x1b0780000003e30000⟩,
      ⟨2, 4, extendPacket0 0x1b0000012003e30000⟩,
      ⟨2, 5, extendPacket0 0x1b01c2000002cf0000⟩,
      ⟨3, 5, extendPacket0 0x28c000000000000⟩,
      ⟨4, 5, extendPacket0 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd000d000d000900b7001600b900b6, extendPacket0 0x1b001b001b002900150026001c0031, extendPacket0 0x420942094209280500331e0002850066⟩,
      ⟨extendPacket0 0xb300b300b3000500bf00b200bd00be, extendPacket0 0x2500250025003b0037002c002e0033, extendPacket0 0x48034803480328050033060602850066⟩,
      ⟨extendPacket0 0x1600160016000900b7005600b900b6, extendPacket0 0x260026002600290015002e001c0031, extendPacket0 0xa0a0a0a0a0a00000000180600000000⟩], [
      ⟨0, 1, extendPacket0 0x4c0f4c0f4c0f012500224e0200000000⟩,
      ⟨0, 2, extendPacket0 0x48034803480300000000000000000000⟩,
      ⟨0, 3, extendPacket0 0x4e194e194e1901e00000061a00000000⟩,
      ⟨0, 4, extendPacket0 0x4a154a154a1501810000000000000000⟩,
      ⟨0, 5, extendPacket0 0x4a154a154a1500000022000000000000⟩,
      ⟨1, 2, extendPacket0 0x2a0f2a0f2a0f00000601480303e30652⟩,
      ⟨1, 3, extendPacket0 0x1b001b001b01250000122410240000⟩,
      ⟨1, 4, extendPacket0 0x1b001b001b00000514000010450504⟩,
      ⟨1, 5, extendPacket0 0x2819281928192802030d000000000032⟩,
      ⟨2, 3, extendPacket0 0x281901e00000⟩,
      ⟨2, 4, extendPacket0 0x780000002030780⟩,
      ⟨2, 5, extendPacket0 0x181000002030000⟩,
      ⟨3, 4, extendPacket0 0x1440000000000cc0000⟩,
      ⟨3, 5, extendPacket0 0x280200ad0000⟩,
      ⟨4, 5, extendPacket0 0x28020294000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3916 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3916 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3916 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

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

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x790031], 7, ![
    ⟨extendPacket1 0xaa0042, extendPacket1 0x71826062⟩,
    ⟨extendPacket1 0xb400b4, extendPacket1 0x10081008⟩,
    ⟨extendPacket1 0x110088, extendPacket1 0x55411780⟩,
    ⟨extendPacket1 0xc80011, extendPacket1 0x11845541⟩,
    ⟨extendPacket1 0x500030, extendPacket1 0x6100070⟩,
    ⟨extendPacket1 0x600040, extendPacket1 0x6600604⟩,
    ⟨extendPacket1 0x800080, extendPacket1 0x68006800⟩], [
    ⟨16, [
      ⟨extendPacket1 0xb600f4, extendPacket1 0x2b0022, extendPacket1 0x2244120c⟩,
      ⟨extendPacket1 0xb90013, extendPacket1 0x2c0029, extendPacket1 0x2852222⟩,
      ⟨extendPacket1 0x130008, extendPacket1 0x2d0044, extendPacket1 0x33001980⟩,
      ⟨extendPacket1 0x60019, extendPacket1 0x5b004c, extendPacket1 0xa1420c1⟩,
      ⟨extendPacket1 0xbd0015, extendPacket1 0x5e005a, extendPacket1 0x550909⟩,
      ⟨extendPacket1 0x1a000a, extendPacket1 0x710065, extendPacket1 0x19800066⟩], [
      ⟨0, 1, extendPacket1 0x1812851⟩,
      ⟨0, 2, extendPacket1 0x386c0032⟩,
      ⟨0, 3, extendPacket1 0x70884862⟩,
      ⟨0, 4, extendPacket1 0x12b96001⟩,
      ⟨0, 5, extendPacket1 0x29052ad5⟩,
      ⟨0, 6, extendPacket1 0x10896033⟩,
      ⟨1, 2, extendPacket1 0x1070000⟩,
      ⟨1, 3, extendPacket1 0x86115b⟩,
      ⟨1, 4, extendPacket1 0x1089⟩,
      ⟨1, 5, extendPacket1 0x120d⟩,
      ⟨1, 6, extendPacket1 0x2802388b⟩,
      ⟨2, 3, extendPacket1 0x4982158d⟩,
      ⟨2, 4, extendPacket1 0x5571108⟩,
      ⟨2, 5, extendPacket1 0x5570504⟩,
      ⟨2, 6, extendPacket1 0x5572b07⟩,
      ⟨3, 4, extendPacket1 0x4803⟩,
      ⟨3, 5, extendPacket1 0x780⟩,
      ⟨3, 6, extendPacket1 0x28024982⟩,
      ⟨4, 5, extendPacket1 0x6010000⟩,
      ⟨4, 6, extendPacket1 0x6012802⟩,
      ⟨5, 6, extendPacket1 0x28020284⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e0088, extendPacket1 0x30004, extendPacket1 0x208a0780⟩,
      ⟨extendPacket1 0x110011, extendPacket1 0x40008, extendPacket1 0x41415500⟩,
      ⟨extendPacket1 0xf0084, extendPacket1 0x70012, extendPacket1 0x4b0078⟩,
      ⟨extendPacket1 0x2a000c, extendPacket1 0x410016, extendPacket1 0x19800078⟩,
      ⟨extendPacket1 0x34001d, extendPacket1 0x42001e, extendPacket1 0x78005280⟩], [
      ⟨0, 1, extendPacket1 0x61804850⟩,
      ⟨0, 2, extendPacket1 0x396b4850⟩,
      ⟨0, 6, extendPacket1 0x28840000⟩,
      ⟨1, 2, extendPacket1 0x1169138c⟩,
      ⟨1, 3, extendPacket1 0x1d2⟩,
      ⟨1, 6, extendPacket1 0x28020000⟩,
      ⟨2, 3, extendPacket1 0x780⟩,
      ⟨2, 4, extendPacket1 0x13be⟩,
      ⟨2, 6, extendPacket1 0x61060000⟩,
      ⟨3, 4, extendPacket1 0x4982⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xbb003c, extendPacket1 0x50006, extendPacket1 0x4830780⟩,
      ⟨extendPacket1 0x1c00b8, extendPacket1 0x2a0014, extendPacket1 0x5280660⟩,
      ⟨extendPacket1 0xd0002, extendPacket1 0x2e0021, extendPacket1 0x2d0066⟩,
      ⟨extendPacket1 0x5600ba, extendPacket1 0x4b0035, extendPacket1 0x18060186⟩,
      ⟨extendPacket1 0x18003c, extendPacket1 0x580006, extendPacket1 0x19800000⟩], [
      ⟨0, 1, extendPacket1 0x28020000⟩,
      ⟨0, 2, extendPacket1 0x743f01b3⟩,
      ⟨0, 3, extendPacket1 0x860000⟩,
      ⟨0, 4, extendPacket1 0x398c4862⟩,
      ⟨0, 5, extendPacket1 0x1810061⟩,
      ⟨0, 6, extendPacket1 0x48030000⟩,
      ⟨1, 2, extendPacket1 0x15390780⟩,
      ⟨1, 6, extendPacket1 0x28020000⟩,
      ⟨2, 3, extendPacket1 0x4b70652⟩,
      ⟨2, 4, extendPacket1 0x485⟩,
      ⟨2, 5, extendPacket1 0x4310485⟩,
      ⟨2, 6, extendPacket1 0x61060000⟩,
      ⟨3, 4, extendPacket1 0x4982⟩,
      ⟨3, 5, extendPacket1 0x860780⟩,
      ⟨3, 6, extendPacket1 0x860000⟩,
      ⟨4, 5, extendPacket1 0x284⟩,
      ⟨4, 6, extendPacket1 0x28020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x62001f, extendPacket1 0x9003f, extendPacket1 0x60063048⟩,
      ⟨extendPacket1 0x20034, extendPacket1 0x290042, extendPacket1 0x24427800⟩,
      ⟨extendPacket1 0xb200b0, extendPacket1 0x590050, extendPacket1 0xc124830⟩,
      ⟨extendPacket1 0x90004, extendPacket1 0x5c0052, extendPacket1 0x550078⟩,
      ⟨extendPacket1 0x17001f, extendPacket1 0x5f003f, extendPacket1 0x48030000⟩], [
      ⟨0, 1, extendPacket1 0x61067088⟩,
      ⟨0, 2, extendPacket1 0x5572851⟩,
      ⟨0, 3, extendPacket1 0x49044850⟩,
      ⟨0, 4, extendPacket1 0x4cb40000⟩,
      ⟨0, 5, extendPacket1 0x28022851⟩,
      ⟨0, 6, extendPacket1 0x1816001⟩,
      ⟨1, 2, extendPacket1 0x1071108⟩,
      ⟨1, 3, extendPacket1 0x1108⟩,
      ⟨1, 4, extendPacket1 0x32⟩,
      ⟨1, 5, extendPacket1 0x1089⟩,
      ⟨1, 6, extendPacket1 0x2802388b⟩,
      ⟨2, 3, extendPacket1 0x49040000⟩,
      ⟨2, 4, extendPacket1 0x4501108⟩,
      ⟨2, 5, extendPacket1 0x4500000⟩,
      ⟨2, 6, extendPacket1 0x4d540000⟩,
      ⟨3, 4, extendPacket1 0x864982⟩,
      ⟨3, 6, extendPacket1 0x866052⟩,
      ⟨4, 6, extendPacket1 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe40042, extendPacket1 0x120001, extendPacket1 0x6186060⟩,
      ⟨extendPacket1 0x6000b6, extendPacket1 0x200023, extendPacket1 0x6600066⟩,
      ⟨extendPacket1 0x84000e, extendPacket1 0x320037, extendPacket1 0x786006⟩], [
      ⟨0, 1, extendPacket1 0x6060⟩,
      ⟨0, 2, extendPacket1 0x6052⟩,
      ⟨0, 4, extendPacket1 0x2802⟩,
      ⟨0, 5, extendPacket1 0x11086060⟩,
      ⟨1, 4, extendPacket1 0x6010000⟩,
      ⟨1, 5, extendPacket1 0x106e0000⟩,
      ⟨2, 3, extendPacket1 0x652⟩,
      ⟨2, 4, extendPacket1 0x6600305⟩,
      ⟨2, 5, extendPacket1 0x7060504⟩,
      ⟨3, 4, extendPacket1 0x4982⟩,
      ⟨3, 5, extendPacket1 0x780⟩,
      ⟨4, 5, extendPacket1 0x2300284⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb00bc, extendPacket1 0x750046, extendPacket1 0xc214c80⟩,
      ⟨extendPacket1 0x15001b, extendPacket1 0x76006d, extendPacket1 0xc214c80⟩], [
      ⟨0, 1, extendPacket1 0x29056001⟩,
      ⟨0, 2, extendPacket1 0x64510485⟩,
      ⟨0, 5, extendPacket1 0x616001⟩,
      ⟨0, 6, extendPacket1 0x49044850⟩,
      ⟨1, 2, extendPacket1 0x5570485⟩,
      ⟨1, 5, extendPacket1 0x610000⟩,
      ⟨1, 6, extendPacket1 0x28022802⟩,
      ⟨2, 3, extendPacket1 0x284⟩,
      ⟨2, 5, extendPacket1 0x181⟩,
      ⟨2, 6, extendPacket1 0x61060000⟩,
      ⟨3, 5, extendPacket1 0x780⟩,
      ⟨3, 6, extendPacket1 0x4850⟩,
      ⟨5, 6, extendPacket1 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb00046, extendPacket1 0x700053, extendPacket1 0x60601818⟩,
      ⟨extendPacket1 0x400be, extendPacket1 0x720067, extendPacket1 0x780924⟩,
      ⟨extendPacket1 0xd600b2, extendPacket1 0xb0071, extendPacket1 0x60060a14⟩,
      ⟨extendPacket1 0xd90017, extendPacket1 0xc007b, extendPacket1 0x44444b00⟩,
      ⟨extendPacket1 0xfa00f6, extendPacket1 0x110003, extendPacket1 0x55005028⟩,
      ⟨extendPacket1 0x410046, extendPacket1 0x140053, extendPacket1 0x11110000⟩,
      ⟨extendPacket1 0x5f0046, extendPacket1 0x170053, extendPacket1 0x4b0000⟩], [
      ⟨0, 1, extendPacket1 0x70882830⟩,
      ⟨0, 2, extendPacket1 0x4c532830⟩,
      ⟨0, 3, extendPacket1 0x61060000⟩,
      ⟨0, 4, extendPacket1 0x28026001⟩,
      ⟨0, 5, extendPacket1 0x71096001⟩,
      ⟨0, 6, extendPacket1 0x71090061⟩,
      ⟨1, 2, extendPacket1 0x145f0000⟩,
      ⟨1, 3, extendPacket1 0x860000⟩,
      ⟨1, 4, extendPacket1 0x43110bb⟩,
      ⟨1, 5, extendPacket1 0x106e0284⟩,
      ⟨1, 6, extendPacket1 0x100f388b⟩,
      ⟨2, 3, extendPacket1 0x4d540504⟩,
      ⟨2, 4, extendPacket1 0x2300305⟩,
      ⟨2, 5, extendPacket1 0x7060504⟩,
      ⟨2, 6, extendPacket1 0x5362802⟩,
      ⟨3, 5, extendPacket1 0x780⟩,
      ⟨3, 6, extendPacket1 0x4850⟩,
      ⟨4, 5, extendPacket1 0x45002b6⟩,
      ⟨4, 6, extendPacket1 0x4312802⟩,
      ⟨5, 6, extendPacket1 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xbf0053, extendPacket1 0x770009, extendPacket1 0x4831122⟩,
      ⟨extendPacket1 0xc700e7, extendPacket1 0xf000b, extendPacket1 0x24092409⟩,
      ⟨extendPacket1 0x4e00db, extendPacket1 0x13000d, extendPacket1 0x208a2222⟩,
      ⟨extendPacket1 0xbf002d, extendPacket1 0x77000e, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0xbf00fa, extendPacket1 0x770015, extendPacket1 0x780⟩], [
      ⟨0, 1, extendPacket1 0x18138d8⟩,
      ⟨0, 2, extendPacket1 0x390a29e2⟩,
      ⟨0, 3, extendPacket1 0x71090181⟩,
      ⟨0, 4, extendPacket1 0x380d0000⟩,
      ⟨0, 5, extendPacket1 0x860000⟩,
      ⟨0, 6, extendPacket1 0x860000⟩,
      ⟨1, 2, extendPacket1 0x1108158d⟩,
      ⟨1, 3, extendPacket1 0x108901d2⟩,
      ⟨1, 4, extendPacket1 0x100f0000⟩,
      ⟨2, 3, extendPacket1 0x4db307d3⟩,
      ⟨2, 4, extendPacket1 0x6010780⟩,
      ⟨2, 5, extendPacket1 0x6010000⟩,
      ⟨2, 6, extendPacket1 0x4310000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3916 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3916 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3916 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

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

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x24000a], 7, ![
    ⟨extendPacket2 0x110011, extendPacket2 0x55415541⟩,
    ⟨extendPacket2 0x4200b4, extendPacket2 0x60621008⟩,
    ⟨extendPacket2 0x8800aa, extendPacket2 0x17807182⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x6040604⟩,
    ⟨extendPacket2 0xb40050, extendPacket2 0x10080610⟩,
    ⟨extendPacket2 0x500060, extendPacket2 0x6100660⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0x68006800⟩], [
    ⟨16, [
      ⟨extendPacket2 0x110011, extendPacket2 0x10001, extendPacket2 0x55004141⟩,
      ⟨extendPacket2 0x42001e, extendPacket2 0x20006, extendPacket2 0x6060208a⟩,
      ⟨extendPacket2 0x88000f, extendPacket2 0x40007, extendPacket2 0x780004b⟩,
      ⟨extendPacket2 0x20034, extendPacket2 0xa0042, extendPacket2 0x22447800⟩,
      ⟨extendPacket2 0x13002a, extendPacket2 0xb0044, extendPacket2 0x3031980⟩,
      ⟨extendPacket2 0xf40011, extendPacket2 0x180001, extendPacket2 0x120c0000⟩,
      ⟨extendPacket2 0x30011, extendPacket2 0x230001, extendPacket2 0x330000⟩,
      ⟨extendPacket2 0x6c0011, extendPacket2 0x340001, extendPacket2 0x1980000⟩], [
      ⟨0, 1, extendPacket2 0x49a05869⟩,
      ⟨0, 2, extendPacket2 0x141c396b⟩,
      ⟨0, 3, extendPacket2 0x7c30000⟩,
      ⟨0, 5, extendPacket2 0x159d0000⟩,
      ⟨0, 6, extendPacket2 0x6102⟩,
      ⟨1, 2, extendPacket2 0x2880⟩,
      ⟨1, 3, extendPacket2 0x2a960000⟩,
      ⟨1, 5, extendPacket2 0x2b60000⟩,
      ⟨1, 6, extendPacket2 0x2802⟩,
      ⟨2, 3, extendPacket2 0x6010000⟩,
      ⟨2, 4, extendPacket2 0x139c0000⟩,
      ⟨2, 5, extendPacket2 0x4950000⟩,
      ⟨2, 6, extendPacket2 0x2880⟩,
      ⟨3, 4, extendPacket2 0x121d0000⟩,
      ⟨4, 5, extendPacket2 0x121d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3c00bb, extendPacket2 0x140005, extendPacket2 0x7802442⟩,
      ⟨extendPacket2 0x120001, extendPacket2 0x220019, extendPacket2 0x42420055⟩,
      ⟨extendPacket2 0x1000e, extendPacket2 0x29001e, extendPacket2 0x1441001e⟩,
      ⟨extendPacket2 0x800b1, extendPacket2 0x440069, extendPacket2 0x19802424⟩,
      ⟨extendPacket2 0x1b0005, extendPacket2 0x4f006b, extendPacket2 0x4803002d⟩], [
      ⟨0, 1, extendPacket2 0x61c3145f⟩,
      ⟨0, 2, extendPacket2 0x5a5d745e⟩,
      ⟨0, 3, extendPacket2 0x5ec80454⟩,
      ⟨0, 4, extendPacket2 0x514135d⟩,
      ⟨0, 5, extendPacket2 0x58c91709⟩,
      ⟨0, 6, extendPacket2 0x388b743f⟩,
      ⟨1, 2, extendPacket2 0x356100b⟩,
      ⟨1, 3, extendPacket2 0x28020601⟩,
      ⟨1, 4, extendPacket2 0x123f⟩,
      ⟨1, 5, extendPacket2 0x43106a⟩,
      ⟨1, 6, extendPacket2 0x4803100b⟩,
      ⟨2, 3, extendPacket2 0x2a36⟩,
      ⟨2, 4, extendPacket2 0x2940337⟩,
      ⟨2, 5, extendPacket2 0x6012901⟩,
      ⟨2, 6, extendPacket2 0x1816001⟩,
      ⟨3, 6, extendPacket2 0x28020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xbe000a, extendPacket2 0x5e006c, extendPacket2 0x8a21122⟩,
      ⟨extendPacket2 0x1a0004, extendPacket2 0x660072, extendPacket2 0x11221818⟩,
      ⟨extendPacket2 0x180015, extendPacket2 0x6c0073, extendPacket2 0x19800909⟩,
      ⟨extendPacket2 0xbe000b, extendPacket2 0x5e0075, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x7088153d⟩,
      ⟨0, 2, extendPacket2 0x3d3f⟩,
      ⟨0, 3, extendPacket2 0x1108106a⟩,
      ⟨0, 4, extendPacket2 0x1c2125e⟩,
      ⟨0, 5, extendPacket2 0x1c20234⟩,
      ⟨0, 6, extendPacket2 0x60422802⟩,
      ⟨1, 2, extendPacket2 0x1810000⟩,
      ⟨1, 3, extendPacket2 0x220601⟩,
      ⟨1, 4, extendPacket2 0x28630234⟩,
      ⟨1, 5, extendPacket2 0x28630000⟩,
      ⟨1, 6, extendPacket2 0x48400000⟩,
      ⟨2, 3, extendPacket2 0x702⟩,
      ⟨2, 4, extendPacket2 0x1810337⟩,
      ⟨2, 5, extendPacket2 0x1810000⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨4, 5, extendPacket2 0x61⟩,
      ⟨4, 6, extendPacket2 0x28020000⟩,
      ⟨5, 6, extendPacket2 0x28020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb500b5, extendPacket2 0x39001b, extendPacket2 0x5050550⟩,
      ⟨extendPacket2 0xbc00ba, extendPacket2 0x54001c, extendPacket2 0x7800186⟩,
      ⟨extendPacket2 0x900be, extendPacket2 0x6d006e, extendPacket2 0x2850066⟩,
      ⟨extendPacket2 0xb500bf, extendPacket2 0x390077, extendPacket2 0x4b0⟩], [
      ⟨0, 1, extendPacket2 0x536⟩,
      ⟨0, 2, extendPacket2 0x18101e0⟩,
      ⟨0, 3, extendPacket2 0x7800702⟩,
      ⟨0, 4, extendPacket2 0x1810162⟩,
      ⟨0, 5, extendPacket2 0x660⟩,
      ⟨0, 6, extendPacket2 0x4950454⟩,
      ⟨1, 2, extendPacket2 0x82⟩,
      ⟨1, 3, extendPacket2 0x435⟩,
      ⟨2, 3, extendPacket2 0x2940780⟩,
      ⟨2, 4, extendPacket2 0x1810337⟩,
      ⟨2, 5, extendPacket2 0x7800082⟩,
      ⟨2, 6, extendPacket2 0x3150082⟩,
      ⟨3, 4, extendPacket2 0x2940234⟩,
      ⟨3, 5, extendPacket2 0x234⟩,
      ⟨3, 6, extendPacket2 0x2940234⟩,
      ⟨4, 5, extendPacket2 0x234⟩,
      ⟨4, 6, extendPacket2 0x234⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb600e4, extendPacket2 0x1a0012, extendPacket2 0x660618⟩,
      ⟨extendPacket2 0xa0060, extendPacket2 0x4e0020, extendPacket2 0x660660⟩,
      ⟨extendPacket2 0xb60084, extendPacket2 0x1a0032, extendPacket2 0x78⟩], [
      ⟨0, 2, extendPacket2 0x6420000⟩,
      ⟨0, 3, extendPacket2 0x7800000⟩,
      ⟨0, 4, extendPacket2 0x1c20660⟩,
      ⟨0, 5, extendPacket2 0x160a⟩,
      ⟨0, 6, extendPacket2 0x1c20000⟩,
      ⟨1, 2, extendPacket2 0x220000⟩,
      ⟨1, 3, extendPacket2 0x601⟩,
      ⟨1, 4, extendPacket2 0x220000⟩,
      ⟨1, 5, extendPacket2 0x106a⟩,
      ⟨1, 6, extendPacket2 0x220000⟩,
      ⟨2, 3, extendPacket2 0x5140000⟩,
      ⟨2, 4, extendPacket2 0x3150000⟩,
      ⟨2, 6, extendPacket2 0x3150000⟩,
      ⟨3, 4, extendPacket2 0x2940000⟩,
      ⟨3, 6, extendPacket2 0x2940000⟩,
      ⟨4, 5, extendPacket2 0x234⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb7001f, extendPacket2 0x33001f, extendPacket2 0x333003⟩,
      ⟨extendPacket2 0xb0014, extendPacket2 0x67006a, extendPacket2 0x337800⟩,
      ⟨extendPacket2 0xb7001b, extendPacket2 0x33006d, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x4803⟩,
      ⟨0, 2, extendPacket2 0x6015808⟩,
      ⟨0, 4, extendPacket2 0x181100b⟩,
      ⟨0, 5, extendPacket2 0x780100b⟩,
      ⟨0, 6, extendPacket2 0x1813809⟩,
      ⟨1, 2, extendPacket2 0x222802⟩,
      ⟨1, 4, extendPacket2 0x220000⟩,
      ⟨1, 6, extendPacket2 0x222802⟩,
      ⟨2, 4, extendPacket2 0x3152802⟩,
      ⟨2, 5, extendPacket2 0x5142802⟩,
      ⟨2, 6, extendPacket2 0x3152802⟩,
      ⟨4, 5, extendPacket2 0x2940000⟩,
      ⟨5, 6, extendPacket2 0x2940000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916
