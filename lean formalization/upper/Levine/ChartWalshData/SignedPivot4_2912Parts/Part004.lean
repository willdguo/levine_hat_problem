import Levine.ChartWalshData.SignedPivot4_2912Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2912 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2912 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x2b002b0073009b00d200a1002e003a], 7, ![
    ⟨extendPacket0 0xf100f100f100f9007100a200f900f1, extendPacket0 0x2001200120015f81540512025f812001⟩,
    ⟨extendPacket0 0xbc00bc00b400b400b400b400a200b4, extendPacket0 0x738873880c080c080c080c0812020c08⟩,
    ⟨extendPacket0 0xa200a2000800a20008000800b400a2, extendPacket0 0x120212027f8012027f807f800c081202⟩,
    ⟨extendPacket0 0x80008000a2008800a2004000800080, extendPacket0 0x7404740412020b841202012474047404⟩,
    ⟨extendPacket0 0xc000c0008000c800c0003100c000c0, extendPacket0 0x7520752074040aa07520552175207520⟩,
    ⟨extendPacket0 0x900090005000900090005000900098, extendPacket0 0x74107410013074107410013074100b90⟩,
    ⟨extendPacket0 0xe800e800e000e800e000e000e800e8, extendPacket0 0xac00ac075400ac0754075400ac00ac0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e001e004500710016001e00220045, extendPacket0 0x6000600030009000a0007000a0003, extendPacket0 0x61806180240950050a0a208a06062409⟩,
      ⟨extendPacket0 0x710071001e007c001e00a400240022, extendPacket0 0x90009000e0012000e002a0024000c, extendPacket0 0x50055005618002a8208a0c0c18180606⟩,
      ⟨extendPacket0 0x220022001d0027007c000e00b20027, extendPacket0 0xc000c002700170016002f002a0017, extendPacket0 0x606060642094b0002a8018612120303⟩,
      ⟨extendPacket0 0x7c007c00f200f4000d002100a4000e, extendPacket0 0x1200120028001a00170038002c002e, extendPacket0 0x2a802a812120924502805050c0c210c⟩,
      ⟨extendPacket0 0x2f002f00fa000d0024002900220045, extendPacket0 0x170017002c001b0022003c000a0003, extendPacket0 0x140a140a409210897800280500000000⟩,
      ⟨extendPacket0 0xb100b1002100710016001e00220045, extendPacket0 0x19001900310009000a0007000a0003, extendPacket0 0x21212121550000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x435e435e0000586f088804c90000042c⟩,
      ⟨0, 2, extendPacket0 0x24a024a3351499c596a240900002277⟩,
      ⟨0, 3, extendPacket0 0x434043400005f1400000357264a0000⟩,
      ⟨0, 4, extendPacket0 0x203d203d00005c9351e2000000002115⟩,
      ⟨0, 5, extendPacket0 0x20c50000500202822c400000⟩,
      ⟨1, 2, extendPacket0 0x63ab63ab079e0000140a28480000067e⟩,
      ⟨1, 3, extendPacket0 0x76417641000004fc0c7105291274042c⟩,
      ⟨1, 4, extendPacket0 0x1e001e000000c9100000c7400000000⟩,
      ⟨1, 5, extendPacket0 0x4cc00001c8204c9067e042c⟩,
      ⟨2, 3, extendPacket0 0x103e103e275b1291268b268b187e140a⟩,
      ⟨2, 4, extendPacket0 0x24a024a475a0000028221150000140a⟩,
      ⟨2, 5, extendPacket0 0x61d100002409268b0c740000⟩,
      ⟨3, 4, extendPacket0 0x15221522168800e50000000000003003⟩,
      ⟨3, 5, extendPacket0 0x43d2347⟩,
      ⟨4, 5, extendPacket0 0x74e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf200f200160029006a00f600160016, extendPacket0 0x340034000a0039001c004300060006, extendPacket0 0x112211220a0a028508a2410a0a0a1e00⟩,
      ⟨extendPacket0 0x300030015001100f2004a00ff0071, extendPacket0 0x3500350023004100380045002f0009, extendPacket0 0x3003300324094141112210c2410a5005⟩,
      ⟨extendPacket0 0x2500250003004a00fa005c00f200f4, extendPacket0 0x4b004b00290044003c00460032001a, extendPacket0 0x24092409003310c24c8004c803300c0c⟩,
      ⟨extendPacket0 0x280028000b000700250014000b001d, extendPacket0 0x500050002d00470043004a00330033, extendPacket0 0x2d002d0004b003030505780048304209⟩,
      ⟨extendPacket0 0x1400140029002d002d002500160016, extendPacket0 0x5a005a0035004b0047005a00060006, extendPacket0 0x282828282a80500550052d0000000000⟩], [
      ⟨0, 1, extendPacket0 0x235f235f284d51e24c80140a140a2409⟩,
      ⟨0, 2, extendPacket0 0x22772277000011f3096d54cb4b1e1274⟩,
      ⟨0, 3, extendPacket0 0x3003300322474c8044081241596a2025⟩,
      ⟨0, 4, extendPacket0 0x2115211500000387500200006b2a2409⟩,
      ⟨0, 5, extendPacket0 0x24092409000002675002000020342025⟩,
      ⟨0, 6, extendPacket0 0x203d203d00000ff3500201d500000000⟩,
      ⟨1, 2, extendPacket0 0x328132810c440267000004c900000c74⟩,
      ⟨1, 3, extendPacket0 0x27a327a30a0a0c74000001e0140a642d⟩,
      ⟨1, 4, extendPacket0 0x103e103e000000000d910c7400001c52⟩,
      ⟨1, 5, extendPacket0 0x88800001c8200000243042c⟩,
      ⟨1, 6, extendPacket0 0x1a341a3400000c91000001d500000000⟩,
      ⟨2, 3, extendPacket0 0x32493249328112911113476a08490000⟩,
      ⟨2, 4, extendPacket0 0x1280128388b00000968212000001344⟩,
      ⟨2, 5, extendPacket0 0x3000000282000008491344⟩,
      ⟨2, 6, extendPacket0 0x12bc12bc000000e50519000000000000⟩,
      ⟨3, 4, extendPacket0 0x15221522168801050000000000007117⟩,
      ⟨3, 5, extendPacket0 0x28200e50282000000007d63⟩,
      ⟨3, 6, extendPacket0 0x8880888000001050000000000000000⟩,
      ⟨4, 5, extendPacket0 0x12801280000000001e0000000000000⟩,
      ⟨4, 6, extendPacket0 0x1280128000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xfc00fc000800a100f70071000600b1, extendPacket0 0x1a001a00040031002b0018002e0019, extendPacket0 0x120c120c6600212106065005140a2121⟩,
      ⟨extendPacket0 0x2c002c0053001500ff00b2001d0005, extendPacket0 0x22002200090033002f00290035001b, extendPacket0 0x198019830032d000186121242092d2d⟩,
      ⟨extendPacket0 0xb200b2007100fa00210006001100ff, extendPacket0 0x2c002c001100340031002b0041002f, extendPacket0 0x1212121250050c12050506065500001e⟩,
      ⟨extendPacket0 0xe000e0022000300290061000700fa, extendPacket0 0x2e002e001800350035003000470034, extendPacket0 0x1860186060600330285441103030c12⟩], [
      ⟨0, 1, extendPacket0 0x1e01c82028211d72c51⟩,
      ⟨0, 2, extendPacket0 0x42460e130c71051c44081026⟩,
      ⟨0, 3, extendPacket0 0x22471e00000001d53240140a⟩,
      ⟨0, 4, extendPacket0 0x20c5000000001274464b051c⟩,
      ⟨0, 5, extendPacket0 0xc7400001274740b0130⟩,
      ⟨0, 6, extendPacket0 0x543f0000⟩,
      ⟨1, 2, extendPacket0 0x239723970000000013910000043d187e⟩,
      ⟨1, 3, extendPacket0 0x1688168800000c910000003502430000⟩,
      ⟨1, 4, extendPacket0 0x24a024a0000000000000c740000153a⟩,
      ⟨1, 5, extendPacket0 0x67e067e00002c640000000002430858⟩,
      ⟨1, 6, extendPacket0 0x2820000⟩,
      ⟨2, 3, extendPacket0 0x367d367d12441291079b4408140a067e⟩,
      ⟨2, 4, extendPacket0 0x740b00e5079b0a0a051c0252⟩,
      ⟨2, 5, extendPacket0 0x4340434000000000000424300000000⟩,
      ⟨3, 4, extendPacket0 0x11161116064e0000000000350000051c⟩,
      ⟨3, 5, extendPacket0 0x103e103e000000000000003500000f16⟩,
      ⟨4, 5, extendPacket0 0x3500000252⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd000d0019006a00710008004a0013, extendPacket0 0x1b001b00450014000100040042001d, extendPacket0 0x408c408c2a8008a250054c8010c22222⟩,
      ⟨extendPacket0 0x610061005c005c000800f4005c000b, extendPacket0 0x210021004600420004000a00440035, extendPacket0 0x4411441104c804c855000c0c04c808a2⟩,
      ⟨extendPacket0 0xff00ff00f600fe000500fc00250029, extendPacket0 0x2f002f004a00460013000e004d0039, extendPacket0 0x19801980348140a0505408c0c0c2a80⟩,
      ⟨extendPacket0 0x2100210025000a00710008000a0013, extendPacket0 0x3900390053005c00010004005a001d, extendPacket0 0x50505052d0018600000000018060000⟩], [
      ⟨0, 1, extendPacket0 0x11161116000012741c8700000c740000⟩,
      ⟨0, 2, extendPacket0 0x79e0000596a0000187e0000⟩,
      ⟨0, 3, extendPacket0 0x300330030000140a000000001b1c0000⟩,
      ⟨0, 4, extendPacket0 0x2115211500001394000500001e000000⟩,
      ⟨0, 6, extendPacket0 0x79e0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x21dd21dd3bd9067e1113499c00000c74⟩,
      ⟨1, 3, extendPacket0 0x6435643504cc0c9100000da1067e0000⟩,
      ⟨1, 4, extendPacket0 0x71df71df1c82000000000c7402430000⟩,
      ⟨1, 5, extendPacket0 0x54fe54fe000000000000000000000000⟩,
      ⟨1, 6, extendPacket0 0xd940c740000000000c10000⟩,
      ⟨2, 3, extendPacket0 0x2409240912440000000040f4187e265b⟩,
      ⟨2, 4, extendPacket0 0x3351028205190c7400000000⟩,
      ⟨2, 5, extendPacket0 0x4340434000000000000000000000282⟩,
      ⟨2, 6, extendPacket0 0xc4402670000000000c10000⟩,
      ⟨3, 4, extendPacket0 0x140a140a168801e000000000051c0130⟩,
      ⟨3, 5, extendPacket0 0x103e103e000000000000000000002fe3⟩,
      ⟨3, 6, extendPacket0 0x1d001e00000000000000000⟩,
      ⟨4, 5, extendPacket0 0x42c⟩,
      ⟨4, 6, extendPacket0 0xe50000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x530053001100160013001600f9002d, extendPacket0 0x5000500410006001900030001004b, extendPacket0 0x3003300341411e0003031e0019800285⟩,
      ⟨extendPacket0 0xa100a100070024001b00f200f4000a, extendPacket0 0x310031004b0022001d0021001c005c, extendPacket0 0x21212121030378000483121209240186⟩,
      ⟨extendPacket0 0x1d001d004a0018002c00fa000d0017, extendPacket0 0x330033004c002800260025001d006f, extendPacket0 0x1221122110c2660007800c1210a40303⟩,
      ⟨extendPacket0 0x70007002d00160013001600f9002d, extendPacket0 0x47004700570006001900030001004b, extendPacket0 0x3030303528000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x20c55ef40000124100000000⟩,
      ⟨0, 2, extendPacket0 0x13941e00079b11160d943003⟩,
      ⟨0, 3, extendPacket0 0x22474e02000001e035de1026⟩,
      ⟨0, 4, extendPacket0 0x127439aa0000⟩,
      ⟨0, 5, extendPacket0 0x1e0000001241000021c5⟩,
      ⟨0, 6, extendPacket0 0x203d203d01d000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x31e331e36283000013910c4100001026⟩,
      ⟨1, 3, extendPacket0 0x2820c910000000000001026⟩,
      ⟨1, 4, extendPacket0 0x336133611c8200000000000000000000⟩,
      ⟨1, 5, extendPacket0 0x33613361000030031c820c41000001e0⟩,
      ⟨1, 6, extendPacket0 0x211521150d9400000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x268b0000079b00001c43367d⟩,
      ⟨2, 4, extendPacket0 0x4c800000079b12740000140a⟩,
      ⟨2, 5, extendPacket0 0xbea003500000282⟩,
      ⟨2, 6, extendPacket0 0x28202820c4400000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x168800000000000000001116⟩,
      ⟨3, 5, extendPacket0 0x2409000000000000276b⟩,
      ⟨3, 6, extendPacket0 0x1d000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x5cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa000a00f9001b005c0027002f002c, extendPacket0 0x5c005c0005001d0046001300170022, extendPacket0 0x186018619804c8004c8030304830780⟩,
      ⟨extendPacket0 0x2b002b002a000e00f6002f001b0018, extendPacket0 0x650065001c002e004a0017001b0028, extendPacket0 0x89108911980408c0348048304830780⟩,
      ⟨extendPacket0 0xf800f800f900f700280018002f002c, extendPacket0 0x6800680005002f0054002c00170022, extendPacket0 0xa140a1400000c0c0780078000000000⟩,
      ⟨extendPacket0 0x17001700f9001b005c0027002f002c, extendPacket0 0x6f006f0005001d0046001300170022, extendPacket0 0x3030303000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x211521150c4444081c82000000000000⟩,
      ⟨0, 2, extendPacket0 0x24a024a15da00001e00079e12b50000⟩,
      ⟨0, 3, extendPacket0 0x2409240900000c74168800000acb0000⟩,
      ⟨0, 4, extendPacket0 0x4c800000000000000000⟩,
      ⟨0, 5, extendPacket0 0x434043400004c800000000000000000⟩,
      ⟨0, 6, extendPacket0 0x8880888000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x2820282000000001688028202431274⟩,
      ⟨1, 3, extendPacket0 0x252125210c440c9104f901e002431c52⟩,
      ⟨1, 4, extendPacket0 0x139413940000000000000c7400000000⟩,
      ⟨1, 5, extendPacket0 0x17a017a00000000000000000000001e0⟩,
      ⟨1, 6, extendPacket0 0xd91000000000000⟩,
      ⟨2, 3, extendPacket0 0x434043401d00000127107ab1c430000⟩,
      ⟨2, 4, extendPacket0 0x24a024a0bda0000079b0bdf00000000⟩,
      ⟨2, 5, extendPacket0 0x67e067e00000000000007ab00000000⟩,
      ⟨2, 6, extendPacket0 0x8880888000000000c71000000000000⟩,
      ⟨3, 4, extendPacket0 0x11161116168800000000000000000000⟩,
      ⟨3, 5, extendPacket0 0x103e103e000000000000000000000bea⟩,
      ⟨3, 6, extendPacket0 0x88808880000000001e0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x130013000400f900f3000200290028, extendPacket0 0x1d001d006200010059004900390050, extendPacket0 0x303030300781980006600662a800780⟩,
      ⟨extendPacket0 0x190019000c002a00fb000a0028001c, extendPacket0 0x4100410066000c005d004d0050005a, extendPacket0 0xa410a4100781980006600662a800780⟩,
      ⟨extendPacket0 0xf600f6000400f900f3000200290028, extendPacket0 0x460046006200010059004900390050, extendPacket0 0x9420942000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x12741274000000000000000016880000⟩,
      ⟨0, 2, extendPacket0 0x2277227700001b1c1274111600000000⟩,
      ⟨0, 3, extendPacket0 0x3003300300000bea168801e01c820000⟩,
      ⟨0, 4, extendPacket0 0x21152115000000000000127400000000⟩,
      ⟨0, 5, extendPacket0 0x2ec20000⟩,
      ⟨0, 6, extendPacket0 0x287d287d00000000000000001c820000⟩,
      ⟨1, 2, extendPacket0 0x10f610f6051c00000000000000001274⟩,
      ⟨1, 3, extendPacket0 0x3361336100000000000001e016491c52⟩,
      ⟨1, 4, extendPacket0 0x21152115000000000d910c7400000000⟩,
      ⟨1, 5, extendPacket0 0x1e0⟩,
      ⟨1, 6, extendPacket0 0x295529550d9400000d910d9412b50000⟩,
      ⟨2, 3, extendPacket0 0x3003300300001291140a003500000000⟩,
      ⟨2, 4, extendPacket0 0x24a024a000000000c711e0000000000⟩,
      ⟨2, 5, extendPacket0 0x3000000000000000000000⟩,
      ⟨2, 6, extendPacket0 0xac20ac20c4400000c710c4100000000⟩,
      ⟨3, 5, extendPacket0 0x24090bea⟩,
      ⟨3, 6, extendPacket0 0x24090000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2912 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2912 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2912 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912
