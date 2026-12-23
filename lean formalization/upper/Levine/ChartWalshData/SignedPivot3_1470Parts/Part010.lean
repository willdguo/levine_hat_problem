import Levine.ChartWalshData.SignedPivot3_1470Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 7 2 [0x5d005d005f0053], 6, ![
    ⟨extendPacket6 0x22002200110011, extendPacket6 0x6362636255015501⟩,
    ⟨extendPacket6 0x11001100420054, extendPacket6 0x550155017e626028⟩,
    ⟨extendPacket6 0x34003400340008, extendPacket6 0x7d287d287d287f80⟩,
    ⟨extendPacket6 0x20002000200042, extendPacket6 0x504050405047e62⟩,
    ⟨extendPacket6 0x50005000500020, extendPacket6 0x1850185018500504⟩,
    ⟨extendPacket6 0x68006800680050, extendPacket6 0x6280628062801850⟩], [
    ⟨16, [
      ⟨extendPacket6 0x11001100250007, extendPacket6 0x200020005000b, extendPacket6 0x550055002828004b⟩,
      ⟨extendPacket6 0x700070005000f, extendPacket6 0x70007000d000f, extendPacket6 0x30303030909004b⟩,
      ⟨extendPacket6 0x2000200030007, extendPacket6 0x900090013000b, extendPacket6 0x606060621210000⟩,
      ⟨extendPacket6 0x31003100250007, extendPacket6 0xa000a0005000b, extendPacket6 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket6 0x3a703a704256184⟩,
      ⟨0, 2, extendPacket6 0x282028201276001⟩,
      ⟨0, 3, extendPacket6 0x68f068f15190000⟩,
      ⟨0, 4, extendPacket6 0x10d0000⟩,
      ⟨1, 2, extendPacket6 0x125012520a0410e⟩,
      ⟨1, 3, extendPacket6 0x549f549f1d290000⟩,
      ⟨1, 4, extendPacket6 0x20a00000⟩,
      ⟨2, 3, extendPacket6 0x2a0052⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x5000500060003, extendPacket6 0xe000e001e0029, extendPacket6 0xc210c21140a0033⟩,
      ⟨extendPacket6 0xb000b000f000b, extendPacket6 0x3300330027002d, extendPacket6 0xc210c21140a0033⟩], [
      ⟨0, 1, extendPacket6 0x1250125057a6184⟩,
      ⟨0, 2, extendPacket6 0x8600860002a6001⟩,
      ⟨0, 3, extendPacket6 0x4589458900000000⟩,
      ⟨0, 4, extendPacket6 0x14460000⟩,
      ⟨0, 5, extendPacket6 0x14140000⟩,
      ⟨1, 2, extendPacket6 0x427042700004124⟩,
      ⟨1, 3, extendPacket6 0x4589458915330000⟩,
      ⟨1, 4, extendPacket6 0x40d040d002a0000⟩,
      ⟨1, 5, extendPacket6 0x40d040d002a0000⟩,
      ⟨2, 3, extendPacket6 0x8320832002a0052⟩,
      ⟨2, 4, extendPacket6 0x8600860002a0000⟩,
      ⟨2, 5, extendPacket6 0x8320832002a0052⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x25002500110019, extendPacket6 0x6000600010005, extendPacket6 0x2828282855002a80⟩,
      ⟨extendPacket6 0xc000c0076001e, extendPacket6 0x3400340006000e, extendPacket6 0x2d002d003486180⟩,
      ⟨extendPacket6 0x9000900310028, extendPacket6 0x3a003a00090014, extendPacket6 0x8c408c450055280⟩,
      ⟨extendPacket6 0xe000e000a007c, extendPacket6 0x3d003d002a0016, extendPacket6 0x1e001e08a210a4⟩,
      ⟨extendPacket6 0x220022007a006d, extendPacket6 0x1000100320017, extendPacket6 0x2222222204b0002d⟩,
      ⟨extendPacket6 0x250025000c0015, extendPacket6 0x6000600340023, extendPacket6 0x780909⟩,
      ⟨extendPacket6 0x25002500090019, extendPacket6 0x6000600390005, extendPacket6 0x28050000⟩,
      ⟨extendPacket6 0x25002500420019, extendPacket6 0x6000600020005, extendPacket6 0x22220000⟩], [
      ⟨0, 1, extendPacket6 0x615c615c7ad01116⟩,
      ⟨0, 2, extendPacket6 0x2dba2dba0502238d⟩,
      ⟨0, 3, extendPacket6 0x462e462e50900528⟩,
      ⟨0, 4, extendPacket6 0xa9a0a9a154b549f⟩,
      ⟨0, 5, extendPacket6 0x43064306470b408b⟩,
      ⟨1, 2, extendPacket6 0x2a002a07f8093d⟩,
      ⟨1, 3, extendPacket6 0x4184418422226001⟩,
      ⟨1, 4, extendPacket6 0x3a71002a⟩,
      ⟨1, 5, extendPacket6 0x418441846053408b⟩,
      ⟨2, 3, extendPacket6 0x93d093d000001fd⟩,
      ⟨2, 4, extendPacket6 0x84a084a00781211⟩,
      ⟨2, 5, extendPacket6 0xa9a0a9a002a0945⟩,
      ⟨3, 4, extendPacket6 0x520052010d0528⟩,
      ⟨3, 5, extendPacket6 0x2820282038f0000⟩,
      ⟨4, 5, extendPacket6 0x2820000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x41004100140011, extendPacket6 0x120012000c0001, extendPacket6 0x4411441150285500⟩,
      ⟨extendPacket6 0x75007500640031, extendPacket6 0x16001600140011, extendPacket6 0x3048304800785005⟩,
      ⟨extendPacket6 0x70007000750074, extendPacket6 0x18001800150012, extendPacket6 0x1414141430480528⟩,
      ⟨extendPacket6 0x61006100440027, extendPacket6 0x1a001a001c001b, extendPacket6 0x5500556018004b⟩,
      ⟨extendPacket6 0x4400440014006a, extendPacket6 0x1c001c000c001c, extendPacket6 0x6018601800000066⟩], [
      ⟨0, 1, extendPacket6 0x6124612420a04589⟩,
      ⟨0, 2, extendPacket6 0x41844184002a410e⟩,
      ⟨0, 3, extendPacket6 0x20a020a0000001d7⟩,
      ⟨0, 4, extendPacket6 0x50c2440c⟩,
      ⟨1, 2, extendPacket6 0x113c113c00004223⟩,
      ⟨1, 3, extendPacket6 0x549f549f30e902fa⟩,
      ⟨2, 3, extendPacket6 0x2a002a00000052⟩,
      ⟨2, 4, extendPacket6 0x520052002a1116⟩,
      ⟨3, 4, extendPacket6 0x52005200520185⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x5500550056004a, extendPacket6 0x1e001e000e000c, extendPacket6 0x5050505060601e0⟩,
      ⟨extendPacket6 0x7700770070000c, extendPacket6 0x1f001f00180026, extendPacket6 0x120c120c11440660⟩,
      ⟨extendPacket6 0x79007900790053, extendPacket6 0x22002200210009, extendPacket6 0x3480348007800303⟩,
      ⟨extendPacket6 0x4d004d002a005b, extendPacket6 0x2600260022000d, extendPacket6 0x4209420910c20483⟩,
      ⟨extendPacket6 0x4800480056004a, extendPacket6 0x280028000e000c, extendPacket6 0x6180618000000000⟩], [
      ⟨0, 1, extendPacket6 0x34cc34cc00006486⟩,
      ⟨0, 2, extendPacket6 0x458945890502238d⟩,
      ⟨0, 3, extendPacket6 0x612461240000440c⟩,
      ⟨0, 4, extendPacket6 0x2a802a800000000⟩,
      ⟨0, 5, extendPacket6 0x432c432c1394440c⟩,
      ⟨1, 2, extendPacket6 0x1414141402820000⟩,
      ⟨1, 3, extendPacket6 0x151b151b16ee4271⟩,
      ⟨1, 4, extendPacket6 0x1549154910490000⟩,
      ⟨1, 5, extendPacket6 0x549f549f06df40a1⟩,
      ⟨2, 3, extendPacket6 0x2a002a01270a42⟩,
      ⟨2, 4, extendPacket6 0x2a002a00000000⟩,
      ⟨2, 5, extendPacket6 0x2a002a00000a42⟩,
      ⟨3, 4, extendPacket6 0x10d0000⟩,
      ⟨3, 5, extendPacket6 0x2820282000008c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x16001600410008, extendPacket6 0x5000500110004, extendPacket6 0xa0a0a0a44116600⟩,
      ⟨extendPacket6 0x13001300120045, extendPacket6 0xb000b00120003, extendPacket6 0x1221122144222409⟩,
      ⟨extendPacket6 0x1400140023004d, extendPacket6 0xc000c001b0007, extendPacket6 0x5028502800334209⟩,
      ⟨extendPacket6 0x27002700410008, extendPacket6 0xf000f00110004, extendPacket6 0x4803480300000000⟩], [
      ⟨0, 1, extendPacket6 0x523a523a54e76486⟩,
      ⟨0, 2, extendPacket6 0x2a802a800000605⟩,
      ⟨0, 3, extendPacket6 0x2820282101b0000⟩,
      ⟨0, 4, extendPacket6 0x14460000⟩,
      ⟨1, 2, extendPacket6 0x1801180100002208⟩,
      ⟨1, 3, extendPacket6 0x10630000⟩,
      ⟨1, 4, extendPacket6 0x14140000⟩,
      ⟨2, 3, extendPacket6 0x818081800000000⟩,
      ⟨3, 4, extendPacket6 0x520000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x4a004a00260004, extendPacket6 0x21002100160022, extendPacket6 0x1e001e00a0a2828⟩,
      ⟨extendPacket6 0x64006400170042, extendPacket6 0x140014001f0008, extendPacket6 0x7800784b002222⟩,
      ⟨extendPacket6 0x430043001e0016, extendPacket6 0x1b001b0026000a, extendPacket6 0x21122112410a0a0a⟩,
      ⟨extendPacket6 0x7e007e00260004, extendPacket6 0x25002500160022, extendPacket6 0x208a208a00000000⟩], [
      ⟨0, 1, extendPacket6 0x63de63de0d184124⟩,
      ⟨0, 2, extendPacket6 0x262f262f00000000⟩,
      ⟨0, 3, extendPacket6 0x25da25da55924124⟩,
      ⟨0, 4, extendPacket6 0x21d721d741860000⟩,
      ⟨0, 5, extendPacket6 0x605360534304410e⟩,
      ⟨1, 2, extendPacket6 0x307⟩,
      ⟨1, 3, extendPacket6 0x1f81602b⟩,
      ⟨1, 4, extendPacket6 0x520052002a0000⟩,
      ⟨1, 5, extendPacket6 0x43064306002a602b⟩,
      ⟨2, 3, extendPacket6 0x945⟩,
      ⟨2, 4, extendPacket6 0x780078002a0000⟩,
      ⟨2, 5, extendPacket6 0x2a802a8002a0945⟩,
      ⟨3, 4, extendPacket6 0x52005200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x72007200620065, extendPacket6 0x110011000a0013, extendPacket6 0x33003300066002d⟩,
      ⟨extendPacket6 0x6300630073007b, extendPacket6 0x130013000b001d, extendPacket6 0x33003300660066⟩,
      ⟨extendPacket6 0x5700570062002f, extendPacket6 0x170017000a001f, extendPacket6 0x30303030000004b⟩], [
      ⟨0, 1, extendPacket6 0x2d002d0057a20a0⟩,
      ⟨0, 2, extendPacket6 0x28202820000210f⟩,
      ⟨0, 3, extendPacket6 0x141404ad⟩,
      ⟨0, 4, extendPacket6 0x551a⟩,
      ⟨1, 2, extendPacket6 0x12501250000032d⟩,
      ⟨1, 3, extendPacket6 0x151902fa⟩,
      ⟨1, 4, extendPacket6 0x52005200004124⟩,
      ⟨2, 4, extendPacket6 0x1116⟩,
      ⟨3, 4, extendPacket6 0x4ad⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x46004600530062, extendPacket6 0x15001500030018, extendPacket6 0x618061803030066⟩,
      ⟨extendPacket6 0x52005200470073, extendPacket6 0x190019000f0019, extendPacket6 0x606060603030066⟩,
      ⟨extendPacket6 0x66006600530062, extendPacket6 0x1d001d00030018, extendPacket6 0x1e001e00000000⟩], [
      ⟨0, 1, extendPacket6 0x5280000⟩,
      ⟨0, 2, extendPacket6 0x282028201270000⟩,
      ⟨0, 3, extendPacket6 0x2d002d01519057a⟩,
      ⟨0, 4, extendPacket6 0x440c⟩,
      ⟨1, 2, extendPacket6 0x502050202820000⟩,
      ⟨1, 3, extendPacket6 0x5020502179b0000⟩,
      ⟨1, 4, extendPacket6 0x40a1⟩,
      ⟨2, 3, extendPacket6 0x10f010f00000000⟩,
      ⟨3, 4, extendPacket6 0x52005200000528⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 1470 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470
