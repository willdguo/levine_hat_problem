import Levine.ChartWalshData.SignedPivot3_1310Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x6a006a00430016], 6, ![
    ⟨extendPacket4 0x11001100710041, extendPacket4 0x5501550104210551⟩,
    ⟨extendPacket4 0x3c003c00340072, extendPacket4 0x688068879083712⟩,
    ⟨extendPacket4 0x22002200080008, extendPacket4 0x674267427f807f80⟩,
    ⟨extendPacket4 0x48004800200040, extendPacket4 0x2f842f8401245004⟩,
    ⟨extendPacket4 0x58005800300034, extendPacket4 0x2fd02fd001707908⟩,
    ⟨extendPacket4 0x60006000420060, extendPacket4 0x5120512036625120⟩], [
    ⟨16, [
      ⟨extendPacket4 0x11001100080001, extendPacket4 0x1000100040009, extendPacket4 0x5500550007800055⟩,
      ⟨extendPacket4 0xf000f004d0009, extendPacket4 0x700070007000d, extendPacket4 0x483048302a80055⟩,
      ⟨extendPacket4 0x74007400410001, extendPacket4 0xa000a00110009, extendPacket4 0x210c210c05500000⟩,
      ⟨extendPacket4 0x7a007a000c0001, extendPacket4 0x14001400160009, extendPacket4 0x4092409200780000⟩,
      ⟨extendPacket4 0x5000500080001, extendPacket4 0x2b002b00040009, extendPacket4 0x2805280500000000⟩,
      ⟨extendPacket4 0x4000400080001, extendPacket4 0x32003200040009, extendPacket4 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket4 0x11161116019c0000⟩,
      ⟨0, 2, extendPacket4 0x740b740b07aa0041⟩,
      ⟨0, 3, extendPacket4 0x9bf09bf000001b8⟩,
      ⟨0, 4, extendPacket4 0x552a552a057a0000⟩,
      ⟨0, 5, extendPacket4 0x1509150900000000⟩,
      ⟨1, 2, extendPacket4 0x137013702825011⟩,
      ⟨1, 3, extendPacket4 0x1ab01ab09235011⟩,
      ⟨1, 4, extendPacket4 0x41f041f01f90000⟩,
      ⟨1, 5, extendPacket4 0x69d069d00000000⟩,
      ⟨2, 3, extendPacket4 0x9231105⟩,
      ⟨2, 4, extendPacket4 0x137013700520000⟩,
      ⟨2, 5, extendPacket4 0x334c334c00000000⟩,
      ⟨3, 4, extendPacket4 0x888088800000000⟩,
      ⟨3, 5, extendPacket4 0x9c009c00000000⟩,
      ⟨4, 5, extendPacket4 0x52005200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1000100040008, extendPacket4 0x19001900120004, extendPacket4 0x5005500548484b00⟩,
      ⟨extendPacket4 0xa000a00070007, extendPacket4 0x2c002c00230013, extendPacket4 0x1806180648484b00⟩,
      ⟨extendPacket4 0xb000b00040008, extendPacket4 0x35003500120004, extendPacket4 0x4803480300000000⟩], [
      ⟨0, 1, extendPacket4 0x499c0000⟩,
      ⟨0, 2, extendPacket4 0x516751670528422e⟩,
      ⟨0, 3, extendPacket4 0x4837483700000000⟩,
      ⟨0, 4, extendPacket4 0x1144114404e60930⟩,
      ⟨0, 5, extendPacket4 0x541d541d04b40000⟩,
      ⟨1, 2, extendPacket4 0x4b0d⟩,
      ⟨1, 3, extendPacket4 0x9230000⟩,
      ⟨1, 4, extendPacket4 0x49ab0291⟩,
      ⟨1, 5, extendPacket4 0x4830483499c0000⟩,
      ⟨2, 3, extendPacket4 0xce00ce09230000⟩,
      ⟨2, 4, extendPacket4 0x1ab01ab05284824⟩,
      ⟨2, 5, extendPacket4 0x5280000⟩,
      ⟨3, 4, extendPacket4 0x846084600000000⟩,
      ⟨3, 5, extendPacket4 0x9c009c00000000⟩,
      ⟨4, 5, extendPacket4 0x650000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2d002d000f0041, extendPacket4 0x3000300270001, extendPacket4 0x1089108910890550⟩,
      ⟨extendPacket4 0x3300330003000f, extendPacket4 0x5000500310017, extendPacket4 0x300330031111004b⟩,
      ⟨extendPacket4 0x650065007a0074, extendPacket4 0xb000b00340018, extendPacket4 0x280528054092210c⟩,
      ⟨extendPacket4 0x6a006a000b0006, extendPacket4 0xc000c0035001a, extendPacket4 0x8c408c448030606⟩,
      ⟨extendPacket4 0x47004700450049, extendPacket4 0xf000f00030005, extendPacket4 0x4b004b09092211⟩], [
      ⟨0, 1, extendPacket4 0x15951595411425e3⟩,
      ⟨0, 2, extendPacket4 0x146c146c04b40a58⟩,
      ⟨0, 3, extendPacket4 0x814081400000490⟩,
      ⟨0, 4, extendPacket4 0x19c0c59⟩,
      ⟨0, 5, extendPacket4 0x4830000⟩,
      ⟨1, 2, extendPacket4 0x245b245b199e630f⟩,
      ⟨1, 3, extendPacket4 0x9bf09bf000062b7⟩,
      ⟨1, 4, extendPacket4 0x18022099⟩,
      ⟨1, 5, extendPacket4 0x8880000⟩,
      ⟨2, 3, extendPacket4 0x289e289e00000000⟩,
      ⟨2, 4, extendPacket4 0x19c0329⟩,
      ⟨2, 5, extendPacket4 0x5280000⟩,
      ⟨3, 4, extendPacket4 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2c002c0034007a, extendPacket4 0x1a001a00020006, extendPacket4 0x618061878004092⟩,
      ⟨extendPacket4 0x3d003d00650072, extendPacket4 0x1b001b000b0002, extendPacket4 0x5005500524091212⟩,
      ⟨extendPacket4 0x32003200280032, extendPacket4 0x1c001c000c000a, extendPacket4 0x600660064c806006⟩,
      ⟨extendPacket4 0x23002300750048, extendPacket4 0x1d001d0013000c, extendPacket4 0x2211221118182a80⟩,
      ⟨extendPacket4 0x1f001f0049007b, extendPacket4 0x1f001f0015000f, extendPacket4 0x140a140a08911806⟩], [
      ⟨0, 1, extendPacket4 0x40bf40bf34830282⟩,
      ⟨0, 2, extendPacket4 0x7647764704830a0a⟩,
      ⟨0, 3, extendPacket4 0x9c009c048310ae⟩,
      ⟨0, 4, extendPacket4 0x52005204830000⟩,
      ⟨1, 2, extendPacket4 0x37b037b41147a91⟩,
      ⟨1, 3, extendPacket4 0x137013761a95280⟩,
      ⟨1, 4, extendPacket4 0x52005210bd0000⟩,
      ⟨2, 3, extendPacket4 0x9c009c0da040ac⟩,
      ⟨2, 4, extendPacket4 0x9c009c04b40000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1e001e00510034, extendPacket4 0x6000600090010, extendPacket4 0x410a410a05057800⟩,
      ⟨extendPacket4 0x7b007b0038007d, extendPacket4 0xd000d00140015, extendPacket4 0x942094278000348⟩,
      ⟨extendPacket4 0x4900490024004e, extendPacket4 0x110011001a0016, extendPacket4 0x285028505050208a⟩,
      ⟨extendPacket4 0x75007500180047, extendPacket4 0x130013001c001b, extendPacket4 0x601860182d000942⟩,
      ⟨extendPacket4 0x1e001e0069007c, extendPacket4 0x60006001d001c, extendPacket4 0x555280⟩], [
      ⟨0, 1, extendPacket4 0x5280528000001ea⟩,
      ⟨0, 2, extendPacket4 0x4146414600370a58⟩,
      ⟨0, 3, extendPacket4 0x5280528000001ea⟩,
      ⟨0, 4, extendPacket4 0x4146414601f901b8⟩,
      ⟨0, 5, extendPacket4 0x4b40000⟩,
      ⟨1, 2, extendPacket4 0x208a208a500229ba⟩,
      ⟨1, 3, extendPacket4 0x483048378000282⟩,
      ⟨1, 4, extendPacket4 0x9c009c005201b8⟩,
      ⟨2, 3, extendPacket4 0x8da08da0037588a⟩,
      ⟨2, 4, extendPacket4 0x1650165057a0000⟩,
      ⟨2, 5, extendPacket4 0x5280000⟩,
      ⟨3, 4, extendPacket4 0x888088800650000⟩,
      ⟨3, 5, extendPacket4 0x1f90000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xe000e0079000e, extendPacket4 0x1e001e0005001e, extendPacket4 0x618061802a806006⟩,
      ⟨extendPacket4 0x22002200140033, extendPacket4 0x40004000a0003, extendPacket4 0x6600660028283003⟩,
      ⟨extendPacket4 0x480048001c003b, extendPacket4 0x80008000e0007, extendPacket4 0x780078002a84803⟩,
      ⟨extendPacket4 0xe000e0079003a, extendPacket4 0x1e001e0005000e, extendPacket4 0x1806⟩], [
      ⟨0, 1, extendPacket4 0x439643962cb63024⟩,
      ⟨0, 2, extendPacket4 0x764076402824107⟩,
      ⟨0, 3, extendPacket4 0x4188418800000000⟩,
      ⟨0, 4, extendPacket4 0x446e446e00000930⟩,
      ⟨1, 2, extendPacket4 0x229422942f9f6026⟩,
      ⟨1, 3, extendPacket4 0x601060121217088⟩,
      ⟨1, 4, extendPacket4 0x483048300003037⟩,
      ⟨2, 3, extendPacket4 0x212121210ba15921⟩,
      ⟨2, 4, extendPacket4 0x2121212100004107⟩,
      ⟨3, 4, extendPacket4 0x1105⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x6b006b006d0073, extendPacket4 0x150015000f000b, extendPacket4 0xc120c1202854242⟩,
      ⟨extendPacket4 0x460046007d0075, extendPacket4 0x16001600170011, extendPacket4 0xc120c1202d04848⟩,
      ⟨extendPacket4 0x6b006b00610046, extendPacket4 0x15001500190012, extendPacket4 0x550a0a⟩], [
      ⟨0, 1, extendPacket4 0x5b405b4003701ea⟩,
      ⟨0, 2, extendPacket4 0x520052051f033a⟩,
      ⟨0, 3, extendPacket4 0x888088800000052⟩,
      ⟨0, 4, extendPacket4 0x52005201ab08da⟩,
      ⟨0, 5, extendPacket4 0x4b40000⟩,
      ⟨1, 2, extendPacket4 0x52005200001835⟩,
      ⟨1, 3, extendPacket4 0x923092300375293⟩,
      ⟨1, 4, extendPacket4 0x5200520052033a⟩,
      ⟨2, 3, extendPacket4 0x2b55002⟩,
      ⟨2, 4, extendPacket4 0x2d04107⟩,
      ⟨2, 5, extendPacket4 0x5280000⟩,
      ⟨3, 4, extendPacket4 0x370000⟩,
      ⟨3, 5, extendPacket4 0x1f90000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1310 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
