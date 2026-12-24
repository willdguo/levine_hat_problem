import Levine.ChartWalshData.SignedPivot4_3903Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3903 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3903 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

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

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xd300d300580059], 7, ![
    ⟨extendPacket4 0xd100d100d10022, extendPacket4 0x4a414a414a416602⟩,
    ⟨extendPacket4 0x540054002200f4, extendPacket4 0x7e687e6866026708⟩,
    ⟨extendPacket4 0xc800c800f40011, extendPacket4 0x6080608067085541⟩,
    ⟨extendPacket4 0x42004200800080, extendPacket4 0x6062606219041904⟩,
    ⟨extendPacket4 0x20002000500050, extendPacket4 0x64006406100610⟩,
    ⟨extendPacket4 0x50005000a000a0, extendPacket4 0x610061019601960⟩,
    ⟨extendPacket4 0xc000c000c800c8, extendPacket4 0x1f001f0060806080⟩], [
    ⟨16, [
      ⟨extendPacket4 0xd100d100d10056, extendPacket4 0x100010001000b, extendPacket4 0xa410a410a411806⟩,
      ⟨extendPacket4 0x420042005600b1, extendPacket4 0x80008000e0024, extendPacket4 0x6060606018060c21⟩,
      ⟨extendPacket4 0x1d001d00060002, extendPacket4 0x270027001e0029, extendPacket4 0x502850280a142424⟩,
      ⟨extendPacket4 0x12001200a00013, extendPacket4 0x2800280020002d, extendPacket4 0x2222222218603003⟩,
      ⟨extendPacket4 0x46004600030056, extendPacket4 0x2a002a0033000b, extendPacket4 0x1818181800330000⟩,
      ⟨extendPacket4 0xb000b00d10056, extendPacket4 0x2d002d0001000b, extendPacket4 0x33003300000000⟩], [
      ⟨0, 1, extendPacket4 0x7e4e7e4e047b0536⟩,
      ⟨0, 2, extendPacket4 0x63576357035620eb⟩,
      ⟨0, 3, extendPacket4 0x4a9b4a9b00000f08⟩,
      ⟨0, 4, extendPacket4 0x4cd50000⟩,
      ⟨0, 5, extendPacket4 0x4cd54cd50b73047a⟩,
      ⟨1, 2, extendPacket4 0x1169116903370536⟩,
      ⟨1, 3, extendPacket4 0x1169116913131b36⟩,
      ⟨1, 4, extendPacket4 0x408b0000⟩,
      ⟨1, 5, extendPacket4 0x23f223f2027a0000⟩,
      ⟨2, 3, extendPacket4 0x2e002e13130909⟩,
      ⟨2, 4, extendPacket4 0x3370000⟩,
      ⟨2, 5, extendPacket4 0x31903190356143e⟩,
      ⟨3, 4, extendPacket4 0x3370000⟩,
      ⟨3, 5, extendPacket4 0x11080824⟩,
      ⟨4, 5, extendPacket4 0x27a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19001900220004, extendPacket4 0x5000500020032, extendPacket4 0x20c120c166004848⟩,
      ⟨extendPacket4 0x16001600070015, extendPacket4 0xa000a00070036, extendPacket4 0x140a140a03480909⟩,
      ⟨extendPacket4 0xf000f00a4001e, extendPacket4 0xf000f00140043, extendPacket4 0x48304836018410a⟩,
      ⟨extendPacket4 0x400040001000f, extendPacket4 0x22002200190047, extendPacket4 0x304830480550004b⟩], [
      ⟨0, 1, extendPacket4 0x4593459344f00000⟩,
      ⟨0, 2, extendPacket4 0x604e604e4ece6357⟩,
      ⟨0, 3, extendPacket4 0x4f004f027a0601⟩,
      ⟨0, 4, extendPacket4 0x44f06001⟩,
      ⟨0, 5, extendPacket4 0x4490⟩,
      ⟨1, 2, extendPacket4 0x4593459323bd1312⟩,
      ⟨1, 3, extendPacket4 0x31cd31cd06011312⟩,
      ⟨1, 4, extendPacket4 0x60121a7⟩,
      ⟨1, 5, extendPacket4 0x31cd31cd00000000⟩,
      ⟨2, 3, extendPacket4 0x208a208a0b120d12⟩,
      ⟨2, 4, extendPacket4 0x23bd0061⟩,
      ⟨2, 5, extendPacket4 0x557⟩,
      ⟨2, 6, extendPacket4 0x614d⟩,
      ⟨3, 4, extendPacket4 0x21b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc000c000190022, extendPacket4 0x40004000410001, extendPacket4 0x1e001e002a806600⟩,
      ⟨extendPacket4 0x110011001800a4, extendPacket4 0x41004100580012, extendPacket4 0x5500550066006018⟩,
      ⟨extendPacket4 0x80008001f0006, extendPacket4 0x440044005f001b, extendPacket4 0x4b004b0004830618⟩,
      ⟨extendPacket4 0xc000c0001b0022, extendPacket4 0x400040006b0001, extendPacket4 0x48030000⟩], [
      ⟨0, 1, extendPacket4 0x318231826600672d⟩,
      ⟨0, 2, extendPacket4 0x690869080601072c⟩,
      ⟨0, 3, extendPacket4 0xb120601⟩,
      ⟨0, 4, extendPacket4 0x6014291⟩,
      ⟨0, 5, extendPacket4 0x4b990000⟩,
      ⟨0, 6, extendPacket4 0x518051800000000⟩,
      ⟨1, 2, extendPacket4 0x27a70000⟩,
      ⟨1, 3, extendPacket4 0x909021a⟩,
      ⟨1, 4, extendPacket4 0x408b21a7⟩,
      ⟨1, 5, extendPacket4 0x21b0000⟩,
      ⟨1, 6, extendPacket4 0x22910000⟩,
      ⟨2, 4, extendPacket4 0x72c⟩,
      ⟨2, 6, extendPacket4 0x319031922910000⟩,
      ⟨3, 4, extendPacket4 0x21a⟩,
      ⟨3, 6, extendPacket4 0x208a0000⟩,
      ⟨4, 6, extendPacket4 0x208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x15001500020011, extendPacket4 0x630063002a0004, extendPacket4 0x528052866004141⟩,
      ⟨extendPacket4 0xc000c003c0017, extendPacket4 0x6600660044001f, extendPacket4 0x618061807804141⟩,
      ⟨extendPacket4 0x30003001e0011, extendPacket4 0x69006900460004, extendPacket4 0x330033061800000⟩], [
      ⟨0, 1, extendPacket4 0x37803782ab44490⟩,
      ⟨0, 2, extendPacket4 0x4290074d⟩,
      ⟨0, 3, extendPacket4 0x378037842904291⟩,
      ⟨0, 4, extendPacket4 0x6001⟩,
      ⟨0, 5, extendPacket4 0x356035642900000⟩,
      ⟨0, 6, extendPacket4 0x64e064e621a0000⟩,
      ⟨1, 2, extendPacket4 0x518051824901645⟩,
      ⟨1, 3, extendPacket4 0x6100612d991312⟩,
      ⟨1, 4, extendPacket4 0x21a7⟩,
      ⟨1, 5, extendPacket4 0x356035624900000⟩,
      ⟨1, 6, extendPacket4 0x356035624900000⟩,
      ⟨2, 3, extendPacket4 0x61⟩,
      ⟨2, 4, extendPacket4 0x61⟩,
      ⟨2, 5, extendPacket4 0x319031900000000⟩,
      ⟨3, 5, extendPacket4 0x319031900000000⟩,
      ⟨3, 6, extendPacket4 0x319031900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7000700050018, extendPacket4 0x4b004b002d0058, extendPacket4 0x410a410a28282a80⟩,
      ⟨extendPacket4 0x1e001e00040009, extendPacket4 0x4e004e0034005c, extendPacket4 0x410a410a28282a80⟩], [
      ⟨0, 1, extendPacket4 0x25bc25bc24900000⟩,
      ⟨0, 2, extendPacket4 0x63186318041a0000⟩,
      ⟨0, 3, extendPacket4 0x2e002e09680601⟩,
      ⟨0, 4, extendPacket4 0x8440000⟩,
      ⟨0, 5, extendPacket4 0x12c0000⟩,
      ⟨0, 6, extendPacket4 0x518051800000000⟩,
      ⟨1, 2, extendPacket4 0x2e002e00001312⟩,
      ⟨1, 3, extendPacket4 0x22911312⟩,
      ⟨2, 3, extendPacket4 0x2e002e021b0d12⟩,
      ⟨2, 4, extendPacket4 0x208a0000⟩,
      ⟨2, 6, extendPacket4 0x31903190000208a⟩,
      ⟨3, 5, extendPacket4 0x610000⟩,
      ⟨4, 5, extendPacket4 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x5c005c001c001c, extendPacket4 0x460046006c006a, extendPacket4 0x1e001e001e002a8⟩,
      ⟨extendPacket4 0x1a001a001a000d, extendPacket4 0x6c006c0072006e, extendPacket4 0x1e001e001e002a8⟩], [
      ⟨0, 1, extendPacket4 0x66006600e240000⟩,
      ⟨0, 2, extendPacket4 0xe242290⟩,
      ⟨0, 3, extendPacket4 0x378037800000000⟩,
      ⟨0, 5, extendPacket4 0x946094600000601⟩,
      ⟨0, 6, extendPacket4 0x64e064e00000000⟩,
      ⟨1, 2, extendPacket4 0x20a420a42291014c⟩,
      ⟨1, 3, extendPacket4 0x20a420a42b980000⟩,
      ⟨1, 5, extendPacket4 0x20a420a400610356⟩,
      ⟨1, 6, extendPacket4 0x356035622910000⟩,
      ⟨2, 3, extendPacket4 0x20a420a40b120000⟩,
      ⟨2, 4, extendPacket4 0x21a60000⟩,
      ⟨2, 5, extendPacket4 0x208a208a00610536⟩,
      ⟨2, 6, extendPacket4 0x2291208a⟩,
      ⟨3, 5, extendPacket4 0x610000⟩,
      ⟨3, 6, extendPacket4 0x3190319208a0000⟩,
      ⟨4, 5, extendPacket4 0x610000⟩,
      ⟨4, 6, extendPacket4 0x208a0000⟩,
      ⟨5, 6, extendPacket4 0x909090900000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x540054006c003c, extendPacket4 0x2000200540042, extendPacket4 0x6060606001980780⟩,
      ⟨extendPacket4 0x850085001d001a, extendPacket4 0x3000300750071, extendPacket4 0x2409240952801980⟩,
      ⟨extendPacket4 0x9c009c0025000b, extendPacket4 0x6000600050075, extendPacket4 0x4c804c809094803⟩,
      ⟨extendPacket4 0x4d004d007400f4, extendPacket4 0x70007000c0002, extendPacket4 0x40a140a11e006600⟩,
      ⟨extendPacket4 0x54005400810033, extendPacket4 0x2000200110005, extendPacket4 0x44113003⟩], [
      ⟨0, 1, extendPacket4 0x25bc25bc00004490⟩,
      ⟨0, 2, extendPacket4 0x408b408b4df9072c⟩,
      ⟨0, 3, extendPacket4 0x1a1a0601⟩,
      ⟨0, 4, extendPacket4 0x21b408b⟩,
      ⟨0, 5, extendPacket4 0x4290641a⟩,
      ⟨0, 6, extendPacket4 0x4290268b⟩,
      ⟨1, 2, extendPacket4 0x579057906011624⟩,
      ⟨1, 3, extendPacket4 0x6011312⟩,
      ⟨1, 4, extendPacket4 0x60121a7⟩,
      ⟨1, 5, extendPacket4 0x22910000⟩,
      ⟨1, 6, extendPacket4 0x21a7⟩,
      ⟨2, 3, extendPacket4 0xb120d12⟩,
      ⟨2, 4, extendPacket4 0x21b1025⟩,
      ⟨2, 5, extendPacket4 0x3561513⟩,
      ⟨2, 6, extendPacket4 0x21b7109⟩,
      ⟨3, 4, extendPacket4 0x11080000⟩,
      ⟨3, 5, extendPacket4 0x11080000⟩,
      ⟨3, 6, extendPacket4 0x11080000⟩,
      ⟨4, 6, extendPacket4 0x21b208a⟩,
      ⟨5, 6, extendPacket4 0x208a208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x93009300f400e5, extendPacket4 0x9000900040006, extendPacket4 0x2222222266003048⟩,
      ⟨extendPacket4 0x5b005b005100c7, extendPacket4 0xd000d00090007, extendPacket4 0x8a208a241411441⟩,
      ⟨extendPacket4 0xde00de00a200a2, extendPacket4 0xe000e000a0009, extendPacket4 0x2a802a8033002d00⟩,
      ⟨extendPacket4 0x93009300730047, extendPacket4 0x90009000b000f, extendPacket4 0x14410909⟩], [
      ⟨0, 1, extendPacket4 0xa100a100e4525bc⟩,
      ⟨0, 2, extendPacket4 0x23dc23dc429035f8⟩,
      ⟨0, 3, extendPacket4 0x53982491⟩,
      ⟨1, 2, extendPacket4 0x20c520c524900000⟩,
      ⟨1, 3, extendPacket4 0x2d990909⟩,
      ⟨2, 3, extendPacket4 0x2e002e00000909⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
