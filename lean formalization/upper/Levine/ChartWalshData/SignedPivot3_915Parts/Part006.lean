import Levine.ChartWalshData.SignedPivot3_915Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x5e004e00640063], 6, ![
    ⟨extendPacket2 0x51003100710031, extendPacket2 0x1101560112415601⟩,
    ⟨extendPacket2 0x32005200120004, extendPacket2 0x6532223266727878⟩,
    ⟨extendPacket2 0x44004400680068, extendPacket2 0x3c383c3838803880⟩,
    ⟨extendPacket2 0x70001000100010, extendPacket2 0x4714001400140014⟩,
    ⟨extendPacket2 0x20002000440052, extendPacket2 0x34003403c382232⟩,
    ⟨extendPacket2 0x68006800600060, extendPacket2 0x3880388047004700⟩], [
    ⟨16, [
      ⟨extendPacket2 0x12002700020014, extendPacket2 0x120007000a000a, extendPacket2 0x4422480322225028⟩,
      ⟨extendPacket2 0x7001100090052, extendPacket2 0x170011000d0010, extendPacket2 0x4b414120c12222⟩,
      ⟨extendPacket2 0x500007001a001f, extendPacket2 0x1800170026001f, extendPacket2 0x4444034801e0140a⟩,
      ⟨extendPacket2 0x1001a00130008, extendPacket2 0x190032002b0024, extendPacket2 0x5508a203036600⟩,
      ⟨extendPacket2 0xc000c00020014, extendPacket2 0x340034000a000a, extendPacket2 0x7802a800000000⟩], [
      ⟨0, 1, extendPacket2 0x147464b00431588⟩,
      ⟨0, 2, extendPacket2 0x15948892389420a⟩,
      ⟨0, 3, extendPacket2 0x1470000138a4408⟩,
      ⟨0, 4, extendPacket2 0x400100000602⟩,
      ⟨0, 5, extendPacket2 0x13c90602⟩,
      ⟨1, 2, extendPacket2 0x2a0cab20a0301d⟩,
      ⟨1, 3, extendPacket2 0x4721000000690000⟩,
      ⟨1, 4, extendPacket2 0x244015e0000332a⟩,
      ⟨1, 5, extendPacket2 0x16d0acb002a6280⟩,
      ⟨2, 3, extendPacket2 0x173000010890000⟩,
      ⟨2, 4, extendPacket2 0x9d60000001e⟩,
      ⟨2, 5, extendPacket2 0x1e0888138a0000⟩,
      ⟨3, 4, extendPacket2 0x2a⟩,
      ⟨3, 5, extendPacket2 0x3030000⟩,
      ⟨4, 5, extendPacket2 0x147000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x42000600120004, extendPacket2 0xa000e00020002, extendPacket2 0x2222001e42424830⟩,
      ⟨extendPacket2 0x13002c0011000b, extendPacket2 0xb002400210015, extendPacket2 0x300304b041414830⟩,
      ⟨extendPacket2 0x6001b00030004, extendPacket2 0xe002b00230002, extendPacket2 0x120c048303030000⟩,
      ⟨extendPacket2 0xd000d00120004, extendPacket2 0x2d002d00020002, extendPacket2 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket2 0x30370423444b51b4⟩,
      ⟨0, 2, extendPacket2 0x108916dd00005908⟩,
      ⟨0, 3, extendPacket2 0x1e065400000000⟩,
      ⟨0, 4, extendPacket2 0x5180⟩,
      ⟨0, 5, extendPacket2 0x14712ca064a0000⟩,
      ⟨1, 2, extendPacket2 0x10bd0acb00001835⟩,
      ⟨1, 3, extendPacket2 0x34025d00000000⟩,
      ⟨1, 4, extendPacket2 0x1835⟩,
      ⟨1, 5, extendPacket2 0x16d0acb41020000⟩,
      ⟨2, 3, extendPacket2 0x27008a200000000⟩,
      ⟨2, 5, extendPacket2 0x1e108900000000⟩,
      ⟨3, 5, extendPacket2 0x1e089600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1500160019000f, extendPacket2 0x5000600050017, extendPacket2 0x2409140a2a800483⟩,
      ⟨extendPacket2 0xb000b000b001b, extendPacket2 0x2300230007001d, extendPacket2 0x48304834c800483⟩,
      ⟨extendPacket2 0x1e001d0008000f, extendPacket2 0x26002500240017, extendPacket2 0x208a108966000000⟩], [
      ⟨0, 1, extendPacket2 0x3003109761881e03⟩,
      ⟨0, 2, extendPacket2 0x108916dd00005908⟩,
      ⟨0, 3, extendPacket2 0x501⟩,
      ⟨0, 5, extendPacket2 0x1089064a064a0000⟩,
      ⟨1, 2, extendPacket2 0x1c0f0acb08885180⟩,
      ⟨1, 3, extendPacket2 0x8a2⟩,
      ⟨1, 4, extendPacket2 0x303⟩,
      ⟨1, 5, extendPacket2 0x2c0c0acb64c10000⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x1089108900000000⟩,
      ⟨3, 4, extendPacket2 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x270017001b000c, extendPacket2 0x7001f000f0026, extendPacket2 0x480303484c800780⟩,
      ⟨extendPacket2 0x14000a00010018, extendPacket2 0x1c003a0029002c, extendPacket2 0x484801e055000780⟩,
      ⟨extendPacket2 0x1f001c0018000c, extendPacket2 0x3f003c002c0026, extendPacket2 0x4b02a819800000⟩], [
      ⟨0, 1, extendPacket2 0x4018065425801d00⟩,
      ⟨0, 2, extendPacket2 0x8881a5c3b885908⟩,
      ⟨0, 3, extendPacket2 0x159000000001588⟩,
      ⟨0, 4, extendPacket2 0x147014000000000⟩,
      ⟨0, 5, extendPacket2 0x1471a42050a0000⟩,
      ⟨1, 2, extendPacket2 0x8880ee84c805180⟩,
      ⟨1, 3, extendPacket2 0x416b000000001801⟩,
      ⟨1, 4, extendPacket2 0x415f000000000000⟩,
      ⟨1, 5, extendPacket2 0x1e088844080303⟩,
      ⟨2, 3, extendPacket2 0x8a2000000000888⟩,
      ⟨2, 4, extendPacket2 0x896014000000000⟩,
      ⟨2, 5, extendPacket2 0x1e10890b8b0000⟩,
      ⟨3, 5, extendPacket2 0x303⟩,
      ⟨4, 5, extendPacket2 0x147014000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2c000100270042, extendPacket2 0x24001900130018, extendPacket2 0x4b0141448032222⟩,
      ⟨extendPacket2 0x180044000a001c, extendPacket2 0x280004002e002e, extendPacket2 0x55003030180602a8⟩,
      ⟨extendPacket2 0xa007300630003, extendPacket2 0x3a000b00030031, extendPacket2 0x8a2242400330303⟩,
      ⟨extendPacket2 0x44000100730007, extendPacket2 0x40019000b0033, extendPacket2 0x1818000060060909⟩,
      ⟨extendPacket2 0x76000100440059, extendPacket2 0x6001900100005, extendPacket2 0x410a000030302a80⟩], [
      ⟨0, 1, extendPacket2 0x11d020a0002a301d⟩,
      ⟨0, 2, extendPacket2 0x194612d428025180⟩,
      ⟨0, 3, extendPacket2 0x11d012ca001e0000⟩,
      ⟨0, 4, extendPacket2 0x14800043001e⟩,
      ⟨0, 5, extendPacket2 0x1946000000000000⟩,
      ⟨1, 2, extendPacket2 0x54ab26f4181f79a8⟩,
      ⟨1, 3, extendPacket2 0x442222fd61882828⟩,
      ⟨1, 4, extendPacket2 0x2a000069772828⟩,
      ⟨1, 5, extendPacket2 0x488e0000001e0337⟩,
      ⟨2, 3, extendPacket2 0x181f0888⟩,
      ⟨2, 4, extendPacket2 0x18010000⟩,
      ⟨2, 5, extendPacket2 0x896000018010888⟩,
      ⟨3, 4, extendPacket2 0x1e0000002a⟩,
      ⟨3, 5, extendPacket2 0x8880000001e0000⟩,
      ⟨4, 5, extendPacket2 0x88800000000001e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 915 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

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

end Levine.ChartWalshPrice.SignedPivot3_915
