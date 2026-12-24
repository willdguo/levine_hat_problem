import Levine.ChartWalshData.SignedPivot4_5236Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 5236 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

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

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 3 0

def packet7 : Section.Packet :=
  ⟨3, masks 8 3 [0x12001200120012001e006a002a00c9], 7, ![
    ⟨extendPacket7 0x6100610061006100190011005100e2, extendPacket7 0x40114011401140112ac1554141415502⟩,
    ⟨extendPacket7 0xc400c400c400c400ea00f400bc00f4, extendPacket7 0x4a584a584a584a582a824b0820884b08⟩,
    ⟨extendPacket7 0x4800480048004800f400a200a20051, extendPacket7 0x6b806b806b806b804b08410241024141⟩,
    ⟨extendPacket7 0x920092009200920020006000680020, extendPacket7 0x4052405240524052014415446ac40144⟩,
    ⟨extendPacket7 0x200020002000200078007000780030, extendPacket7 0x1440144014401446ad015506ad00150⟩,
    ⟨extendPacket7 0x400040004000400040004800400048, extendPacket7 0x140014001400140014006b8014006b80⟩,
    ⟨extendPacket7 0xc000c000c000c000c0008000c000c0, extendPacket7 0x32203220322032203220262032203220⟩], [
    ⟨16, [
      ⟨extendPacket7 0xa500a500a500a500b300f400ac00f4, extendPacket7 0x300030003000300230002001a0002, extendPacket7 0xa410a410a410a4114414b0020944b00⟩,
      ⟨extendPacket7 0x48004800480048004700b300fc0016, extendPacket7 0x40004000400040027000500220003, extendPacket7 0x61806180618061800a41144134800a0a⟩,
      ⟨extendPacket7 0x560056005600560060005600b30051, extendPacket7 0xa000a000a000a0028000600250004, extendPacket7 0xa0a0a0a0a0a0a0a11440a0a14414141⟩,
      ⟨extendPacket7 0x410041004100410018000f000a000f, extendPacket7 0x1100110011001100380027004c0027, extendPacket7 0x550055005500550780004b0066004b⟩,
      ⟨extendPacket7 0x9000900090009002a0014004b00f4, extendPacket7 0x150015001500150042004a00550002, extendPacket7 0x28502850285028508a2502800330000⟩,
      ⟨extendPacket7 0x17001700170017000a000500ac00f4, extendPacket7 0x1b001b001b001b004a004b001a0002, extendPacket7 0x3030303030303030066052800000000⟩,
      ⟨extendPacket7 0x400040004000400b300f400ac00f4, extendPacket7 0x4200420042004200230002001a0002, extendPacket7 0x60186018601860180000000000000000⟩], [
      ⟨0, 1, extendPacket7 0x4ab04ab04ab04ab002a8101500005821⟩,
      ⟨0, 2, extendPacket7 0x19f019f019f019f2a13118a4042408b⟩,
      ⟨0, 3, extendPacket7 0x408b408b408b408b0000142042ea4141⟩,
      ⟨0, 4, extendPacket7 0x1b001b001b001b02a80000019f0000⟩,
      ⟨0, 5, extendPacket7 0x1ca8005514750337⟩,
      ⟨0, 6, extendPacket7 0x409040904090409000c6553402610000⟩,
      ⟨1, 2, extendPacket7 0xa200000019f⟩,
      ⟨1, 3, extendPacket7 0x88808880888088800c6414120f54141⟩,
      ⟨1, 4, extendPacket7 0x1d101d101d101d10000000020f50000⟩,
      ⟨1, 5, extendPacket7 0x1420213f3480213f⟩,
      ⟨1, 6, extendPacket7 0x22082208220822080000249500003082⟩,
      ⟨2, 3, extendPacket7 0x41144114411441140000000040170000⟩,
      ⟨2, 4, extendPacket7 0x1840184018401840362000001560000⟩,
      ⟨2, 5, extendPacket7 0x33714200055⟩,
      ⟨2, 6, extendPacket7 0x22082208220822082a13069d00000000⟩,
      ⟨3, 4, extendPacket7 0x1b001b001b001b0000000002340000⟩,
      ⟨3, 5, extendPacket7 0x1475000000000000⟩,
      ⟨3, 6, extendPacket7 0x26e000002340000⟩,
      ⟨4, 5, extendPacket7 0x1420000000000000⟩,
      ⟨4, 6, extendPacket7 0x164e000002340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xac00ac00ac00ac00f400b2005000b3, extendPacket7 0x160016001600160004001c00380005, extendPacket7 0x20942094209420944b00411414141441⟩,
      ⟨extendPacket7 0x800080008000800210046000100a5, extendPacket7 0x240024002400240031001e00390006, extendPacket7 0x34803480348034804411001e00550a41⟩,
      ⟨extendPacket7 0xb300b300b300b30006004800140002, extendPacket7 0x29002900290029003e0020004a0049, extendPacket7 0x14411441144114410618618018606600⟩,
      ⟨extendPacket7 0x4c004c004c004c0013001f001a0014, extendPacket7 0x46004600460046004b003f0054004a, extendPacket7 0x780078007800782121048308a27800⟩,
      ⟨extendPacket7 0x4500450045004500140015001b00b3, extendPacket7 0x53005300530053004c0053006d0005, extendPacket7 0x2d002d002d002d2828240904830000⟩], [
      ⟨0, 1, extendPacket7 0x2fd02fd02fd02fd225d05aa00005201⟩,
      ⟨0, 2, extendPacket7 0x6172408b40171475⟩,
      ⟨0, 3, extendPacket7 0x550055005500550ab3452142761420⟩,
      ⟨0, 4, extendPacket7 0x55005500550055023b0000019f0000⟩,
      ⟨0, 5, extendPacket7 0x143b143b143b143b161b66e315762208⟩,
      ⟨0, 6, extendPacket7 0x2b302b302b302b31c3b069d16411688⟩,
      ⟨1, 2, extendPacket7 0x2a802a802a802a8010c02a800000a75⟩,
      ⟨1, 3, extendPacket7 0x550055005500550000019f08410a20⟩,
      ⟨1, 4, extendPacket7 0x2a802a802a802a80055411400000000⟩,
      ⟨1, 5, extendPacket7 0x550055005500551420239700000000⟩,
      ⟨1, 6, extendPacket7 0x2a802a802a802a801420069d14202a80⟩,
      ⟨2, 3, extendPacket7 0x362000048030000⟩,
      ⟨2, 4, extendPacket7 0x20ee20ee20ee20ee4018000001030000⟩,
      ⟨2, 5, extendPacket7 0x34803480348034805438019f15230000⟩,
      ⟨2, 6, extendPacket7 0xa200a200a200a20152c069d14200000⟩,
      ⟨3, 4, extendPacket7 0x9300000ae90000⟩,
      ⟨3, 5, extendPacket7 0x1420142014201420142001ca02a80000⟩,
      ⟨3, 6, extendPacket7 0x161b000002610000⟩,
      ⟨4, 5, extendPacket7 0x20a014200000⟩,
      ⟨4, 6, extendPacket7 0x2e602e602e602e60000000002610000⟩,
      ⟨5, 6, extendPacket7 0x220816140000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1e001e001e001e00b2001100b20048, extendPacket7 0xe000e000e000e001a0001001c0020, extendPacket7 0x410a410a410a410a4114144141142a80⟩,
      ⟨extendPacket7 0x160016001600160001006000110045, extendPacket7 0x2a002a002a002a003900080021004e, extendPacket7 0xa0a0a0a0a0a0a0a5500114441412828⟩,
      ⟨extendPacket7 0x49004900490049000d0070004e007c, extendPacket7 0x35003500350035004d0010003e0062, extendPacket7 0x28502850285028510a40550001e02a8⟩,
      ⟨extendPacket7 0x1a001a001a001a004b0001001f0048, extendPacket7 0x4c004c004c004c00530019003f0020, extendPacket7 0x198019801980198000330055004b0000⟩,
      ⟨extendPacket7 0xd000d000d000d000b001100b20048, extendPacket7 0x5700570057005700730001001c0020, extendPacket7 0x50055005500550050483000000000000⟩], [
      ⟨0, 1, extendPacket7 0x422342234223422302a8000000c90000⟩,
      ⟨0, 2, extendPacket7 0x2a802a802a802a80362000001030000⟩,
      ⟨0, 3, extendPacket7 0xc611df00c90000⟩,
      ⟨0, 4, extendPacket7 0x409040904090409040de05ff41410000⟩,
      ⟨0, 5, extendPacket7 0x1b001b001b001b023b000041140000⟩,
      ⟨0, 6, extendPacket7 0x56035603560356030000000000000000⟩,
      ⟨1, 2, extendPacket7 0x6a0b6a0b6a0b6a0b42b0000000000bea⟩,
      ⟨1, 3, extendPacket7 0x10c000000550bea⟩,
      ⟨1, 4, extendPacket7 0x3370337033703370000000000550000⟩,
      ⟨1, 5, extendPacket7 0xa6e0a6e0a6e0a6e14b3000000000888⟩,
      ⟨1, 6, extendPacket7 0x3c463c463c463c461420000000002a80⟩,
      ⟨2, 3, extendPacket7 0x408b408b408b408b0055000041410000⟩,
      ⟨2, 4, extendPacket7 0x2a802a802a802a80000000000000000⟩,
      ⟨2, 5, extendPacket7 0x2a802a802a802a8411400000000216a⟩,
      ⟨2, 6, extendPacket7 0x18401840184018414200000000002a8⟩,
      ⟨3, 4, extendPacket7 0x55005500000000⟩,
      ⟨3, 5, extendPacket7 0x1b001b001b001b142000000055216a⟩,
      ⟨3, 6, extendPacket7 0x168816881688168814750000000002a8⟩,
      ⟨4, 5, extendPacket7 0x4e004e004e004e0000000000550000⟩,
      ⟨4, 6, extendPacket7 0x16c616c616c616c61475000000000000⟩,
      ⟨5, 6, extendPacket7 0x161b0000000020a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x60006000600060004c004700450041, extendPacket7 0x3000300030003000540007004b001c, extendPacket7 0x114411441144114400780303002d0055⟩,
      ⟨extendPacket7 0x1000100010001004a004900040004, extendPacket7 0x31003100310031006a003900520052, extendPacket7 0x550055005500550066028500780078⟩,
      ⟨extendPacket7 0x1f001f001f001f004d000e004a000d, extendPacket7 0x3f003f003f003f006d003e006c006e, extendPacket7 0x3048304830483048422401860066002d⟩,
      ⟨extendPacket7 0x1300130013001300120047000b0041, extendPacket7 0x59005900590059007200070075001c, extendPacket7 0x21212121212121214422000000330000⟩,
      ⟨extendPacket7 0x44004400440044000c004700450041, extendPacket7 0x6200620062006200740007004b001c, extendPacket7 0x780078007800780618000000000000⟩], [
      ⟨0, 1, extendPacket7 0x2a802a802a802a802a8043500c90000⟩,
      ⟨0, 2, extendPacket7 0x32c032c032c032c621005ff40170000⟩,
      ⟨0, 3, extendPacket7 0x5500550055005500c6019f40170000⟩,
      ⟨0, 4, extendPacket7 0x4e004e004e004e00c6408b019f0000⟩,
      ⟨0, 5, extendPacket7 0x1b001b001b001b0000019f00550000⟩,
      ⟨0, 6, extendPacket7 0x143b143b143b143b02a8000000000000⟩,
      ⟨1, 2, extendPacket7 0x216a216a216a216a41140000000002fd⟩,
      ⟨1, 3, extendPacket7 0x2fd02fd02fd02fd019f0337009c02fd⟩,
      ⟨1, 4, extendPacket7 0x37903790379037900c64223009c02fd⟩,
      ⟨1, 5, extendPacket7 0x2b302b302b302b31420239700002208⟩,
      ⟨1, 6, extendPacket7 0x146e146e146e146e1688249500002397⟩,
      ⟨2, 3, extendPacket7 0x32c032c032c032c4276019f40170000⟩,
      ⟨2, 4, extendPacket7 0x422301ca01560055⟩,
      ⟨2, 5, extendPacket7 0x2124212421242124161b019f00000055⟩,
      ⟨2, 6, extendPacket7 0x35043504350435043413069d000002fd⟩,
      ⟨3, 4, extendPacket7 0xc90055⟩,
      ⟨3, 5, extendPacket7 0x550055⟩,
      ⟨3, 6, extendPacket7 0x142014201420142000000000000002fd⟩,
      ⟨4, 5, extendPacket7 0x55000000550000⟩,
      ⟨4, 6, extendPacket7 0x2a802a802a802a800000000000002fd⟩,
      ⟨5, 6, extendPacket7 0x2a802a802a802a8023b000000000337⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xc000c000c000c0019001e00510006, extendPacket7 0x66006600660066000100260001001b, extendPacket7 0x66006600660066020c1208a4141001e⟩,
      ⟨extendPacket7 0x12001200120012001e0042001e004e, extendPacket7 0x680068006800680006004c0006003b, extendPacket7 0x660066006600660208a2222410a001e⟩,
      ⟨extendPacket7 0xc000c000c000c0007003c004f0006, extendPacket7 0x66006600660066000700620007001b, extendPacket7 0x4b02a8004b0000⟩], [
      ⟨0, 1, extendPacket7 0x4090409040904090229b036241dd1315⟩,
      ⟨0, 2, extendPacket7 0x225d000001030000⟩,
      ⟨0, 3, extendPacket7 0x40904090409040900000000041880000⟩,
      ⟨0, 5, extendPacket7 0x36200000337⟩,
      ⟨1, 2, extendPacket7 0x427642764276427603a4019f00000000⟩,
      ⟨1, 3, extendPacket7 0x550055005500550159414100000000⟩,
      ⟨1, 5, extendPacket7 0x1420142014201420000003370000213f⟩,
      ⟨1, 6, extendPacket7 0x14201420142014200000213f00003082⟩,
      ⟨2, 3, extendPacket7 0x42384238423842380000408b41410000⟩,
      ⟨2, 5, extendPacket7 0x14201420142014200000019f00000000⟩,
      ⟨2, 6, extendPacket7 0x14201420142014200000033700000000⟩,
      ⟨3, 5, extendPacket7 0x14201420142014200000216a00000055⟩,
      ⟨3, 6, extendPacket7 0x1420142014201420000002a800000000⟩,
      ⟨4, 5, extendPacket7 0x55⟩,
      ⟨5, 6, extendPacket7 0x20a000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x50005000500050041000400410047, extendPacket7 0x730073007300730019005200190007, extendPacket7 0x2d002d002d002d005560180055004b⟩,
      ⟨extendPacket7 0x4d004d004d004d00460043000e001f, extendPacket7 0x77007700770077001e0055001e003f, extendPacket7 0x2d002d002d002d001e2211001e004b⟩,
      ⟨extendPacket7 0x5000500050005001f004d000f0047, extendPacket7 0x73007300730073003f006b00270007, extendPacket7 0x4b4209004b0000⟩], [
      ⟨0, 1, extendPacket7 0x23b019f00c91315⟩,
      ⟨0, 2, extendPacket7 0x1b001b001b001b43e9005540170000⟩,
      ⟨0, 3, extendPacket7 0x10c408b4017408b⟩,
      ⟨0, 4, extendPacket7 0x4018019f019f408b⟩,
      ⟨0, 5, extendPacket7 0x2fd602b01030337⟩,
      ⟨1, 2, extendPacket7 0x225d225d225d225d03a4000000000000⟩,
      ⟨1, 3, extendPacket7 0x10c02a8009c01ca⟩,
      ⟨1, 4, extendPacket7 0x5543bc009c01ca⟩,
      ⟨1, 5, extendPacket7 0x932208009c213f⟩,
      ⟨1, 6, extendPacket7 0x2a802a802a802a800000000000003082⟩,
      ⟨2, 3, extendPacket7 0x55000040174141⟩,
      ⟨2, 4, extendPacket7 0x4e004e004e004e0055005501564141⟩,
      ⟨2, 5, extendPacket7 0x23b220801030055⟩,
      ⟨2, 6, extendPacket7 0xa200a200a200a200000000000000000⟩,
      ⟨3, 4, extendPacket7 0xc90000⟩,
      ⟨3, 5, extendPacket7 0xc90000⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xc400c400c400c400ca006a007c0012, extendPacket7 0x2000200020002000a006400420051, extendPacket7 0x484848484848484808c408a202a84242⟩,
      ⟨extendPacket7 0x2900290029002900d4000a00050043, extendPacket7 0x5000500050005000c006c006b0055, extendPacket7 0x8910891089108914848006628280330⟩,
      ⟨extendPacket7 0x8c008c008c008c00cd001b0068001b, extendPacket7 0x6000600060006000d006d0008006d, extendPacket7 0x198019801980198408c04832a800483⟩,
      ⟨extendPacket7 0xbb00bb00bb00bb00ca004c007c004c, extendPacket7 0xd000d000d000d000a007200420072, extendPacket7 0x41414141414141410000007800000078⟩,
      ⟨extendPacket7 0xc400c400c400c400ca000b007c001d, extendPacket7 0x2000200020002000a007500420076, extendPacket7 0x3300001089⟩,
      ⟨extendPacket7 0xc400c400c400c400ca0094007c00e2, extendPacket7 0x2000200020002000a000a00420001, extendPacket7 0xc0c00005500⟩], [
      ⟨0, 1, extendPacket7 0xa200a200a200a2008880460203c0000⟩,
      ⟨0, 2, extendPacket7 0x43bc43bc43bc43bc499c0460000015bf⟩,
      ⟨0, 3, extendPacket7 0x55005500550055010c41410a204543⟩,
      ⟨0, 4, extendPacket7 0x5500005136⟩,
      ⟨0, 5, extendPacket7 0x5aa000015bf⟩,
      ⟨0, 6, extendPacket7 0x46002345534⟩,
      ⟨1, 2, extendPacket7 0x49c949c949c949c900000a200000019f⟩,
      ⟨1, 3, extendPacket7 0x5500550055005500550bbf08880000⟩,
      ⟨1, 4, extendPacket7 0x19f00000055⟩,
      ⟨1, 5, extendPacket7 0x2828203c2397⟩,
      ⟨1, 6, extendPacket7 0x2828229433b5⟩,
      ⟨2, 3, extendPacket7 0x4114411441144114005541140000408b⟩,
      ⟨2, 4, extendPacket7 0x19f0000019f⟩,
      ⟨2, 6, extendPacket7 0x2a8000002a8⟩,
      ⟨3, 5, extendPacket7 0x19f0a2001ca⟩,
      ⟨3, 6, extendPacket7 0x2fd0a200000⟩,
      ⟨4, 5, extendPacket7 0x19f⟩,
      ⟨5, 6, extendPacket7 0x2340337⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 5236 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 2 0

def packet8 : Section.Packet :=
  ⟨2, masks 8 2 [0xba00ba00180092], 7, ![
    ⟨extendPacket8 0x19001900190091, extendPacket8 0x2ac12ac12ac17361⟩,
    ⟨extendPacket8 0xbc00bc00a200f4, extendPacket8 0x2088208841024b08⟩,
    ⟨extendPacket8 0xea00ea00bc0048, extendPacket8 0x2a822a8220886b80⟩,
    ⟨extendPacket8 0x680068002000a2, extendPacket8 0x6ac46ac401444102⟩,
    ⟨extendPacket8 0x30003000780020, extendPacket8 0x15001506ad00144⟩,
    ⟨extendPacket8 0x40004000400040, extendPacket8 0x1400140014001400⟩,
    ⟨extendPacket8 0x88008800c000f0, extendPacket8 0x59a059a032203370⟩], [
    ⟨16, [
      ⟨extendPacket8 0x190019001e00f4, extendPacket8 0x1000100060002, extendPacket8 0x20c120c1208a4b00⟩,
      ⟨extendPacket8 0x41004100070048, extendPacket8 0x19001900070004, extendPacket8 0x4141414103486180⟩,
      ⟨extendPacket8 0xe000e00fc0013, extendPacket8 0x1e001e00240019, extendPacket8 0x186018634803003⟩,
      ⟨extendPacket8 0xfc00fc00600008, extendPacket8 0x22002200280024, extendPacket8 0x3480348011441e00⟩,
      ⟨extendPacket8 0xf000f0006001b, extendPacket8 0x270027003e003d, extendPacket8 0x483048306060483⟩,
      ⟨extendPacket8 0x310031001e00f4, extendPacket8 0x29002900060002, extendPacket8 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket8 0x20f520f522c44212⟩,
      ⟨0, 2, extendPacket8 0xaf00af206c76c7⟩,
      ⟨0, 3, extendPacket8 0x40de40de036220c4⟩,
      ⟨0, 4, extendPacket8 0x16501650000601a⟩,
      ⟨0, 5, extendPacket8 0x3480348022c41717⟩,
      ⟨0, 6, extendPacket8 0x40de40de22c40000⟩,
      ⟨1, 2, extendPacket8 0x917⟩,
      ⟨1, 3, extendPacket8 0x55005501060000⟩,
      ⟨1, 4, extendPacket8 0x1060000⟩,
      ⟨1, 5, extendPacket8 0x15260917⟩,
      ⟨1, 6, extendPacket8 0x1510151016110000⟩,
      ⟨2, 3, extendPacket8 0xaf00af0106019f⟩,
      ⟨2, 4, extendPacket8 0xaf00af000001ca⟩,
      ⟨2, 5, extendPacket8 0x148f148f0000019f⟩,
      ⟨2, 6, extendPacket8 0x1510151034800000⟩,
      ⟨3, 4, extendPacket8 0x4024402401064141⟩,
      ⟨3, 5, extendPacket8 0x402440241420158e⟩,
      ⟨3, 6, extendPacket8 0x14da14da00000000⟩,
      ⟨4, 5, extendPacket8 0x14201411⟩,
      ⟨4, 6, extendPacket8 0x16440000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa500a500a50056, extendPacket8 0x300030005000a, extendPacket8 0xa410a410a410a0a⟩,
      ⟨extendPacket8 0xb200b20041001a, extendPacket8 0x1c001c0019004c, extendPacket8 0x41144114005508a2⟩,
      ⟨extendPacket8 0x17001700460041, extendPacket8 0x1f001f001e0051, extendPacket8 0x48034803001e0055⟩,
      ⟨extendPacket8 0x70007000470009, extendPacket8 0x30003000270055, extendPacket8 0x550055003030285⟩,
      ⟨extendPacket8 0x18001800450044, extendPacket8 0x380038004d0062, extendPacket8 0x780078009090078⟩,
      ⟨extendPacket8 0x4e004e00a50056, extendPacket8 0x3e003e0005000a, extendPacket8 0x186018600000000⟩], [
      ⟨0, 1, extendPacket8 0x252025203fb0a20⟩,
      ⟨0, 2, extendPacket8 0x827082700990bbf⟩,
      ⟨0, 3, extendPacket8 0x4aab4aab098e02cc⟩,
      ⟨0, 4, extendPacket8 0xb450b4500994170⟩,
      ⟨0, 5, extendPacket8 0x2a802a8023101ca⟩,
      ⟨0, 6, extendPacket8 0x23c223c208dd4212⟩,
      ⟨1, 2, extendPacket8 0x990917⟩,
      ⟨1, 3, extendPacket8 0x402440240106019f⟩,
      ⟨1, 4, extendPacket8 0x1530353⟩,
      ⟨1, 5, extendPacket8 0x106019f⟩,
      ⟨1, 6, extendPacket8 0x219021900000499c⟩,
      ⟨2, 3, extendPacket8 0x55019f⟩,
      ⟨2, 4, extendPacket8 0x13001300099019f⟩,
      ⟨2, 5, extendPacket8 0xaf00af00000000⟩,
      ⟨2, 6, extendPacket8 0x398039800990000⟩,
      ⟨3, 4, extendPacket8 0x130013001ca4141⟩,
      ⟨3, 5, extendPacket8 0x1475147500000000⟩,
      ⟨3, 6, extendPacket8 0x14da14da015301ae⟩,
      ⟨4, 5, extendPacket8 0x130013000000000⟩,
      ⟨4, 6, extendPacket8 0x31⟩,
      ⟨5, 6, extendPacket8 0x31⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x5600560021001e, extendPacket8 0x600060031000e, extendPacket8 0xa0a0a0a4411208a⟩,
      ⟨extendPacket8 0xb300b300180017, extendPacket8 0x2500250038005b, extendPacket8 0x144114414c800348⟩,
      ⟨extendPacket8 0x160016001a000c, extendPacket8 0x26002600520066, extendPacket8 0x140a140a186001e0⟩,
      ⟨extendPacket8 0x13001300040012, extendPacket8 0x4d004d00540068, extendPacket8 0x1221122100782222⟩,
      ⟨extendPacket8 0x40004001d001e, extendPacket8 0x5200520055000e, extendPacket8 0x1860186010890000⟩], [
      ⟨0, 1, extendPacket8 0x252025208440b8e⟩,
      ⟨0, 2, extendPacket8 0x88808880099284c⟩,
      ⟨0, 3, extendPacket8 0x422342230a2002cc⟩,
      ⟨0, 4, extendPacket8 0x9420942401201ca⟩,
      ⟨0, 5, extendPacket8 0x147514751cfd23c2⟩,
      ⟨0, 6, extendPacket8 0x5de95de908dd210e⟩,
      ⟨1, 2, extendPacket8 0x210e⟩,
      ⟨1, 3, extendPacket8 0x306⟩,
      ⟨1, 4, extendPacket8 0x299⟩,
      ⟨1, 5, extendPacket8 0x148f148f00000000⟩,
      ⟨1, 6, extendPacket8 0x14201420142001ae⟩,
      ⟨2, 3, extendPacket8 0x19f⟩,
      ⟨2, 4, extendPacket8 0x165016500550000⟩,
      ⟨2, 5, extendPacket8 0xaf00af0000019f⟩,
      ⟨2, 6, extendPacket8 0x17b817b8142001ae⟩,
      ⟨3, 4, extendPacket8 0x408b0000⟩,
      ⟨3, 5, extendPacket8 0x1420019f⟩,
      ⟨3, 6, extendPacket8 0x14201420161101ae⟩,
      ⟨4, 5, extendPacket8 0x550000⟩,
      ⟨4, 6, extendPacket8 0x1420142000550000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x4f004f00190045, extendPacket8 0x7000700010013, extendPacket8 0x4b004b20c1002d⟩,
      ⟨extendPacket8 0x450045001f000d, extendPacket8 0x4b004b003f0017, extendPacket8 0x2d002d004b002d⟩,
      ⟨extendPacket8 0xa000a007c0045, extendPacket8 0x4c004c00440013, extendPacket8 0x66006602a80000⟩,
      ⟨extendPacket8 0x4f004f00420045, extendPacket8 0x70007004a0013, extendPacket8 0x22220000⟩], [
      ⟨0, 1, extendPacket8 0x60e72986⟩,
      ⟨0, 2, extendPacket8 0xaf00af225d0973⟩,
      ⟨0, 3, extendPacket8 0x55005520390000⟩,
      ⟨0, 4, extendPacket8 0x408b0000⟩,
      ⟨0, 5, extendPacket8 0x990000⟩,
      ⟨0, 6, extendPacket8 0x20f520f500cc0000⟩,
      ⟨1, 2, extendPacket8 0xaf00af019f210e⟩,
      ⟨1, 3, extendPacket8 0xaf00af00000000⟩,
      ⟨1, 4, extendPacket8 0x165016501060000⟩,
      ⟨1, 5, extendPacket8 0x1060000⟩,
      ⟨1, 6, extendPacket8 0x213f213f03370000⟩,
      ⟨2, 3, extendPacket8 0xaf00af01ca0000⟩,
      ⟨2, 4, extendPacket8 0xcc0055⟩,
      ⟨2, 5, extendPacket8 0x990000⟩,
      ⟨2, 6, extendPacket8 0xaf00af20390000⟩,
      ⟨3, 4, extendPacket8 0x1ca0000⟩,
      ⟨3, 5, extendPacket8 0x1530000⟩,
      ⟨3, 6, extendPacket8 0x3620000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x10001001b0005, extendPacket8 0x390039006b0033, extendPacket8 0x550055000483002d⟩,
      ⟨extendPacket8 0x1d001d001c004d, extendPacket8 0x530053006c0037, extendPacket8 0x5028502804c8002d⟩,
      ⟨extendPacket8 0x1c001c00430005, extendPacket8 0x6a006a00730033, extendPacket8 0x528052800330000⟩,
      ⟨extendPacket8 0x1000100440005, extendPacket8 0x39003900740033, extendPacket8 0x780000⟩], [
      ⟨0, 1, extendPacket8 0xfa00fa00cc2986⟩,
      ⟨0, 2, extendPacket8 0x973⟩,
      ⟨0, 3, extendPacket8 0x990000⟩,
      ⟨0, 4, extendPacket8 0x990000⟩,
      ⟨0, 5, extendPacket8 0x14da14da14200000⟩,
      ⟨0, 6, extendPacket8 0x15ea15ea14200000⟩,
      ⟨1, 2, extendPacket8 0x210e⟩,
      ⟨1, 3, extendPacket8 0x408b408b40120000⟩,
      ⟨1, 4, extendPacket8 0x1ca01ca01530000⟩,
      ⟨1, 5, extendPacket8 0x148f148f14200000⟩,
      ⟨1, 6, extendPacket8 0x14200000⟩,
      ⟨2, 3, extendPacket8 0x990000⟩,
      ⟨2, 4, extendPacket8 0x990055⟩,
      ⟨2, 5, extendPacket8 0x14200000⟩,
      ⟨2, 6, extendPacket8 0x14200000⟩,
      ⟨3, 4, extendPacket8 0x41410000⟩,
      ⟨3, 5, extendPacket8 0x4071407100000000⟩,
      ⟨3, 6, extendPacket8 0x54ab54ab00000000⟩,
      ⟨4, 5, extendPacket8 0x1420142000000000⟩,
      ⟨4, 6, extendPacket8 0x15ea15ea00000000⟩,
      ⟨5, 6, extendPacket8 0x1420142000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x4b004b00010004, extendPacket8 0x55005500390042, extendPacket8 0x8a208a214140078⟩,
      ⟨extendPacket8 0x500050003004c, extendPacket8 0x6b006b00530046, extendPacket8 0xc210c2112120078⟩,
      ⟨extendPacket8 0xb000b00020004, extendPacket8 0x750075006a0042, extendPacket8 0x483048306060000⟩], [
      ⟨0, 1, extendPacket8 0x827082701062986⟩,
      ⟨0, 2, extendPacket8 0x8dd08dd00000942⟩,
      ⟨0, 3, extendPacket8 0x4803480301060000⟩,
      ⟨0, 4, extendPacket8 0x827082700000000⟩,
      ⟨0, 5, extendPacket8 0x888088814200000⟩,
      ⟨0, 6, extendPacket8 0x428c428c16440000⟩,
      ⟨1, 2, extendPacket8 0x210e⟩,
      ⟨1, 3, extendPacket8 0x40470000⟩,
      ⟨1, 4, extendPacket8 0x1530000⟩,
      ⟨1, 5, extendPacket8 0x1420142015260000⟩,
      ⟨1, 6, extendPacket8 0x1420142000000000⟩,
      ⟨2, 4, extendPacket8 0x165016500000000⟩,
      ⟨2, 5, extendPacket8 0x148f148f00000000⟩,
      ⟨2, 6, extendPacket8 0x17b817b800000031⟩,
      ⟨3, 4, extendPacket8 0x41140000⟩,
      ⟨3, 5, extendPacket8 0x1420142001530000⟩,
      ⟨3, 6, extendPacket8 0x1420142016440000⟩,
      ⟨4, 5, extendPacket8 0x1420142014750000⟩,
      ⟨4, 6, extendPacket8 0x1420142016110000⟩,
      ⟨5, 6, extendPacket8 0xaf00af16110000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x4a004a009b0016, extendPacket8 0x6c006c000b002a, extendPacket8 0x8a208a228050a0a⟩,
      ⟨extendPacket8 0x120012009c0001, extendPacket8 0x740074000c0071, extendPacket8 0x22222222210c0505⟩,
      ⟨extendPacket8 0xea00ea00850049, extendPacket8 0x40004000d0075, extendPacket8 0x2a802a8009090285⟩,
      ⟨extendPacket8 0x4a004a009b001f, extendPacket8 0x6c006c000b007f, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x4a004a009b0091, extendPacket8 0x6c006c000b0001, extendPacket8 0x2121⟩,
      ⟨extendPacket8 0x4a004a009b0065, extendPacket8 0x6c006c000b0003, extendPacket8 0x2828⟩], [
      ⟨0, 1, extendPacket8 0x287d1f9f⟩,
      ⟨0, 2, extendPacket8 0x287d1742⟩,
      ⟨0, 3, extendPacket8 0x888088801061773⟩,
      ⟨0, 4, extendPacket8 0x2208220800000299⟩,
      ⟨0, 5, extendPacket8 0x2a802a800000019f⟩,
      ⟨0, 6, extendPacket8 0x28d228d20000438d⟩,
      ⟨1, 2, extendPacket8 0x2091⟩,
      ⟨1, 3, extendPacket8 0x550888⟩,
      ⟨1, 5, extendPacket8 0x1c99⟩,
      ⟨1, 6, extendPacket8 0x4125⟩,
      ⟨2, 3, extendPacket8 0xfa00fa0055019f⟩,
      ⟨2, 4, extendPacket8 0x1ca01ca00000055⟩,
      ⟨2, 5, extendPacket8 0x1411⟩,
      ⟨2, 6, extendPacket8 0x398039800000000⟩,
      ⟨3, 4, extendPacket8 0x1ca⟩,
      ⟨3, 5, extendPacket8 0x1411⟩,
      ⟨3, 6, extendPacket8 0xfa00fa000001ae⟩,
      ⟨4, 6, extendPacket8 0xaf00af00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x440044000500d9, extendPacket8 0x720072006d0005, extendPacket8 0x4848484828051860⟩,
      ⟨extendPacket8 0x6800680039002d, extendPacket8 0x8000800090007, extendPacket8 0x8c408c428055028⟩,
      ⟨extendPacket8 0xcd00cd000500c7, extendPacket8 0xb000b006d000b, extendPacket8 0x408c408c00004848⟩], [
      ⟨0, 1, extendPacket8 0x888088800003da6⟩,
      ⟨0, 2, extendPacket8 0xa754856⟩,
      ⟨0, 3, extendPacket8 0x4856485600004114⟩,
      ⟨0, 4, extendPacket8 0x942094200004212⟩,
      ⟨0, 5, extendPacket8 0x8880888287d0000⟩,
      ⟨0, 6, extendPacket8 0x942094208dd0000⟩,
      ⟨1, 2, extendPacket8 0x2819⟩,
      ⟨1, 3, extendPacket8 0xaf00af00000888⟩,
      ⟨1, 4, extendPacket8 0x1ca01ca00000353⟩,
      ⟨1, 5, extendPacket8 0xaf00af00000000⟩,
      ⟨1, 6, extendPacket8 0x19f019f00000000⟩,
      ⟨2, 3, extendPacket8 0x550000⟩,
      ⟨2, 6, extendPacket8 0x22910000⟩,
      ⟨3, 4, extendPacket8 0x408b408b00004141⟩,
      ⟨3, 5, extendPacket8 0x4071407100550000⟩,
      ⟨3, 6, extendPacket8 0x408b408b00550000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 5236 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
