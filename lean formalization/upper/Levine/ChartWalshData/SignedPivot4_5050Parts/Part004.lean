import Levine.ChartWalshData.SignedPivot4_5050Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5050 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5050 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5050 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5050 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x7800780078007800030036003d00c6], 7, ![
    ⟨extendPacket0 0x7900790079007900b3007100c20011, extendPacket0 0x218121812181218114035e014a025541⟩,
    ⟨extendPacket0 0xca00ca00ca00ca00d400a2007900a2, extendPacket0 0x35823582358235825408414221814142⟩,
    ⟨extendPacket0 0xd400d400d400d40008000800d40008, extendPacket0 0x54085408540854087f807f8054087f80⟩,
    ⟨extendPacket0 0x480048004800480040004000400020, extendPacket0 0x75847584758475840a040a040a040144⟩,
    ⟨extendPacket0 0x500050005000500050003000580030, extendPacket0 0xa100a100a100a100a10015075900150⟩,
    ⟨extendPacket0 0x60006000600060006000d4006800b4, extendPacket0 0xb400b400b400b400b40540874c05f48⟩,
    ⟨extendPacket0 0xe000e000e000e000e0008000e800e0, extendPacket0 0x2d202d202d202d202d20266052a02d20⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe000e000e000e000fb000600160011, extendPacket0 0x40004000400040000d003a00050001, extendPacket0 0x2d002d002d002d0061801e00140a1441⟩,
      ⟨extendPacket0 0xf800f800f800f800f40080008c0031, extendPacket0 0x58005800580058002a004000140009, extendPacket0 0x42244224422442244444066001985005⟩,
      ⟨extendPacket0 0x8000800080008000fc00f9000e0021, extendPacket0 0x60006000600060002e0045001d0011, extendPacket0 0x660066006600660224401e040924411⟩,
      ⟨extendPacket0 0xf900f900f900f90017002a00110001, extendPacket0 0x61006100610061003b004600220019, extendPacket0 0x1e001e001e001e0030308a255000055⟩,
      ⟨extendPacket0 0x2000200020002001b001300160011, extendPacket0 0x6a006a006a006a004d004b00050001, extendPacket0 0x60066006600660060483112200000000⟩,
      ⟨extendPacket0 0x1a001a001a001a00fb000600160011, extendPacket0 0x72007200720072000d003a00050001, extendPacket0 0x8a208a208a208a20000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2140214021402140000345c200000000⟩,
      ⟨0, 2, extendPacket0 0x1e001e001e001e0631f499c10780000⟩,
      ⟨0, 3, extendPacket0 0x20a020a020a020a000004e02407a5002⟩,
      ⟨0, 4, extendPacket0 0x31e0044d34422⟩,
      ⟨0, 5, extendPacket0 0x214021402140214000031e0000000000⟩,
      ⟨0, 6, extendPacket0 0x1e001e001e001e015c31e0000000000⟩,
      ⟨1, 2, extendPacket0 0x44a544a544a544a5656143ce51e20000⟩,
      ⟨1, 3, extendPacket0 0x870087008700870000416b00000000⟩,
      ⟨1, 4, extendPacket0 0xe0e0e0e0e0e0e0e0000000001e00000⟩,
      ⟨1, 5, extendPacket0 0x7190719071907194421000005b80000⟩,
      ⟨1, 6, extendPacket0 0x14201420142014200000000000000000⟩,
      ⟨2, 3, extendPacket0 0x914000000000000⟩,
      ⟨2, 4, extendPacket0 0x44224422442244220a20000004a90000⟩,
      ⟨2, 5, extendPacket0 0x44224422442244222140000050020000⟩,
      ⟨2, 6, extendPacket0 0x15471547154715471089000000000000⟩,
      ⟨3, 4, extendPacket0 0x870087008700870000000000f1005f⟩,
      ⟨3, 5, extendPacket0 0x3370337033703370000000000000000⟩,
      ⟨3, 6, extendPacket0 0x1e001e001e001e00bc0007200000000⟩,
      ⟨4, 5, extendPacket0 0xa200a200a200a200000000004a90000⟩,
      ⟨4, 6, extendPacket0 0xbc0000000000000⟩,
      ⟨5, 6, extendPacket0 0x42e042e042e042e0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3100310031003100e0004600210019, extendPacket0 0x90009000900090040003200120005, extendPacket0 0x50055005500550052d00140a441120c1⟩,
      ⟨extendPacket0 0x5600560056005600f0001b00f20009, extendPacket0 0xe000e000e000e0058004f0031001d, extendPacket0 0x140a140a140a140a0924442242420055⟩,
      ⟨extendPacket0 0xfd00fd00fd00fd00f800f80009009c, extendPacket0 0x15001500150015005c005c003a002c, extendPacket0 0x4b004b004b004b004224528002d0210c⟩,
      ⟨extendPacket0 0x60006000600060080001c001f008c, extendPacket0 0x1e001e001e001e0060006c003f0034, extendPacket0 0x606060606060606066002a804830198⟩,
      ⟨extendPacket0 0x70007000700070004004600210019, extendPacket0 0x270027002700270072003200120005, extendPacket0 0x9090909090909096060000000000000⟩], [
      ⟨0, 1, extendPacket0 0x11691169116911690000145202d70000⟩,
      ⟨0, 2, extendPacket0 0x4a904a904a904a900005002442220a0⟩,
      ⟨0, 3, extendPacket0 0x16701670167016700005002407a005f⟩,
      ⟨0, 4, extendPacket0 0xa200a200a200a20000000000000005f⟩,
      ⟨0, 5, extendPacket0 0x870087008700870000142000f10000⟩,
      ⟨0, 6, extendPacket0 0xc5e0c5e0c5e0c5e000050700ad10000⟩,
      ⟨1, 2, extendPacket0 0x50855085508550856561422e44d30000⟩,
      ⟨1, 3, extendPacket0 0x400c400c400c400c4421408b00f10000⟩,
      ⟨1, 4, extendPacket0 0xaa70aa70aa70aa70000408b00000000⟩,
      ⟨1, 5, extendPacket0 0x45c1053b05490000⟩,
      ⟨1, 6, extendPacket0 0x1420422e00000000⟩,
      ⟨2, 3, extendPacket0 0x400c400c400c400c067d000044222140⟩,
      ⟨2, 4, extendPacket0 0x44224422442244222b6002a5000001e0⟩,
      ⟨2, 5, extendPacket0 0x42e042e042e042e273d079e442220a0⟩,
      ⟨2, 6, extendPacket0 0x1d34000000000000⟩,
      ⟨3, 4, extendPacket0 0x870087008700870000000000f1005f⟩,
      ⟨3, 5, extendPacket0 0x3b003b003b003b0000004a900f1005f⟩,
      ⟨3, 6, extendPacket0 0xbc000000ad10000⟩,
      ⟨4, 5, extendPacket0 0x1e004a90111005f⟩,
      ⟨4, 6, extendPacket0 0xb470b470b470b4701e0000000000000⟩,
      ⟨5, 6, extendPacket0 0xe0e0e0e0e0e0e0e079d04a900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1800180018001800080008005600f1, extendPacket0 0x1800180018001800040004000d0041, extendPacket0 0x78007800780078002d005500140a6060⟩,
      ⟨extendPacket0 0x1900190019001900f3003100e800e8, extendPacket0 0x210021002100210009000900400044, extendPacket0 0x20c120c120c120c10606500552805280⟩,
      ⟨extendPacket0 0xfc00fc00fc00fc009c0001003c00f9, extendPacket0 0x2c002c002c002c000e001900440045, extendPacket0 0x8c408c408c408c4210c050502a801e0⟩,
      ⟨extendPacket0 0x10001000100010007000800fe00f6, extendPacket0 0x390039003900390023000400450062, extendPacket0 0x50055005500550050a0a000044223300⟩], [
      ⟨0, 1, extendPacket0 0x142014201420142004aa43bc00001420⟩,
      ⟨0, 2, extendPacket0 0x44224422442244220a201420107879ea⟩,
      ⟨0, 3, extendPacket0 0x21c721c721c721c7067e1420407a0000⟩,
      ⟨0, 4, extendPacket0 0x21c721c721c721c7000004a900000000⟩,
      ⟨0, 5, extendPacket0 0x214021402140214004aa000000001136⟩,
      ⟨0, 6, extendPacket0 0x407a199e⟩,
      ⟨1, 2, extendPacket0 0x2d1d425c00002761⟩,
      ⟨1, 3, extendPacket0 0x67d411900000000⟩,
      ⟨1, 5, extendPacket0 0x108910891089108904a9000000000000⟩,
      ⟨2, 3, extendPacket0 0x87008700870087273d0000545a0000⟩,
      ⟨2, 4, extendPacket0 0xa200a200a200a200000034500000000⟩,
      ⟨2, 5, extendPacket0 0x46724672467246720a20000000002277⟩,
      ⟨2, 6, extendPacket0 0x568d1136⟩,
      ⟨3, 4, extendPacket0 0x87008700870087000002a500000000⟩,
      ⟨3, 5, extendPacket0 0x1e001e001e001e00000000000000000⟩,
      ⟨4, 6, extendPacket0 0xb470b470b470b470000000000000000⟩,
      ⟨5, 6, extendPacket0 0xe0e0e0e0e0e0e0e0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4900490049004900180049002a0008, extendPacket0 0x31003100310031001c001500410004, extendPacket0 0x20c120c120c120c1078020c108a23480⟩,
      ⟨extendPacket0 0xfa00fa00fa00fa000f00090013001e, extendPacket0 0x320032003200320027001d004b0026, extendPacket0 0x244224422442244204832a802121208a⟩,
      ⟨extendPacket0 0x99009900990099001300070005000f, extendPacket0 0x4100410041004100490023004e0027, extendPacket0 0xc210c210c210c2103030a412d00140a⟩,
      ⟨extendPacket0 0x2a002a002a002a00180049000b0008, extendPacket0 0x42004200420042001c001500530004, extendPacket0 0x8a208a208a208a20000000004830000⟩], [
      ⟨0, 1, extendPacket0 0x20a020a020a020a000034b396b1a1136⟩,
      ⟨0, 2, extendPacket0 0x2d74b394c240368⟩,
      ⟨0, 3, extendPacket0 0x30a200a200000⟩,
      ⟨0, 4, extendPacket0 0xaa70aa70aa70aa700000885408b0000⟩,
      ⟨0, 5, extendPacket0 0x2d702d702d702d700030885000016a8⟩,
      ⟨0, 6, extendPacket0 0x4a904a904a904a915c300000ad10000⟩,
      ⟨1, 2, extendPacket0 0x1e04119656225e9⟩,
      ⟨1, 3, extendPacket0 0xf10000⟩,
      ⟨1, 4, extendPacket0 0xe0e0e0e0e0e0e0e000001e004a90000⟩,
      ⟨1, 5, extendPacket0 0x67e067e067e067e000001e000000000⟩,
      ⟨1, 6, extendPacket0 0x42e042e042e042e15c0000002260000⟩,
      ⟨2, 3, extendPacket0 0x4a920a000000000⟩,
      ⟨2, 4, extendPacket0 0xe89034544220000⟩,
      ⟨2, 5, extendPacket0 0x4a90337000020a0⟩,
      ⟨2, 6, extendPacket0 0x914000000000000⟩,
      ⟨3, 4, extendPacket0 0x4a90000⟩,
      ⟨3, 6, extendPacket0 0xa200000⟩,
      ⟨4, 6, extendPacket0 0xbc0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xfe00fe00fe00fe00e8000f00070018, extendPacket0 0x46004600460046004400270027001c, extendPacket0 0x44224422442244225280208a0a413480⟩,
      ⟨extendPacket0 0x5000500050005003c009c00fc000e, extendPacket0 0x4d004d004d004d0046002c002c003e, extendPacket0 0x52805280528052802a8210c2a80208a⟩,
      ⟨extendPacket0 0x30003000300030014000e0049001f, extendPacket0 0x53005300530053006a003e0032003f, extendPacket0 0x3030303030303035028018620c1140a⟩,
      ⟨extendPacket0 0x1d001d001d001d00e8000f00070018, extendPacket0 0x55005500550055004400270027001c, extendPacket0 0x42094209420942090000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1670167016701671420422e0ad11136⟩,
      ⟨0, 2, extendPacket0 0x44a544a544a544a5142020a000000368⟩,
      ⟨0, 3, extendPacket0 0x142044220a200000⟩,
      ⟨0, 4, extendPacket0 0xbc00bc00bc00bc00000422e00000000⟩,
      ⟨0, 5, extendPacket0 0x3b003b003b003b01420422e00f116a8⟩,
      ⟨0, 6, extendPacket0 0x8700870087008700000000000000000⟩,
      ⟨1, 2, extendPacket0 0x442244224422442243bc2140205125e9⟩,
      ⟨1, 3, extendPacket0 0x4088422e20a00000⟩,
      ⟨1, 4, extendPacket0 0x870087008700870000408b24090000⟩,
      ⟨1, 5, extendPacket0 0x3b003b003b003b04088411905b80000⟩,
      ⟨1, 6, extendPacket0 0x1e001e001e001e015c0000000000000⟩,
      ⟨2, 3, extendPacket0 0x4a904a904a904a9054920a000000000⟩,
      ⟨2, 4, extendPacket0 0x400c400c400c400c000001e000000000⟩,
      ⟨2, 5, extendPacket0 0x3370337033703370000033700f120a0⟩,
      ⟨2, 6, extendPacket0 0x1420000000000000⟩,
      ⟨3, 4, extendPacket0 0x2a500000000⟩,
      ⟨3, 5, extendPacket0 0x4a900000000⟩,
      ⟨3, 6, extendPacket0 0x1e001e001e001e001e0000000000000⟩,
      ⟨4, 5, extendPacket0 0x1e00000⟩,
      ⟨5, 6, extendPacket0 0x4a9000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e001e001e001e008c00f100f00016, extendPacket0 0x60006000600060016004100580022, extendPacket0 0x208a208a208a208a0198606024240a0a⟩,
      ⟨extendPacket0 0xfb00fb00fb00fb000b001200800007, extendPacket0 0xb000b000b000b0055005200600023, extendPacket0 0x18601860186018604b0606006600a0a⟩,
      ⟨extendPacket0 0x9c009c009c009c001c00f100020016, extendPacket0 0xc000c000c000c006e004100690022, extendPacket0 0x210c210c210c210c0528000022440000⟩], [
      ⟨0, 1, extendPacket0 0x256e256e256e256e000043bc20a00516⟩,
      ⟨0, 2, extendPacket0 0x1e001e001e001e002d4213200000948⟩,
      ⟨0, 3, extendPacket0 0x248e248e248e248e00000000425c0000⟩,
      ⟨0, 4, extendPacket0 0x2d4422e00000000⟩,
      ⟨0, 5, extendPacket0 0xf10288⟩,
      ⟨0, 6, extendPacket0 0x1420007200000000⟩,
      ⟨1, 2, extendPacket0 0x42e042e042e042e02d4220500000549⟩,
      ⟨1, 3, extendPacket0 0x42e042e042e042e04a9000000000000⟩,
      ⟨1, 4, extendPacket0 0x67d000020a00000⟩,
      ⟨1, 5, extendPacket0 0x4a9000020a00000⟩,
      ⟨1, 6, extendPacket0 0x4a901e000000000⟩,
      ⟨2, 3, extendPacket0 0x42e042e042e042e0000000044220000⟩,
      ⟨2, 4, extendPacket0 0x220500000000⟩,
      ⟨2, 6, extendPacket0 0x1089000000000000⟩,
      ⟨3, 4, extendPacket0 0x2260000⟩,
      ⟨3, 5, extendPacket0 0x2d70000⟩,
      ⟨3, 6, extendPacket0 0x1e0000000f10000⟩,
      ⟨4, 5, extendPacket0 0x4a90000⟩,
      ⟨4, 6, extendPacket0 0x33401e002260000⟩,
      ⟨5, 6, extendPacket0 0x334000002260000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f001f001f001f001f001a00fb0006, extendPacket0 0x3f003f003f003f003f0056000b003a, extendPacket0 0x4830483048304833003112261800a0a⟩,
      ⟨extendPacket0 0x1b001b001b001b000300f600180017, extendPacket0 0x4b004b004b004b005100620018003b, extendPacket0 0x4830483048304833003112261800a0a⟩], [
      ⟨0, 1, extendPacket0 0x1423060c631c0516⟩,
      ⟨0, 2, extendPacket0 0x1670167016701671423500200000948⟩,
      ⟨0, 3, extendPacket0 0x1423000000000000⟩,
      ⟨0, 4, extendPacket0 0x870087008700870000500242ad0000⟩,
      ⟨0, 5, extendPacket0 0x870087008700871423500200000288⟩,
      ⟨0, 6, extendPacket0 0x870087008700870003000000000000⟩,
      ⟨1, 2, extendPacket0 0x870087008700872140416b00000549⟩,
      ⟨1, 4, extendPacket0 0x42e042e042e042e0000416b21400000⟩,
      ⟨1, 5, extendPacket0 0x42e042e042e042e000045c200000000⟩,
      ⟨1, 6, extendPacket0 0x100e100e100e100e15c0034503c60000⟩,
      ⟨2, 3, extendPacket0 0x2409000000000000⟩,
      ⟨2, 5, extendPacket0 0x2409000000000000⟩,
      ⟨2, 6, extendPacket0 0x15471547154715472409007200000000⟩,
      ⟨4, 6, extendPacket0 0x1e003c60000⟩,
      ⟨5, 6, extendPacket0 0x7200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050
