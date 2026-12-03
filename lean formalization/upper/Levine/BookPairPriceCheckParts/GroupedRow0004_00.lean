import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part003
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part003

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack0004 : PriceSearch.ProgramReplay.Rack := ⟨133,#[
  0x223400012252006122520051236000a123600091236000812360007123ba002123f6004123f60031241400b1292d0006292d00052996000a29960009299600082996000729d2006529d2005629f0000b2a4a006a2a4a00692a4a00682a4a00672a4a005a2a4a00592a4a00582a4a00572a9500022aab804b2aab803b2aba806b2aba805b2aba802b2ac200602ac200502ac2004a2ac200492ac200482ac200472ac2003a2ac200392ac200382ac200372ad1002a2ad100292ad100282ad100272aef00a92aef00a62aef00a52aef009a2aef00962aef00952aef00872aef00862aef00852aef00782aef00762aef00752aef00622aef00522aef00462aef00452aef00362aef00352aef00262aef00252aef00042aef00032b0d00ab2b0d009b2b0d008b2b0d007b2b0d00642b0d00632b0d00542b0d00532b1c00a72b1c00982b1c00892b1c007a2b3a00bc2b6700ba2b6700b92b6700b82b6700b72b7600a22b7600922b7600822b7600722b8500a42b8500a32b8500942b8500932b8500842b8500832b8500742b8500732b8500422b8500322ba300242ba300232bb980b62bb980b52bb980b22bc880b42bc880b32bd000a02bd000902bd000802bd000702bdf00432bdf00342c2a00202c6600402c6600302c8400b02d2900a82d2900972d29008a2d290079319d0016319d00153206001a3206001932060018320600173260001b3305001233140010335f0014335f0013,
  0x19c400201c5800101cee00601cee00501da200a01da200901da200801da200701e3800401e3800301eb000b027a7002a27a7002927a7002827a7002727cc802b2801002628010025283d0024283d002328c400212a0e00162a0e00152a4a001a2a4a00192a4a00182a4a00172ad1001b2b2b00652b2b00562b3a006a2b3a00692b3a00682b3a00672b3a005a2b3a00592b3a00582b3a00572b4900142b4900132b94006b2b9400612b94005b2b9400512b9b804b2b9b803b2ba3004a2ba300492ba300482ba300472ba3003a2ba300392ba300382ba300372bb200a82bb200a62bb200a52bb200972bb200962bb200952bb2008a2bb200862bb200852bb200792bb200762bb200752bc100a92bc1009a2bc100872bc100782bd000ab2bd0009b2bd0008b2bd0007b2bd000642bd000632bd000542bd000532bdf00462bdf00452bdf00362bdf00352c0c00a42c0c00a32c0c00942c0c00932c0c00842c0c00832c0c00742c0c00732c1380bc2c3900a72c3900982c3900892c39007a2c4800a12c4800912c4800812c4800712c5700ba2c5700b92c5700b82c5700b72c5700432c5700342c8b80b42c8b80b32c9300b62c9300b52cde00412cde00312d5600b12ecd00122f9000622f9000522fae00a22fae00922fae00822fae00722fdb00422fdb0032305a80b238b4000638b4000538f0000a38f0000938f0000838f000073977000b39a4000139ef000439ef00033d190002,
  0x19c400211c5800011cee00611cee00511da200a11da200911da200811da200711e3800411e3800311eb000b127a7002a27a7002927a7002827a7002727cc802b2801002628010025283d0024283d002328c400202a0e00062a0e00052a4a000a2a4a00092a4a00082a4a00072ad1000b2b3a006a2b3a00692b3a00682b3a00672b3a005a2b3a00592b3a00582b3a00572b4900042b4900032b8500652b8500562b94006b2b9400602b94005b2b9400502b9b804b2b9b803b2ba3004a2ba300492ba300482ba300472ba3003a2ba300392ba300382ba300372bb200a82bb200a62bb200a52bb200972bb200962bb200952bb2008a2bb200862bb200852bb200792bb200762bb200752bd000ab2bd0009b2bd0008b2bd0007b2bd000642bd000632bd000542bd000532bdf00a92bdf009a2bdf00872bdf00782bdf00462bdf00452bdf00362bdf00352c0c00a42c0c00a32c0c00942c0c00932c0c00842c0c00832c0c00742c0c00732c1380bc2c4800a02c4800902c4800802c4800702c5700ba2c5700b92c5700b82c5700b72c5700a72c5700982c5700892c57007a2c8b80b42c8b80b32c9300b62c9300b52cb100432cb100342cde00402cde00302d5600b02ecd00022f9000622f9000522fae00a22fae00922fae00822fae00722fdb00422fdb0032305a80b238b4001638b4001538f0001a38f0001938f0001838f000173977001b39a4001039ef001439ef00133d190012,
  0x167c00101c7600601c7600501d8400a01d8400901d8400801d8400701dde00201e1a00401e1a00301e3800b0235100162351001523ba001a23ba001923ba001823ba00172414001b24b9001225130014251300132a2c00652a2c00562aa4006a2aa400692aa400682aa400672aa4005a2aa400592aa400582aa400572b05804b2b05803b2b14806b2b14805b2b14802b2b1c004a2b1c00492b1c00482b1c00472b1c003a2b1c00392b1c00382b1c00372b2b002a2b2b00292b2b00282b2b00272b4900a92b4900a62b4900a52b49009a2b4900962b4900952b4900872b4900862b4900852b4900782b4900762b4900752b4900622b4900522b4900462b4900452b4900362b4900352b4900262b4900252b6700ab2b67009b2b67008b2b67007b2b6700642b6700632b6700542b6700532b7600a72b7600982b7600892b76007a2b9400bc2bc100ba2bc100b92bc100b82bc100b72bd000a22bd000922bd000822bd000722bdf00a42bdf00a32bdf00942bdf00932bdf00842bdf00832bdf00742bdf00732bdf00422bdf00322bfd00242bfd00232c1380b62c1380b52c1380b22c2280b42c2280b32c3900432c3900342d6500a82d6500972d65008a2d6500793152006131520051326000a132600091326000813260007132ba002132f6004132f60031331400b1382d0006382d00053896000a38960009389600083896000738f0000b3995000239ef000439ef000340340001,
  0x1ad200311d4800011da200611da200511eec00a11eec00911eec00811eec00711f0a00411f4600211fbe00b128a6003a28a6003928a6003828a6003728ad803b28b5003628b50035290f0034292d003229d200302ac200062ac200052b49000a2b4900092b4900082b4900072ba300652ba300562bb2000b2bfd00042c0c00692c0c00672c0c005a2c0c00582c1b00022c4800602c4800502c6600642c6600542c75006b2c75005b2c84006a2c8400682c8400592c8400572c8b804b2c9300462c9300452c9a802b2ca200622ca200522ca2002a2ca200292ca200282ca200272cb1004a2cb100492cb100482cb100472cc000a92cc0009a2cc000872cc000782ccf00a52ccf00962ccf00852ccf00762cd680ab2cd6809b2cd6808b2cd6807b2ced00a72ced00982ced00892ced007a2ced00262ced00252d0b00bc2d1a00a22d1a00922d1a00822d1a00722d3f80ba2d3f80b92d3f80b82d3f80b72d4700a62d4700a42d4700952d4700942d4700862d4700842d4700752d4700742d6500422d7b80b22d8300242d8a80b42d9200a02d9200902d9200802d9200702da100b62da100b52da100a82da100972da1008a2da100792db000402dec00202e6400b02fdb0003304400633044005330cb004330f800a330f8009330f8008330f8007331070023316880b3396800163968001539ef001a39ef001939ef001839ef00173a58001b3a9400103aa300143ac100123e270013,
  0x1ad200401d4800101da200601da200501eec00a01eec00901eec00801eec00701f0a00301f4600201fbe00b028a6004a28a6004928a6004828a6004728ad804b28b5004628b50045290f0043292d004229d200412ac200162ac200152b49001a2b4900192b4900182b4900172ba300652ba300562bb2001b2bfd00132c0c006a2c0c00682c0c00592c0c00572c1b00122c4800692c4800672c4800612c48005a2c4800582c4800512c6600632c6600532c75006b2c75005b2c8b803b2c9300362c9300352c9a802b2ca200622ca200522ca2002a2ca200292ca200282ca200272cb1003a2cb100392cb100382cb100372cc000a92cc0009a2cc000872cc000782ccf00a62ccf00952ccf00862ccf00752cd680ab2cd6809b2cd6808b2cd6807b2ced00a72ced00982ced00892ced007a2ced00262ced00252d0b00bc2d0b00a52d0b00962d0b00852d0b00762d0b00322d1a00a22d1a00922d1a00822d1a00722d2900232d3f80ba2d3f80b92d3f80b82d3f80b72d4700a32d4700932d4700832d4700732d7b80b22d8a80b32d9200a12d9200912d9200812d9200712da100b62da100b52da100a82da100972da1008a2da100792db000312dec00212e6400b12fdb0014304400643044005430cb003430f800a430f8009430f8008430f8007431070024316880b4396800063968000539ef000a39ef000939ef000839ef00073a58000b3a9400013aa300033ac100023e270004,
  0x1ad200411d4800011da200611da200511eec00a11eec00911eec00811eec00711f0a00311f4600211fbe00b128a6004a28a6004928a6004828a6004728ad804b28b5004628b50045290f0043292d004229d200402ac200062ac200052b49000a2b4900092b4900082b4900072ba300652ba300562bb2000b2bfd00032c0c006a2c0c00682c0c00592c0c00572c1b00022c4800602c4800502c6600632c6600532c75006b2c75005b2c8400692c8400672c84005a2c8400582c8b803b2c9300362c9300352c9a802b2ca200622ca200522ca2002a2ca200292ca200282ca200272cb1003a2cb100392cb100382cb100372cc000a92cc0009a2cc000872cc000782ccf00a62ccf00952ccf00862ccf00752cd680ab2cd6809b2cd6808b2cd6807b2ced00a72ced00982ced00892ced007a2ced00262ced00252d0b00bc2d1a00a22d1a00922d1a00822d1a00722d3f80ba2d3f80b92d3f80b82d3f80b72d4700a52d4700a32d4700962d4700932d4700852d4700832d4700762d4700732d6500322d7b80b22d8300232d8a80b32d9200a02d9200902d9200802d9200702da100b62da100b52da100a82da100972da1008a2da100792db000302dec00202e6400b02fdb0004304400643044005430cb003430f800a430f8009430f8008430f8007431070024316880b4396800163968001539ef001a39ef001939ef001839ef00173a58001b3a9400103aa300133ac100123e270014,
  0x1ad200301d4800101da200601da200501eec00a01eec00901eec00801eec00701f0a00401f4600201fbe00b028a6003a28a6003928a6003828a6003728ad803b28b5003628b50035290f0034292d003229d200312ac200162ac200152b49001a2b4900192b4900182b4900172ba300652ba300562bb2001b2bfd00142c0c00692c0c00672c0c005a2c0c00582c1b00122c48006a2c4800682c4800612c4800592c4800572c4800512c6600642c6600542c75006b2c75005b2c8b804b2c9300462c9300452c9a802b2ca200622ca200522ca2002a2ca200292ca200282ca200272cb1004a2cb100492cb100482cb100472cc000a92cc0009a2cc000872cc000782ccf00a52ccf00962ccf00852ccf00762cd680ab2cd6809b2cd6808b2cd6807b2ced00a72ced00982ced00892ced007a2ced00262ced00252d0b00bc2d0b00a62d0b00952d0b00862d0b00752d0b00422d1a00a22d1a00922d1a00822d1a00722d2900242d3f80ba2d3f80b92d3f80b82d3f80b72d4700a42d4700942d4700842d4700742d7b80b22d8a80b42d9200a12d9200912d9200812d9200712da100b62da100b52da100a82da100972da1008a2da100792db000412dec00212e6400b12fdb0013304400633044005330cb004330f800a330f8009330f8008330f8007331070023316880b3396800063968000539ef000a39ef000939ef000839ef00073a58000b3a9400013aa300043ac100023e270003]⟩

theorem rack0004_ok : rack0004.valid ledger0004 ranks0004=true := by kernel_check_true

def state0004_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,2)],[0],1573650432⟩

theorem verified0004_0000 : state0004_0000.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0000 (by kernel_check_true)

def state0004_0001 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,11)],[0],1520566272⟩

theorem verified0004_0001 : state0004_0001.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0001 (by kernel_check_true)

def state0004_0002 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,7)],[0],1518108672⟩

theorem verified0004_0002 : state0004_0002.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0002 (by kernel_check_true)

def state0004_0003 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,8)],[0],1518108672⟩

theorem verified0004_0003 : state0004_0003.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0003 (by kernel_check_true)

def state0004_0004 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,9)],[0],1518108672⟩

theorem verified0004_0004 : state0004_0004.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0004 (by kernel_check_true)

def state0004_0005 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,10)],[0],1518108672⟩

theorem verified0004_0005 : state0004_0005.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0005 (by kernel_check_true)

def state0004_0006 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,5)],[0],1518108672⟩

theorem verified0004_0006 : state0004_0006.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0006 (by kernel_check_true)

def state0004_0007 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,6)],[0],1518108672⟩

theorem verified0004_0007 : state0004_0007.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0007 (by kernel_check_true)

def state0004_0008 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,3)],[0],1506312192⟩

theorem verified0004_0008 : state0004_0008.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0008 (by kernel_check_true)

def state0004_0009 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,11),(2,1,2)],[0],1520566272⟩

theorem verified0004_0009 : state0004_0009.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0009 (by kernel_check_true)

def state0004_0010 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2)],[0,2],1375567872⟩

private def saved0004_0010 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0000 verified0004_0000 (
    PriceSearch.Saved.insert state0004_0001 verified0004_0001 (
    PriceSearch.Saved.insert state0004_0002 verified0004_0002 (
    PriceSearch.Saved.insert state0004_0003 verified0004_0003 (
    PriceSearch.Saved.insert state0004_0004 verified0004_0004 (
    PriceSearch.Saved.insert state0004_0005 verified0004_0005 (
    PriceSearch.Saved.insert state0004_0006 verified0004_0006 (
    PriceSearch.Saved.insert state0004_0007 verified0004_0007 (
    PriceSearch.Saved.insert state0004_0008 verified0004_0008 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))

theorem verified0004_0010 : state0004_0010.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0010 state0004_0010 (by kernel_check_true)

def state0004_0011 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,7)],[0,2],1329659904⟩

theorem verified0004_0011 : state0004_0011.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0011 (by kernel_check_true)

def state0004_0012 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,8)],[0,2],1329659904⟩

theorem verified0004_0012 : state0004_0012.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0012 (by kernel_check_true)

def state0004_0013 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,9)],[0,2],1329659904⟩

theorem verified0004_0013 : state0004_0013.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0013 (by kernel_check_true)

def state0004_0014 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,10)],[0,2],1329659904⟩

theorem verified0004_0014 : state0004_0014.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0014 (by kernel_check_true)

def state0004_0015 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,5)],[0,2],1328676864⟩

theorem verified0004_0015 : state0004_0015.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0015 (by kernel_check_true)

def state0004_0016 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,6)],[0,2],1328676864⟩

theorem verified0004_0016 : state0004_0016.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0016 (by kernel_check_true)

def state0004_0017 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,11)],[0,2],1333100544⟩

private def saved0004_0017 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0009 verified0004_0009 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0017 : state0004_0017.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0017 state0004_0017 (by kernel_check_true)

def state0004_0018 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,3)],[0,2],1321304064⟩

theorem verified0004_0018 : state0004_0018.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0018 (by kernel_check_true)

def state0004_0019 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,4)],[0,2],1321304064⟩

theorem verified0004_0019 : state0004_0019.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0019 (by kernel_check_true)

def state0004_0020 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,1)],[0,2],1316880384⟩

theorem verified0004_0020 : state0004_0020.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0020 (by kernel_check_true)

def state0004_0021 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,11,2)],[0,2],1271365632⟩

theorem verified0004_0021 : state0004_0021.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0021 (by kernel_check_true)

def state0004_0022 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,3,2)],[0,2],1274609664⟩

theorem verified0004_0022 : state0004_0022.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0022 (by kernel_check_true)

def state0004_0023 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,4,2)],[0,2],1274609664⟩

theorem verified0004_0023 : state0004_0023.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0023 (by kernel_check_true)

def state0004_0024 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,7,2)],[0,2],1266450432⟩

theorem verified0004_0024 : state0004_0024.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0024 (by kernel_check_true)

def state0004_0025 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,2)],[0,2],1311424512⟩

theorem verified0004_0025 : state0004_0025.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0025 (by kernel_check_true)

def state0004_0026 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,2)],[0,2],1309704192⟩

theorem verified0004_0026 : state0004_0026.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0026 (by kernel_check_true)

def state0004_0027 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8),(1,0,2)],[0,2],1309704192⟩

theorem verified0004_0027 : state0004_0027.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0027 (by kernel_check_true)

def state0004_0028 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,9),(1,0,2)],[0,2],1309704192⟩

theorem verified0004_0028 : state0004_0028.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0028 (by kernel_check_true)

def state0004_0029 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,10),(1,0,2)],[0,2],1309704192⟩

theorem verified0004_0029 : state0004_0029.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0029 (by kernel_check_true)

def state0004_0030 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0,1,2],1191051264⟩

private def saved0004_0030 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0010 verified0004_0010 (
    PriceSearch.Saved.insert state0004_0011 verified0004_0011 (
    PriceSearch.Saved.insert state0004_0012 verified0004_0012 (
    PriceSearch.Saved.insert state0004_0013 verified0004_0013 (
    PriceSearch.Saved.insert state0004_0014 verified0004_0014 (
    PriceSearch.Saved.insert state0004_0015 verified0004_0015 (
    PriceSearch.Saved.insert state0004_0016 verified0004_0016 (
    PriceSearch.Saved.insert state0004_0017 verified0004_0017 (
    PriceSearch.Saved.insert state0004_0018 verified0004_0018 (
    PriceSearch.Saved.insert state0004_0019 verified0004_0019 (
    PriceSearch.Saved.insert state0004_0020 verified0004_0020 (
    PriceSearch.Saved.insert state0004_0021 verified0004_0021 (
    PriceSearch.Saved.insert state0004_0022 verified0004_0022 (
    PriceSearch.Saved.insert state0004_0023 verified0004_0023 (
    PriceSearch.Saved.insert state0004_0024 verified0004_0024 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))))))

theorem verified0004_0030 : state0004_0030.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0030 state0004_0030 (by kernel_check_true)

def state0004_0031 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0,1,2],1110638592⟩

theorem verified0004_0031 : state0004_0031.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0031 (by kernel_check_true)

def state0004_0032 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0,1,2],1110638592⟩

theorem verified0004_0032 : state0004_0032.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0032 (by kernel_check_true)

def state0004_0033 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11)],[0,1,2],1116291072⟩

private def saved0004_0033 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0025 verified0004_0025 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0033 : state0004_0033.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0033 state0004_0033 (by kernel_check_true)

def state0004_0034 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0,1,2],1114079232⟩

private def saved0004_0034 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0026 verified0004_0026 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0034 : state0004_0034.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0034 state0004_0034 (by kernel_check_true)

def state0004_0035 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0,1,2],1114079232⟩

private def saved0004_0035 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0027 verified0004_0027 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0035 : state0004_0035.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0035 state0004_0035 (by kernel_check_true)

def state0004_0036 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0,1,2],1114079232⟩

private def saved0004_0036 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0028 verified0004_0028 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0036 : state0004_0036.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0036 state0004_0036 (by kernel_check_true)

def state0004_0037 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,10)],[0,1,2],1114079232⟩

private def saved0004_0037 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0029 verified0004_0029 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0037 : state0004_0037.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0037 state0004_0037 (by kernel_check_true)

def state0004_0038 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,4)],[0,1,2],1110147072⟩

theorem verified0004_0038 : state0004_0038.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0038 (by kernel_check_true)

def state0004_0039 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,2)],[0,1,2],1110638592⟩

theorem verified0004_0039 : state0004_0039.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0039 (by kernel_check_true)

def state0004_0040 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,1)],[0,1,2],1087537152⟩

theorem verified0004_0040 : state0004_0040.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0040 (by kernel_check_true)

def state0004_0041 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,11,3)],[0,1,2],1083408384⟩

theorem verified0004_0041 : state0004_0041.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0041 (by kernel_check_true)

def state0004_0042 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,2,3)],[0,1,2],1081638912⟩

theorem verified0004_0042 : state0004_0042.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0042 (by kernel_check_true)

def state0004_0043 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,7,3)],[0,1,2],1080459264⟩

theorem verified0004_0043 : state0004_0043.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0043 (by kernel_check_true)

def state0004_0044 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,8,3)],[0,1,2],1080459264⟩

theorem verified0004_0044 : state0004_0044.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0044 (by kernel_check_true)

def state0004_0045 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,9,3)],[0,1,2],1080459264⟩

theorem verified0004_0045 : state0004_0045.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0045 (by kernel_check_true)

def state0004_0046 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,10,3)],[0,1,2],1080459264⟩

theorem verified0004_0046 : state0004_0046.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0046 (by kernel_check_true)

def state0004_0047 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,4,3)],[0,1,2],1075740672⟩

theorem verified0004_0047 : state0004_0047.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0047 (by kernel_check_true)

def state0004_0048 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,5,3)],[0,1,2],1075544064⟩

theorem verified0004_0048 : state0004_0048.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0048 (by kernel_check_true)

def state0004_0049 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,6,3)],[0,1,2],1075544064⟩

theorem verified0004_0049 : state0004_0049.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0049 (by kernel_check_true)

def state0004_0050 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,3),(7,0,3)],[0,1,2],1110147072⟩

theorem verified0004_0050 : state0004_0050.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0050 (by kernel_check_true)

def state0004_0051 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,2)],[0,2,7],1086554112⟩

theorem verified0004_0051 : state0004_0051.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0051 (by kernel_check_true)

def state0004_0052 : PriceSearch.SearchPosition := ⟨3,13,[(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,12)],[0,2,7],1033715712⟩

theorem verified0004_0052 : state0004_0052.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0052 (by kernel_check_true)

def state0004_0053 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,11)],[0,2,7],1029046272⟩

theorem verified0004_0053 : state0004_0053.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0053 (by kernel_check_true)

def state0004_0054 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,7)],[0,2,7],1031012352⟩

theorem verified0004_0054 : state0004_0054.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0054 (by kernel_check_true)

def state0004_0055 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,8)],[0,2,7],1031012352⟩

theorem verified0004_0055 : state0004_0055.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0055 (by kernel_check_true)

def state0004_0056 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,2)],[0,2,7],1084588032⟩

theorem verified0004_0056 : state0004_0056.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0056 (by kernel_check_true)

def state0004_0057 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,11)],[0,2,7],1031995392⟩

theorem verified0004_0057 : state0004_0057.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0057 (by kernel_check_true)

def state0004_0058 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,8),(1,0,2)],[0,2,7],1084588032⟩

theorem verified0004_0058 : state0004_0058.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0058 (by kernel_check_true)

def state0004_0059 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,8),(1,0,11)],[0,2,7],1031995392⟩

theorem verified0004_0059 : state0004_0059.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0059 (by kernel_check_true)

def state0004_0060 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,9),(1,0,2)],[0,2,7],1084588032⟩

theorem verified0004_0060 : state0004_0060.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0060 (by kernel_check_true)

def state0004_0061 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,9),(1,0,11)],[0,2,7],1031995392⟩

theorem verified0004_0061 : state0004_0061.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0061 (by kernel_check_true)

def state0004_0062 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,10),(1,0,2)],[0,2,7],1084588032⟩

theorem verified0004_0062 : state0004_0062.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0062 (by kernel_check_true)

def state0004_0063 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,10),(1,0,11)],[0,2,7],1031995392⟩

theorem verified0004_0063 : state0004_0063.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0064 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,2)],[0,2,7],1082130432⟩

theorem verified0004_0064 : state0004_0064.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0064 (by kernel_check_true)

def state0004_0065 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,6),(1,0,2)],[0,2,7],1082130432⟩

theorem verified0004_0065 : state0004_0065.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0065 (by kernel_check_true)

def state0004_0066 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,7)],[0,1,2,7],879624192⟩

private def saved0004_0066 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0056 verified0004_0056 (
    PriceSearch.Saved.insert state0004_0057 verified0004_0057 (
    PriceSearch.Saved.empty ledger0004 ranks0004))

theorem verified0004_0066 : state0004_0066.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0066 state0004_0066 (by kernel_check_true)

def state0004_0067 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,8)],[0,1,2,7],879624192⟩

private def saved0004_0067 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0058 verified0004_0058 (
    PriceSearch.Saved.insert state0004_0059 verified0004_0059 (
    PriceSearch.Saved.empty ledger0004 ranks0004))

theorem verified0004_0067 : state0004_0067.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0067 state0004_0067 (by kernel_check_true)

def state0004_0068 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,9)],[0,1,2,7],879624192⟩

private def saved0004_0068 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0060 verified0004_0060 (
    PriceSearch.Saved.insert state0004_0061 verified0004_0061 (
    PriceSearch.Saved.empty ledger0004 ranks0004))

theorem verified0004_0068 : state0004_0068.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0068 state0004_0068 (by kernel_check_true)

def state0004_0069 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,10)],[0,1,2,7],879624192⟩

private def saved0004_0069 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0062 verified0004_0062 (
    PriceSearch.Saved.insert state0004_0063 verified0004_0063 (
    PriceSearch.Saved.empty ledger0004 ranks0004))

theorem verified0004_0069 : state0004_0069.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0069 state0004_0069 (by kernel_check_true)

def state0004_0070 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11)],[0,1,2,7],882081792⟩

private def saved0004_0070 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0051 verified0004_0051 (
    PriceSearch.Saved.insert state0004_0052 verified0004_0052 (
    PriceSearch.Saved.insert state0004_0053 verified0004_0053 (
    PriceSearch.Saved.insert state0004_0054 verified0004_0054 (
    PriceSearch.Saved.insert state0004_0055 verified0004_0055 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0070 : state0004_0070.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0070 state0004_0070 (by kernel_check_true)

def state0004_0071 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,5)],[0,1,2,7],876183552⟩

private def saved0004_0071 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0064 verified0004_0064 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0071 : state0004_0071.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0071 state0004_0071 (by kernel_check_true)

def state0004_0072 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,6)],[0,1,2,7],876183552⟩

private def saved0004_0072 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0065 verified0004_0065 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0072 : state0004_0072.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0072 state0004_0072 (by kernel_check_true)

def state0004_0073 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4)],[0,1,2,7],961708032⟩

private def saved0004_0073 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0030 verified0004_0030 (
    PriceSearch.Saved.insert state0004_0031 verified0004_0031 (
    PriceSearch.Saved.insert state0004_0032 verified0004_0032 (
    PriceSearch.Saved.insert state0004_0033 verified0004_0033 (
    PriceSearch.Saved.insert state0004_0034 verified0004_0034 (
    PriceSearch.Saved.insert state0004_0035 verified0004_0035 (
    PriceSearch.Saved.insert state0004_0036 verified0004_0036 (
    PriceSearch.Saved.insert state0004_0037 verified0004_0037 (
    PriceSearch.Saved.insert state0004_0038 verified0004_0038 (
    PriceSearch.Saved.insert state0004_0039 verified0004_0039 (
    PriceSearch.Saved.insert state0004_0040 verified0004_0040 (
    PriceSearch.Saved.insert state0004_0041 verified0004_0041 (
    PriceSearch.Saved.insert state0004_0042 verified0004_0042 (
    PriceSearch.Saved.insert state0004_0043 verified0004_0043 (
    PriceSearch.Saved.insert state0004_0044 verified0004_0044 (
    PriceSearch.Saved.insert state0004_0045 verified0004_0045 (
    PriceSearch.Saved.insert state0004_0046 verified0004_0046 (
    PriceSearch.Saved.insert state0004_0047 verified0004_0047 (
    PriceSearch.Saved.insert state0004_0048 verified0004_0048 (
    PriceSearch.Saved.insert state0004_0049 verified0004_0049 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))))))))

theorem verified0004_0073 : state0004_0073.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0073 state0004_0073 (by kernel_check_true)

def state0004_0074 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,2)],[0,1,2,7],875200512⟩

theorem verified0004_0074 : state0004_0074.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0074 (by kernel_check_true)

def state0004_0075 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,3)],[0,1,2,7],875200512⟩

private def saved0004_0075 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0050 verified0004_0050 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0075 : state0004_0075.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0075 state0004_0075 (by kernel_check_true)

def state0004_0076 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,0)],[0,1,2,7],854065152⟩

theorem verified0004_0076 : state0004_0076.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0076 (by kernel_check_true)

def state0004_0077 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,4),(6,11,4)],[0,1,2,7],850132992⟩

theorem verified0004_0077 : state0004_0077.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0077 (by kernel_check_true)

def state0004_0078 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,2,4)],[0,1,2,7],849149952⟩

theorem verified0004_0078 : state0004_0078.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0078 (by kernel_check_true)

def state0004_0079 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,7,4)],[0,1,2,7],846692352⟩

theorem verified0004_0079 : state0004_0079.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0079 (by kernel_check_true)

def state0004_0080 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,8,4)],[0,1,2,7],846692352⟩

theorem verified0004_0080 : state0004_0080.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0080 (by kernel_check_true)

def state0004_0081 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,9,4)],[0,1,2,7],846692352⟩

theorem verified0004_0081 : state0004_0081.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0081 (by kernel_check_true)

def state0004_0082 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,10,4)],[0,1,2,7],846692352⟩

theorem verified0004_0082 : state0004_0082.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0082 (by kernel_check_true)

def state0004_0083 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,0,4)],[0,1,2,7],847675392⟩

theorem verified0004_0083 : state0004_0083.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0083 (by kernel_check_true)

def state0004_0084 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,3,4)],[0,1,2,7],843251712⟩

theorem verified0004_0084 : state0004_0084.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0084 (by kernel_check_true)

def state0004_0085 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,5,4)],[0,1,2,7],841285632⟩

theorem verified0004_0085 : state0004_0085.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0085 (by kernel_check_true)

def state0004_0086 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,2),(1,0,2),(6,1,4)],[0,2,7],1070333952⟩

theorem verified0004_0086 : state0004_0086.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0086 (by kernel_check_true)

def state0004_0087 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,2),(1,0,2)],[0,2,6,7],860454912⟩

private def saved0004_0087 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0086 verified0004_0086 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0087 : state0004_0087.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0087 state0004_0087 (by kernel_check_true)

def state0004_0088 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,2),(1,0,11)],[0,2,6,7],807370752⟩

theorem verified0004_0088 : state0004_0088.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0088 (by kernel_check_true)

def state0004_0089 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,2),(1,0,7)],[0,2,6,7],803930112⟩

theorem verified0004_0089 : state0004_0089.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0089 (by kernel_check_true)

def state0004_0090 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,2),(2,1,2)],[0,6,7],1094909952⟩

theorem verified0004_0090 : state0004_0090.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0090 (by kernel_check_true)

def state0004_0091 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,2)],[0,2,6,7],873234432⟩

private def saved0004_0091 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0090 verified0004_0090 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0091 : state0004_0091.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0091 state0004_0091 (by kernel_check_true)

def state0004_0092 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,1)],[0,2,6,7],839319552⟩

theorem verified0004_0092 : state0004_0092.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0092 (by kernel_check_true)

def state0004_0093 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,3),(1,0,11)],[0,2,6,7],819412992⟩

theorem verified0004_0093 : state0004_0093.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0093 (by kernel_check_true)

def state0004_0094 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,7)],[0,2,6,7],815726592⟩

theorem verified0004_0094 : state0004_0094.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0094 (by kernel_check_true)

def state0004_0095 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,8)],[0,2,6,7],815726592⟩

theorem verified0004_0095 : state0004_0095.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0095 (by kernel_check_true)

def state0004_0096 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,1),(1,0,2),(7,0,3)],[0,2,6],1105035264⟩

theorem verified0004_0096 : state0004_0096.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0096 (by kernel_check_true)

def state0004_0097 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,1),(1,0,2)],[0,2,6,7],872742912⟩

private def saved0004_0097 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0096 verified0004_0096 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0097 : state0004_0097.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0097 state0004_0097 (by kernel_check_true)

def state0004_0098 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2),(7,0,3),(6,1,4)],[0],1523023872⟩

theorem verified0004_0098 : state0004_0098.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0098 (by kernel_check_true)

def state0004_0099 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2),(7,0,3)],[0,6],1331134464⟩

private def saved0004_0099 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0098 verified0004_0098 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0099 : state0004_0099.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0099 state0004_0099 (by kernel_check_true)

def state0004_0100 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2)],[0,6,7],1106509824⟩

private def saved0004_0100 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0099 verified0004_0099 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0100 : state0004_0100.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0100 state0004_0100 (by kernel_check_true)

def state0004_0101 : PriceSearch.SearchPosition := ⟨3,13,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,12)],[0,6,7],1031012352⟩

theorem verified0004_0101 : state0004_0101.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0101 (by kernel_check_true)

def state0004_0102 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,7)],[0,6,7],1028308992⟩

theorem verified0004_0102 : state0004_0102.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0102 (by kernel_check_true)

def state0004_0103 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,8)],[0,6,7],1028308992⟩

theorem verified0004_0103 : state0004_0103.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0103 (by kernel_check_true)

def state0004_0104 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2)],[0,2,6,7],878641152⟩

private def saved0004_0104 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0100 verified0004_0100 (
    PriceSearch.Saved.insert state0004_0101 verified0004_0101 (
    PriceSearch.Saved.insert state0004_0102 verified0004_0102 (
    PriceSearch.Saved.insert state0004_0103 verified0004_0103 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))

theorem verified0004_0104 : state0004_0104.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0104 state0004_0104 (by kernel_check_true)

def state0004_0105 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(4,1,3),(5,0,11),(1,0,12)],[0,2,6,7],822239232⟩

theorem verified0004_0105 : state0004_0105.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0105 (by kernel_check_true)

def state0004_0106 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,11)],[0,2,6,7],818921472⟩

theorem verified0004_0106 : state0004_0106.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0106 (by kernel_check_true)

def state0004_0107 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,7)],[0,2,6,7],819167232⟩

theorem verified0004_0107 : state0004_0107.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0107 (by kernel_check_true)

def state0004_0108 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,8)],[0,2,6,7],819167232⟩

theorem verified0004_0108 : state0004_0108.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0108 (by kernel_check_true)

def state0004_0109 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,9)],[0,2,6,7],819167232⟩

theorem verified0004_0109 : state0004_0109.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0109 (by kernel_check_true)

def state0004_0110 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,10)],[0,2,6,7],819167232⟩

theorem verified0004_0110 : state0004_0110.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0110 (by kernel_check_true)

def state0004_0111 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,5)],[0,2,6,7],818184192⟩

theorem verified0004_0111 : state0004_0111.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0111 (by kernel_check_true)

def state0004_0112 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,6)],[0,2,6,7],818184192⟩

theorem verified0004_0112 : state0004_0112.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0112 (by kernel_check_true)

def state0004_0113 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,1)],[0,2,6,7],819658752⟩

theorem verified0004_0113 : state0004_0113.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0113 (by kernel_check_true)

def state0004_0114 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,2),(7,0,3),(6,1,4)],[0,2],1309704192⟩

theorem verified0004_0114 : state0004_0114.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0114 (by kernel_check_true)

def state0004_0115 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,2),(7,0,3)],[0,2,6],1113489408⟩

private def saved0004_0115 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0114 verified0004_0114 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0115 : state0004_0115.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0115 state0004_0115 (by kernel_check_true)

def state0004_0116 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,2)],[0,2,6,7],876183552⟩

private def saved0004_0116 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0115 verified0004_0115 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0116 : state0004_0116.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0116 state0004_0116 (by kernel_check_true)

def state0004_0117 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,7),(1,0,11)],[0,2,6,7],820150272⟩

theorem verified0004_0117 : state0004_0117.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0117 (by kernel_check_true)

def state0004_0118 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,8)],[0,2,6,7],816218112⟩

theorem verified0004_0118 : state0004_0118.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0118 (by kernel_check_true)

def state0004_0119 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,10)],[0,2,6,7],817692672⟩

theorem verified0004_0119 : state0004_0119.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0119 (by kernel_check_true)

def state0004_0120 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,6)],[0,2,6,7],815726592⟩

theorem verified0004_0120 : state0004_0120.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0120 (by kernel_check_true)

def state0004_0121 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,7)],[0,2,6,7],813760512⟩

theorem verified0004_0121 : state0004_0121.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0121 (by kernel_check_true)

def state0004_0122 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,9)],[0,2,6,7],808845312⟩

theorem verified0004_0122 : state0004_0122.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0122 (by kernel_check_true)

def state0004_0123 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,2),(7,0,3),(6,1,4)],[0,2],1309704192⟩

theorem verified0004_0123 : state0004_0123.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0123 (by kernel_check_true)

def state0004_0124 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,2),(7,0,3)],[0,2,6],1113489408⟩

private def saved0004_0124 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0123 verified0004_0123 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0124 : state0004_0124.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0124 state0004_0124 (by kernel_check_true)

def state0004_0125 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,2)],[0,2,6,7],876183552⟩

private def saved0004_0125 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0124 verified0004_0124 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0125 : state0004_0125.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0125 state0004_0125 (by kernel_check_true)

def state0004_0126 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,8),(1,0,11)],[0,2,6,7],820150272⟩

theorem verified0004_0126 : state0004_0126.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0126 (by kernel_check_true)

def state0004_0127 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,7)],[0,2,6,7],816218112⟩

theorem verified0004_0127 : state0004_0127.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0128 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,9)],[0,2,6,7],817692672⟩

theorem verified0004_0128 : state0004_0128.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0128 (by kernel_check_true)

def state0004_0129 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,5)],[0,2,6,7],815726592⟩

theorem verified0004_0129 : state0004_0129.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0129 (by kernel_check_true)

def state0004_0130 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,8)],[0,2,6,7],813760512⟩

theorem verified0004_0130 : state0004_0130.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0130 (by kernel_check_true)

def state0004_0131 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,10)],[0,2,6,7],808845312⟩

theorem verified0004_0131 : state0004_0131.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0131 (by kernel_check_true)

def state0004_0132 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,2),(7,0,3),(6,1,4)],[0,2],1309704192⟩

theorem verified0004_0132 : state0004_0132.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0132 (by kernel_check_true)

def state0004_0133 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,2),(7,0,3)],[0,2,6],1113489408⟩

private def saved0004_0133 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0132 verified0004_0132 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0133 : state0004_0133.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0133 state0004_0133 (by kernel_check_true)

def state0004_0134 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,2)],[0,2,6,7],876183552⟩

private def saved0004_0134 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0133 verified0004_0133 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0134 : state0004_0134.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0134 state0004_0134 (by kernel_check_true)

def state0004_0135 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,9),(1,0,11)],[0,2,6,7],820150272⟩

theorem verified0004_0135 : state0004_0135.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0135 (by kernel_check_true)

def state0004_0136 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,8)],[0,2,6,7],817692672⟩

theorem verified0004_0136 : state0004_0136.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0136 (by kernel_check_true)

def state0004_0137 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,10)],[0,2,6,7],816218112⟩

theorem verified0004_0137 : state0004_0137.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0137 (by kernel_check_true)

def state0004_0138 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,6)],[0,2,6,7],815726592⟩

theorem verified0004_0138 : state0004_0138.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0138 (by kernel_check_true)

def state0004_0139 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,7)],[0,2,6,7],808845312⟩

theorem verified0004_0139 : state0004_0139.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0139 (by kernel_check_true)

def state0004_0140 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,9)],[0,2,6,7],813760512⟩

theorem verified0004_0140 : state0004_0140.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0140 (by kernel_check_true)

def state0004_0141 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,2),(7,0,3),(6,1,4)],[0,2],1309704192⟩

theorem verified0004_0141 : state0004_0141.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0141 (by kernel_check_true)

def state0004_0142 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,2),(7,0,3)],[0,2,6],1113489408⟩

private def saved0004_0142 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0141 verified0004_0141 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0142 : state0004_0142.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0142 state0004_0142 (by kernel_check_true)

def state0004_0143 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,2)],[0,2,6,7],876183552⟩

private def saved0004_0143 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0142 verified0004_0142 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0143 : state0004_0143.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0143 state0004_0143 (by kernel_check_true)

def state0004_0144 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,10),(1,0,11)],[0,2,6,7],820150272⟩

theorem verified0004_0144 : state0004_0144.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0144 (by kernel_check_true)

def state0004_0145 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,7)],[0,2,6,7],817692672⟩

theorem verified0004_0145 : state0004_0145.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0145 (by kernel_check_true)

def state0004_0146 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,9)],[0,2,6,7],816218112⟩

theorem verified0004_0146 : state0004_0146.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0146 (by kernel_check_true)

def state0004_0147 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,5)],[0,2,6,7],815726592⟩

theorem verified0004_0147 : state0004_0147.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0147 (by kernel_check_true)

def state0004_0148 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,8)],[0,2,6,7],808845312⟩

theorem verified0004_0148 : state0004_0148.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0148 (by kernel_check_true)

def state0004_0149 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,10)],[0,2,6,7],813760512⟩

theorem verified0004_0149 : state0004_0149.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0149 (by kernel_check_true)

def state0004_0150 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,2),(6,1,4)],[0,7],1301348352⟩

theorem verified0004_0150 : state0004_0150.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0150 (by kernel_check_true)

def state0004_0151 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,2)],[0,6,7],1100120064⟩

private def saved0004_0151 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0150 verified0004_0150 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0151 : state0004_0151.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0151 state0004_0151 (by kernel_check_true)

def state0004_0152 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,2)],[0,2,6,7],873234432⟩

private def saved0004_0152 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0151 verified0004_0151 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0152 : state0004_0152.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0152 state0004_0152 (by kernel_check_true)

def state0004_0153 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,5),(1,0,11)],[0,2,6,7],816709632⟩

theorem verified0004_0153 : state0004_0153.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0153 (by kernel_check_true)

def state0004_0154 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,8)],[0,2,6,7],813268992⟩

theorem verified0004_0154 : state0004_0154.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0154 (by kernel_check_true)

def state0004_0155 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,10)],[0,2,6,7],813268992⟩

theorem verified0004_0155 : state0004_0155.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0155 (by kernel_check_true)

def state0004_0156 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,1)],[0,2,6,7],812777472⟩

theorem verified0004_0156 : state0004_0156.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0156 (by kernel_check_true)

def state0004_0157 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,2),(2,1,2),(6,1,4)],[0,7],1301348352⟩

theorem verified0004_0157 : state0004_0157.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0157 (by kernel_check_true)

def state0004_0158 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,2),(2,1,2)],[0,6,7],1100120064⟩

private def saved0004_0158 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0157 verified0004_0157 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0158 : state0004_0158.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0158 state0004_0158 (by kernel_check_true)

def state0004_0159 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,2)],[0,2,6,7],873234432⟩

private def saved0004_0159 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0158 verified0004_0158 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0159 : state0004_0159.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0159 state0004_0159 (by kernel_check_true)

def state0004_0160 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,6),(1,0,11)],[0,2,6,7],816709632⟩

theorem verified0004_0160 : state0004_0160.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0160 (by kernel_check_true)

def state0004_0161 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,7)],[0,2,6,7],813268992⟩

theorem verified0004_0161 : state0004_0161.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0161 (by kernel_check_true)

def state0004_0162 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,9)],[0,2,6,7],813268992⟩

theorem verified0004_0162 : state0004_0162.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0162 (by kernel_check_true)

def state0004_0163 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,1)],[0,2,6,7],812777472⟩

theorem verified0004_0163 : state0004_0163.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0163 (by kernel_check_true)

def state0004_0164 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,2)],[0,1,2,6,7],651558912⟩

private def saved0004_0164 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0087 verified0004_0087 (
    PriceSearch.Saved.insert state0004_0088 verified0004_0088 (
    PriceSearch.Saved.insert state0004_0089 verified0004_0089 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))

theorem verified0004_0164 : state0004_0164.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0164 state0004_0164 (by kernel_check_true)

def state0004_0165 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],725286912⟩

private def saved0004_0165 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0066 verified0004_0066 (
    PriceSearch.Saved.insert state0004_0067 verified0004_0067 (
    PriceSearch.Saved.insert state0004_0068 verified0004_0068 (
    PriceSearch.Saved.insert state0004_0069 verified0004_0069 (
    PriceSearch.Saved.insert state0004_0070 verified0004_0070 (
    PriceSearch.Saved.insert state0004_0071 verified0004_0071 (
    PriceSearch.Saved.insert state0004_0072 verified0004_0072 (
    PriceSearch.Saved.insert state0004_0073 verified0004_0073 (
    PriceSearch.Saved.insert state0004_0074 verified0004_0074 (
    PriceSearch.Saved.insert state0004_0075 verified0004_0075 (
    PriceSearch.Saved.insert state0004_0076 verified0004_0076 (
    PriceSearch.Saved.insert state0004_0077 verified0004_0077 (
    PriceSearch.Saved.insert state0004_0078 verified0004_0078 (
    PriceSearch.Saved.insert state0004_0079 verified0004_0079 (
    PriceSearch.Saved.insert state0004_0080 verified0004_0080 (
    PriceSearch.Saved.insert state0004_0081 verified0004_0081 (
    PriceSearch.Saved.insert state0004_0082 verified0004_0082 (
    PriceSearch.Saved.insert state0004_0083 verified0004_0083 (
    PriceSearch.Saved.insert state0004_0084 verified0004_0084 (
    PriceSearch.Saved.insert state0004_0085 verified0004_0085 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))))))))))))

theorem verified0004_0165 : state0004_0165.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0165 state0004_0165 (by kernel_check_true)

def state0004_0166 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],659423232⟩

private def saved0004_0166 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0091 verified0004_0091 (
    PriceSearch.Saved.insert state0004_0092 verified0004_0092 (
    PriceSearch.Saved.insert state0004_0093 verified0004_0093 (
    PriceSearch.Saved.insert state0004_0094 verified0004_0094 (
    PriceSearch.Saved.insert state0004_0095 verified0004_0095 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0166 : state0004_0166.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0166 state0004_0166 (by kernel_check_true)

def state0004_0167 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,0,11)],[0,1,2,6,7],665321472⟩

private def saved0004_0167 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0104 verified0004_0104 (
    PriceSearch.Saved.insert state0004_0105 verified0004_0105 (
    PriceSearch.Saved.insert state0004_0106 verified0004_0106 (
    PriceSearch.Saved.insert state0004_0107 verified0004_0107 (
    PriceSearch.Saved.insert state0004_0108 verified0004_0108 (
    PriceSearch.Saved.insert state0004_0109 verified0004_0109 (
    PriceSearch.Saved.insert state0004_0110 verified0004_0110 (
    PriceSearch.Saved.insert state0004_0111 verified0004_0111 (
    PriceSearch.Saved.insert state0004_0112 verified0004_0112 (
    PriceSearch.Saved.insert state0004_0113 verified0004_0113 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))))

theorem verified0004_0167 : state0004_0167.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0167 state0004_0167 (by kernel_check_true)

def state0004_0168 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],658440192⟩

private def saved0004_0168 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0152 verified0004_0152 (
    PriceSearch.Saved.insert state0004_0153 verified0004_0153 (
    PriceSearch.Saved.insert state0004_0154 verified0004_0154 (
    PriceSearch.Saved.insert state0004_0155 verified0004_0155 (
    PriceSearch.Saved.insert state0004_0156 verified0004_0156 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0168 : state0004_0168.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0168 state0004_0168 (by kernel_check_true)

def state0004_0169 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],658440192⟩

private def saved0004_0169 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0159 verified0004_0159 (
    PriceSearch.Saved.insert state0004_0160 verified0004_0160 (
    PriceSearch.Saved.insert state0004_0161 verified0004_0161 (
    PriceSearch.Saved.insert state0004_0162 verified0004_0162 (
    PriceSearch.Saved.insert state0004_0163 verified0004_0163 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0169 : state0004_0169.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0169 state0004_0169 (by kernel_check_true)

def state0004_0170 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,1)],[0,1,2,6,7],656965632⟩

private def saved0004_0170 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0097 verified0004_0097 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0170 : state0004_0170.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0170 state0004_0170 (by kernel_check_true)

def state0004_0171 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],662372352⟩

private def saved0004_0171 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0116 verified0004_0116 (
    PriceSearch.Saved.insert state0004_0117 verified0004_0117 (
    PriceSearch.Saved.insert state0004_0118 verified0004_0118 (
    PriceSearch.Saved.insert state0004_0119 verified0004_0119 (
    PriceSearch.Saved.insert state0004_0120 verified0004_0120 (
    PriceSearch.Saved.insert state0004_0121 verified0004_0121 (
    PriceSearch.Saved.insert state0004_0122 verified0004_0122 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))

theorem verified0004_0171 : state0004_0171.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0171 state0004_0171 (by kernel_check_true)

def state0004_0172 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],662372352⟩

private def saved0004_0172 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0125 verified0004_0125 (
    PriceSearch.Saved.insert state0004_0126 verified0004_0126 (
    PriceSearch.Saved.insert state0004_0127 verified0004_0127 (
    PriceSearch.Saved.insert state0004_0128 verified0004_0128 (
    PriceSearch.Saved.insert state0004_0129 verified0004_0129 (
    PriceSearch.Saved.insert state0004_0130 verified0004_0130 (
    PriceSearch.Saved.insert state0004_0131 verified0004_0131 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))

theorem verified0004_0172 : state0004_0172.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0172 state0004_0172 (by kernel_check_true)

def state0004_0173 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,9)],[0,1,2,6,7],662372352⟩

private def saved0004_0173 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0134 verified0004_0134 (
    PriceSearch.Saved.insert state0004_0135 verified0004_0135 (
    PriceSearch.Saved.insert state0004_0136 verified0004_0136 (
    PriceSearch.Saved.insert state0004_0137 verified0004_0137 (
    PriceSearch.Saved.insert state0004_0138 verified0004_0138 (
    PriceSearch.Saved.insert state0004_0139 verified0004_0139 (
    PriceSearch.Saved.insert state0004_0140 verified0004_0140 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))

theorem verified0004_0173 : state0004_0173.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0173 state0004_0173 (by kernel_check_true)

def state0004_0174 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,10)],[0,1,2,6,7],662372352⟩

private def saved0004_0174 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0143 verified0004_0143 (
    PriceSearch.Saved.insert state0004_0144 verified0004_0144 (
    PriceSearch.Saved.insert state0004_0145 verified0004_0145 (
    PriceSearch.Saved.insert state0004_0146 verified0004_0146 (
    PriceSearch.Saved.insert state0004_0147 verified0004_0147 (
    PriceSearch.Saved.insert state0004_0148 verified0004_0148 (
    PriceSearch.Saved.insert state0004_0149 verified0004_0149 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))

theorem verified0004_0174 : state0004_0174.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0174 state0004_0174 (by kernel_check_true)

def state0004_0175 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,4)],[0,1,2,6,7],618627072⟩

theorem verified0004_0175 : state0004_0175.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0175 (by kernel_check_true)

def state0004_0176 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,1,4)],[0,1,2,6,7],599457792⟩

theorem verified0004_0176 : state0004_0176.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0176 (by kernel_check_true)

def state0004_0177 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,4)],[0,1,2,6,7],613711872⟩

theorem verified0004_0177 : state0004_0177.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0177 (by kernel_check_true)

def state0004_0178 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,4)],[0,1,2,6,7],610762752⟩

theorem verified0004_0178 : state0004_0178.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0178 (by kernel_check_true)

def state0004_0179 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,4)],[0,1,2,6,7],610762752⟩

theorem verified0004_0179 : state0004_0179.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0179 (by kernel_check_true)

def state0004_0180 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,4)],[0,1,2,6,7],610762752⟩

theorem verified0004_0180 : state0004_0180.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0180 (by kernel_check_true)

def state0004_0181 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,4)],[0,1,2,6,7],610762752⟩

theorem verified0004_0181 : state0004_0181.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0181 (by kernel_check_true)

def state0004_0182 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,5,4)],[0,1,2,6,7],605847552⟩

theorem verified0004_0182 : state0004_0182.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0182 (by kernel_check_true)

def state0004_0183 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,6,4)],[0,1,2,6,7],605847552⟩

theorem verified0004_0183 : state0004_0183.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0183 (by kernel_check_true)

def state0004_0184 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,3,4)],[0,1,2,6,7],606830592⟩

theorem verified0004_0184 : state0004_0184.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0184 (by kernel_check_true)

def state0004_0185 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,3)],[0,1,2,6,7],571932672⟩

theorem verified0004_0185 : state0004_0185.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0185 (by kernel_check_true)

def state0004_0186 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,5)],[0,1,2,6,7],553009152⟩

theorem verified0004_0186 : state0004_0186.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0186 (by kernel_check_true)

def state0004_0187 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,6)],[0,1,2,6,7],553009152⟩

theorem verified0004_0187 : state0004_0187.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0187 (by kernel_check_true)

def state0004_0188 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,2,11)],[0,1,2,6,7],563331072⟩

theorem verified0004_0188 : state0004_0188.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0188 (by kernel_check_true)

def state0004_0189 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,1)],[0,1,2,6,7],560873472⟩

theorem verified0004_0189 : state0004_0189.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0189 (by kernel_check_true)

def state0004_0190 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,3)],[0,1,2,6,7],556449792⟩

theorem verified0004_0190 : state0004_0190.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0190 (by kernel_check_true)

def state0004_0191 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,1)],[0,1,2,6,7],573407232⟩

theorem verified0004_0191 : state0004_0191.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0192 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,1)],[0,1,2,6,7],556204032⟩

theorem verified0004_0192 : state0004_0192.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0192 (by kernel_check_true)

def state0004_0193 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,1)],[0,1,2,6,7],556204032⟩

theorem verified0004_0193 : state0004_0193.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0193 (by kernel_check_true)

def state0004_0194 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,1)],[0,1,2,6,7],556204032⟩

theorem verified0004_0194 : state0004_0194.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0194 (by kernel_check_true)

def state0004_0195 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,1)],[0,1,2,6,7],556204032⟩

theorem verified0004_0195 : state0004_0195.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0195 (by kernel_check_true)

def state0004_0196 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,3)],[0,1,2,6,7],553746432⟩

theorem verified0004_0196 : state0004_0196.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0196 (by kernel_check_true)

def state0004_0197 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,3)],[0,1,2,6,7],553746432⟩

theorem verified0004_0197 : state0004_0197.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0197 (by kernel_check_true)

def state0004_0198 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,3)],[0,1,2,6,7],553746432⟩

theorem verified0004_0198 : state0004_0198.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0198 (by kernel_check_true)

def state0004_0199 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,3)],[0,1,2,6,7],553746432⟩

theorem verified0004_0199 : state0004_0199.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0199 (by kernel_check_true)

def state0004_0200 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,5)],[0,1,2,6,7],563576832⟩

theorem verified0004_0200 : state0004_0200.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0200 (by kernel_check_true)

def state0004_0201 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,6)],[0,1,2,6,7],563576832⟩

theorem verified0004_0201 : state0004_0201.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0201 (by kernel_check_true)

def state0004_0202 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,7)],[0,1,2,6,7],562593792⟩

theorem verified0004_0202 : state0004_0202.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0202 (by kernel_check_true)

def state0004_0203 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,8)],[0,1,2,6,7],562593792⟩

theorem verified0004_0203 : state0004_0203.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0203 (by kernel_check_true)

def state0004_0204 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,9)],[0,1,2,6,7],562593792⟩

theorem verified0004_0204 : state0004_0204.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0204 (by kernel_check_true)

def state0004_0205 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,10)],[0,1,2,6,7],562593792⟩

theorem verified0004_0205 : state0004_0205.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0205 (by kernel_check_true)

def state0004_0206 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,1,7)],[0,1,2,6,7],536543232⟩

theorem verified0004_0206 : state0004_0206.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0206 (by kernel_check_true)

def state0004_0207 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,1,8)],[0,1,2,6,7],536543232⟩

theorem verified0004_0207 : state0004_0207.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0207 (by kernel_check_true)

def state0004_0208 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,1,9)],[0,1,2,6,7],536543232⟩

theorem verified0004_0208 : state0004_0208.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0208 (by kernel_check_true)

def state0004_0209 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,1,10)],[0,1,2,6,7],536543232⟩

theorem verified0004_0209 : state0004_0209.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0209 (by kernel_check_true)

def state0004_0210 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,6)],[0,1,2,6,7],551288832⟩

theorem verified0004_0210 : state0004_0210.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0210 (by kernel_check_true)

def state0004_0211 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,5)],[0,1,2,6,7],551288832⟩

theorem verified0004_0211 : state0004_0211.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0211 (by kernel_check_true)

def state0004_0212 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,6)],[0,1,2,6,7],551288832⟩

theorem verified0004_0212 : state0004_0212.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0212 (by kernel_check_true)

def state0004_0213 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,5)],[0,1,2,6,7],551288832⟩

theorem verified0004_0213 : state0004_0213.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0213 (by kernel_check_true)

def state0004_0214 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(4,1,3),(5,11,12)],[0,1,2,6,7],550182912⟩

theorem verified0004_0214 : state0004_0214.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0214 (by kernel_check_true)

def state0004_0215 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,7)],[0,1,2,6,7],551043072⟩

theorem verified0004_0215 : state0004_0215.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0215 (by kernel_check_true)

def state0004_0216 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,8)],[0,1,2,6,7],551043072⟩

theorem verified0004_0216 : state0004_0216.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0216 (by kernel_check_true)

def state0004_0217 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,9)],[0,1,2,6,7],551043072⟩

theorem verified0004_0217 : state0004_0217.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0217 (by kernel_check_true)

def state0004_0218 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,11,10)],[0,1,2,6,7],551043072⟩

theorem verified0004_0218 : state0004_0218.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0218 (by kernel_check_true)

def state0004_0219 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,7,11)],[0,1,2,6,7],549322752⟩

theorem verified0004_0219 : state0004_0219.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0219 (by kernel_check_true)

def state0004_0220 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,8,11)],[0,1,2,6,7],549322752⟩

theorem verified0004_0220 : state0004_0220.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0220 (by kernel_check_true)

def state0004_0221 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,9,11)],[0,1,2,6,7],549322752⟩

theorem verified0004_0221 : state0004_0221.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0221 (by kernel_check_true)

def state0004_0222 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,10,11)],[0,1,2,6,7],549322752⟩

theorem verified0004_0222 : state0004_0222.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0222 (by kernel_check_true)

def state0004_0223 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,5)],[0,1,2,6,7],548831232⟩

theorem verified0004_0223 : state0004_0223.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0223 (by kernel_check_true)

def state0004_0224 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,6)],[0,1,2,6,7],548831232⟩

theorem verified0004_0224 : state0004_0224.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0224 (by kernel_check_true)

def state0004_0225 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,5)],[0,1,2,6,7],548831232⟩

theorem verified0004_0225 : state0004_0225.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0225 (by kernel_check_true)

def state0004_0226 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,6)],[0,1,2,6,7],548831232⟩

theorem verified0004_0226 : state0004_0226.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0226 (by kernel_check_true)

def state0004_0227 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,10)],[0,1,2,6,7],548339712⟩

theorem verified0004_0227 : state0004_0227.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0227 (by kernel_check_true)

def state0004_0228 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,9)],[0,1,2,6,7],548339712⟩

theorem verified0004_0228 : state0004_0228.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0228 (by kernel_check_true)

def state0004_0229 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,8)],[0,1,2,6,7],548339712⟩

theorem verified0004_0229 : state0004_0229.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0229 (by kernel_check_true)

def state0004_0230 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,7)],[0,1,2,6,7],548339712⟩

theorem verified0004_0230 : state0004_0230.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0230 (by kernel_check_true)

def state0004_0231 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,7,8)],[0,1,2,6,7],549322752⟩

theorem verified0004_0231 : state0004_0231.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0231 (by kernel_check_true)

def state0004_0232 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,8,7)],[0,1,2,6,7],549322752⟩

theorem verified0004_0232 : state0004_0232.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0232 (by kernel_check_true)

def state0004_0233 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,9,10)],[0,1,2,6,7],549322752⟩

theorem verified0004_0233 : state0004_0233.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0233 (by kernel_check_true)

def state0004_0234 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,9)],[0,1,2,6,7],549322752⟩

theorem verified0004_0234 : state0004_0234.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0234 (by kernel_check_true)

def state0004_0235 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,5,8)],[0,1,2,6,7],547356672⟩

theorem verified0004_0235 : state0004_0235.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0235 (by kernel_check_true)

def state0004_0236 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2)],[0,6,7],1102577664⟩

theorem verified0004_0236 : state0004_0236.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0236 (by kernel_check_true)

def state0004_0237 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,2)],[0,2,6,7],873234432⟩

private def saved0004_0237 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0236 verified0004_0236 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0237 : state0004_0237.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0237 state0004_0237 (by kernel_check_true)

def state0004_0238 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,2),(5,0,4),(1,0,11)],[0,2,6,7],822116352⟩

theorem verified0004_0238 : state0004_0238.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0238 (by kernel_check_true)

def state0004_0239 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,1)],[0,2,6,7],820641792⟩

theorem verified0004_0239 : state0004_0239.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0239 (by kernel_check_true)

def state0004_0240 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,7)],[0,2,6,7],818675712⟩

theorem verified0004_0240 : state0004_0240.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0240 (by kernel_check_true)

def state0004_0241 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,8)],[0,2,6,7],818675712⟩

theorem verified0004_0241 : state0004_0241.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0241 (by kernel_check_true)

def state0004_0242 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,9)],[0,2,6,7],818675712⟩

theorem verified0004_0242 : state0004_0242.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0242 (by kernel_check_true)

def state0004_0243 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,4)],[0,1,2,6,7],662372352⟩

private def saved0004_0243 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0237 verified0004_0237 (
    PriceSearch.Saved.insert state0004_0238 verified0004_0238 (
    PriceSearch.Saved.insert state0004_0239 verified0004_0239 (
    PriceSearch.Saved.insert state0004_0240 verified0004_0240 (
    PriceSearch.Saved.insert state0004_0241 verified0004_0241 (
    PriceSearch.Saved.insert state0004_0242 verified0004_0242 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))

theorem verified0004_0243 : state0004_0243.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0243 state0004_0243 (by kernel_check_true)

def state0004_0244 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,1)],[0,1,2,6,7],632389632⟩

theorem verified0004_0244 : state0004_0244.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0244 (by kernel_check_true)

def state0004_0245 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,3)],[0,1,2,6,7],625999872⟩

theorem verified0004_0245 : state0004_0245.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0245 (by kernel_check_true)

def state0004_0246 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,2),(5,0,11)],[0,1,2,6,7],609042432⟩

theorem verified0004_0246 : state0004_0246.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0246 (by kernel_check_true)

def state0004_0247 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,7)],[0,1,2,6,7],606339072⟩

theorem verified0004_0247 : state0004_0247.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0247 (by kernel_check_true)

def state0004_0248 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,8)],[0,1,2,6,7],606339072⟩

theorem verified0004_0248 : state0004_0248.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0248 (by kernel_check_true)

def state0004_0249 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,9)],[0,1,2,6,7],606339072⟩

theorem verified0004_0249 : state0004_0249.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0249 (by kernel_check_true)

def state0004_0250 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,10)],[0,1,2,6,7],606339072⟩

theorem verified0004_0250 : state0004_0250.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0250 (by kernel_check_true)

def state0004_0251 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,5)],[0,1,2,6,7],602898432⟩

theorem verified0004_0251 : state0004_0251.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0251 (by kernel_check_true)

def state0004_0252 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,6)],[0,1,2,6,7],602898432⟩

theorem verified0004_0252 : state0004_0252.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0252 (by kernel_check_true)

def state0004_0253 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,2),(5,11,4)],[0,1,2,6,7],554483712⟩

theorem verified0004_0253 : state0004_0253.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0253 (by kernel_check_true)

def state0004_0254 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,4),(5,0,4),(1,0,2)],[0,2,6,7],873234432⟩

theorem verified0004_0254 : state0004_0254.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0254 (by kernel_check_true)

def state0004_0255 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,4),(5,0,4),(1,0,1)],[0,2,6,7],839319552⟩

theorem verified0004_0255 : state0004_0255.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0256 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,4),(5,0,4),(1,0,11)],[0,2,6,7],819412992⟩

theorem verified0004_0256 : state0004_0256.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0256 (by kernel_check_true)

def state0004_0257 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,4),(5,0,4),(1,0,3)],[0,2,6,7],828014592⟩

theorem verified0004_0257 : state0004_0257.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0257 (by kernel_check_true)

def state0004_0258 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,4),(5,0,4),(1,0,7)],[0,2,6,7],815726592⟩

theorem verified0004_0258 : state0004_0258.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0258 (by kernel_check_true)

def state0004_0259 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,4)],[0,1,2,6,7],659423232⟩

private def saved0004_0259 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0254 verified0004_0254 (
    PriceSearch.Saved.insert state0004_0255 verified0004_0255 (
    PriceSearch.Saved.insert state0004_0256 verified0004_0256 (
    PriceSearch.Saved.insert state0004_0257 verified0004_0257 (
    PriceSearch.Saved.insert state0004_0258 verified0004_0258 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0259 : state0004_0259.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0259 state0004_0259 (by kernel_check_true)

def state0004_0260 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,7)],[0,1,2,6,7],615186432⟩

theorem verified0004_0260 : state0004_0260.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0260 (by kernel_check_true)

def state0004_0261 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,8)],[0,1,2,6,7],615186432⟩

theorem verified0004_0261 : state0004_0261.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0261 (by kernel_check_true)

def state0004_0262 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,9)],[0,1,2,6,7],615186432⟩

theorem verified0004_0262 : state0004_0262.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0262 (by kernel_check_true)

def state0004_0263 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,10)],[0,1,2,6,7],615186432⟩

theorem verified0004_0263 : state0004_0263.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0263 (by kernel_check_true)

def state0004_0264 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,5)],[0,1,2,6,7],611254272⟩

theorem verified0004_0264 : state0004_0264.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0264 (by kernel_check_true)

def state0004_0265 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,6)],[0,1,2,6,7],611254272⟩

theorem verified0004_0265 : state0004_0265.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0265 (by kernel_check_true)

def state0004_0266 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,3)],[0,1,2,6,7],630915072⟩

theorem verified0004_0266 : state0004_0266.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0266 (by kernel_check_true)

def state0004_0267 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,4),(5,0,11)],[0,1,2,6,7],618135552⟩

theorem verified0004_0267 : state0004_0267.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0267 (by kernel_check_true)

def state0004_0268 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,2)],[0,1,2,6,7],593559552⟩

theorem verified0004_0268 : state0004_0268.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0268 (by kernel_check_true)

def state0004_0269 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,4),(5,11,4)],[0,1,2,6,7],557924352⟩

theorem verified0004_0269 : state0004_0269.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0269 (by kernel_check_true)

def state0004_0270 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,1)],[0,1,2,6,7],614694912⟩

theorem verified0004_0270 : state0004_0270.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0270 (by kernel_check_true)

def state0004_0271 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,2,4)],[0,1,2,6,7],571932672⟩

theorem verified0004_0271 : state0004_0271.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0271 (by kernel_check_true)

def state0004_0272 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,7,4)],[0,1,2,6,7],553746432⟩

theorem verified0004_0272 : state0004_0272.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0272 (by kernel_check_true)

def state0004_0273 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,0),(5,0,4),(1,0,2)],[0,2,6,7],872742912⟩

theorem verified0004_0273 : state0004_0273.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0273 (by kernel_check_true)

def state0004_0274 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,0),(5,0,4),(1,0,11)],[0,2,6,7],819167232⟩

theorem verified0004_0274 : state0004_0274.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0274 (by kernel_check_true)

def state0004_0275 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,0),(5,0,4),(1,0,7)],[0,2,6,7],815235072⟩

theorem verified0004_0275 : state0004_0275.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0275 (by kernel_check_true)

def state0004_0276 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,4)],[0,1,2,6,7],656965632⟩

private def saved0004_0276 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0273 verified0004_0273 (
    PriceSearch.Saved.insert state0004_0274 verified0004_0274 (
    PriceSearch.Saved.insert state0004_0275 verified0004_0275 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))

theorem verified0004_0276 : state0004_0276.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0276 state0004_0276 (by kernel_check_true)

def state0004_0277 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,0),(5,0,11)],[0,1,2,6,7],607322112⟩

theorem verified0004_0277 : state0004_0277.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0277 (by kernel_check_true)

def state0004_0278 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,3)],[0,1,2,6,7],614694912⟩

theorem verified0004_0278 : state0004_0278.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0278 (by kernel_check_true)

def state0004_0279 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,7)],[0,1,2,6,7],603881472⟩

theorem verified0004_0279 : state0004_0279.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0279 (by kernel_check_true)

def state0004_0280 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,8)],[0,1,2,6,7],603881472⟩

theorem verified0004_0280 : state0004_0280.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0280 (by kernel_check_true)

def state0004_0281 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,9)],[0,1,2,6,7],603881472⟩

theorem verified0004_0281 : state0004_0281.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0281 (by kernel_check_true)

def state0004_0282 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,10)],[0,1,2,6,7],603881472⟩

theorem verified0004_0282 : state0004_0282.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0282 (by kernel_check_true)

def state0004_0283 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,5)],[0,1,2,6,7],599457792⟩

theorem verified0004_0283 : state0004_0283.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0283 (by kernel_check_true)

def state0004_0284 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,6)],[0,1,2,6,7],599457792⟩

theorem verified0004_0284 : state0004_0284.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0284 (by kernel_check_true)

def state0004_0285 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,3)],[0,6],1305526272⟩

theorem verified0004_0285 : state0004_0285.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0285 (by kernel_check_true)

def state0004_0286 : PriceSearch.SearchPosition := ⟨2,13,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,12)],[0,6],1255440384⟩

theorem verified0004_0286 : state0004_0286.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0286 (by kernel_check_true)

def state0004_0287 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1106509824⟩

private def saved0004_0287 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0285 verified0004_0285 (
    PriceSearch.Saved.insert state0004_0286 verified0004_0286 (
    PriceSearch.Saved.empty ledger0004 ranks0004))

theorem verified0004_0287 : state0004_0287.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0287 state0004_0287 (by kernel_check_true)

def state0004_0288 : PriceSearch.SearchPosition := ⟨3,13,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,12)],[0,6,7],1043472384⟩

theorem verified0004_0288 : state0004_0288.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0288 (by kernel_check_true)

def state0004_0289 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1040646144⟩

theorem verified0004_0289 : state0004_0289.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0289 (by kernel_check_true)

def state0004_0290 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,8)],[0,6,7],1040646144⟩

theorem verified0004_0290 : state0004_0290.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0290 (by kernel_check_true)

def state0004_0291 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,9)],[0,6,7],1040646144⟩

theorem verified0004_0291 : state0004_0291.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0291 (by kernel_check_true)

def state0004_0292 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,10)],[0,6,7],1040646144⟩

theorem verified0004_0292 : state0004_0292.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0292 (by kernel_check_true)

def state0004_0293 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,5)],[0,6,7],1037205504⟩

theorem verified0004_0293 : state0004_0293.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0293 (by kernel_check_true)

def state0004_0294 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,6)],[0,6,7],1037205504⟩

theorem verified0004_0294 : state0004_0294.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0294 (by kernel_check_true)

def state0004_0295 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2)],[0,5,6,7],893140992⟩

private def saved0004_0295 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0287 verified0004_0287 (
    PriceSearch.Saved.insert state0004_0288 verified0004_0288 (
    PriceSearch.Saved.insert state0004_0289 verified0004_0289 (
    PriceSearch.Saved.insert state0004_0290 verified0004_0290 (
    PriceSearch.Saved.insert state0004_0291 verified0004_0291 (
    PriceSearch.Saved.insert state0004_0292 verified0004_0292 (
    PriceSearch.Saved.insert state0004_0293 verified0004_0293 (
    PriceSearch.Saved.insert state0004_0294 verified0004_0294 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))

theorem verified0004_0295 : state0004_0295.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0295 state0004_0295 (by kernel_check_true)

def state0004_0296 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(4,1,11),(1,0,2),(2,1,12)],[0,5,6,7],816709632⟩

theorem verified0004_0296 : state0004_0296.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0296 (by kernel_check_true)

def state0004_0297 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,11)],[0,5,6,7],808353792⟩

theorem verified0004_0297 : state0004_0297.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0297 (by kernel_check_true)

def state0004_0298 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,7)],[0,5,6,7],813760512⟩

theorem verified0004_0298 : state0004_0298.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0298 (by kernel_check_true)

def state0004_0299 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,8)],[0,5,6,7],813760512⟩

theorem verified0004_0299 : state0004_0299.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0299 (by kernel_check_true)

def state0004_0300 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,9)],[0,5,6,7],813760512⟩

theorem verified0004_0300 : state0004_0300.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0300 (by kernel_check_true)

def state0004_0301 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,10)],[0,5,6,7],813760512⟩

theorem verified0004_0301 : state0004_0301.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0301 (by kernel_check_true)

def state0004_0302 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,5)],[0,5,6,7],813023232⟩

theorem verified0004_0302 : state0004_0302.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0302 (by kernel_check_true)

def state0004_0303 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,6)],[0,5,6,7],813023232⟩

theorem verified0004_0303 : state0004_0303.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0303 (by kernel_check_true)

def state0004_0304 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,3)],[0,5,6,7],819167232⟩

theorem verified0004_0304 : state0004_0304.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0304 (by kernel_check_true)

def state0004_0305 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,4)],[0,5,6,7],805650432⟩

theorem verified0004_0305 : state0004_0305.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0305 (by kernel_check_true)

def state0004_0306 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,0)],[0,5,6,7],787709952⟩

theorem verified0004_0306 : state0004_0306.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0306 (by kernel_check_true)

def state0004_0307 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(4,1,11),(1,0,2),(2,12,2)],[0,5,6,7],779968512⟩

theorem verified0004_0307 : state0004_0307.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0307 (by kernel_check_true)

def state0004_0308 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,2)],[0,2,5,6,7],658931712⟩

private def saved0004_0308 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0295 verified0004_0295 (
    PriceSearch.Saved.insert state0004_0296 verified0004_0296 (
    PriceSearch.Saved.insert state0004_0297 verified0004_0297 (
    PriceSearch.Saved.insert state0004_0298 verified0004_0298 (
    PriceSearch.Saved.insert state0004_0299 verified0004_0299 (
    PriceSearch.Saved.insert state0004_0300 verified0004_0300 (
    PriceSearch.Saved.insert state0004_0301 verified0004_0301 (
    PriceSearch.Saved.insert state0004_0302 verified0004_0302 (
    PriceSearch.Saved.insert state0004_0303 verified0004_0303 (
    PriceSearch.Saved.insert state0004_0304 verified0004_0304 (
    PriceSearch.Saved.insert state0004_0305 verified0004_0305 (
    PriceSearch.Saved.insert state0004_0306 verified0004_0306 (
    PriceSearch.Saved.insert state0004_0307 verified0004_0307 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))))))))

theorem verified0004_0308 : state0004_0308.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0308 state0004_0308 (by kernel_check_true)

def state0004_0309 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,3)],[0,2,5,6,7],616169472⟩

theorem verified0004_0309 : state0004_0309.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0309 (by kernel_check_true)

def state0004_0310 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,1)],[0,2,5,6,7],604372992⟩

theorem verified0004_0310 : state0004_0310.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0310 (by kernel_check_true)

def state0004_0311 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(4,1,11),(1,0,12)],[0,2,5,6,7],607936512⟩

theorem verified0004_0311 : state0004_0311.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0311 (by kernel_check_true)

def state0004_0312 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,7)],[0,2,5,6,7],604618752⟩

theorem verified0004_0312 : state0004_0312.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0312 (by kernel_check_true)

def state0004_0313 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,8)],[0,2,5,6,7],604618752⟩

theorem verified0004_0313 : state0004_0313.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0313 (by kernel_check_true)

def state0004_0314 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,9)],[0,2,5,6,7],604618752⟩

theorem verified0004_0314 : state0004_0314.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0314 (by kernel_check_true)

def state0004_0315 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,10)],[0,2,5,6,7],604618752⟩

theorem verified0004_0315 : state0004_0315.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0315 (by kernel_check_true)

def state0004_0316 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,5)],[0,2,5,6,7],603389952⟩

theorem verified0004_0316 : state0004_0316.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0316 (by kernel_check_true)

def state0004_0317 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,6)],[0,2,5,6,7],603389952⟩

theorem verified0004_0317 : state0004_0317.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0317 (by kernel_check_true)

def state0004_0318 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,11)],[0,2,5,6,7],594296832⟩

theorem verified0004_0318 : state0004_0318.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0318 (by kernel_check_true)

def state0004_0319 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,4)],[0,2,5,6,7],585940992⟩

theorem verified0004_0319 : state0004_0319.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0320 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,4,2)],[0,2,5,6,7],558170112⟩

theorem verified0004_0320 : state0004_0320.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0320 (by kernel_check_true)

def state0004_0321 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(4,1,11),(1,12,2)],[0,2,5,6,7],549568512⟩

theorem verified0004_0321 : state0004_0321.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0321 (by kernel_check_true)

def state0004_0322 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,7,2)],[0,2,5,6,7],545390592⟩

theorem verified0004_0322 : state0004_0322.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0322 (by kernel_check_true)

def state0004_0323 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,8,2)],[0,2,5,6,7],545390592⟩

theorem verified0004_0323 : state0004_0323.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0323 (by kernel_check_true)

def state0004_0324 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,4),(6,1,4)],[0,7],1328676864⟩

theorem verified0004_0324 : state0004_0324.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0324 (by kernel_check_true)

def state0004_0325 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1103560704⟩

private def saved0004_0325 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0324 verified0004_0324 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0325 : state0004_0325.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0325 state0004_0325 (by kernel_check_true)

def state0004_0326 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,11)],[0,6,7],1040646144⟩

theorem verified0004_0326 : state0004_0326.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0326 (by kernel_check_true)

def state0004_0327 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,9)],[0,6,7],1038680064⟩

theorem verified0004_0327 : state0004_0327.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0327 (by kernel_check_true)

def state0004_0328 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,3)],[0,6,7],1032781824⟩

theorem verified0004_0328 : state0004_0328.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0328 (by kernel_check_true)

def state0004_0329 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1035730944⟩

theorem verified0004_0329 : state0004_0329.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0329 (by kernel_check_true)

def state0004_0330 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2)],[0,5,6,7],890339328⟩

private def saved0004_0330 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0325 verified0004_0325 (
    PriceSearch.Saved.insert state0004_0326 verified0004_0326 (
    PriceSearch.Saved.insert state0004_0327 verified0004_0327 (
    PriceSearch.Saved.insert state0004_0328 verified0004_0328 (
    PriceSearch.Saved.insert state0004_0329 verified0004_0329 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0330 : state0004_0330.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0330 state0004_0330 (by kernel_check_true)

def state0004_0331 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,7),(1,0,2),(2,1,11)],[0,5,6,7],814743552⟩

theorem verified0004_0331 : state0004_0331.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0331 (by kernel_check_true)

def state0004_0332 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,8)],[0,5,6,7],812777472⟩

theorem verified0004_0332 : state0004_0332.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0332 (by kernel_check_true)

def state0004_0333 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,10)],[0,5,6,7],810811392⟩

theorem verified0004_0333 : state0004_0333.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0333 (by kernel_check_true)

def state0004_0334 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,5)],[0,5,6,7],810319872⟩

theorem verified0004_0334 : state0004_0334.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0334 (by kernel_check_true)

def state0004_0335 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,7)],[0,5,6,7],803438592⟩

theorem verified0004_0335 : state0004_0335.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0335 (by kernel_check_true)

def state0004_0336 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,9)],[0,5,6,7],811794432⟩

theorem verified0004_0336 : state0004_0336.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0336 (by kernel_check_true)

def state0004_0337 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,6)],[0,5,6,7],811794432⟩

theorem verified0004_0337 : state0004_0337.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0337 (by kernel_check_true)

def state0004_0338 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,2)],[0,2,5,6,7],655982592⟩

private def saved0004_0338 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0330 verified0004_0330 (
    PriceSearch.Saved.insert state0004_0331 verified0004_0331 (
    PriceSearch.Saved.insert state0004_0332 verified0004_0332 (
    PriceSearch.Saved.insert state0004_0333 verified0004_0333 (
    PriceSearch.Saved.insert state0004_0334 verified0004_0334 (
    PriceSearch.Saved.insert state0004_0335 verified0004_0335 (
    PriceSearch.Saved.insert state0004_0336 verified0004_0336 (
    PriceSearch.Saved.insert state0004_0337 verified0004_0337 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))

theorem verified0004_0338 : state0004_0338.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0338 state0004_0338 (by kernel_check_true)

def state0004_0339 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,3)],[0,2,5,6,7],613220352⟩

theorem verified0004_0339 : state0004_0339.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0339 (by kernel_check_true)

def state0004_0340 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,1)],[0,2,5,6,7],600932352⟩

theorem verified0004_0340 : state0004_0340.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0340 (by kernel_check_true)

def state0004_0341 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,7),(1,0,11)],[0,2,5,6,7],605601792⟩

theorem verified0004_0341 : state0004_0341.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0341 (by kernel_check_true)

def state0004_0342 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,10)],[0,2,5,6,7],602898432⟩

theorem verified0004_0342 : state0004_0342.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0342 (by kernel_check_true)

def state0004_0343 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,9)],[0,2,5,6,7],604864512⟩

theorem verified0004_0343 : state0004_0343.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0343 (by kernel_check_true)

def state0004_0344 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,5)],[0,2,5,6,7],599949312⟩

theorem verified0004_0344 : state0004_0344.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0344 (by kernel_check_true)

def state0004_0345 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,8)],[0,2,5,6,7],600440832⟩

theorem verified0004_0345 : state0004_0345.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0345 (by kernel_check_true)

def state0004_0346 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,7)],[0,2,5,6,7],588644352⟩

theorem verified0004_0346 : state0004_0346.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0346 (by kernel_check_true)

def state0004_0347 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,6)],[0,2,5,6,7],600440832⟩

theorem verified0004_0347 : state0004_0347.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0347 (by kernel_check_true)

def state0004_0348 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,4)],[0,2,5,6,7],583237632⟩

theorem verified0004_0348 : state0004_0348.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0348 (by kernel_check_true)

def state0004_0349 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,7),(1,11,2)],[0,2,5,6,7],548093952⟩

theorem verified0004_0349 : state0004_0349.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0349 (by kernel_check_true)

def state0004_0350 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,4),(6,1,4)],[0,7],1328676864⟩

theorem verified0004_0350 : state0004_0350.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0350 (by kernel_check_true)

def state0004_0351 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1103560704⟩

private def saved0004_0351 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0350 verified0004_0350 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0351 : state0004_0351.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0351 state0004_0351 (by kernel_check_true)

def state0004_0352 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,11)],[0,6,7],1040646144⟩

theorem verified0004_0352 : state0004_0352.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0352 (by kernel_check_true)

def state0004_0353 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,10)],[0,6,7],1038680064⟩

theorem verified0004_0353 : state0004_0353.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0353 (by kernel_check_true)

def state0004_0354 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,3)],[0,6,7],1032781824⟩

theorem verified0004_0354 : state0004_0354.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0354 (by kernel_check_true)

def state0004_0355 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1041629184⟩

theorem verified0004_0355 : state0004_0355.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0355 (by kernel_check_true)

def state0004_0356 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2)],[0,5,6,7],890339328⟩

private def saved0004_0356 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0351 verified0004_0351 (
    PriceSearch.Saved.insert state0004_0352 verified0004_0352 (
    PriceSearch.Saved.insert state0004_0353 verified0004_0353 (
    PriceSearch.Saved.insert state0004_0354 verified0004_0354 (
    PriceSearch.Saved.insert state0004_0355 verified0004_0355 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0356 : state0004_0356.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0356 state0004_0356 (by kernel_check_true)

def state0004_0357 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,8),(1,0,2),(2,1,11)],[0,5,6,7],814743552⟩

theorem verified0004_0357 : state0004_0357.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0357 (by kernel_check_true)

def state0004_0358 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,7)],[0,5,6,7],812777472⟩

theorem verified0004_0358 : state0004_0358.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0358 (by kernel_check_true)

def state0004_0359 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,9)],[0,5,6,7],810811392⟩

theorem verified0004_0359 : state0004_0359.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0359 (by kernel_check_true)

def state0004_0360 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,6)],[0,5,6,7],810319872⟩

theorem verified0004_0360 : state0004_0360.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0360 (by kernel_check_true)

def state0004_0361 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,8)],[0,5,6,7],803438592⟩

theorem verified0004_0361 : state0004_0361.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0361 (by kernel_check_true)

def state0004_0362 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,10)],[0,5,6,7],811794432⟩

theorem verified0004_0362 : state0004_0362.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0362 (by kernel_check_true)

def state0004_0363 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,5)],[0,5,6,7],811794432⟩

theorem verified0004_0363 : state0004_0363.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0363 (by kernel_check_true)

def state0004_0364 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,2)],[0,2,5,6,7],655982592⟩

private def saved0004_0364 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0356 verified0004_0356 (
    PriceSearch.Saved.insert state0004_0357 verified0004_0357 (
    PriceSearch.Saved.insert state0004_0358 verified0004_0358 (
    PriceSearch.Saved.insert state0004_0359 verified0004_0359 (
    PriceSearch.Saved.insert state0004_0360 verified0004_0360 (
    PriceSearch.Saved.insert state0004_0361 verified0004_0361 (
    PriceSearch.Saved.insert state0004_0362 verified0004_0362 (
    PriceSearch.Saved.insert state0004_0363 verified0004_0363 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))

theorem verified0004_0364 : state0004_0364.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0364 state0004_0364 (by kernel_check_true)

def state0004_0365 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,3)],[0,2,5,6,7],613220352⟩

theorem verified0004_0365 : state0004_0365.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0365 (by kernel_check_true)

def state0004_0366 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,1)],[0,2,5,6,7],600932352⟩

theorem verified0004_0366 : state0004_0366.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0366 (by kernel_check_true)

def state0004_0367 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,8),(1,0,11)],[0,2,5,6,7],605601792⟩

theorem verified0004_0367 : state0004_0367.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0367 (by kernel_check_true)

def state0004_0368 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,9)],[0,2,5,6,7],602898432⟩

theorem verified0004_0368 : state0004_0368.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0368 (by kernel_check_true)

def state0004_0369 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,10)],[0,2,5,6,7],604864512⟩

theorem verified0004_0369 : state0004_0369.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0369 (by kernel_check_true)

def state0004_0370 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,6)],[0,2,5,6,7],599949312⟩

theorem verified0004_0370 : state0004_0370.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0370 (by kernel_check_true)

def state0004_0371 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,7)],[0,2,5,6,7],600440832⟩

theorem verified0004_0371 : state0004_0371.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0371 (by kernel_check_true)

def state0004_0372 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,8)],[0,2,5,6,7],588644352⟩

theorem verified0004_0372 : state0004_0372.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0372 (by kernel_check_true)

def state0004_0373 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,5)],[0,2,5,6,7],600440832⟩

theorem verified0004_0373 : state0004_0373.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0373 (by kernel_check_true)

def state0004_0374 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,4)],[0,2,5,6,7],583237632⟩

theorem verified0004_0374 : state0004_0374.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0374 (by kernel_check_true)

def state0004_0375 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,8),(1,11,2)],[0,2,5,6,7],548093952⟩

theorem verified0004_0375 : state0004_0375.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0375 (by kernel_check_true)

def state0004_0376 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,4),(6,1,4)],[0,7],1328676864⟩

theorem verified0004_0376 : state0004_0376.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0376 (by kernel_check_true)

def state0004_0377 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1103560704⟩

private def saved0004_0377 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0376 verified0004_0376 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0377 : state0004_0377.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0377 state0004_0377 (by kernel_check_true)

def state0004_0378 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,11)],[0,6,7],1040646144⟩

theorem verified0004_0378 : state0004_0378.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0378 (by kernel_check_true)

def state0004_0379 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1038680064⟩

theorem verified0004_0379 : state0004_0379.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0379 (by kernel_check_true)

def state0004_0380 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,3)],[0,6,7],1032781824⟩

theorem verified0004_0380 : state0004_0380.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0380 (by kernel_check_true)

def state0004_0381 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,8)],[0,6,7],1033764864⟩

theorem verified0004_0381 : state0004_0381.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0381 (by kernel_check_true)

def state0004_0382 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2)],[0,5,6,7],890339328⟩

private def saved0004_0382 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0377 verified0004_0377 (
    PriceSearch.Saved.insert state0004_0378 verified0004_0378 (
    PriceSearch.Saved.insert state0004_0379 verified0004_0379 (
    PriceSearch.Saved.insert state0004_0380 verified0004_0380 (
    PriceSearch.Saved.insert state0004_0381 verified0004_0381 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0382 : state0004_0382.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0382 state0004_0382 (by kernel_check_true)

def state0004_0383 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,9),(1,0,2),(2,1,11)],[0,5,6,7],814743552⟩

theorem verified0004_0383 : state0004_0383.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0004_0384 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,8)],[0,5,6,7],810811392⟩

theorem verified0004_0384 : state0004_0384.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0384 (by kernel_check_true)

def state0004_0385 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,10)],[0,5,6,7],812777472⟩

theorem verified0004_0385 : state0004_0385.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0385 (by kernel_check_true)

def state0004_0386 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,5)],[0,5,6,7],810319872⟩

theorem verified0004_0386 : state0004_0386.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0386 (by kernel_check_true)

def state0004_0387 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,7)],[0,5,6,7],811794432⟩

theorem verified0004_0387 : state0004_0387.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0387 (by kernel_check_true)

def state0004_0388 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,9)],[0,5,6,7],803438592⟩

theorem verified0004_0388 : state0004_0388.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0388 (by kernel_check_true)

def state0004_0389 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,6)],[0,5,6,7],811794432⟩

theorem verified0004_0389 : state0004_0389.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0389 (by kernel_check_true)

def state0004_0390 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,2)],[0,2,5,6,7],655982592⟩

private def saved0004_0390 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0382 verified0004_0382 (
    PriceSearch.Saved.insert state0004_0383 verified0004_0383 (
    PriceSearch.Saved.insert state0004_0384 verified0004_0384 (
    PriceSearch.Saved.insert state0004_0385 verified0004_0385 (
    PriceSearch.Saved.insert state0004_0386 verified0004_0386 (
    PriceSearch.Saved.insert state0004_0387 verified0004_0387 (
    PriceSearch.Saved.insert state0004_0388 verified0004_0388 (
    PriceSearch.Saved.insert state0004_0389 verified0004_0389 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))

theorem verified0004_0390 : state0004_0390.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0390 state0004_0390 (by kernel_check_true)

def state0004_0391 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,3)],[0,2,5,6,7],613220352⟩

theorem verified0004_0391 : state0004_0391.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0391 (by kernel_check_true)

def state0004_0392 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,1)],[0,2,5,6,7],600932352⟩

theorem verified0004_0392 : state0004_0392.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0392 (by kernel_check_true)

def state0004_0393 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,9),(1,0,11)],[0,2,5,6,7],605601792⟩

theorem verified0004_0393 : state0004_0393.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0393 (by kernel_check_true)

def state0004_0394 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,8)],[0,2,5,6,7],602898432⟩

theorem verified0004_0394 : state0004_0394.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0394 (by kernel_check_true)

def state0004_0395 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,7)],[0,2,5,6,7],604864512⟩

theorem verified0004_0395 : state0004_0395.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0395 (by kernel_check_true)

def state0004_0396 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,5)],[0,2,5,6,7],599949312⟩

theorem verified0004_0396 : state0004_0396.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0396 (by kernel_check_true)

def state0004_0397 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,10)],[0,2,5,6,7],600440832⟩

theorem verified0004_0397 : state0004_0397.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0397 (by kernel_check_true)

def state0004_0398 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,9)],[0,2,5,6,7],588644352⟩

theorem verified0004_0398 : state0004_0398.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0398 (by kernel_check_true)

def state0004_0399 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,6)],[0,2,5,6,7],600440832⟩

theorem verified0004_0399 : state0004_0399.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0399 (by kernel_check_true)

def state0004_0400 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,4)],[0,2,5,6,7],583237632⟩

theorem verified0004_0400 : state0004_0400.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0400 (by kernel_check_true)

def state0004_0401 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,9),(1,11,2)],[0,2,5,6,7],548093952⟩

theorem verified0004_0401 : state0004_0401.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0401 (by kernel_check_true)

def state0004_0402 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,4),(6,1,4)],[0,7],1328676864⟩

theorem verified0004_0402 : state0004_0402.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0402 (by kernel_check_true)

def state0004_0403 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1103560704⟩

private def saved0004_0403 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0402 verified0004_0402 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0403 : state0004_0403.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0403 state0004_0403 (by kernel_check_true)

def state0004_0404 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,11)],[0,6,7],1040646144⟩

theorem verified0004_0404 : state0004_0404.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0404 (by kernel_check_true)

def state0004_0405 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,8)],[0,6,7],1038680064⟩

theorem verified0004_0405 : state0004_0405.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0405 (by kernel_check_true)

def state0004_0406 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,3)],[0,6,7],1032781824⟩

theorem verified0004_0406 : state0004_0406.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0406 (by kernel_check_true)

def state0004_0407 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1033764864⟩

theorem verified0004_0407 : state0004_0407.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0407 (by kernel_check_true)

def state0004_0408 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2)],[0,5,6,7],890339328⟩

private def saved0004_0408 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0403 verified0004_0403 (
    PriceSearch.Saved.insert state0004_0404 verified0004_0404 (
    PriceSearch.Saved.insert state0004_0405 verified0004_0405 (
    PriceSearch.Saved.insert state0004_0406 verified0004_0406 (
    PriceSearch.Saved.insert state0004_0407 verified0004_0407 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))

theorem verified0004_0408 : state0004_0408.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0408 state0004_0408 (by kernel_check_true)

def state0004_0409 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,10),(1,0,2),(2,1,11)],[0,5,6,7],814743552⟩

theorem verified0004_0409 : state0004_0409.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0409 (by kernel_check_true)

def state0004_0410 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,7)],[0,5,6,7],810811392⟩

theorem verified0004_0410 : state0004_0410.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0410 (by kernel_check_true)

def state0004_0411 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,9)],[0,5,6,7],812777472⟩

theorem verified0004_0411 : state0004_0411.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0411 (by kernel_check_true)

def state0004_0412 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,6)],[0,5,6,7],810319872⟩

theorem verified0004_0412 : state0004_0412.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0412 (by kernel_check_true)

def state0004_0413 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,8)],[0,5,6,7],811794432⟩

theorem verified0004_0413 : state0004_0413.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0413 (by kernel_check_true)

def state0004_0414 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,10)],[0,5,6,7],803438592⟩

theorem verified0004_0414 : state0004_0414.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0414 (by kernel_check_true)

def state0004_0415 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,5)],[0,5,6,7],811794432⟩

theorem verified0004_0415 : state0004_0415.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0415 (by kernel_check_true)

def state0004_0416 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,2)],[0,2,5,6,7],655982592⟩

private def saved0004_0416 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0408 verified0004_0408 (
    PriceSearch.Saved.insert state0004_0409 verified0004_0409 (
    PriceSearch.Saved.insert state0004_0410 verified0004_0410 (
    PriceSearch.Saved.insert state0004_0411 verified0004_0411 (
    PriceSearch.Saved.insert state0004_0412 verified0004_0412 (
    PriceSearch.Saved.insert state0004_0413 verified0004_0413 (
    PriceSearch.Saved.insert state0004_0414 verified0004_0414 (
    PriceSearch.Saved.insert state0004_0415 verified0004_0415 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))))))

theorem verified0004_0416 : state0004_0416.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0416 state0004_0416 (by kernel_check_true)

def state0004_0417 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,3)],[0,2,5,6,7],613220352⟩

theorem verified0004_0417 : state0004_0417.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0417 (by kernel_check_true)

def state0004_0418 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,1)],[0,2,5,6,7],600932352⟩

theorem verified0004_0418 : state0004_0418.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0418 (by kernel_check_true)

def state0004_0419 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,10),(1,0,11)],[0,2,5,6,7],605601792⟩

theorem verified0004_0419 : state0004_0419.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0419 (by kernel_check_true)

def state0004_0420 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,7)],[0,2,5,6,7],602898432⟩

theorem verified0004_0420 : state0004_0420.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0420 (by kernel_check_true)

def state0004_0421 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,8)],[0,2,5,6,7],604864512⟩

theorem verified0004_0421 : state0004_0421.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0421 (by kernel_check_true)

def state0004_0422 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,6)],[0,2,5,6,7],599949312⟩

theorem verified0004_0422 : state0004_0422.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0422 (by kernel_check_true)

def state0004_0423 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,9)],[0,2,5,6,7],600440832⟩

theorem verified0004_0423 : state0004_0423.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0423 (by kernel_check_true)

def state0004_0424 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,10)],[0,2,5,6,7],588644352⟩

theorem verified0004_0424 : state0004_0424.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0424 (by kernel_check_true)

def state0004_0425 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,5)],[0,2,5,6,7],600440832⟩

theorem verified0004_0425 : state0004_0425.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0425 (by kernel_check_true)

def state0004_0426 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,4)],[0,2,5,6,7],583237632⟩

theorem verified0004_0426 : state0004_0426.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0426 (by kernel_check_true)

def state0004_0427 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,10),(1,11,2)],[0,2,5,6,7],548093952⟩

theorem verified0004_0427 : state0004_0427.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0427 (by kernel_check_true)

def state0004_0428 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4),(6,1,4)],[0,7],1325727744⟩

theorem verified0004_0428 : state0004_0428.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0428 (by kernel_check_true)

def state0004_0429 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4)],[0,6,7],1100120064⟩

private def saved0004_0429 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0428 verified0004_0428 (
    PriceSearch.Saved.empty ledger0004 ranks0004)

theorem verified0004_0429 : state0004_0429.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0429 state0004_0429 (by kernel_check_true)

def state0004_0430 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,11)],[0,6,7],1037205504⟩

theorem verified0004_0430 : state0004_0430.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0430 (by kernel_check_true)

def state0004_0431 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,3)],[0,6,7],1029341184⟩

theorem verified0004_0431 : state0004_0431.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0431 (by kernel_check_true)

def state0004_0432 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,7)],[0,6,7],1033764864⟩

theorem verified0004_0432 : state0004_0432.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0432 (by kernel_check_true)

def state0004_0433 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2)],[0,5,6,7],886898688⟩

private def saved0004_0433 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0429 verified0004_0429 (
    PriceSearch.Saved.insert state0004_0430 verified0004_0430 (
    PriceSearch.Saved.insert state0004_0431 verified0004_0431 (
    PriceSearch.Saved.insert state0004_0432 verified0004_0432 (
    PriceSearch.Saved.empty ledger0004 ranks0004))))

theorem verified0004_0433 : state0004_0433.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0433 state0004_0433 (by kernel_check_true)

def state0004_0434 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(4,1,5),(1,0,2),(2,1,11)],[0,5,6,7],811548672⟩

theorem verified0004_0434 : state0004_0434.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0434 (by kernel_check_true)

def state0004_0435 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,7)],[0,5,6,7],807862272⟩

theorem verified0004_0435 : state0004_0435.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0435 (by kernel_check_true)

def state0004_0436 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,9)],[0,5,6,7],807862272⟩

theorem verified0004_0436 : state0004_0436.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0436 (by kernel_check_true)

def state0004_0437 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,3)],[0,5,6,7],813760512⟩

theorem verified0004_0437 : state0004_0437.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0437 (by kernel_check_true)

def state0004_0438 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,8)],[0,5,6,7],809336832⟩

theorem verified0004_0438 : state0004_0438.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0438 (by kernel_check_true)

def state0004_0439 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,10)],[0,5,6,7],809336832⟩

theorem verified0004_0439 : state0004_0439.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0439 (by kernel_check_true)

def state0004_0440 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,2)],[0,2,5,6,7],652541952⟩

private def saved0004_0440 : PriceSearch.Saved ledger0004 ranks0004 :=
  PriceSearch.Saved.insert state0004_0433 verified0004_0433 (
    PriceSearch.Saved.insert state0004_0434 verified0004_0434 (
    PriceSearch.Saved.insert state0004_0435 verified0004_0435 (
    PriceSearch.Saved.insert state0004_0436 verified0004_0436 (
    PriceSearch.Saved.insert state0004_0437 verified0004_0437 (
    PriceSearch.Saved.insert state0004_0438 verified0004_0438 (
    PriceSearch.Saved.insert state0004_0439 verified0004_0439 (
    PriceSearch.Saved.empty ledger0004 ranks0004)))))))

theorem verified0004_0440 : state0004_0440.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0004_ok saved0004_0440 state0004_0440 (by kernel_check_true)

def state0004_0441 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,3)],[0,2,5,6,7],609288192⟩

theorem verified0004_0441 : state0004_0441.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0441 (by kernel_check_true)

def state0004_0442 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,1)],[0,2,5,6,7],596508672⟩

theorem verified0004_0442 : state0004_0442.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0442 (by kernel_check_true)

def state0004_0443 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,5),(1,0,11)],[0,2,5,6,7],601915392⟩

theorem verified0004_0443 : state0004_0443.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0443 (by kernel_check_true)

def state0004_0444 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,7)],[0,2,5,6,7],597491712⟩

theorem verified0004_0444 : state0004_0444.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0444 (by kernel_check_true)

def state0004_0445 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,9)],[0,2,5,6,7],597491712⟩

theorem verified0004_0445 : state0004_0445.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0445 (by kernel_check_true)

def state0004_0446 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,6)],[0,2,5,6,7],599457792⟩

theorem verified0004_0446 : state0004_0446.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0446 (by kernel_check_true)

def state0004_0447 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,8)],[0,2,5,6,7],597983232⟩

theorem verified0004_0447 : state0004_0447.Tested ledger0004 ranks0004 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0004 ranks0004 rack0004_ok state0004_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
