import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part010
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part010

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack0024 : PriceSearch.ProgramReplay.Rack := ⟨91,#[
  0x239c0081239c0071239c0051239c0001257c0091257c0061257c0041257c0031257c002126e4008726e40078284c0008284c0007284c0005288800852888007528880058288800572900002929000026293c0080293c0070293c0050293c0028293c0027293c0025293c0009293c000629b4008929b4008629b4008429b4008329b4007929b4007629b4007429b4007329b4005929b4005429b4005329b4002429b4002329b4000429b4000329f0004929f0004629f0003929f000362a2c009a2a2c00962a2c00692a2c00482a2c00472a2c00452a2c00382a2c00372a2c00352a2c00202a6800942a6800932a6800642a6800632aa400982aa400972aa400952aa400822aa400722aa400682aa400672aa400522aa400432aa400342aa400022b1c00902b1c00602b1c00402b1c00302b5800922b5800622b5800562b9400422b9400322c4800652dec00182dec00172dec00152edc00192edc00162edc00102f5400142f54001331340012,
  0x18d400201ba400101cd000501dc000801dc000701f6400401f6400301fa000901fa0006026e4002527200026275c0029275c0024275c002327980028279800272900001529780018297800172a6800192a6800162a6800142a6800132aa400212b3a00582b3a00572bb200852bb200752bee00542bee00532c0c00872c0c00782c0c00562c6600832c6600742c6600592ca200892ca200862ca200842ca200792ca200762ca200732cfc00512cfc00492cfc00392d1a009a2d1a00962d1a00692d1a00472d1a00462d1a00452d1a00382d1a00362d1a00352d3800942d3800932d3800432d3800342d5600642d5600632d5600482d5600372d7400652d9200982d9200972d9200682d9200672dce00952dec00812dec00712f9000412f9000312fcc00912fcc006130bc001230f800523224008232240072329c0062329c0042329c003232d80092392c000539a4000839a400073a9400093a9400063a9400043a9400033bfc00013f440002,
  0x1ba400211e3800511e7400011f2800811f28007120cc004120cc0031210800912108006126e4002527200026275c0029275c0024275c0023279800282798002727d400202a6800052ae000082ae000072afe00582afe00572b1c00502b7600852b7600752bb200542bb200532bd000092bd000062bd000042bd000032c0c00802c0c00702c0c00562c2a00832c2a00742c2a00592c4800872c4800782c6600892c6600862c6600842c6600792c6600762c6600732cc000492cc000392cde009a2cde00962cde00692cde00472cde00462cde00452cde00382cde00362cde00352cfc00942cfc00932d1a00642d1a00632d1a00482d1a00372d5600982d5600972d5600682d5600672d7400652d7400432d7400342d9200952db000402db000302dec00902dec00603080005230bc000231ac008231ac007232240062322400423224003232600092374c001537c4001837c40017383c001038b4001938b4001638b4001438b400133e540012,
  0x12bc00101b2c00801b2c00701b2c00501ba400201d0c00901d0c00601d0c00401d0c00301fdc00181fdc00171fdc001520cc001920cc00162144001421440013239c0012272000872720007829000085290000752900005829000057293c0029293c002629780028297800272978002529f0002429f000232a2c00892a2c00862a2c00842a2c00832a2c00792a2c00762a2c00742a2c00732a2c00592a2c00542a2c00532a6800492a6800462a6800392a6800362aa4009a2aa400962aa400692aa400482aa400472aa400452aa400382aa400372aa400352ae000942ae000932ae000642ae000632ae000432ae000342b1c00982b1c00972b1c00952b1c00682b1c00672b5800822b5800722b5800522bd000562c0c00922c0c00622c4800422c4800322cc00065329c0081329c0071329c0051347c0091347c0061347c0041347c0031347c0021374c0008374c0007374c0005383c0009383c000638b4000438b4000339a40002419c0001,
  0x18d400311d0c00011d8400811d8400511dfc00711dfc00411f6400611fdc009120cc002127200036275c0035275c0032279800392798003827d4003727d40030284c00342b1c00082b1c00052b5800072bb200872bd000022bee00782bee00462c0c00802c0c00502c0c00492c0c00062c2a00852c2a00822c2a00582c2a00522c2a00482c2a00472c4800562c4800092c6600452c8400702c8400572c8400422ca200722cc000892cc000752cc000592cc000402cde00792cfc00762d1a00622d3800922d3800692d3800652d3800042d56009a2d5600862d7400962d7400292d9200842d9200282d9200262d9200252db000672dce00972dce00742dce00542dce00272dec00982dec00952dec00602e2800202e4600682e4600642e6400902ea000942f540024313400433134000331ac005331e800833260007332600063331400933314002339a4001839a4001539e000173a1c00103a9400163ad000193b8400143b8400123f440013,
  0x18d400401d0c00101d8400701d8400501dfc00801dfc00301f6400601f6400201fdc009027200046275c0045275c0042279800492798004727d4004827d40041284c00432b1c00172b1c00152b5800182bb200782bee00872bee00752bee00572bee00362c0c00712c0c00582c0c00512c0c00392c0c00162c2a00382c2a00372c4800852c4800562c4800322c4800192c6600722c6600522c6600352c8400812cc000792cc000592cc000312cde00892cde00822cfc00862d1a00762d3800692d3800652d3800292d3800132d3800122d56009a2d5600622d5600272d5600262d5600252d7400962d7400922d9200732d9200282db000682dce00982dce00832dce00532dec00972dec00952dec00612e0a00672e4600632e6400912ea000932ea000232f180021313400343134001431ac005431e800743260008432600064329c00243314009439a4000739a4000539e000083a1c00013a9400063a9400023ad000093b8400033f440004,
  0x18d400411d0c00011d8400711d8400511dfc00811dfc00311f6400611fdc009120cc002127200046275c0045275c0042279800492798004727d4004827d40040284c00432b1c00072b1c00052b5800082bb200782bd000022bee00872bee00362c0c00702c0c00502c0c00392c0c00062c2a00752c2a00722c2a00572c2a00522c2a00382c2a00372c4800562c4800092c6600352c8400802c8400582c8400322ca200822cc000852cc000792cc000592cc000302cde00892cfc00862d1a00622d3800922d3800692d3800652d3800032d56009a2d5600762d7400962d7400292d9200732d9200272d9200262d9200252db000682dce00982dce00832dce00532dce00282dec00972dec00952dec00602e2800202e4600672e4600632e6400902ea000932f540023313400343134000431ac005431e800743260008432600064331400943314002439a4001739a4001539e000183a1c00103a9400163ad000193b8400133b8400123f440014,
  0x18d400301d0c00101d8400801d8400501dfc00701dfc00401f6400601f6400201fdc009027200036275c0035275c0032279800392798003827d4003727d40031284c00342b1c00182b1c00152b5800172bb200872bee00852bee00782bee00582bee00462c0c00812c0c00572c0c00512c0c00492c0c00162c2a00482c2a00472c4800752c4800562c4800422c4800192c6600822c6600522c6600452c8400712cc000892cc000592cc000412cde00792cde00722cfc00762d1a00862d3800692d3800652d3800292d3800142d3800122d56009a2d5600622d5600282d5600262d5600252d7400962d7400922d9200842d9200272db000672dce00972dce00742dce00542dec00982dec00952dec00612e0a00682e4600642e6400912ea000942ea000242f180021313400433134001331ac005331e800833260007332600063329c00233314009339a4000839a4000539e000073a1c00013a9400063a9400023ad000093b8400043f440003]⟩

theorem rack0024_ok : rack0024.valid ledger0024 ranks0024=true := by kernel_check_true

def state0024_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2),(1,0,9)],[0],1541210112⟩

theorem verified0024_0000 : state0024_0000.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0000 (by kernel_check_true)

def state0024_0001 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2),(1,0,2)],[0],1585446912⟩

theorem verified0024_0001 : state0024_0001.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0001 (by kernel_check_true)

def state0024_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2),(1,0,6)],[0],1540227072⟩

theorem verified0024_0002 : state0024_0002.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0002 (by kernel_check_true)

def state0024_0003 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2),(1,0,7)],[0],1538260992⟩

theorem verified0024_0003 : state0024_0003.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0003 (by kernel_check_true)

def state0024_0004 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2),(1,0,8)],[0],1538260992⟩

theorem verified0024_0004 : state0024_0004.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0004 (by kernel_check_true)

def state0024_0005 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2),(1,0,5)],[0],1534328832⟩

theorem verified0024_0005 : state0024_0005.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0005 (by kernel_check_true)

def state0024_0006 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,9),(1,0,2)],[0],1541210112⟩

theorem verified0024_0006 : state0024_0006.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0006 (by kernel_check_true)

def state0024_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2)],[0,1],1390804992⟩

private def saved0024_0007 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0000 verified0024_0000 (
    PriceSearch.Saved.insert state0024_0001 verified0024_0001 (
    PriceSearch.Saved.insert state0024_0002 verified0024_0002 (
    PriceSearch.Saved.insert state0024_0003 verified0024_0003 (
    PriceSearch.Saved.insert state0024_0004 verified0024_0004 (
    PriceSearch.Saved.insert state0024_0005 verified0024_0005 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))

theorem verified0024_0007 : state0024_0007.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0007 state0024_0007 (by kernel_check_true)

def state0024_0008 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,6)],[0,1],1359347712⟩

theorem verified0024_0008 : state0024_0008.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0008 (by kernel_check_true)

def state0024_0009 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,7)],[0,1],1355415552⟩

theorem verified0024_0009 : state0024_0009.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0009 (by kernel_check_true)

def state0024_0010 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,8)],[0,1],1355415552⟩

theorem verified0024_0010 : state0024_0010.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0010 (by kernel_check_true)

def state0024_0011 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,9)],[0,1],1359347712⟩

private def saved0024_0011 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0006 verified0024_0006 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0011 : state0024_0011.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0011 state0024_0011 (by kernel_check_true)

def state0024_0012 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,5)],[0,1],1351483392⟩

theorem verified0024_0012 : state0024_0012.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0012 (by kernel_check_true)

def state0024_0013 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,3)],[0,1],1339686912⟩

theorem verified0024_0013 : state0024_0013.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0013 (by kernel_check_true)

def state0024_0014 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,4)],[0,1],1339686912⟩

theorem verified0024_0014 : state0024_0014.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0014 (by kernel_check_true)

def state0024_0015 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,0)],[0,1],1347551232⟩

theorem verified0024_0015 : state0024_0015.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0015 (by kernel_check_true)

def state0024_0016 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,2)],[0,1],1310195712⟩

theorem verified0024_0016 : state0024_0016.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0016 (by kernel_check_true)

def state0024_0017 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,2)],[0,1],1310195712⟩

theorem verified0024_0017 : state0024_0017.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0017 (by kernel_check_true)

def state0024_0018 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,2)],[0,1],1302331392⟩

theorem verified0024_0018 : state0024_0018.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0018 (by kernel_check_true)

def state0024_0019 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,6,2)],[0,1],1300365312⟩

theorem verified0024_0019 : state0024_0019.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0019 (by kernel_check_true)

def state0024_0020 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,7,2)],[0,1],1298399232⟩

theorem verified0024_0020 : state0024_0020.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0020 (by kernel_check_true)

def state0024_0021 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,8,2)],[0,1],1298399232⟩

theorem verified0024_0021 : state0024_0021.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0021 (by kernel_check_true)

def state0024_0022 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,0,2)],[0,1],1280704512⟩

theorem verified0024_0022 : state0024_0022.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0022 (by kernel_check_true)

def state0024_0023 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,5,2)],[0,1],1288568832⟩

theorem verified0024_0023 : state0024_0023.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0023 (by kernel_check_true)

def state0024_0024 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,10)],[0,1],1257111552⟩

theorem verified0024_0024 : state0024_0024.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0024 (by kernel_check_true)

def state0024_0025 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,0)],[0,1],1264975872⟩

theorem verified0024_0025 : state0024_0025.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0025 (by kernel_check_true)

def state0024_0026 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,5)],[0,1],1261043712⟩

theorem verified0024_0026 : state0024_0026.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0026 (by kernel_check_true)

def state0024_0027 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,7)],[0,1],1259077632⟩

theorem verified0024_0027 : state0024_0027.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0027 (by kernel_check_true)

def state0024_0028 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,8)],[0,1],1259077632⟩

theorem verified0024_0028 : state0024_0028.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0028 (by kernel_check_true)

def state0024_0029 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,6,9)],[0,1],1257111552⟩

theorem verified0024_0029 : state0024_0029.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0029 (by kernel_check_true)

def state0024_0030 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,9,6)],[0,1],1257111552⟩

theorem verified0024_0030 : state0024_0030.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0030 (by kernel_check_true)

def state0024_0031 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,9)],[0,1],1265958912⟩

theorem verified0024_0031 : state0024_0031.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0031 (by kernel_check_true)

def state0024_0032 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,9)],[0,1],1265958912⟩

theorem verified0024_0032 : state0024_0032.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0032 (by kernel_check_true)

def state0024_0033 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,6,0)],[0,1],1264975872⟩

theorem verified0024_0033 : state0024_0033.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0033 (by kernel_check_true)

def state0024_0034 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,0)],[0,1],1263009792⟩

theorem verified0024_0034 : state0024_0034.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0034 (by kernel_check_true)

def state0024_0035 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,0)],[0,1],1263009792⟩

theorem verified0024_0035 : state0024_0035.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0035 (by kernel_check_true)

def state0024_0036 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,4)],[0,1],1263009792⟩

theorem verified0024_0036 : state0024_0036.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0036 (by kernel_check_true)

def state0024_0037 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,3)],[0,1],1263009792⟩

theorem verified0024_0037 : state0024_0037.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0037 (by kernel_check_true)

def state0024_0038 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,6,5)],[0,1],1263009792⟩

theorem verified0024_0038 : state0024_0038.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0038 (by kernel_check_true)

def state0024_0039 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,6,7)],[0,1],1261043712⟩

theorem verified0024_0039 : state0024_0039.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0039 (by kernel_check_true)

def state0024_0040 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,6,8)],[0,1],1261043712⟩

theorem verified0024_0040 : state0024_0040.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0040 (by kernel_check_true)

def state0024_0041 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,7)],[0,1],1264975872⟩

theorem verified0024_0041 : state0024_0041.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0041 (by kernel_check_true)

def state0024_0042 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,8)],[0,1],1264975872⟩

theorem verified0024_0042 : state0024_0042.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0042 (by kernel_check_true)

def state0024_0043 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,5)],[0,1],1263009792⟩

theorem verified0024_0043 : state0024_0043.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0043 (by kernel_check_true)

def state0024_0044 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,6)],[0,1],1266941952⟩

theorem verified0024_0044 : state0024_0044.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0044 (by kernel_check_true)

def state0024_0045 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,3,8)],[0,1],1263009792⟩

theorem verified0024_0045 : state0024_0045.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0045 (by kernel_check_true)

def state0024_0046 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,5)],[0,1],1263009792⟩

theorem verified0024_0046 : state0024_0046.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0046 (by kernel_check_true)

def state0024_0047 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,6)],[0,1],1266941952⟩

theorem verified0024_0047 : state0024_0047.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0047 (by kernel_check_true)

def state0024_0048 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,4,7)],[0,1],1263009792⟩

theorem verified0024_0048 : state0024_0048.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0048 (by kernel_check_true)

def state0024_0049 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,7,6)],[0,1],1257111552⟩

theorem verified0024_0049 : state0024_0049.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0049 (by kernel_check_true)

def state0024_0050 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,7,9)],[0,1],1255145472⟩

theorem verified0024_0050 : state0024_0050.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0050 (by kernel_check_true)

def state0024_0051 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,4)],[0,1,2],1221722112⟩

private def saved0024_0051 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0007 verified0024_0007 (
    PriceSearch.Saved.insert state0024_0008 verified0024_0008 (
    PriceSearch.Saved.insert state0024_0009 verified0024_0009 (
    PriceSearch.Saved.insert state0024_0010 verified0024_0010 (
    PriceSearch.Saved.insert state0024_0011 verified0024_0011 (
    PriceSearch.Saved.insert state0024_0012 verified0024_0012 (
    PriceSearch.Saved.insert state0024_0013 verified0024_0013 (
    PriceSearch.Saved.insert state0024_0014 verified0024_0014 (
    PriceSearch.Saved.insert state0024_0015 verified0024_0015 (
    PriceSearch.Saved.insert state0024_0016 verified0024_0016 (
    PriceSearch.Saved.insert state0024_0017 verified0024_0017 (
    PriceSearch.Saved.insert state0024_0018 verified0024_0018 (
    PriceSearch.Saved.insert state0024_0019 verified0024_0019 (
    PriceSearch.Saved.insert state0024_0020 verified0024_0020 (
    PriceSearch.Saved.insert state0024_0021 verified0024_0021 (
    PriceSearch.Saved.insert state0024_0022 verified0024_0022 (
    PriceSearch.Saved.insert state0024_0023 verified0024_0023 (
    PriceSearch.Saved.insert state0024_0024 verified0024_0024 (
    PriceSearch.Saved.insert state0024_0025 verified0024_0025 (
    PriceSearch.Saved.insert state0024_0026 verified0024_0026 (
    PriceSearch.Saved.insert state0024_0027 verified0024_0027 (
    PriceSearch.Saved.insert state0024_0028 verified0024_0028 (
    PriceSearch.Saved.insert state0024_0029 verified0024_0029 (
    PriceSearch.Saved.insert state0024_0030 verified0024_0030 (
    PriceSearch.Saved.insert state0024_0031 verified0024_0031 (
    PriceSearch.Saved.insert state0024_0032 verified0024_0032 (
    PriceSearch.Saved.insert state0024_0033 verified0024_0033 (
    PriceSearch.Saved.insert state0024_0034 verified0024_0034 (
    PriceSearch.Saved.insert state0024_0035 verified0024_0035 (
    PriceSearch.Saved.insert state0024_0036 verified0024_0036 (
    PriceSearch.Saved.insert state0024_0037 verified0024_0037 (
    PriceSearch.Saved.insert state0024_0038 verified0024_0038 (
    PriceSearch.Saved.insert state0024_0039 verified0024_0039 (
    PriceSearch.Saved.insert state0024_0040 verified0024_0040 (
    PriceSearch.Saved.insert state0024_0041 verified0024_0041 (
    PriceSearch.Saved.insert state0024_0042 verified0024_0042 (
    PriceSearch.Saved.insert state0024_0043 verified0024_0043 (
    PriceSearch.Saved.insert state0024_0044 verified0024_0044 (
    PriceSearch.Saved.insert state0024_0045 verified0024_0045 (
    PriceSearch.Saved.insert state0024_0046 verified0024_0046 (
    PriceSearch.Saved.insert state0024_0047 verified0024_0047 (
    PriceSearch.Saved.insert state0024_0048 verified0024_0048 (
    PriceSearch.Saved.insert state0024_0049 verified0024_0049 (
    PriceSearch.Saved.insert state0024_0050 verified0024_0050 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))))))))))))))))))))))))))))))))))))))))

theorem verified0024_0051 : state0024_0051.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0051 state0024_0051 (by kernel_check_true)

def state0024_0052 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,9)],[0,1,2],1144061952⟩

theorem verified0024_0052 : state0024_0052.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0052 (by kernel_check_true)

def state0024_0053 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,6)],[0,1,2],1141112832⟩

theorem verified0024_0053 : state0024_0053.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0053 (by kernel_check_true)

def state0024_0054 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,8)],[0,1,2],1139146752⟩

theorem verified0024_0054 : state0024_0054.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0054 (by kernel_check_true)

def state0024_0055 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,7)],[0,1,2],1137180672⟩

theorem verified0024_0055 : state0024_0055.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0055 (by kernel_check_true)

def state0024_0056 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,5)],[0,1,2],1137180672⟩

theorem verified0024_0056 : state0024_0056.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0056 (by kernel_check_true)

def state0024_0057 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,3)],[0,1,2],1145044992⟩

theorem verified0024_0057 : state0024_0057.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0057 (by kernel_check_true)

def state0024_0058 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,2)],[0,1,2],1137180672⟩

theorem verified0024_0058 : state0024_0058.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0058 (by kernel_check_true)

def state0024_0059 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,1,0)],[0,1,2],1109655552⟩

theorem verified0024_0059 : state0024_0059.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0059 (by kernel_check_true)

def state0024_0060 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,9,4)],[0,1,2],1114570752⟩

theorem verified0024_0060 : state0024_0060.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0060 (by kernel_check_true)

def state0024_0061 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,2,4)],[0,1,2],1109655552⟩

theorem verified0024_0061 : state0024_0061.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0061 (by kernel_check_true)

def state0024_0062 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3),(6,6,4)],[0,1,2],1109655552⟩

theorem verified0024_0062 : state0024_0062.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0062 (by kernel_check_true)

def state0024_0063 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,4),(6,1,4)],[0,1,2],1145044992⟩

theorem verified0024_0063 : state0024_0063.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0024_0064 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,9),(1,0,2)],[0,2,6],1112604672⟩

theorem verified0024_0064 : state0024_0064.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0064 (by kernel_check_true)

def state0024_0065 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,6)],[0,1,2,6],902234112⟩

theorem verified0024_0065 : state0024_0065.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0065 (by kernel_check_true)

def state0024_0066 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,3)],[0,1,2,6],983826432⟩

private def saved0024_0066 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0051 verified0024_0051 (
    PriceSearch.Saved.insert state0024_0052 verified0024_0052 (
    PriceSearch.Saved.insert state0024_0053 verified0024_0053 (
    PriceSearch.Saved.insert state0024_0054 verified0024_0054 (
    PriceSearch.Saved.insert state0024_0055 verified0024_0055 (
    PriceSearch.Saved.insert state0024_0056 verified0024_0056 (
    PriceSearch.Saved.insert state0024_0057 verified0024_0057 (
    PriceSearch.Saved.insert state0024_0058 verified0024_0058 (
    PriceSearch.Saved.insert state0024_0059 verified0024_0059 (
    PriceSearch.Saved.insert state0024_0060 verified0024_0060 (
    PriceSearch.Saved.insert state0024_0061 verified0024_0061 (
    PriceSearch.Saved.insert state0024_0062 verified0024_0062 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))))))))

theorem verified0024_0066 : state0024_0066.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0066 state0024_0066 (by kernel_check_true)

def state0024_0067 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,7)],[0,1,2,6],900268032⟩

theorem verified0024_0067 : state0024_0067.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0067 (by kernel_check_true)

def state0024_0068 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,8)],[0,1,2,6],898301952⟩

theorem verified0024_0068 : state0024_0068.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0068 (by kernel_check_true)

def state0024_0069 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,5)],[0,1,2,6],898301952⟩

theorem verified0024_0069 : state0024_0069.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0069 (by kernel_check_true)

def state0024_0070 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,3),(4,1,9)],[0,1,2,6],906166272⟩

private def saved0024_0070 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0064 verified0024_0064 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0070 : state0024_0070.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0070 state0024_0070 (by kernel_check_true)

def state0024_0071 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,2)],[0,1,2,6],899284992⟩

theorem verified0024_0071 : state0024_0071.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0071 (by kernel_check_true)

def state0024_0072 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,4)],[0,1,2,6],907149312⟩

private def saved0024_0072 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0063 verified0024_0063 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0072 : state0024_0072.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0072 state0024_0072 (by kernel_check_true)

def state0024_0073 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,1,0)],[0,1,2,6],873725952⟩

theorem verified0024_0073 : state0024_0073.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0073 (by kernel_check_true)

def state0024_0074 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,3),(4,9,3)],[0,1,2,6],876675072⟩

theorem verified0024_0074 : state0024_0074.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0074 (by kernel_check_true)

def state0024_0075 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,2,3)],[0,1,2,6],871759872⟩

theorem verified0024_0075 : state0024_0075.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0075 (by kernel_check_true)

def state0024_0076 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,6,3)],[0,1,2,6],871759872⟩

theorem verified0024_0076 : state0024_0076.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0076 (by kernel_check_true)

def state0024_0077 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,7,3)],[0,1,2,6],871759872⟩

theorem verified0024_0077 : state0024_0077.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0077 (by kernel_check_true)

def state0024_0078 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,8,3)],[0,1,2,6],867827712⟩

theorem verified0024_0078 : state0024_0078.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0078 (by kernel_check_true)

def state0024_0079 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,0,3)],[0,1,2,6],865861632⟩

theorem verified0024_0079 : state0024_0079.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0079 (by kernel_check_true)

def state0024_0080 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,3),(4,5,3)],[0,1,2,6],865861632⟩

theorem verified0024_0080 : state0024_0080.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0080 (by kernel_check_true)

def state0024_0081 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,4),(1,0,2),(4,1,3)],[0,2,6],1113587712⟩

theorem verified0024_0081 : state0024_0081.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0081 (by kernel_check_true)

def state0024_0082 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,4),(1,0,2)],[0,2,4,6],905183232⟩

private def saved0024_0082 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0081 verified0024_0081 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0082 : state0024_0082.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0082 state0024_0082 (by kernel_check_true)

def state0024_0083 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,4),(1,0,1)],[0,2,4,6],881590272⟩

theorem verified0024_0083 : state0024_0083.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0083 (by kernel_check_true)

def state0024_0084 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,4),(1,0,3)],[0,2,4,6],846200832⟩

theorem verified0024_0084 : state0024_0084.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0084 (by kernel_check_true)

def state0024_0085 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,2),(4,1,3)],[0,2,6],1115553792⟩

theorem verified0024_0085 : state0024_0085.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0085 (by kernel_check_true)

def state0024_0086 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,2),(4,1,9)],[0,2,6],1095892992⟩

theorem verified0024_0086 : state0024_0086.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0086 (by kernel_check_true)

def state0024_0087 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(7,0,9),(1,0,2),(4,1,10)],[0,2,6],1069842432⟩

theorem verified0024_0087 : state0024_0087.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0087 (by kernel_check_true)

def state0024_0088 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,2),(4,1,6)],[0,2,6],1066893312⟩

theorem verified0024_0088 : state0024_0088.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0088 (by kernel_check_true)

def state0024_0089 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,2)],[0,2,4,6],915013632⟩

private def saved0024_0089 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0085 verified0024_0085 (
    PriceSearch.Saved.insert state0024_0086 verified0024_0086 (
    PriceSearch.Saved.insert state0024_0087 verified0024_0087 (
    PriceSearch.Saved.insert state0024_0088 verified0024_0088 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))

theorem verified0024_0089 : state0024_0089.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0089 state0024_0089 (by kernel_check_true)

def state0024_0090 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,1)],[0,2,4,6],868810752⟩

theorem verified0024_0090 : state0024_0090.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0090 (by kernel_check_true)

def state0024_0091 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(7,0,9),(1,0,10)],[0,2,4,6],855048192⟩

theorem verified0024_0091 : state0024_0091.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0091 (by kernel_check_true)

def state0024_0092 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,6)],[0,2,4,6],853082112⟩

theorem verified0024_0092 : state0024_0092.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0092 (by kernel_check_true)

def state0024_0093 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,3)],[0,2,4,6],852099072⟩

theorem verified0024_0093 : state0024_0093.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0093 (by kernel_check_true)

def state0024_0094 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,9)],[0,2,4,6],846200832⟩

theorem verified0024_0094 : state0024_0094.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0094 (by kernel_check_true)

def state0024_0095 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,8)],[0,2,4,6],850132992⟩

theorem verified0024_0095 : state0024_0095.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0095 (by kernel_check_true)

def state0024_0096 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,9),(1,0,7)],[0,2,4,6],849149952⟩

theorem verified0024_0096 : state0024_0096.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0096 (by kernel_check_true)

def state0024_0097 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,2),(1,0,2),(4,1,3)],[0,2,6],1109655552⟩

theorem verified0024_0097 : state0024_0097.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0097 (by kernel_check_true)

def state0024_0098 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,2),(1,0,2)],[0,2,4,6],901251072⟩

private def saved0024_0098 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0097 verified0024_0097 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0098 : state0024_0098.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0098 state0024_0098 (by kernel_check_true)

def state0024_0099 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,2),(1,0,1)],[0,2,4,6],867827712⟩

theorem verified0024_0099 : state0024_0099.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0099 (by kernel_check_true)

def state0024_0100 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,2),(1,0,9)],[0,2,4,6],850132992⟩

theorem verified0024_0100 : state0024_0100.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0100 (by kernel_check_true)

def state0024_0101 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,6),(1,0,2),(4,1,3)],[0,2,6],1110638592⟩

theorem verified0024_0101 : state0024_0101.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0101 (by kernel_check_true)

def state0024_0102 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,6),(1,0,2),(4,1,6)],[0,2,6],1089994752⟩

theorem verified0024_0102 : state0024_0102.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0102 (by kernel_check_true)

def state0024_0103 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,6),(1,0,2)],[0,2,4,6],911081472⟩

private def saved0024_0103 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0101 verified0024_0101 (
    PriceSearch.Saved.insert state0024_0102 verified0024_0102 (
    PriceSearch.Saved.empty ledger0024 ranks0024))

theorem verified0024_0103 : state0024_0103.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0103 state0024_0103 (by kernel_check_true)

def state0024_0104 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,6),(1,0,1)],[0,2,4,6],865861632⟩

theorem verified0024_0104 : state0024_0104.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0104 (by kernel_check_true)

def state0024_0105 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,6),(1,0,9)],[0,2,4,6],851116032⟩

theorem verified0024_0105 : state0024_0105.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0105 (by kernel_check_true)

def state0024_0106 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,1),(1,0,2)],[0,2,4,6],915013632⟩

theorem verified0024_0106 : state0024_0106.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0106 (by kernel_check_true)

def state0024_0107 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,7),(1,0,2),(4,1,3)],[0,2,6],1110638592⟩

theorem verified0024_0107 : state0024_0107.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0107 (by kernel_check_true)

def state0024_0108 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,7),(1,0,2),(4,1,7)],[0,2,6],1086062592⟩

theorem verified0024_0108 : state0024_0108.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0108 (by kernel_check_true)

def state0024_0109 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,7),(1,0,2)],[0,2,4,6],909115392⟩

private def saved0024_0109 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0107 verified0024_0107 (
    PriceSearch.Saved.insert state0024_0108 verified0024_0108 (
    PriceSearch.Saved.empty ledger0024 ranks0024))

theorem verified0024_0109 : state0024_0109.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0109 state0024_0109 (by kernel_check_true)

def state0024_0110 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,7),(1,0,1)],[0,2,4,6],861929472⟩

theorem verified0024_0110 : state0024_0110.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0110 (by kernel_check_true)

def state0024_0111 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,7),(1,0,9)],[0,2,4,6],849149952⟩

theorem verified0024_0111 : state0024_0111.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0111 (by kernel_check_true)

def state0024_0112 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,5),(1,0,2),(4,1,3)],[0,2,6],1108672512⟩

theorem verified0024_0112 : state0024_0112.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0112 (by kernel_check_true)

def state0024_0113 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,5),(1,0,2)],[0,2,4,6],907149312⟩

private def saved0024_0113 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0112 verified0024_0112 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0113 : state0024_0113.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0113 state0024_0113 (by kernel_check_true)

def state0024_0114 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,5),(1,0,1)],[0,2,4,6],859963392⟩

theorem verified0024_0114 : state0024_0114.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0114 (by kernel_check_true)

def state0024_0115 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,5),(1,0,9)],[0,2,4,6],848166912⟩

theorem verified0024_0115 : state0024_0115.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0115 (by kernel_check_true)

def state0024_0116 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,4),(7,0,8),(1,0,2),(4,1,3)],[0,2,6],1108672512⟩

theorem verified0024_0116 : state0024_0116.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0116 (by kernel_check_true)

def state0024_0117 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,8),(1,0,2)],[0,2,4,6],907149312⟩

private def saved0024_0117 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0116 verified0024_0116 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0117 : state0024_0117.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0117 state0024_0117 (by kernel_check_true)

def state0024_0118 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,4),(7,0,8),(1,0,1)],[0,2,4,6],859963392⟩

theorem verified0024_0118 : state0024_0118.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0118 (by kernel_check_true)

def state0024_0119 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,4),(7,0,8),(1,0,9)],[0,2,4,6],848166912⟩

theorem verified0024_0119 : state0024_0119.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0119 (by kernel_check_true)

def state0024_0120 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,3)],[0,1,2,4,6],745930752⟩

private def saved0024_0120 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0065 verified0024_0065 (
    PriceSearch.Saved.insert state0024_0066 verified0024_0066 (
    PriceSearch.Saved.insert state0024_0067 verified0024_0067 (
    PriceSearch.Saved.insert state0024_0068 verified0024_0068 (
    PriceSearch.Saved.insert state0024_0069 verified0024_0069 (
    PriceSearch.Saved.insert state0024_0070 verified0024_0070 (
    PriceSearch.Saved.insert state0024_0071 verified0024_0071 (
    PriceSearch.Saved.insert state0024_0072 verified0024_0072 (
    PriceSearch.Saved.insert state0024_0073 verified0024_0073 (
    PriceSearch.Saved.insert state0024_0074 verified0024_0074 (
    PriceSearch.Saved.insert state0024_0075 verified0024_0075 (
    PriceSearch.Saved.insert state0024_0076 verified0024_0076 (
    PriceSearch.Saved.insert state0024_0077 verified0024_0077 (
    PriceSearch.Saved.insert state0024_0078 verified0024_0078 (
    PriceSearch.Saved.insert state0024_0079 verified0024_0079 (
    PriceSearch.Saved.insert state0024_0080 verified0024_0080 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))))))))))))

theorem verified0024_0120 : state0024_0120.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0120 state0024_0120 (by kernel_check_true)

def state0024_0121 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,2)],[0,1,2,4,6],683016192⟩

private def saved0024_0121 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0098 verified0024_0098 (
    PriceSearch.Saved.insert state0024_0099 verified0024_0099 (
    PriceSearch.Saved.insert state0024_0100 verified0024_0100 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0121 : state0024_0121.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0121 state0024_0121 (by kernel_check_true)

def state0024_0122 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,6)],[0,1,2,4,6],686948352⟩

private def saved0024_0122 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0103 verified0024_0103 (
    PriceSearch.Saved.insert state0024_0104 verified0024_0104 (
    PriceSearch.Saved.insert state0024_0105 verified0024_0105 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0122 : state0024_0122.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0122 state0024_0122 (by kernel_check_true)

def state0024_0123 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,0,9)],[0,1,2,4,6],689897472⟩

private def saved0024_0123 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0089 verified0024_0089 (
    PriceSearch.Saved.insert state0024_0090 verified0024_0090 (
    PriceSearch.Saved.insert state0024_0091 verified0024_0091 (
    PriceSearch.Saved.insert state0024_0092 verified0024_0092 (
    PriceSearch.Saved.insert state0024_0093 verified0024_0093 (
    PriceSearch.Saved.insert state0024_0094 verified0024_0094 (
    PriceSearch.Saved.insert state0024_0095 verified0024_0095 (
    PriceSearch.Saved.insert state0024_0096 verified0024_0096 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))))

theorem verified0024_0123 : state0024_0123.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0123 state0024_0123 (by kernel_check_true)

def state0024_0124 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,7)],[0,1,2,4,6],683016192⟩

private def saved0024_0124 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0109 verified0024_0109 (
    PriceSearch.Saved.insert state0024_0110 verified0024_0110 (
    PriceSearch.Saved.insert state0024_0111 verified0024_0111 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0124 : state0024_0124.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0124 state0024_0124 (by kernel_check_true)

def state0024_0125 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,8)],[0,1,2,4,6],681050112⟩

private def saved0024_0125 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0117 verified0024_0117 (
    PriceSearch.Saved.insert state0024_0118 verified0024_0118 (
    PriceSearch.Saved.insert state0024_0119 verified0024_0119 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0125 : state0024_0125.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0125 state0024_0125 (by kernel_check_true)

def state0024_0126 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,5)],[0,1,2,4,6],681050112⟩

private def saved0024_0126 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0113 verified0024_0113 (
    PriceSearch.Saved.insert state0024_0114 verified0024_0114 (
    PriceSearch.Saved.insert state0024_0115 verified0024_0115 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0126 : state0024_0126.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0126 state0024_0126 (by kernel_check_true)

def state0024_0127 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,4)],[0,1,2,4,6],688914432⟩

private def saved0024_0127 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0082 verified0024_0082 (
    PriceSearch.Saved.insert state0024_0083 verified0024_0083 (
    PriceSearch.Saved.insert state0024_0084 verified0024_0084 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0127 : state0024_0127.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0127 state0024_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0024_0128 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,0,1)],[0,1,2,4,6],679084032⟩

private def saved0024_0128 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0106 verified0024_0106 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0128 : state0024_0128.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0128 state0024_0128 (by kernel_check_true)

def state0024_0129 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,3)],[0,1,2,4,6],637796352⟩

theorem verified0024_0129 : state0024_0129.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0129 (by kernel_check_true)

def state0024_0130 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,1,3)],[0,1,2,4,6],620101632⟩

theorem verified0024_0130 : state0024_0130.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0130 (by kernel_check_true)

def state0024_0131 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,7,3)],[0,1,2,4,6],633864192⟩

theorem verified0024_0131 : state0024_0131.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0131 (by kernel_check_true)

def state0024_0132 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,2,3)],[0,1,2,4,6],633864192⟩

theorem verified0024_0132 : state0024_0132.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0132 (by kernel_check_true)

def state0024_0133 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,6,3)],[0,1,2,4,6],631898112⟩

theorem verified0024_0133 : state0024_0133.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0133 (by kernel_check_true)

def state0024_0134 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,8,3)],[0,1,2,4,6],629932032⟩

theorem verified0024_0134 : state0024_0134.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0134 (by kernel_check_true)

def state0024_0135 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,5,3)],[0,1,2,4,6],627965952⟩

theorem verified0024_0135 : state0024_0135.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0135 (by kernel_check_true)

def state0024_0136 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,4,3)],[0,1,2,4,6],622067712⟩

theorem verified0024_0136 : state0024_0136.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0136 (by kernel_check_true)

def state0024_0137 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(7,9,10)],[0,1,2,4,6],571441152⟩

theorem verified0024_0137 : state0024_0137.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0137 (by kernel_check_true)

def state0024_0138 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,1)],[0,1,2,4,6],580780032⟩

theorem verified0024_0138 : state0024_0138.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0138 (by kernel_check_true)

def state0024_0139 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,4)],[0,1,2,4,6],582746112⟩

theorem verified0024_0139 : state0024_0139.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0139 (by kernel_check_true)

def state0024_0140 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,5)],[0,1,2,4,6],573898752⟩

theorem verified0024_0140 : state0024_0140.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0140 (by kernel_check_true)

def state0024_0141 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,8)],[0,1,2,4,6],573898752⟩

theorem verified0024_0141 : state0024_0141.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0141 (by kernel_check_true)

def state0024_0142 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,7)],[0,1,2,4,6],572915712⟩

theorem verified0024_0142 : state0024_0142.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0142 (by kernel_check_true)

def state0024_0143 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,6)],[0,1,2,4,6],571932672⟩

theorem verified0024_0143 : state0024_0143.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0143 (by kernel_check_true)

def state0024_0144 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,2,9)],[0,1,2,4,6],576847872⟩

theorem verified0024_0144 : state0024_0144.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0144 (by kernel_check_true)

def state0024_0145 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,6,9)],[0,1,2,4,6],570949632⟩

theorem verified0024_0145 : state0024_0145.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0145 (by kernel_check_true)

def state0024_0146 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,7,9)],[0,1,2,4,6],569966592⟩

theorem verified0024_0146 : state0024_0146.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0146 (by kernel_check_true)

def state0024_0147 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,6,4)],[0,1,2,4,6],580780032⟩

theorem verified0024_0147 : state0024_0147.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0147 (by kernel_check_true)

def state0024_0148 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,6,8)],[0,1,2,4,6],574881792⟩

theorem verified0024_0148 : state0024_0148.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0148 (by kernel_check_true)

def state0024_0149 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,6,1)],[0,1,2,4,6],576847872⟩

theorem verified0024_0149 : state0024_0149.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0149 (by kernel_check_true)

def state0024_0150 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,5,4)],[0,1,2,4,6],574881792⟩

theorem verified0024_0150 : state0024_0150.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0150 (by kernel_check_true)

def state0024_0151 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,7,4)],[0,1,2,4,6],574881792⟩

theorem verified0024_0151 : state0024_0151.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0151 (by kernel_check_true)

def state0024_0152 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,6,7)],[0,1,2,4,6],572915712⟩

theorem verified0024_0152 : state0024_0152.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0152 (by kernel_check_true)

def state0024_0153 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,2,7)],[0,1,2,4,6],576847872⟩

theorem verified0024_0153 : state0024_0153.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0153 (by kernel_check_true)

def state0024_0154 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,8,4)],[0,1,2,4,6],572915712⟩

theorem verified0024_0154 : state0024_0154.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0154 (by kernel_check_true)

def state0024_0155 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,2,5)],[0,1,2,4,6],574881792⟩

theorem verified0024_0155 : state0024_0155.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0155 (by kernel_check_true)

def state0024_0156 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,2,6)],[0,1,2,4,6],576847872⟩

theorem verified0024_0156 : state0024_0156.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0156 (by kernel_check_true)

def state0024_0157 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,2,8)],[0,1,2,4,6],574881792⟩

theorem verified0024_0157 : state0024_0157.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0157 (by kernel_check_true)

def state0024_0158 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,8,6)],[0,1,2,4,6],570949632⟩

theorem verified0024_0158 : state0024_0158.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0158 (by kernel_check_true)

def state0024_0159 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,7,6)],[0,1,2,4,6],570949632⟩

theorem verified0024_0159 : state0024_0159.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0159 (by kernel_check_true)

def state0024_0160 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,7,1)],[0,1,2,4,6],570949632⟩

theorem verified0024_0160 : state0024_0160.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0160 (by kernel_check_true)

def state0024_0161 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,1,9)],[0,1,2,4,6],562102272⟩

theorem verified0024_0161 : state0024_0161.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0161 (by kernel_check_true)

def state0024_0162 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,2,4)],[0,1,2,4,6],592576512⟩

theorem verified0024_0162 : state0024_0162.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0162 (by kernel_check_true)

def state0024_0163 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,9,2)],[0,1,2,4,6],566034432⟩

theorem verified0024_0163 : state0024_0163.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0163 (by kernel_check_true)

def state0024_0164 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,1,2)],[0,1,2,4,6],561119232⟩

theorem verified0024_0164 : state0024_0164.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0164 (by kernel_check_true)

def state0024_0165 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,1,4)],[0,1,2,4,6],559153152⟩

theorem verified0024_0165 : state0024_0165.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0165 (by kernel_check_true)

def state0024_0166 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,5,9)],[0,1,2,4,6],568983552⟩

theorem verified0024_0166 : state0024_0166.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0166 (by kernel_check_true)

def state0024_0167 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,4),(7,8,9)],[0,1,2,4,6],568983552⟩

theorem verified0024_0167 : state0024_0167.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0167 (by kernel_check_true)

def state0024_0168 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,7,5)],[0,1,2,4,6],568983552⟩

theorem verified0024_0168 : state0024_0168.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0168 (by kernel_check_true)

def state0024_0169 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,5,1)],[0,1,2,4,6],567017472⟩

theorem verified0024_0169 : state0024_0169.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0169 (by kernel_check_true)

def state0024_0170 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,4),(7,5,7)],[0,1,2,4,6],567017472⟩

theorem verified0024_0170 : state0024_0170.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0170 (by kernel_check_true)

def state0024_0171 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,3),(2,1,2),(4,1,3),(1,0,2)],[0,6,7],1123418112⟩

theorem verified0024_0171 : state0024_0171.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0171 (by kernel_check_true)

def state0024_0172 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(2,1,2),(4,1,3)],[0,1,6,7],885522432⟩

private def saved0024_0172 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0171 verified0024_0171 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0172 : state0024_0172.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0172 state0024_0172 (by kernel_check_true)

def state0024_0173 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,3),(2,1,2),(4,1,9)],[0,1,6,7],828506112⟩

theorem verified0024_0173 : state0024_0173.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0173 (by kernel_check_true)

def state0024_0174 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(2,1,2),(4,1,6)],[0,1,6,7],824573952⟩

theorem verified0024_0174 : state0024_0174.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0174 (by kernel_check_true)

def state0024_0175 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(2,1,2),(4,1,7)],[0,1,6,7],822607872⟩

theorem verified0024_0175 : state0024_0175.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0175 (by kernel_check_true)

def state0024_0176 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(2,1,2),(4,1,8)],[0,1,6,7],820641792⟩

theorem verified0024_0176 : state0024_0176.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0176 (by kernel_check_true)

def state0024_0177 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,3),(2,1,2),(4,1,5)],[0,1,6,7],820641792⟩

theorem verified0024_0177 : state0024_0177.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0177 (by kernel_check_true)

def state0024_0178 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,2)],[0,1,4,6,7],667287552⟩

private def saved0024_0178 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0172 verified0024_0172 (
    PriceSearch.Saved.insert state0024_0173 verified0024_0173 (
    PriceSearch.Saved.insert state0024_0174 verified0024_0174 (
    PriceSearch.Saved.insert state0024_0175 verified0024_0175 (
    PriceSearch.Saved.insert state0024_0176 verified0024_0176 (
    PriceSearch.Saved.insert state0024_0177 verified0024_0177 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))

theorem verified0024_0178 : state0024_0178.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0178 state0024_0178 (by kernel_check_true)

def state0024_0179 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,3),(2,1,9)],[0,1,4,6,7],594542592⟩

theorem verified0024_0179 : state0024_0179.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0179 (by kernel_check_true)

def state0024_0180 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,0)],[0,1,4,6,7],592576512⟩

theorem verified0024_0180 : state0024_0180.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0180 (by kernel_check_true)

def state0024_0181 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,6)],[0,1,4,6,7],594542592⟩

theorem verified0024_0181 : state0024_0181.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0181 (by kernel_check_true)

def state0024_0182 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,7)],[0,1,4,6,7],588644352⟩

theorem verified0024_0182 : state0024_0182.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0182 (by kernel_check_true)

def state0024_0183 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,8)],[0,1,4,6,7],588644352⟩

theorem verified0024_0183 : state0024_0183.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0183 (by kernel_check_true)

def state0024_0184 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,5)],[0,1,4,6,7],584712192⟩

theorem verified0024_0184 : state0024_0184.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0184 (by kernel_check_true)

def state0024_0185 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,4,2)],[0,1,4,6,7],567017472⟩

theorem verified0024_0185 : state0024_0185.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0185 (by kernel_check_true)

def state0024_0186 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,3)],[0,1,4,6,7],576847872⟩

theorem verified0024_0186 : state0024_0186.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0186 (by kernel_check_true)

def state0024_0187 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,1,4)],[0,1,4,6,7],596508672⟩

theorem verified0024_0187 : state0024_0187.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0187 (by kernel_check_true)

def state0024_0188 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,3),(2,9,2)],[0,1,4,6,7],573898752⟩

theorem verified0024_0188 : state0024_0188.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0188 (by kernel_check_true)

def state0024_0189 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,3,2)],[0,1,4,6,7],572915712⟩

theorem verified0024_0189 : state0024_0189.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0189 (by kernel_check_true)

def state0024_0190 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,6,2)],[0,1,4,6,7],572915712⟩

theorem verified0024_0190 : state0024_0190.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0190 (by kernel_check_true)

def state0024_0191 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,7,2)],[0,1,4,6,7],572915712⟩

theorem verified0024_0191 : state0024_0191.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0024_0192 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,8,2)],[0,1,4,6,7],570949632⟩

theorem verified0024_0192 : state0024_0192.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0192 (by kernel_check_true)

def state0024_0193 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,0,2)],[0,1,4,6,7],557187072⟩

theorem verified0024_0193 : state0024_0193.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0193 (by kernel_check_true)

def state0024_0194 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,3),(2,5,2)],[0,1,4,6,7],565051392⟩

theorem verified0024_0194 : state0024_0194.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0194 (by kernel_check_true)

def state0024_0195 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,3),(6,1,4)],[0,7],1331822592⟩

theorem verified0024_0195 : state0024_0195.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0195 (by kernel_check_true)

def state0024_0196 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,3),(6,1,9)],[0,7],1315110912⟩

theorem verified0024_0196 : state0024_0196.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0196 (by kernel_check_true)

def state0024_0197 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,3),(6,1,10)],[0,7],1292009472⟩

theorem verified0024_0197 : state0024_0197.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0197 (by kernel_check_true)

def state0024_0198 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,3)],[0,6,7],1136197632⟩

private def saved0024_0198 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0195 verified0024_0195 (
    PriceSearch.Saved.insert state0024_0196 verified0024_0196 (
    PriceSearch.Saved.insert state0024_0197 verified0024_0197 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0198 : state0024_0198.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0198 state0024_0198 (by kernel_check_true)

def state0024_0199 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,10)],[0,6,7],1078689792⟩

theorem verified0024_0199 : state0024_0199.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0199 (by kernel_check_true)

def state0024_0200 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,6)],[0,6,7],1076232192⟩

theorem verified0024_0200 : state0024_0200.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0200 (by kernel_check_true)

def state0024_0201 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,7)],[0,6,7],1074266112⟩

theorem verified0024_0201 : state0024_0201.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0201 (by kernel_check_true)

def state0024_0202 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,8)],[0,6,7],1072300032⟩

theorem verified0024_0202 : state0024_0202.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0202 (by kernel_check_true)

def state0024_0203 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,4)],[0,6,7],1069350912⟩

theorem verified0024_0203 : state0024_0203.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0203 (by kernel_check_true)

def state0024_0204 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,9)],[0,6,7],1075249152⟩

theorem verified0024_0204 : state0024_0204.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0204 (by kernel_check_true)

def state0024_0205 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2),(4,1,5)],[0,6,7],1071316992⟩

theorem verified0024_0205 : state0024_0205.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0205 (by kernel_check_true)

def state0024_0206 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,2)],[0,4,6,7],918945792⟩

private def saved0024_0206 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0198 verified0024_0198 (
    PriceSearch.Saved.insert state0024_0199 verified0024_0199 (
    PriceSearch.Saved.insert state0024_0200 verified0024_0200 (
    PriceSearch.Saved.insert state0024_0201 verified0024_0201 (
    PriceSearch.Saved.insert state0024_0202 verified0024_0202 (
    PriceSearch.Saved.insert state0024_0203 verified0024_0203 (
    PriceSearch.Saved.insert state0024_0204 verified0024_0204 (
    PriceSearch.Saved.insert state0024_0205 verified0024_0205 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))))

theorem verified0024_0206 : state0024_0206.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0206 state0024_0206 (by kernel_check_true)

def state0024_0207 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,9),(2,1,2),(1,0,10)],[0,4,6,7],835878912⟩

theorem verified0024_0207 : state0024_0207.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0207 (by kernel_check_true)

def state0024_0208 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,6)],[0,4,6,7],834404352⟩

theorem verified0024_0208 : state0024_0208.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0208 (by kernel_check_true)

def state0024_0209 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,7)],[0,4,6,7],831455232⟩

theorem verified0024_0209 : state0024_0209.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0209 (by kernel_check_true)

def state0024_0210 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,8)],[0,4,6,7],830472192⟩

theorem verified0024_0210 : state0024_0210.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0210 (by kernel_check_true)

def state0024_0211 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,5)],[0,4,6,7],827523072⟩

theorem verified0024_0211 : state0024_0211.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0211 (by kernel_check_true)

def state0024_0212 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,4)],[0,4,6,7],835387392⟩

theorem verified0024_0212 : state0024_0212.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0212 (by kernel_check_true)

def state0024_0213 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,3)],[0,4,6,7],830472192⟩

theorem verified0024_0213 : state0024_0213.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0213 (by kernel_check_true)

def state0024_0214 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,9)],[0,4,6,7],827523072⟩

theorem verified0024_0214 : state0024_0214.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0214 (by kernel_check_true)

def state0024_0215 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,9),(2,1,2),(1,0,1)],[0,4,6,7],819658752⟩

theorem verified0024_0215 : state0024_0215.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0215 (by kernel_check_true)

def state0024_0216 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,9),(2,1,2),(1,10,2)],[0,4,6,7],805896192⟩

theorem verified0024_0216 : state0024_0216.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0216 (by kernel_check_true)

def state0024_0217 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,2)],[0,1,4,6,7],678100992⟩

private def saved0024_0217 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0206 verified0024_0206 (
    PriceSearch.Saved.insert state0024_0207 verified0024_0207 (
    PriceSearch.Saved.insert state0024_0208 verified0024_0208 (
    PriceSearch.Saved.insert state0024_0209 verified0024_0209 (
    PriceSearch.Saved.insert state0024_0210 verified0024_0210 (
    PriceSearch.Saved.insert state0024_0211 verified0024_0211 (
    PriceSearch.Saved.insert state0024_0212 verified0024_0212 (
    PriceSearch.Saved.insert state0024_0213 verified0024_0213 (
    PriceSearch.Saved.insert state0024_0214 verified0024_0214 (
    PriceSearch.Saved.insert state0024_0215 verified0024_0215 (
    PriceSearch.Saved.insert state0024_0216 verified0024_0216 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))))

theorem verified0024_0217 : state0024_0217.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0217 state0024_0217 (by kernel_check_true)

def state0024_0218 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,1,10)],[0,1,4,6,7],613711872⟩

theorem verified0024_0218 : state0024_0218.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0218 (by kernel_check_true)

def state0024_0219 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,6)],[0,1,4,6,7],612237312⟩

theorem verified0024_0219 : state0024_0219.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0219 (by kernel_check_true)

def state0024_0220 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,7)],[0,1,4,6,7],608305152⟩

theorem verified0024_0220 : state0024_0220.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0220 (by kernel_check_true)

def state0024_0221 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,8)],[0,1,4,6,7],607322112⟩

theorem verified0024_0221 : state0024_0221.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0221 (by kernel_check_true)

def state0024_0222 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,5)],[0,1,4,6,7],604372992⟩

theorem verified0024_0222 : state0024_0222.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0222 (by kernel_check_true)

def state0024_0223 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,9)],[0,1,4,6,7],601423872⟩

theorem verified0024_0223 : state0024_0223.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0223 (by kernel_check_true)

def state0024_0224 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,0)],[0,1,4,6,7],606339072⟩

theorem verified0024_0224 : state0024_0224.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0224 (by kernel_check_true)

def state0024_0225 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,3)],[0,1,4,6,7],608305152⟩

theorem verified0024_0225 : state0024_0225.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0225 (by kernel_check_true)

def state0024_0226 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,1,4)],[0,1,4,6,7],617152512⟩

theorem verified0024_0226 : state0024_0226.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0226 (by kernel_check_true)

def state0024_0227 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,4,2)],[0,1,4,6,7],573898752⟩

theorem verified0024_0227 : state0024_0227.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0227 (by kernel_check_true)

def state0024_0228 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,3,2)],[0,1,4,6,7],576847872⟩

theorem verified0024_0228 : state0024_0228.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0228 (by kernel_check_true)

def state0024_0229 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,9,2)],[0,1,4,6,7],577830912⟩

theorem verified0024_0229 : state0024_0229.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0229 (by kernel_check_true)

def state0024_0230 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,10,2)],[0,1,4,6,7],577830912⟩

theorem verified0024_0230 : state0024_0230.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0230 (by kernel_check_true)

def state0024_0231 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,6,2)],[0,1,4,6,7],575864832⟩

theorem verified0024_0231 : state0024_0231.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0231 (by kernel_check_true)

def state0024_0232 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,7,2)],[0,1,4,6,7],574881792⟩

theorem verified0024_0232 : state0024_0232.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0232 (by kernel_check_true)

def state0024_0233 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,8,2)],[0,1,4,6,7],571932672⟩

theorem verified0024_0233 : state0024_0233.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0233 (by kernel_check_true)

def state0024_0234 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,5,2)],[0,1,4,6,7],566034432⟩

theorem verified0024_0234 : state0024_0234.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0234 (by kernel_check_true)

def state0024_0235 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,0,2)],[0,1,4,6,7],562102272⟩

theorem verified0024_0235 : state0024_0235.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0235 (by kernel_check_true)

def state0024_0236 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,4,0)],[0,1,4,6,7],521797632⟩

theorem verified0024_0236 : state0024_0236.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0236 (by kernel_check_true)

def state0024_0237 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,10,0)],[0,1,4,6,7],528187392⟩

theorem verified0024_0237 : state0024_0237.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0237 (by kernel_check_true)

def state0024_0238 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,6,0)],[0,1,4,6,7],526712832⟩

theorem verified0024_0238 : state0024_0238.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0238 (by kernel_check_true)

def state0024_0239 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,9,0)],[0,1,4,6,7],522780672⟩

theorem verified0024_0239 : state0024_0239.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0239 (by kernel_check_true)

def state0024_0240 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,10,5)],[0,1,4,6,7],522289152⟩

theorem verified0024_0240 : state0024_0240.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0240 (by kernel_check_true)

def state0024_0241 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,10,4)],[0,1,4,6,7],522780672⟩

theorem verified0024_0241 : state0024_0241.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0241 (by kernel_check_true)

def state0024_0242 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,9),(2,10,11)],[0,1,4,6,7],518356992⟩

theorem verified0024_0242 : state0024_0242.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0242 (by kernel_check_true)

def state0024_0243 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,3,0)],[0,1,4,6,7],522780672⟩

theorem verified0024_0243 : state0024_0243.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0243 (by kernel_check_true)

def state0024_0244 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,3,4)],[0,1,4,6,7],523763712⟩

theorem verified0024_0244 : state0024_0244.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0244 (by kernel_check_true)

def state0024_0245 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,6,8)],[0,1,4,6,7],523272192⟩

theorem verified0024_0245 : state0024_0245.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0245 (by kernel_check_true)

def state0024_0246 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,10,7)],[0,1,4,6,7],520323072⟩

theorem verified0024_0246 : state0024_0246.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0246 (by kernel_check_true)

def state0024_0247 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,10,8)],[0,1,4,6,7],521306112⟩

theorem verified0024_0247 : state0024_0247.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0247 (by kernel_check_true)

def state0024_0248 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,6,4)],[0,1,4,6,7],522780672⟩

theorem verified0024_0248 : state0024_0248.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0248 (by kernel_check_true)

def state0024_0249 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,9,3)],[0,1,4,6,7],524746752⟩

theorem verified0024_0249 : state0024_0249.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0249 (by kernel_check_true)

def state0024_0250 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,9),(2,9,4)],[0,1,4,6,7],525729792⟩

theorem verified0024_0250 : state0024_0250.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0250 (by kernel_check_true)

def state0024_0251 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(2,6,10)],[0,1,4,6,7],518356992⟩

theorem verified0024_0251 : state0024_0251.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0251 (by kernel_check_true)

def state0024_0252 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,2),(2,1,2),(4,1,3),(1,0,2)],[0,6,7],1109655552⟩

theorem verified0024_0252 : state0024_0252.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0252 (by kernel_check_true)

def state0024_0253 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,2),(2,1,2),(4,1,3)],[0,1,6,7],881590272⟩

private def saved0024_0253 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0252 verified0024_0252 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0253 : state0024_0253.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0253 state0024_0253 (by kernel_check_true)

def state0024_0254 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,2),(2,1,2),(4,1,4)],[0,1,6,7],799014912⟩

theorem verified0024_0254 : state0024_0254.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0254 (by kernel_check_true)

def state0024_0255 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,2),(2,1,2),(4,1,9)],[0,1,6,7],812777472⟩

theorem verified0024_0255 : state0024_0255.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0024_0256 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,2),(2,1,2),(4,1,6)],[0,1,6,7],810811392⟩

theorem verified0024_0256 : state0024_0256.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0256 (by kernel_check_true)

def state0024_0257 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,2)],[0,1,4,6,7],669253632⟩

private def saved0024_0257 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0253 verified0024_0253 (
    PriceSearch.Saved.insert state0024_0254 verified0024_0254 (
    PriceSearch.Saved.insert state0024_0255 verified0024_0255 (
    PriceSearch.Saved.insert state0024_0256 verified0024_0256 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))

theorem verified0024_0257 : state0024_0257.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0257 state0024_0257 (by kernel_check_true)

def state0024_0258 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,4)],[0,1,4,6,7],624033792⟩

theorem verified0024_0258 : state0024_0258.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0258 (by kernel_check_true)

def state0024_0259 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,2),(2,1,9)],[0,1,4,6,7],617152512⟩

theorem verified0024_0259 : state0024_0259.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0259 (by kernel_check_true)

def state0024_0260 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,3)],[0,1,4,6,7],620101632⟩

theorem verified0024_0260 : state0024_0260.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0260 (by kernel_check_true)

def state0024_0261 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,6)],[0,1,4,6,7],616169472⟩

theorem verified0024_0261 : state0024_0261.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0261 (by kernel_check_true)

def state0024_0262 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,0)],[0,1,4,6,7],608305152⟩

theorem verified0024_0262 : state0024_0262.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0262 (by kernel_check_true)

def state0024_0263 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,7)],[0,1,4,6,7],610271232⟩

theorem verified0024_0263 : state0024_0263.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0263 (by kernel_check_true)

def state0024_0264 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,8)],[0,1,4,6,7],610271232⟩

theorem verified0024_0264 : state0024_0264.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0264 (by kernel_check_true)

def state0024_0265 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,1,5)],[0,1,4,6,7],606339072⟩

theorem verified0024_0265 : state0024_0265.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0265 (by kernel_check_true)

def state0024_0266 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,3,2)],[0,1,4,6,7],584712192⟩

theorem verified0024_0266 : state0024_0266.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0266 (by kernel_check_true)

def state0024_0267 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,4,2)],[0,1,4,6,7],568983552⟩

theorem verified0024_0267 : state0024_0267.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0267 (by kernel_check_true)

def state0024_0268 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,2),(2,9,2)],[0,1,4,6,7],577830912⟩

theorem verified0024_0268 : state0024_0268.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0268 (by kernel_check_true)

def state0024_0269 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,6,2)],[0,1,4,6,7],576847872⟩

theorem verified0024_0269 : state0024_0269.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0269 (by kernel_check_true)

def state0024_0270 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,7,2)],[0,1,4,6,7],570949632⟩

theorem verified0024_0270 : state0024_0270.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0270 (by kernel_check_true)

def state0024_0271 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,8,2)],[0,1,4,6,7],570949632⟩

theorem verified0024_0271 : state0024_0271.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0271 (by kernel_check_true)

def state0024_0272 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,5,2)],[0,1,4,6,7],561119232⟩

theorem verified0024_0272 : state0024_0272.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0272 (by kernel_check_true)

def state0024_0273 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,0,2)],[0,1,4,6,7],555220992⟩

theorem verified0024_0273 : state0024_0273.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0273 (by kernel_check_true)

def state0024_0274 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,2),(2,9,4)],[0,1,4,6,7],530644992⟩

theorem verified0024_0274 : state0024_0274.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0274 (by kernel_check_true)

def state0024_0275 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,2),(2,9,0)],[0,1,4,6,7],529661952⟩

theorem verified0024_0275 : state0024_0275.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0275 (by kernel_check_true)

def state0024_0276 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,6,0)],[0,1,4,6,7],527695872⟩

theorem verified0024_0276 : state0024_0276.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0276 (by kernel_check_true)

def state0024_0277 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,3,0)],[0,1,4,6,7],527695872⟩

theorem verified0024_0277 : state0024_0277.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0277 (by kernel_check_true)

def state0024_0278 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,3,4)],[0,1,4,6,7],527695872⟩

theorem verified0024_0278 : state0024_0278.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0278 (by kernel_check_true)

def state0024_0279 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,6,4)],[0,1,4,6,7],529661952⟩

theorem verified0024_0279 : state0024_0279.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0279 (by kernel_check_true)

def state0024_0280 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,2),(2,8,4)],[0,1,4,6,7],527695872⟩

theorem verified0024_0280 : state0024_0280.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0280 (by kernel_check_true)

def state0024_0281 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,3),(6,1,4)],[0,1,7],1098842112⟩

theorem verified0024_0281 : state0024_0281.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0281 (by kernel_check_true)

def state0024_0282 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,3),(6,1,6)],[0,1,7],1076232192⟩

theorem verified0024_0282 : state0024_0282.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0282 (by kernel_check_true)

def state0024_0283 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(5,0,6),(2,1,2),(4,1,3),(6,1,9)],[0,1,7],1055096832⟩

theorem verified0024_0283 : state0024_0283.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0283 (by kernel_check_true)

def state0024_0284 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,3)],[0,1,6,7],899284992⟩

private def saved0024_0284 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0281 verified0024_0281 (
    PriceSearch.Saved.insert state0024_0282 verified0024_0282 (
    PriceSearch.Saved.insert state0024_0283 verified0024_0283 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))

theorem verified0024_0284 : state0024_0284.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0284 state0024_0284 (by kernel_check_true)

def state0024_0285 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,6),(2,1,2),(4,1,9)],[0,1,6,7],837353472⟩

theorem verified0024_0285 : state0024_0285.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0285 (by kernel_check_true)

def state0024_0286 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,7)],[0,1,6,7],834404352⟩

theorem verified0024_0286 : state0024_0286.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0286 (by kernel_check_true)

def state0024_0287 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,8)],[0,1,6,7],828506112⟩

theorem verified0024_0287 : state0024_0287.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0287 (by kernel_check_true)

def state0024_0288 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,0)],[0,1,6,7],832438272⟩

theorem verified0024_0288 : state0024_0288.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0288 (by kernel_check_true)

def state0024_0289 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,5)],[0,1,6,7],830472192⟩

theorem verified0024_0289 : state0024_0289.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0289 (by kernel_check_true)

def state0024_0290 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,6),(2,1,2),(4,1,2)],[0,1,6,7],830472192⟩

theorem verified0024_0290 : state0024_0290.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0290 (by kernel_check_true)

def state0024_0291 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,2)],[0,1,4,6,7],675151872⟩

private def saved0024_0291 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0284 verified0024_0284 (
    PriceSearch.Saved.insert state0024_0285 verified0024_0285 (
    PriceSearch.Saved.insert state0024_0286 verified0024_0286 (
    PriceSearch.Saved.insert state0024_0287 verified0024_0287 (
    PriceSearch.Saved.insert state0024_0288 verified0024_0288 (
    PriceSearch.Saved.insert state0024_0289 verified0024_0289 (
    PriceSearch.Saved.insert state0024_0290 verified0024_0290 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))

theorem verified0024_0291 : state0024_0291.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0291 state0024_0291 (by kernel_check_true)

def state0024_0292 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,6),(2,1,9)],[0,1,4,6,7],610271232⟩

theorem verified0024_0292 : state0024_0292.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0292 (by kernel_check_true)

def state0024_0293 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,0)],[0,1,4,6,7],604372992⟩

theorem verified0024_0293 : state0024_0293.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0293 (by kernel_check_true)

def state0024_0294 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,7)],[0,1,4,6,7],606339072⟩

theorem verified0024_0294 : state0024_0294.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0294 (by kernel_check_true)

def state0024_0295 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,8)],[0,1,4,6,7],600440832⟩

theorem verified0024_0295 : state0024_0295.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0295 (by kernel_check_true)

def state0024_0296 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,4)],[0,1,4,6,7],614203392⟩

theorem verified0024_0296 : state0024_0296.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0296 (by kernel_check_true)

def state0024_0297 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,3)],[0,1,4,6,7],606339072⟩

theorem verified0024_0297 : state0024_0297.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0297 (by kernel_check_true)

def state0024_0298 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,5)],[0,1,4,6,7],608305152⟩

theorem verified0024_0298 : state0024_0298.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0298 (by kernel_check_true)

def state0024_0299 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,1,6)],[0,1,4,6,7],596508672⟩

theorem verified0024_0299 : state0024_0299.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0299 (by kernel_check_true)

def state0024_0300 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,4,2)],[0,1,4,6,7],570949632⟩

theorem verified0024_0300 : state0024_0300.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0300 (by kernel_check_true)

def state0024_0301 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,6),(2,9,2)],[0,1,4,6,7],574881792⟩

theorem verified0024_0301 : state0024_0301.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0301 (by kernel_check_true)

def state0024_0302 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,3,2)],[0,1,4,6,7],574881792⟩

theorem verified0024_0302 : state0024_0302.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0302 (by kernel_check_true)

def state0024_0303 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,6,2)],[0,1,4,6,7],572915712⟩

theorem verified0024_0303 : state0024_0303.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0303 (by kernel_check_true)

def state0024_0304 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,7,2)],[0,1,4,6,7],574881792⟩

theorem verified0024_0304 : state0024_0304.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0304 (by kernel_check_true)

def state0024_0305 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,6),(2,8,2)],[0,1,4,6,7],567017472⟩

theorem verified0024_0305 : state0024_0305.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0305 (by kernel_check_true)

def state0024_0306 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,1),(4,1,3),(6,1,4)],[0,1,2,7],873725952⟩

theorem verified0024_0306 : state0024_0306.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0306 (by kernel_check_true)

def state0024_0307 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(4,1,3)],[0,1,2,6,7],675151872⟩

private def saved0024_0307 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0306 verified0024_0306 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0307 : state0024_0307.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0307 state0024_0307 (by kernel_check_true)

def state0024_0308 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,1),(4,1,9)],[0,1,2,6,7],624033792⟩

theorem verified0024_0308 : state0024_0308.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0308 (by kernel_check_true)

def state0024_0309 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(4,1,2)],[0,1,2,6,7],647626752⟩

theorem verified0024_0309 : state0024_0309.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0309 (by kernel_check_true)

def state0024_0310 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(4,1,6)],[0,1,2,6,7],622067712⟩

theorem verified0024_0310 : state0024_0310.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0310 (by kernel_check_true)

def state0024_0311 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(4,1,7)],[0,1,2,6,7],616169472⟩

theorem verified0024_0311 : state0024_0311.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0311 (by kernel_check_true)

def state0024_0312 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(4,1,5)],[0,1,2,6,7],614203392⟩

theorem verified0024_0312 : state0024_0312.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0312 (by kernel_check_true)

def state0024_0313 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,1),(4,1,8)],[0,1,2,6,7],614203392⟩

theorem verified0024_0313 : state0024_0313.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0313 (by kernel_check_true)

def state0024_0314 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,8),(1,0,2),(4,1,3),(6,1,4)],[0,2,7],1107689472⟩

theorem verified0024_0314 : state0024_0314.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0314 (by kernel_check_true)

def state0024_0315 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,8),(1,0,2),(4,1,3)],[0,2,6,7],901251072⟩

private def saved0024_0315 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0314 verified0024_0314 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0315 : state0024_0315.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0315 state0024_0315 (by kernel_check_true)

def state0024_0316 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(5,0,8),(1,0,2),(4,1,9)],[0,2,6,7],845217792⟩

theorem verified0024_0316 : state0024_0316.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0316 (by kernel_check_true)

def state0024_0317 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,2)],[0,2,4,6,7],681050112⟩

private def saved0024_0317 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0315 verified0024_0315 (
    PriceSearch.Saved.insert state0024_0316 verified0024_0316 (
    PriceSearch.Saved.empty ledger0024 ranks0024))

theorem verified0024_0317 : state0024_0317.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0317 state0024_0317 (by kernel_check_true)

def state0024_0318 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,1)],[0,2,4,6,7],637796352⟩

theorem verified0024_0318 : state0024_0318.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0318 (by kernel_check_true)

def state0024_0319 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,3)],[0,2,4,6,7],622067712⟩

theorem verified0024_0319 : state0024_0319.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0024_0320 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,8),(1,0,9)],[0,2,4,6,7],626982912⟩

theorem verified0024_0320 : state0024_0320.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0320 (by kernel_check_true)

def state0024_0321 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,6)],[0,2,4,6,7],625999872⟩

theorem verified0024_0321 : state0024_0321.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0321 (by kernel_check_true)

def state0024_0322 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,7)],[0,2,4,6,7],620101632⟩

theorem verified0024_0322 : state0024_0322.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0322 (by kernel_check_true)

def state0024_0323 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,5)],[0,2,4,6,7],616169472⟩

theorem verified0024_0323 : state0024_0323.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0323 (by kernel_check_true)

def state0024_0324 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,4)],[0,2,4,6,7],629932032⟩

theorem verified0024_0324 : state0024_0324.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0324 (by kernel_check_true)

def state0024_0325 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,8),(1,0,8)],[0,2,4,6,7],610271232⟩

theorem verified0024_0325 : state0024_0325.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0325 (by kernel_check_true)

def state0024_0326 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,5),(1,0,2),(7,0,3),(4,1,3)],[0,2,6],1139146752⟩

theorem verified0024_0326 : state0024_0326.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0326 (by kernel_check_true)

def state0024_0327 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,5),(1,0,2),(7,0,3)],[0,2,4,6],907149312⟩

private def saved0024_0327 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0326 verified0024_0326 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0327 : state0024_0327.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0327 state0024_0327 (by kernel_check_true)

def state0024_0328 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,2)],[0,2,4,6,7],679084032⟩

private def saved0024_0328 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0327 verified0024_0327 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0328 : state0024_0328.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0328 state0024_0328 (by kernel_check_true)

def state0024_0329 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,1)],[0,2,4,6,7],635830272⟩

theorem verified0024_0329 : state0024_0329.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0329 (by kernel_check_true)

def state0024_0330 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,5),(1,0,9)],[0,2,4,6,7],625999872⟩

theorem verified0024_0330 : state0024_0330.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0330 (by kernel_check_true)

def state0024_0331 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,8)],[0,2,4,6,7],618135552⟩

theorem verified0024_0331 : state0024_0331.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0331 (by kernel_check_true)

def state0024_0332 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,7)],[0,2,4,6,7],618135552⟩

theorem verified0024_0332 : state0024_0332.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0332 (by kernel_check_true)

def state0024_0333 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,6)],[0,2,4,6,7],618135552⟩

theorem verified0024_0333 : state0024_0333.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0333 (by kernel_check_true)

def state0024_0334 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,3)],[0,2,4,6,7],620101632⟩

theorem verified0024_0334 : state0024_0334.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0334 (by kernel_check_true)

def state0024_0335 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,5),(1,0,4)],[0,2,4,6,7],627965952⟩

theorem verified0024_0335 : state0024_0335.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0335 (by kernel_check_true)

def state0024_0336 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,5),(1,9,2)],[0,2,4,6,7],572915712⟩

theorem verified0024_0336 : state0024_0336.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0336 (by kernel_check_true)

def state0024_0337 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(5,0,7),(1,0,2),(7,0,3),(4,1,3)],[0,2,6],1139146752⟩

theorem verified0024_0337 : state0024_0337.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0337 (by kernel_check_true)

def state0024_0338 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(5,0,7),(1,0,2),(7,0,3)],[0,2,4,6],907149312⟩

private def saved0024_0338 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0337 verified0024_0337 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0338 : state0024_0338.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0338 state0024_0338 (by kernel_check_true)

def state0024_0339 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,2)],[0,2,4,6,7],679084032⟩

private def saved0024_0339 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0338 verified0024_0338 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0339 : state0024_0339.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0339 state0024_0339 (by kernel_check_true)

def state0024_0340 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,1)],[0,2,4,6,7],635830272⟩

theorem verified0024_0340 : state0024_0340.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0340 (by kernel_check_true)

def state0024_0341 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,6)],[0,2,4,6,7],625999872⟩

theorem verified0024_0341 : state0024_0341.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0341 (by kernel_check_true)

def state0024_0342 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,7),(1,0,9)],[0,2,4,6,7],625999872⟩

theorem verified0024_0342 : state0024_0342.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0342 (by kernel_check_true)

def state0024_0343 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,8)],[0,2,4,6,7],618135552⟩

theorem verified0024_0343 : state0024_0343.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0343 (by kernel_check_true)

def state0024_0344 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,3)],[0,2,4,6,7],620101632⟩

theorem verified0024_0344 : state0024_0344.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0344 (by kernel_check_true)

def state0024_0345 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,4)],[0,2,4,6,7],627965952⟩

theorem verified0024_0345 : state0024_0345.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0345 (by kernel_check_true)

def state0024_0346 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,0,7),(1,0,5)],[0,2,4,6,7],614203392⟩

theorem verified0024_0346 : state0024_0346.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0346 (by kernel_check_true)

def state0024_0347 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,0,7),(1,9,2)],[0,2,4,6,7],571932672⟩

theorem verified0024_0347 : state0024_0347.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0347 (by kernel_check_true)

def state0024_0348 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,9,4),(1,0,2)],[0,2,4,6,7],637796352⟩

theorem verified0024_0348 : state0024_0348.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0348 (by kernel_check_true)

def state0024_0349 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,9,4),(1,0,10)],[0,2,4,6,7],581763072⟩

theorem verified0024_0349 : state0024_0349.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0349 (by kernel_check_true)

def state0024_0350 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,9,4),(1,0,9)],[0,2,4,6,7],581763072⟩

theorem verified0024_0350 : state0024_0350.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0350 (by kernel_check_true)

def state0024_0351 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,9,4),(1,0,4)],[0,2,4,6,7],581763072⟩

theorem verified0024_0351 : state0024_0351.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0351 (by kernel_check_true)

def state0024_0352 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(5,9,4),(1,0,3)],[0,2,4,6,7],575864832⟩

theorem verified0024_0352 : state0024_0352.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0352 (by kernel_check_true)

def state0024_0353 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,2,4),(1,0,2)],[0,2,4,6,7],633864192⟩

theorem verified0024_0353 : state0024_0353.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0353 (by kernel_check_true)

def state0024_0354 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,6,4),(1,0,2)],[0,2,4,6,7],631898112⟩

theorem verified0024_0354 : state0024_0354.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0354 (by kernel_check_true)

def state0024_0355 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,8,4),(1,0,2)],[0,2,4,6,7],633864192⟩

theorem verified0024_0355 : state0024_0355.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0355 (by kernel_check_true)

def state0024_0356 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(5,7,4),(4,1,3)],[0,1,2,6,7],629932032⟩

theorem verified0024_0356 : state0024_0356.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0356 (by kernel_check_true)

def state0024_0357 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,2)],[0,1,2,4,6,7],462815232⟩

private def saved0024_0357 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0257 verified0024_0257 (
    PriceSearch.Saved.insert state0024_0258 verified0024_0258 (
    PriceSearch.Saved.insert state0024_0259 verified0024_0259 (
    PriceSearch.Saved.insert state0024_0260 verified0024_0260 (
    PriceSearch.Saved.insert state0024_0261 verified0024_0261 (
    PriceSearch.Saved.insert state0024_0262 verified0024_0262 (
    PriceSearch.Saved.insert state0024_0263 verified0024_0263 (
    PriceSearch.Saved.insert state0024_0264 verified0024_0264 (
    PriceSearch.Saved.insert state0024_0265 verified0024_0265 (
    PriceSearch.Saved.insert state0024_0266 verified0024_0266 (
    PriceSearch.Saved.insert state0024_0267 verified0024_0267 (
    PriceSearch.Saved.insert state0024_0268 verified0024_0268 (
    PriceSearch.Saved.insert state0024_0269 verified0024_0269 (
    PriceSearch.Saved.insert state0024_0270 verified0024_0270 (
    PriceSearch.Saved.insert state0024_0271 verified0024_0271 (
    PriceSearch.Saved.insert state0024_0272 verified0024_0272 (
    PriceSearch.Saved.insert state0024_0273 verified0024_0273 (
    PriceSearch.Saved.insert state0024_0274 verified0024_0274 (
    PriceSearch.Saved.insert state0024_0275 verified0024_0275 (
    PriceSearch.Saved.insert state0024_0276 verified0024_0276 (
    PriceSearch.Saved.insert state0024_0277 verified0024_0277 (
    PriceSearch.Saved.insert state0024_0278 verified0024_0278 (
    PriceSearch.Saved.insert state0024_0279 verified0024_0279 (
    PriceSearch.Saved.insert state0024_0280 verified0024_0280 (
    PriceSearch.Saved.empty ledger0024 ranks0024))))))))))))))))))))))))

theorem verified0024_0357 : state0024_0357.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0357 state0024_0357 (by kernel_check_true)

def state0024_0358 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],460849152⟩

private def saved0024_0358 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0291 verified0024_0291 (
    PriceSearch.Saved.insert state0024_0292 verified0024_0292 (
    PriceSearch.Saved.insert state0024_0293 verified0024_0293 (
    PriceSearch.Saved.insert state0024_0294 verified0024_0294 (
    PriceSearch.Saved.insert state0024_0295 verified0024_0295 (
    PriceSearch.Saved.insert state0024_0296 verified0024_0296 (
    PriceSearch.Saved.insert state0024_0297 verified0024_0297 (
    PriceSearch.Saved.insert state0024_0298 verified0024_0298 (
    PriceSearch.Saved.insert state0024_0299 verified0024_0299 (
    PriceSearch.Saved.insert state0024_0300 verified0024_0300 (
    PriceSearch.Saved.insert state0024_0301 verified0024_0301 (
    PriceSearch.Saved.insert state0024_0302 verified0024_0302 (
    PriceSearch.Saved.insert state0024_0303 verified0024_0303 (
    PriceSearch.Saved.insert state0024_0304 verified0024_0304 (
    PriceSearch.Saved.insert state0024_0305 verified0024_0305 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))))))))

theorem verified0024_0358 : state0024_0358.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0358 state0024_0358 (by kernel_check_true)

def state0024_0359 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],462815232⟩

private def saved0024_0359 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0217 verified0024_0217 (
    PriceSearch.Saved.insert state0024_0218 verified0024_0218 (
    PriceSearch.Saved.insert state0024_0219 verified0024_0219 (
    PriceSearch.Saved.insert state0024_0220 verified0024_0220 (
    PriceSearch.Saved.insert state0024_0221 verified0024_0221 (
    PriceSearch.Saved.insert state0024_0222 verified0024_0222 (
    PriceSearch.Saved.insert state0024_0223 verified0024_0223 (
    PriceSearch.Saved.insert state0024_0224 verified0024_0224 (
    PriceSearch.Saved.insert state0024_0225 verified0024_0225 (
    PriceSearch.Saved.insert state0024_0226 verified0024_0226 (
    PriceSearch.Saved.insert state0024_0227 verified0024_0227 (
    PriceSearch.Saved.insert state0024_0228 verified0024_0228 (
    PriceSearch.Saved.insert state0024_0229 verified0024_0229 (
    PriceSearch.Saved.insert state0024_0230 verified0024_0230 (
    PriceSearch.Saved.insert state0024_0231 verified0024_0231 (
    PriceSearch.Saved.insert state0024_0232 verified0024_0232 (
    PriceSearch.Saved.insert state0024_0233 verified0024_0233 (
    PriceSearch.Saved.insert state0024_0234 verified0024_0234 (
    PriceSearch.Saved.insert state0024_0235 verified0024_0235 (
    PriceSearch.Saved.insert state0024_0236 verified0024_0236 (
    PriceSearch.Saved.insert state0024_0237 verified0024_0237 (
    PriceSearch.Saved.insert state0024_0238 verified0024_0238 (
    PriceSearch.Saved.insert state0024_0239 verified0024_0239 (
    PriceSearch.Saved.insert state0024_0240 verified0024_0240 (
    PriceSearch.Saved.insert state0024_0241 verified0024_0241 (
    PriceSearch.Saved.insert state0024_0242 verified0024_0242 (
    PriceSearch.Saved.insert state0024_0243 verified0024_0243 (
    PriceSearch.Saved.insert state0024_0244 verified0024_0244 (
    PriceSearch.Saved.insert state0024_0245 verified0024_0245 (
    PriceSearch.Saved.insert state0024_0246 verified0024_0246 (
    PriceSearch.Saved.insert state0024_0247 verified0024_0247 (
    PriceSearch.Saved.insert state0024_0248 verified0024_0248 (
    PriceSearch.Saved.insert state0024_0249 verified0024_0249 (
    PriceSearch.Saved.insert state0024_0250 verified0024_0250 (
    PriceSearch.Saved.insert state0024_0251 verified0024_0251 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))))))))))))))))))))))))))))

theorem verified0024_0359 : state0024_0359.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0359 state0024_0359 (by kernel_check_true)

def state0024_0360 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],513933312⟩

private def saved0024_0360 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0120 verified0024_0120 (
    PriceSearch.Saved.insert state0024_0121 verified0024_0121 (
    PriceSearch.Saved.insert state0024_0122 verified0024_0122 (
    PriceSearch.Saved.insert state0024_0123 verified0024_0123 (
    PriceSearch.Saved.insert state0024_0124 verified0024_0124 (
    PriceSearch.Saved.insert state0024_0125 verified0024_0125 (
    PriceSearch.Saved.insert state0024_0126 verified0024_0126 (
    PriceSearch.Saved.insert state0024_0127 verified0024_0127 (
    PriceSearch.Saved.insert state0024_0128 verified0024_0128 (
    PriceSearch.Saved.insert state0024_0129 verified0024_0129 (
    PriceSearch.Saved.insert state0024_0130 verified0024_0130 (
    PriceSearch.Saved.insert state0024_0131 verified0024_0131 (
    PriceSearch.Saved.insert state0024_0132 verified0024_0132 (
    PriceSearch.Saved.insert state0024_0133 verified0024_0133 (
    PriceSearch.Saved.insert state0024_0134 verified0024_0134 (
    PriceSearch.Saved.insert state0024_0135 verified0024_0135 (
    PriceSearch.Saved.insert state0024_0136 verified0024_0136 (
    PriceSearch.Saved.insert state0024_0137 verified0024_0137 (
    PriceSearch.Saved.insert state0024_0138 verified0024_0138 (
    PriceSearch.Saved.insert state0024_0139 verified0024_0139 (
    PriceSearch.Saved.insert state0024_0140 verified0024_0140 (
    PriceSearch.Saved.insert state0024_0141 verified0024_0141 (
    PriceSearch.Saved.insert state0024_0142 verified0024_0142 (
    PriceSearch.Saved.insert state0024_0143 verified0024_0143 (
    PriceSearch.Saved.insert state0024_0144 verified0024_0144 (
    PriceSearch.Saved.insert state0024_0145 verified0024_0145 (
    PriceSearch.Saved.insert state0024_0146 verified0024_0146 (
    PriceSearch.Saved.insert state0024_0147 verified0024_0147 (
    PriceSearch.Saved.insert state0024_0148 verified0024_0148 (
    PriceSearch.Saved.insert state0024_0149 verified0024_0149 (
    PriceSearch.Saved.insert state0024_0150 verified0024_0150 (
    PriceSearch.Saved.insert state0024_0151 verified0024_0151 (
    PriceSearch.Saved.insert state0024_0152 verified0024_0152 (
    PriceSearch.Saved.insert state0024_0153 verified0024_0153 (
    PriceSearch.Saved.insert state0024_0154 verified0024_0154 (
    PriceSearch.Saved.insert state0024_0155 verified0024_0155 (
    PriceSearch.Saved.insert state0024_0156 verified0024_0156 (
    PriceSearch.Saved.insert state0024_0157 verified0024_0157 (
    PriceSearch.Saved.insert state0024_0158 verified0024_0158 (
    PriceSearch.Saved.insert state0024_0159 verified0024_0159 (
    PriceSearch.Saved.insert state0024_0160 verified0024_0160 (
    PriceSearch.Saved.insert state0024_0161 verified0024_0161 (
    PriceSearch.Saved.insert state0024_0162 verified0024_0162 (
    PriceSearch.Saved.insert state0024_0163 verified0024_0163 (
    PriceSearch.Saved.insert state0024_0164 verified0024_0164 (
    PriceSearch.Saved.insert state0024_0165 verified0024_0165 (
    PriceSearch.Saved.insert state0024_0166 verified0024_0166 (
    PriceSearch.Saved.insert state0024_0167 verified0024_0167 (
    PriceSearch.Saved.insert state0024_0168 verified0024_0168 (
    PriceSearch.Saved.insert state0024_0169 verified0024_0169 (
    PriceSearch.Saved.insert state0024_0170 verified0024_0170 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0024_0360 : state0024_0360.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0360 state0024_0360 (by kernel_check_true)

def state0024_0361 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],466747392⟩

private def saved0024_0361 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0178 verified0024_0178 (
    PriceSearch.Saved.insert state0024_0179 verified0024_0179 (
    PriceSearch.Saved.insert state0024_0180 verified0024_0180 (
    PriceSearch.Saved.insert state0024_0181 verified0024_0181 (
    PriceSearch.Saved.insert state0024_0182 verified0024_0182 (
    PriceSearch.Saved.insert state0024_0183 verified0024_0183 (
    PriceSearch.Saved.insert state0024_0184 verified0024_0184 (
    PriceSearch.Saved.insert state0024_0185 verified0024_0185 (
    PriceSearch.Saved.insert state0024_0186 verified0024_0186 (
    PriceSearch.Saved.insert state0024_0187 verified0024_0187 (
    PriceSearch.Saved.insert state0024_0188 verified0024_0188 (
    PriceSearch.Saved.insert state0024_0189 verified0024_0189 (
    PriceSearch.Saved.insert state0024_0190 verified0024_0190 (
    PriceSearch.Saved.insert state0024_0191 verified0024_0191 (
    PriceSearch.Saved.insert state0024_0192 verified0024_0192 (
    PriceSearch.Saved.insert state0024_0193 verified0024_0193 (
    PriceSearch.Saved.insert state0024_0194 verified0024_0194 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))))))))))

theorem verified0024_0361 : state0024_0361.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0361 state0024_0361 (by kernel_check_true)

def state0024_0362 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,7)],[0,1,2,4,6,7],452984832⟩

private def saved0024_0362 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0339 verified0024_0339 (
    PriceSearch.Saved.insert state0024_0340 verified0024_0340 (
    PriceSearch.Saved.insert state0024_0341 verified0024_0341 (
    PriceSearch.Saved.insert state0024_0342 verified0024_0342 (
    PriceSearch.Saved.insert state0024_0343 verified0024_0343 (
    PriceSearch.Saved.insert state0024_0344 verified0024_0344 (
    PriceSearch.Saved.insert state0024_0345 verified0024_0345 (
    PriceSearch.Saved.insert state0024_0346 verified0024_0346 (
    PriceSearch.Saved.insert state0024_0347 verified0024_0347 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))

theorem verified0024_0362 : state0024_0362.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0362 state0024_0362 (by kernel_check_true)

def state0024_0363 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,8)],[0,1,2,4,6,7],454950912⟩

private def saved0024_0363 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0317 verified0024_0317 (
    PriceSearch.Saved.insert state0024_0318 verified0024_0318 (
    PriceSearch.Saved.insert state0024_0319 verified0024_0319 (
    PriceSearch.Saved.insert state0024_0320 verified0024_0320 (
    PriceSearch.Saved.insert state0024_0321 verified0024_0321 (
    PriceSearch.Saved.insert state0024_0322 verified0024_0322 (
    PriceSearch.Saved.insert state0024_0323 verified0024_0323 (
    PriceSearch.Saved.insert state0024_0324 verified0024_0324 (
    PriceSearch.Saved.insert state0024_0325 verified0024_0325 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))

theorem verified0024_0363 : state0024_0363.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0363 state0024_0363 (by kernel_check_true)

def state0024_0364 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,4)],[0,1,2,4,6,7],405798912⟩

private def saved0024_0364 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0353 verified0024_0353 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0364 : state0024_0364.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0364 state0024_0364 (by kernel_check_true)

def state0024_0365 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,4)],[0,1,2,4,6,7],407764992⟩

private def saved0024_0365 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0348 verified0024_0348 (
    PriceSearch.Saved.insert state0024_0349 verified0024_0349 (
    PriceSearch.Saved.insert state0024_0350 verified0024_0350 (
    PriceSearch.Saved.insert state0024_0351 verified0024_0351 (
    PriceSearch.Saved.insert state0024_0352 verified0024_0352 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))

theorem verified0024_0365 : state0024_0365.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0365 state0024_0365 (by kernel_check_true)

def state0024_0366 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,1)],[0,1,2,4,6,7],443154432⟩

private def saved0024_0366 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0307 verified0024_0307 (
    PriceSearch.Saved.insert state0024_0308 verified0024_0308 (
    PriceSearch.Saved.insert state0024_0309 verified0024_0309 (
    PriceSearch.Saved.insert state0024_0310 verified0024_0310 (
    PriceSearch.Saved.insert state0024_0311 verified0024_0311 (
    PriceSearch.Saved.insert state0024_0312 verified0024_0312 (
    PriceSearch.Saved.insert state0024_0313 verified0024_0313 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))

theorem verified0024_0366 : state0024_0366.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0366 state0024_0366 (by kernel_check_true)

def state0024_0367 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],452984832⟩

private def saved0024_0367 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0328 verified0024_0328 (
    PriceSearch.Saved.insert state0024_0329 verified0024_0329 (
    PriceSearch.Saved.insert state0024_0330 verified0024_0330 (
    PriceSearch.Saved.insert state0024_0331 verified0024_0331 (
    PriceSearch.Saved.insert state0024_0332 verified0024_0332 (
    PriceSearch.Saved.insert state0024_0333 verified0024_0333 (
    PriceSearch.Saved.insert state0024_0334 verified0024_0334 (
    PriceSearch.Saved.insert state0024_0335 verified0024_0335 (
    PriceSearch.Saved.insert state0024_0336 verified0024_0336 (
    PriceSearch.Saved.empty ledger0024 ranks0024)))))))))

theorem verified0024_0367 : state0024_0367.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0367 state0024_0367 (by kernel_check_true)

def state0024_0368 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,8,4)],[0,1,2,4,6,7],401866752⟩

private def saved0024_0368 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0355 verified0024_0355 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0368 : state0024_0368.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0368 state0024_0368 (by kernel_check_true)

def state0024_0369 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,6,4)],[0,1,2,4,6,7],401866752⟩

private def saved0024_0369 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0354 verified0024_0354 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0369 : state0024_0369.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0369 state0024_0369 (by kernel_check_true)

def state0024_0370 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,4)],[0,1,2,4,6,7],395968512⟩

theorem verified0024_0370 : state0024_0370.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0370 (by kernel_check_true)

def state0024_0371 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,3,4)],[0,1,2,4,6,7],394002432⟩

theorem verified0024_0371 : state0024_0371.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0371 (by kernel_check_true)

def state0024_0372 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,1,4)],[0,1,2,4,6,7],388104192⟩

theorem verified0024_0372 : state0024_0372.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0372 (by kernel_check_true)

def state0024_0373 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,4)],[0,1,2,4,6,7],397934592⟩

private def saved0024_0373 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0356 verified0024_0356 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0373 : state0024_0373.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0373 state0024_0373 (by kernel_check_true)

def state0024_0374 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,3)],[0,1,2,4,6,7],358612992⟩

theorem verified0024_0374 : state0024_0374.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0374 (by kernel_check_true)

def state0024_0375 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,1)],[0,1,2,4,6,7],358612992⟩

theorem verified0024_0375 : state0024_0375.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0375 (by kernel_check_true)

def state0024_0376 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,1)],[0,1,2,4,6,7],362545152⟩

theorem verified0024_0376 : state0024_0376.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0376 (by kernel_check_true)

def state0024_0377 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,2,9)],[0,1,2,4,6,7],347799552⟩

theorem verified0024_0377 : state0024_0377.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0377 (by kernel_check_true)

def state0024_0378 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,3)],[0,1,2,4,6,7],355663872⟩

theorem verified0024_0378 : state0024_0378.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0378 (by kernel_check_true)

def state0024_0379 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,9,10)],[0,1,2,4,6,7],347799552⟩

theorem verified0024_0379 : state0024_0379.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0379 (by kernel_check_true)

def state0024_0380 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,5)],[0,1,2,4,6,7],352714752⟩

theorem verified0024_0380 : state0024_0380.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0380 (by kernel_check_true)

def state0024_0381 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,7)],[0,1,2,4,6,7],352714752⟩

theorem verified0024_0381 : state0024_0381.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0381 (by kernel_check_true)

def state0024_0382 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,6,7)],[0,1,2,4,6,7],354680832⟩

theorem verified0024_0382 : state0024_0382.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0382 (by kernel_check_true)

def state0024_0383 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,8)],[0,1,2,4,6,7],351731712⟩

theorem verified0024_0383 : state0024_0383.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0024_0384 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,8)],[0,1,2,4,6,7],350748672⟩

theorem verified0024_0384 : state0024_0384.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0384 (by kernel_check_true)

def state0024_0385 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,6)],[0,1,2,4,6,7],348782592⟩

theorem verified0024_0385 : state0024_0385.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0385 (by kernel_check_true)

def state0024_0386 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,5)],[0,1,2,4,6,7],348782592⟩

theorem verified0024_0386 : state0024_0386.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0386 (by kernel_check_true)

def state0024_0387 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,6)],[0,1,2,4,6,7],348782592⟩

theorem verified0024_0387 : state0024_0387.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0387 (by kernel_check_true)

def state0024_0388 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,2,7)],[0,1,2,4,6,7],348782592⟩

theorem verified0024_0388 : state0024_0388.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0388 (by kernel_check_true)

def state0024_0389 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,6,9)],[0,1,2,4,6,7],346816512⟩

theorem verified0024_0389 : state0024_0389.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0389 (by kernel_check_true)

def state0024_0390 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,8,9)],[0,1,2,4,6,7],343867392⟩

theorem verified0024_0390 : state0024_0390.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0390 (by kernel_check_true)

def state0024_0391 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,6)],[0,1,2,4,6,7],346816512⟩

theorem verified0024_0391 : state0024_0391.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0391 (by kernel_check_true)

def state0024_0392 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,6,3)],[0,1,2,4,6,7],352714752⟩

theorem verified0024_0392 : state0024_0392.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0392 (by kernel_check_true)

def state0024_0393 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,8,3)],[0,1,2,4,6,7],348782592⟩

theorem verified0024_0393 : state0024_0393.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0393 (by kernel_check_true)

def state0024_0394 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,6,8)],[0,1,2,4,6,7],350748672⟩

theorem verified0024_0394 : state0024_0394.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0394 (by kernel_check_true)

def state0024_0395 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,3)],[0,1,2,4,6,7],346816512⟩

theorem verified0024_0395 : state0024_0395.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0395 (by kernel_check_true)

def state0024_0396 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,6,1)],[0,1,2,4,6,7],354680832⟩

theorem verified0024_0396 : state0024_0396.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0396 (by kernel_check_true)

def state0024_0397 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,8,5)],[0,1,2,4,6,7],340918272⟩

theorem verified0024_0397 : state0024_0397.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0397 (by kernel_check_true)

def state0024_0398 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,3)],[0,1,2,4,6,7],348782592⟩

theorem verified0024_0398 : state0024_0398.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0398 (by kernel_check_true)

def state0024_0399 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,8,6)],[0,1,2,4,6,7],344850432⟩

theorem verified0024_0399 : state0024_0399.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0399 (by kernel_check_true)

def state0024_0400 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,5,9)],[0,1,2,4,6,7],342884352⟩

theorem verified0024_0400 : state0024_0400.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0400 (by kernel_check_true)

def state0024_0401 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,7,9)],[0,1,2,4,6,7],342884352⟩

theorem verified0024_0401 : state0024_0401.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0401 (by kernel_check_true)

def state0024_0402 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,1,3)],[0,1,2,4,6,7],340918272⟩

theorem verified0024_0402 : state0024_0402.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0402 (by kernel_check_true)

def state0024_0403 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,1)],[0,1,2,4,6,7],338952192⟩

theorem verified0024_0403 : state0024_0403.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0403 (by kernel_check_true)

def state0024_0404 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,1)],[0,1,2,4,6,7],338952192⟩

theorem verified0024_0404 : state0024_0404.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0404 (by kernel_check_true)

def state0024_0405 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,8,1)],[0,1,2,4,6,7],342884352⟩

theorem verified0024_0405 : state0024_0405.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0405 (by kernel_check_true)

def state0024_0406 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,1,9)],[0,1,2,4,6,7],336986112⟩

theorem verified0024_0406 : state0024_0406.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0406 (by kernel_check_true)

def state0024_0407 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,8,7)],[0,1,2,4,6,7],338952192⟩

theorem verified0024_0407 : state0024_0407.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0407 (by kernel_check_true)

def state0024_0408 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,6)],[0,1,2,4,6,7],329121792⟩

theorem verified0024_0408 : state0024_0408.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0408 (by kernel_check_true)

def state0024_0409 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,8)],[0,1,2,4,6,7],338952192⟩

theorem verified0024_0409 : state0024_0409.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0409 (by kernel_check_true)

def state0024_0410 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,7)],[0,1,2,4,6,7],336986112⟩

theorem verified0024_0410 : state0024_0410.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0410 (by kernel_check_true)

def state0024_0411 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,5)],[0,1,2,4,6,7],336986112⟩

theorem verified0024_0411 : state0024_0411.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0411 (by kernel_check_true)

def state0024_0412 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,8)],[0,1,2,4,6,7],336986112⟩

theorem verified0024_0412 : state0024_0412.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0412 (by kernel_check_true)

def state0024_0413 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,3,5)],[0,1,2,4,6,7],342884352⟩

theorem verified0024_0413 : state0024_0413.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0413 (by kernel_check_true)

def state0024_0414 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,1,6)],[0,1,2,4,6,7],335020032⟩

theorem verified0024_0414 : state0024_0414.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0414 (by kernel_check_true)

def state0024_0415 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(5,9,2)],[0,1,2,4,6,7],347799552⟩

theorem verified0024_0415 : state0024_0415.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0415 (by kernel_check_true)

def state0024_0416 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,3,1)],[0,1,2,4,6,7],346816512⟩

theorem verified0024_0416 : state0024_0416.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0416 (by kernel_check_true)

def state0024_0417 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,5,2)],[0,1,2,4,6,7],338952192⟩

theorem verified0024_0417 : state0024_0417.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0417 (by kernel_check_true)

def state0024_0418 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,7,2)],[0,1,2,4,6,7],338952192⟩

theorem verified0024_0418 : state0024_0418.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0418 (by kernel_check_true)

def state0024_0419 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,1,5)],[0,1,2,4,6,7],327155712⟩

theorem verified0024_0419 : state0024_0419.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0419 (by kernel_check_true)

def state0024_0420 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(5,1,7)],[0,1,2,4,6,7],327155712⟩

theorem verified0024_0420 : state0024_0420.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0420 (by kernel_check_true)

def state0024_0421 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(4,1,3),(1,0,1)],[0,2,5,6,7],624033792⟩

theorem verified0024_0421 : state0024_0421.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0421 (by kernel_check_true)

def state0024_0422 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(4,1,3),(1,0,2)],[0,2,5,6,7],620101632⟩

theorem verified0024_0422 : state0024_0422.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0422 (by kernel_check_true)

def state0024_0423 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,4)],[0,1,2,5,6,7],431357952⟩

theorem verified0024_0423 : state0024_0423.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0423 (by kernel_check_true)

def state0024_0424 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,3)],[0,1,2,5,6,7],431357952⟩

private def saved0024_0424 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0421 verified0024_0421 (
    PriceSearch.Saved.insert state0024_0422 verified0024_0422 (
    PriceSearch.Saved.empty ledger0024 ranks0024))

theorem verified0024_0424 : state0024_0424.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0424 state0024_0424 (by kernel_check_true)

def state0024_0425 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,2)],[0,1,2,5,6,7],417595392⟩

theorem verified0024_0425 : state0024_0425.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0425 (by kernel_check_true)

def state0024_0426 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(4,1,9)],[0,1,2,5,6,7],404815872⟩

theorem verified0024_0426 : state0024_0426.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0426 (by kernel_check_true)

def state0024_0427 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,0)],[0,1,2,5,6,7],392036352⟩

theorem verified0024_0427 : state0024_0427.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0427 (by kernel_check_true)

def state0024_0428 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,7)],[0,1,2,5,6,7],397934592⟩

theorem verified0024_0428 : state0024_0428.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0428 (by kernel_check_true)

def state0024_0429 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,6)],[0,1,2,5,6,7],401866752⟩

theorem verified0024_0429 : state0024_0429.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0429 (by kernel_check_true)

def state0024_0430 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,8)],[0,1,2,5,6,7],395968512⟩

theorem verified0024_0430 : state0024_0430.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0430 (by kernel_check_true)

def state0024_0431 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,1,5)],[0,1,2,5,6,7],395968512⟩

theorem verified0024_0431 : state0024_0431.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0431 (by kernel_check_true)

def state0024_0432 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(4,2,3)],[0,1,2,5,6,7],325189632⟩

theorem verified0024_0432 : state0024_0432.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0432 (by kernel_check_true)

def state0024_0433 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,3)],[0,1,2,5,6,7],399900672⟩

theorem verified0024_0433 : state0024_0433.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0433 (by kernel_check_true)

def state0024_0434 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,2)],[0,1,2,5,6,7],376307712⟩

theorem verified0024_0434 : state0024_0434.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0434 (by kernel_check_true)

def state0024_0435 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,4)],[0,1,2,5,6,7],380239872⟩

theorem verified0024_0435 : state0024_0435.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0435 (by kernel_check_true)

def state0024_0436 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(4,1,9)],[0,1,2,5,6,7],368443392⟩

theorem verified0024_0436 : state0024_0436.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0436 (by kernel_check_true)

def state0024_0437 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,0)],[0,1,2,5,6,7],368443392⟩

theorem verified0024_0437 : state0024_0437.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0437 (by kernel_check_true)

def state0024_0438 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,6)],[0,1,2,5,6,7],366477312⟩

theorem verified0024_0438 : state0024_0438.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0438 (by kernel_check_true)

def state0024_0439 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,7)],[0,1,2,5,6,7],362545152⟩

theorem verified0024_0439 : state0024_0439.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0439 (by kernel_check_true)

def state0024_0440 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(4,1,3),(1,0,2)],[0,2,5,6,7],627965952⟩

theorem verified0024_0440 : state0024_0440.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0440 (by kernel_check_true)

def state0024_0441 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,3)],[0,1,2,5,6,7],427425792⟩

private def saved0024_0441 : PriceSearch.Saved ledger0024 ranks0024 :=
  PriceSearch.Saved.insert state0024_0440 verified0024_0440 (
    PriceSearch.Saved.empty ledger0024 ranks0024)

theorem verified0024_0441 : state0024_0441.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0024_ok saved0024_0441 state0024_0441 (by kernel_check_true)

def state0024_0442 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,2)],[0,1,2,5,6,7],423493632⟩

theorem verified0024_0442 : state0024_0442.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0442 (by kernel_check_true)

def state0024_0443 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(4,1,9)],[0,1,2,5,6,7],398917632⟩

theorem verified0024_0443 : state0024_0443.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0443 (by kernel_check_true)

def state0024_0444 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,4)],[0,1,2,5,6,7],413663232⟩

theorem verified0024_0444 : state0024_0444.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0444 (by kernel_check_true)

def state0024_0445 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,7)],[0,1,2,5,6,7],392036352⟩

theorem verified0024_0445 : state0024_0445.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0445 (by kernel_check_true)

def state0024_0446 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,5)],[0,1,2,5,6,7],390070272⟩

theorem verified0024_0446 : state0024_0446.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0446 (by kernel_check_true)

def state0024_0447 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,8)],[0,1,2,5,6,7],390070272⟩

theorem verified0024_0447 : state0024_0447.Tested ledger0024 ranks0024 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0024 ranks0024 rack0024_ok state0024_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
