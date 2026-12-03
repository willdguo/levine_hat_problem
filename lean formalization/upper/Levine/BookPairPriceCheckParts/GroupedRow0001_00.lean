import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part001
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part001

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack0001 : PriceSearch.ProgramReplay.Rack := ⟨111,#[
  0x24c8007124c8006124c8005124c8000125b8009125b80081263000a1263000412630003126300021295a0007295a0006295a000529b4007629b4007529b4006729b4006529b4005729b4005629d2000929d200082a0e000a2a4a00792a4a00782a4a00692a4a00682a4a00592a4a00582a6800702a6800602a6800502a95007a2a95006a2a95005a2a95004a2a95003a2a95002a2aa400492aa400482aa400392aa400382aa400292aa400282ac200972ac200962ac200952ac200872ac200862ac200852ac200742ac200732ac200722ac200642ac200632ac200622ac200542ac200532ac200522ac200472ac200462ac200452ac200372ac200362ac200352ac200272ac200262ac200252ac200042ac200032ac200022ad1009a2ad1008a2aef00ab2b0d00a92b0d00a82b1c00942b1c00932b1c00922b1c00842b1c00832b1c00822b4900a72b4900a62b4900a52b4900a42b4900a32b4900a22b5800902b5800802b7600432b7600422b7600342b7600322b7600242b7600232bd000a02bd000402bd000302bd000202cfc00982cfc00892efa00172efa00162efa00152f7200192f7200182fae001a30080010306200143062001330620012,
  0x198800201e3800101e7400701eec00601eec00501fdc00901fdc00802018004020180030209000a027f200272810002928100028282e0026282e0025282e0024282e0023283d002a288800212c0c00172c4800162c4800152cc000762cc000752cc000192cc000182cfc00712cfc00672cfc00572d1a001a2d1a00142d1a00132d5600742d5600732d5600652d5600562d7400692d7400682d7400612d7400592d7400582d7400512d92007a2d9200792d9200782d9200632d9200542db0006a2db0005a2dce00642dce00532ddd004a2ddd003a2dec009a2dec00982dec00962dec00952dec008a2dec00892dec00862dec00852dec00492dec00482dec00472dec00452dec00392dec00382dec00372dec00362e0a00942e0a00932e0a00842e0a00832e1900ab2e2800462e2800352e4600a92e4600a82e4600972e4600872e4600432e4600342e5500a42e5500a32e6400912e6400812e8200a62e8200a52ea000a72ea000412ea000312f1800a132420012329c00723314006233140052336e0092336e0082336e0042336e003233f500a23a9400073ad000063ad000053b4800093b4800083b4800013ba2000a3ba200043ba2000340520002,
  0x198800211e3800011e7400711eec00611eec00511fdc00911fdc00812018004120180031209000a127f200272810002928100028282e0026282e0025282e0024282e0023283d002a288800202c0c00072c4800062c4800052cc000762cc000752cc000092cc000082cfc00702cfc00672cfc00572d1a000a2d1a00042d1a00032d5600742d5600732d7400692d7400682d7400602d7400592d7400582d7400502d92007a2d9200632d9200542db0006a2db0005a2dce00792dce00782dce00652dce00642dce00562dce00532ddd004a2ddd003a2dec009a2dec00982dec00962dec00952dec008a2dec00892dec00862dec00852dec00492dec00482dec00472dec00452dec00392dec00382dec00372dec00362e0a00942e0a00932e0a00842e0a00832e1900ab2e2800462e2800352e4600a92e4600a82e5500a42e5500a32e6400902e6400802e8200a62e8200a52e8200972e8200872ea000a72ea000402ea000302ebe00432ebe00342f1800a032420002329c00723314006233140052336e0092336e0082336e0042336e003233f500a23a9400173ad000163ad000153b4800193b4800183b4800103ba2001a3ba200143ba2001340520012,
  0x13e800101c5800701c5800601c5800501d4800901d4800801dc000a01dc000401dc000301dc0002020ea001720ea001620ea00152162001921620018219e001a2252001422520013225200122a2c00762a2c00752a2c00672a2c00652a2c00572a2c00562ac200792ac200782ac200692ac200682ac200592ac200582b0d007a2b0d006a2b0d005a2b0d004a2b0d003a2b0d002a2b1c00492b1c00482b1c00392b1c00382b1c00292b1c00282b3a00972b3a00962b3a00952b3a00872b3a00862b3a00852b3a00742b3a00732b3a00722b3a00642b3a00632b3a00622b3a00542b3a00532b3a00522b3a00472b3a00462b3a00452b3a00372b3a00362b3a00352b3a00272b3a00262b3a00252b49009a2b49008a2b6700ab2b8500a92b8500a82b9400942b9400932b9400922b9400842b9400832b9400822bc100a72bc100a62bc100a52bc100a42bc100a32bc100a22bee00432bee00422bee00342bee00322bee00242bee00232d7400982d74008933c8007133c8006133c8005134b8009134b80081353000a1353000413530003135300021385a0007385a0006385a000538d2000938d20008390e000a39c2000439c2000339c2000242c80001,
  0x198800311e3800011e7400611eec00711eec00511fdc00911fdc00812018004120180021209000a127f200362810003928100038282e0037282e0035282e0034282e0032283d003a288800302c0c00062c4800072c4800052cc000672cc000652cc000092cc000082cfc00762cfc00602cfc00562d1a000a2d1a00042d1a00022d5600642d5600622d7400792d7400782d7400702d7400592d7400582d7400502d9200722d92006a2d9200542db0007a2db0005a2dce00752dce00742dce00692dce00682dce00572dce00522ddd004a2ddd002a2dec009a2dec00982dec00972dec00952dec008a2dec00892dec00872dec00852dec00492dec00482dec00462dec00452dec00292dec00282dec00272dec00262e0a00942e0a00922e0a00842e0a00822e1900ab2e2800472e2800252e4600a92e4600a82e5500a42e5500a22e6400902e6400802e8200a72e8200a52e8200962e8200862ea000a62ea000402ea000202ebe00422ebe00242f1800a032420003329c00633314007333140053336e0093336e0083336e0043336e002333f500a33a9400163ad000173ad000153b4800193b4800183b4800103ba2001a3ba200143ba2001240520013,
  0x198800401e3800101e7400501eec00701eec00601fdc00901fdc00802018003020180020209000a027f200452810004928100048282e0047282e0046282e0043282e0042283d004a288800412c0c00152c4800172c4800162cc000572cc000562cc000192cc000182cfc00752cfc00652cfc00512d1a001a2d1a00132d1a00122d5600762d5600672d5600532d5600522d7400792d7400782d7400712d7400692d7400682d7400612d9200722d9200632d92005a2d9200592d9200582db0007a2db0006a2dce00732dce00622ddd003a2ddd002a2dec009a2dec00982dec00972dec00962dec008a2dec00892dec00872dec00862dec00392dec00382dec00362dec00352dec00292dec00282dec00272dec00252e0a00932e0a00922e0a00832e0a00822e1900ab2e2800372e2800262e4600a92e4600a82e4600952e4600852e4600322e4600232e5500a32e5500a22e6400912e6400812e8200a72e8200a62ea000a52ea000312ea000212f1800a132420014329c00543314007433140064336e0094336e0084336e0034336e002433f500a43a9400053ad000073ad000063b4800093b4800083b4800013ba2000a3ba200033ba2000240520004,
  0x198800411e3800011e7400511eec00711eec00611fdc00911fdc00812018003120180021209000a127f200452810004928100048282e0047282e0046282e0043282e0042283d004a288800402c0c00052c4800072c4800062cc000572cc000562cc000092cc000082cfc00752cfc00652cfc00502d1a000a2d1a00032d1a00022d5600532d5600522d7400792d7400782d7400702d7400692d7400682d7400602d9200722d9200632d92005a2db0007a2db0006a2dce00762dce00732dce00672dce00622dce00592dce00582ddd003a2ddd002a2dec009a2dec00982dec00972dec00962dec008a2dec00892dec00872dec00862dec00392dec00382dec00362dec00352dec00292dec00282dec00272dec00252e0a00932e0a00922e0a00832e0a00822e1900ab2e2800372e2800262e4600a92e4600a82e5500a32e5500a22e6400902e6400802e8200a72e8200a62e8200952e8200852ea000a52ea000302ea000202ebe00322ebe00232f1800a032420004329c00543314007433140064336e0094336e0084336e0034336e002433f500a43a9400153ad000173ad000163b4800193b4800183b4800103ba2001a3ba200133ba2001240520014,
  0x198800301e3800101e7400601eec00701eec00501fdc00901fdc00802018004020180020209000a027f200362810003928100038282e0037282e0035282e0034282e0032283d003a288800312c0c00162c4800172c4800152cc000672cc000652cc000192cc000182cfc00762cfc00612cfc00562d1a001a2d1a00142d1a00122d5600752d5600642d5600622d5600572d7400792d7400782d7400712d7400592d7400582d7400512d9200722d92006a2d9200692d9200682d9200542db0007a2db0005a2dce00742dce00522ddd004a2ddd002a2dec009a2dec00982dec00972dec00952dec008a2dec00892dec00872dec00852dec00492dec00482dec00462dec00452dec00292dec00282dec00272dec00262e0a00942e0a00922e0a00842e0a00822e1900ab2e2800472e2800252e4600a92e4600a82e4600962e4600862e4600422e4600242e5500a42e5500a22e6400912e6400812e8200a72e8200a52ea000a62ea000412ea000212f1800a132420013329c00633314007333140053336e0093336e0083336e0043336e002333f500a33a9400063ad000073ad000053b4800093b4800083b4800013ba2000a3ba200043ba2000240520003]⟩

theorem rack0001_ok : rack0001.valid ledger0001 ranks0001=true := by kernel_check_true

def state0001_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,10)],[0],1557921792⟩

theorem verified0001_0000 : state0001_0000.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0000 (by kernel_check_true)

def state0001_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1601175552⟩

theorem verified0001_0001 : state0001_0001.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0001 (by kernel_check_true)

def state0001_0002 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,2)],[0],1541210112⟩

theorem verified0001_0002 : state0001_0002.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0002 (by kernel_check_true)

def state0001_0003 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,4)],[0],1541210112⟩

theorem verified0001_0003 : state0001_0003.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0003 (by kernel_check_true)

def state0001_0004 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,1)],[0],1535311872⟩

theorem verified0001_0004 : state0001_0004.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0004 (by kernel_check_true)

def state0001_0005 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0],1555955712⟩

theorem verified0001_0005 : state0001_0005.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0005 (by kernel_check_true)

def state0001_0006 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0],1555955712⟩

theorem verified0001_0006 : state0001_0006.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0006 (by kernel_check_true)

def state0001_0007 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0],1554972672⟩

theorem verified0001_0007 : state0001_0007.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0007 (by kernel_check_true)

def state0001_0008 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0],1554972672⟩

theorem verified0001_0008 : state0001_0008.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0008 (by kernel_check_true)

def state0001_0009 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0],1553006592⟩

theorem verified0001_0009 : state0001_0009.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0009 (by kernel_check_true)

def state0001_0010 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,10)],[0,7],1345093632⟩

theorem verified0001_0010 : state0001_0010.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0010 (by kernel_check_true)

def state0001_0011 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1409482752⟩

private def saved0001_0011 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0000 verified0001_0000 (
    PriceSearch.Saved.insert state0001_0001 verified0001_0001 (
    PriceSearch.Saved.insert state0001_0002 verified0001_0002 (
    PriceSearch.Saved.insert state0001_0003 verified0001_0003 (
    PriceSearch.Saved.insert state0001_0004 verified0001_0004 (
    PriceSearch.Saved.insert state0001_0005 verified0001_0005 (
    PriceSearch.Saved.insert state0001_0006 verified0001_0006 (
    PriceSearch.Saved.insert state0001_0007 verified0001_0007 (
    PriceSearch.Saved.insert state0001_0008 verified0001_0008 (
    PriceSearch.Saved.insert state0001_0009 verified0001_0009 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_0011 : state0001_0011.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0011 state0001_0011 (by kernel_check_true)

def state0001_0012 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,8)],[0,7],1342636032⟩

theorem verified0001_0012 : state0001_0012.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0012 (by kernel_check_true)

def state0001_0013 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9)],[0,7],1342636032⟩

theorem verified0001_0013 : state0001_0013.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0013 (by kernel_check_true)

def state0001_0014 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6)],[0,7],1341652992⟩

theorem verified0001_0014 : state0001_0014.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0014 (by kernel_check_true)

def state0001_0015 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7)],[0,7],1341652992⟩

theorem verified0001_0015 : state0001_0015.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0015 (by kernel_check_true)

def state0001_0016 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0,7],1339686912⟩

theorem verified0001_0016 : state0001_0016.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0016 (by kernel_check_true)

def state0001_0017 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,3)],[0,7],1334771712⟩

theorem verified0001_0017 : state0001_0017.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0017 (by kernel_check_true)

def state0001_0018 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,2)],[0,7],1321992192⟩

theorem verified0001_0018 : state0001_0018.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0018 (by kernel_check_true)

def state0001_0019 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,0)],[0,7],1316093952⟩

theorem verified0001_0019 : state0001_0019.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0019 (by kernel_check_true)

def state0001_0020 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,10,4)],[0,7],1308229632⟩

theorem verified0001_0020 : state0001_0020.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0020 (by kernel_check_true)

def state0001_0021 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,2,4)],[0,7],1312161792⟩

theorem verified0001_0021 : state0001_0021.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0021 (by kernel_check_true)

def state0001_0022 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,3,4)],[0,7],1308229632⟩

theorem verified0001_0022 : state0001_0022.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0022 (by kernel_check_true)

def state0001_0023 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(7,0,3),(6,1,4)],[0],1541210112⟩

theorem verified0001_0023 : state0001_0023.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0023 (by kernel_check_true)

def state0001_0024 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(7,0,3)],[0,6],1359347712⟩

private def saved0001_0024 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0023 verified0001_0023 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0024 : state0001_0024.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0024 state0001_0024 (by kernel_check_true)

def state0001_0025 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,3),(6,1,4)],[0],1541210112⟩

theorem verified0001_0025 : state0001_0025.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0025 (by kernel_check_true)

def state0001_0026 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,3)],[0,6],1359347712⟩

private def saved0001_0026 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0025 verified0001_0025 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0026 : state0001_0026.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0026 state0001_0026 (by kernel_check_true)

def state0001_0027 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,10)],[0,6],1286602752⟩

theorem verified0001_0027 : state0001_0027.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0027 (by kernel_check_true)

def state0001_0028 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,4)],[0,7],1345093632⟩

theorem verified0001_0028 : state0001_0028.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0028 (by kernel_check_true)

def state0001_0029 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,10)],[0,7],1326415872⟩

theorem verified0001_0029 : state0001_0029.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0029 (by kernel_check_true)

def state0001_0030 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,11)],[0,7],1303560192⟩

theorem verified0001_0030 : state0001_0030.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0030 (by kernel_check_true)

def state0001_0031 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,8)],[0,7],1301348352⟩

theorem verified0001_0031 : state0001_0031.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0031 (by kernel_check_true)

def state0001_0032 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,9)],[0,7],1301348352⟩

theorem verified0001_0032 : state0001_0032.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0032 (by kernel_check_true)

def state0001_0033 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,6)],[0,7],1299382272⟩

theorem verified0001_0033 : state0001_0033.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0033 (by kernel_check_true)

def state0001_0034 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,7)],[0,7],1299382272⟩

theorem verified0001_0034 : state0001_0034.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0034 (by kernel_check_true)

def state0001_0035 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,5)],[0,7],1299382272⟩

theorem verified0001_0035 : state0001_0035.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0035 (by kernel_check_true)

def state0001_0036 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(7,0,3),(6,1,4)],[0],1535311872⟩

theorem verified0001_0036 : state0001_0036.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0036 (by kernel_check_true)

def state0001_0037 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(7,0,3)],[0,6],1369178112⟩

private def saved0001_0037 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0036 verified0001_0036 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0037 : state0001_0037.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0037 state0001_0037 (by kernel_check_true)

def state0001_0038 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(7,0,2)],[0,6],1315110912⟩

theorem verified0001_0038 : state0001_0038.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0038 (by kernel_check_true)

def state0001_0039 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,10)],[0],1526464512⟩

theorem verified0001_0039 : state0001_0039.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0039 (by kernel_check_true)

def state0001_0040 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,4)],[0],1555955712⟩

theorem verified0001_0040 : state0001_0040.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0040 (by kernel_check_true)

def state0001_0041 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,8)],[0],1538260992⟩

theorem verified0001_0041 : state0001_0041.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0041 (by kernel_check_true)

def state0001_0042 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,6)],[0],1522532352⟩

theorem verified0001_0042 : state0001_0042.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0042 (by kernel_check_true)

def state0001_0043 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,7)],[0],1522532352⟩

theorem verified0001_0043 : state0001_0043.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0043 (by kernel_check_true)

def state0001_0044 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3)],[0,6],1377042432⟩

private def saved0001_0044 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0039 verified0001_0039 (
    PriceSearch.Saved.insert state0001_0040 verified0001_0040 (
    PriceSearch.Saved.insert state0001_0041 verified0001_0041 (
    PriceSearch.Saved.insert state0001_0042 verified0001_0042 (
    PriceSearch.Saved.insert state0001_0043 verified0001_0043 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0044 : state0001_0044.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0044 state0001_0044 (by kernel_check_true)

def state0001_0045 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,10)],[0,6],1298890752⟩

theorem verified0001_0045 : state0001_0045.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0045 (by kernel_check_true)

def state0001_0046 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,9)],[0,6],1295450112⟩

theorem verified0001_0046 : state0001_0046.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0046 (by kernel_check_true)

def state0001_0047 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,5)],[0,6],1295450112⟩

theorem verified0001_0047 : state0001_0047.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0047 (by kernel_check_true)

def state0001_0048 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,6)],[0,6],1296433152⟩

theorem verified0001_0048 : state0001_0048.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0048 (by kernel_check_true)

def state0001_0049 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,10)],[0],1526464512⟩

theorem verified0001_0049 : state0001_0049.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0049 (by kernel_check_true)

def state0001_0050 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,4)],[0],1555955712⟩

theorem verified0001_0050 : state0001_0050.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0050 (by kernel_check_true)

def state0001_0051 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,9)],[0],1538260992⟩

theorem verified0001_0051 : state0001_0051.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0051 (by kernel_check_true)

def state0001_0052 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,6)],[0],1522532352⟩

theorem verified0001_0052 : state0001_0052.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0052 (by kernel_check_true)

def state0001_0053 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,7)],[0],1522532352⟩

theorem verified0001_0053 : state0001_0053.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0053 (by kernel_check_true)

def state0001_0054 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3)],[0,6],1377042432⟩

private def saved0001_0054 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0049 verified0001_0049 (
    PriceSearch.Saved.insert state0001_0050 verified0001_0050 (
    PriceSearch.Saved.insert state0001_0051 verified0001_0051 (
    PriceSearch.Saved.insert state0001_0052 verified0001_0052 (
    PriceSearch.Saved.insert state0001_0053 verified0001_0053 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0054 : state0001_0054.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0054 state0001_0054 (by kernel_check_true)

def state0001_0055 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,10)],[0,6],1298890752⟩

theorem verified0001_0055 : state0001_0055.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0055 (by kernel_check_true)

def state0001_0056 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,8)],[0,6],1295450112⟩

theorem verified0001_0056 : state0001_0056.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0056 (by kernel_check_true)

def state0001_0057 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,5)],[0,6],1295450112⟩

theorem verified0001_0057 : state0001_0057.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0057 (by kernel_check_true)

def state0001_0058 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,6)],[0,6],1296433152⟩

theorem verified0001_0058 : state0001_0058.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0058 (by kernel_check_true)

def state0001_0059 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,10)],[0],1524498432⟩

theorem verified0001_0059 : state0001_0059.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0059 (by kernel_check_true)

def state0001_0060 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,4)],[0],1554972672⟩

theorem verified0001_0060 : state0001_0060.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0060 (by kernel_check_true)

def state0001_0061 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,6)],[0],1534328832⟩

theorem verified0001_0061 : state0001_0061.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0061 (by kernel_check_true)

def state0001_0062 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,8)],[0],1522532352⟩

theorem verified0001_0062 : state0001_0062.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0062 (by kernel_check_true)

def state0001_0063 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,9)],[0],1522532352⟩

theorem verified0001_0063 : state0001_0063.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0064 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3)],[0,6],1375076352⟩

private def saved0001_0064 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0059 verified0001_0059 (
    PriceSearch.Saved.insert state0001_0060 verified0001_0060 (
    PriceSearch.Saved.insert state0001_0061 verified0001_0061 (
    PriceSearch.Saved.insert state0001_0062 verified0001_0062 (
    PriceSearch.Saved.insert state0001_0063 verified0001_0063 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0064 : state0001_0064.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0064 state0001_0064 (by kernel_check_true)

def state0001_0065 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,10)],[0,6],1297907712⟩

theorem verified0001_0065 : state0001_0065.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0065 (by kernel_check_true)

def state0001_0066 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,8)],[0,6],1298399232⟩

theorem verified0001_0066 : state0001_0066.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0066 (by kernel_check_true)

def state0001_0067 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,9)],[0,6],1298399232⟩

theorem verified0001_0067 : state0001_0067.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0067 (by kernel_check_true)

def state0001_0068 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,7)],[0,6],1294467072⟩

theorem verified0001_0068 : state0001_0068.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0068 (by kernel_check_true)

def state0001_0069 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,10)],[0],1524498432⟩

theorem verified0001_0069 : state0001_0069.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0069 (by kernel_check_true)

def state0001_0070 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,4)],[0],1554972672⟩

theorem verified0001_0070 : state0001_0070.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0070 (by kernel_check_true)

def state0001_0071 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,7)],[0],1534328832⟩

theorem verified0001_0071 : state0001_0071.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0071 (by kernel_check_true)

def state0001_0072 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,8)],[0],1522532352⟩

theorem verified0001_0072 : state0001_0072.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0072 (by kernel_check_true)

def state0001_0073 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,9)],[0],1522532352⟩

theorem verified0001_0073 : state0001_0073.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0073 (by kernel_check_true)

def state0001_0074 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3)],[0,6],1375076352⟩

private def saved0001_0074 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0069 verified0001_0069 (
    PriceSearch.Saved.insert state0001_0070 verified0001_0070 (
    PriceSearch.Saved.insert state0001_0071 verified0001_0071 (
    PriceSearch.Saved.insert state0001_0072 verified0001_0072 (
    PriceSearch.Saved.insert state0001_0073 verified0001_0073 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0074 : state0001_0074.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0074 state0001_0074 (by kernel_check_true)

def state0001_0075 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,10)],[0,6],1296924672⟩

theorem verified0001_0075 : state0001_0075.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0075 (by kernel_check_true)

def state0001_0076 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,5)],[0,6],1295450112⟩

theorem verified0001_0076 : state0001_0076.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0076 (by kernel_check_true)

def state0001_0077 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,8)],[0,6],1294467072⟩

theorem verified0001_0077 : state0001_0077.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0077 (by kernel_check_true)

def state0001_0078 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,9)],[0,6],1294467072⟩

theorem verified0001_0078 : state0001_0078.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0078 (by kernel_check_true)

def state0001_0079 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,10)],[0],1524498432⟩

theorem verified0001_0079 : state0001_0079.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0079 (by kernel_check_true)

def state0001_0080 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,4)],[0],1553006592⟩

theorem verified0001_0080 : state0001_0080.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0080 (by kernel_check_true)

def state0001_0081 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,5)],[0],1534328832⟩

theorem verified0001_0081 : state0001_0081.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0081 (by kernel_check_true)

def state0001_0082 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,8)],[0],1522532352⟩

theorem verified0001_0082 : state0001_0082.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0082 (by kernel_check_true)

def state0001_0083 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,9)],[0],1522532352⟩

theorem verified0001_0083 : state0001_0083.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0083 (by kernel_check_true)

def state0001_0084 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3)],[0,6],1373110272⟩

private def saved0001_0084 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0079 verified0001_0079 (
    PriceSearch.Saved.insert state0001_0080 verified0001_0080 (
    PriceSearch.Saved.insert state0001_0081 verified0001_0081 (
    PriceSearch.Saved.insert state0001_0082 verified0001_0082 (
    PriceSearch.Saved.insert state0001_0083 verified0001_0083 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0084 : state0001_0084.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0084 state0001_0084 (by kernel_check_true)

def state0001_0085 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,10)],[0,6],1295941632⟩

theorem verified0001_0085 : state0001_0085.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0085 (by kernel_check_true)

def state0001_0086 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,8)],[0,6],1293484032⟩

theorem verified0001_0086 : state0001_0086.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0086 (by kernel_check_true)

def state0001_0087 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,9)],[0,6],1293484032⟩

theorem verified0001_0087 : state0001_0087.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0087 (by kernel_check_true)

def state0001_0088 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1143078912⟩

private def saved0001_0088 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0084 verified0001_0084 (
    PriceSearch.Saved.insert state0001_0085 verified0001_0085 (
    PriceSearch.Saved.insert state0001_0086 verified0001_0086 (
    PriceSearch.Saved.insert state0001_0087 verified0001_0087 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0088 : state0001_0088.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0088 state0001_0088 (by kernel_check_true)

def state0001_0089 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1144061952⟩

private def saved0001_0089 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0037 verified0001_0037 (
    PriceSearch.Saved.insert state0001_0038 verified0001_0038 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0089 : state0001_0089.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0089 state0001_0089 (by kernel_check_true)

def state0001_0090 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1147011072⟩

private def saved0001_0090 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0044 verified0001_0044 (
    PriceSearch.Saved.insert state0001_0045 verified0001_0045 (
    PriceSearch.Saved.insert state0001_0046 verified0001_0046 (
    PriceSearch.Saved.insert state0001_0047 verified0001_0047 (
    PriceSearch.Saved.insert state0001_0048 verified0001_0048 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0090 : state0001_0090.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0090 state0001_0090 (by kernel_check_true)

def state0001_0091 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1147011072⟩

private def saved0001_0091 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0054 verified0001_0054 (
    PriceSearch.Saved.insert state0001_0055 verified0001_0055 (
    PriceSearch.Saved.insert state0001_0056 verified0001_0056 (
    PriceSearch.Saved.insert state0001_0057 verified0001_0057 (
    PriceSearch.Saved.insert state0001_0058 verified0001_0058 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0091 : state0001_0091.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0091 state0001_0091 (by kernel_check_true)

def state0001_0092 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1137180672⟩

private def saved0001_0092 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0026 verified0001_0026 (
    PriceSearch.Saved.insert state0001_0027 verified0001_0027 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0092 : state0001_0092.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0092 state0001_0092 (by kernel_check_true)

def state0001_0093 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1145044992⟩

private def saved0001_0093 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0074 verified0001_0074 (
    PriceSearch.Saved.insert state0001_0075 verified0001_0075 (
    PriceSearch.Saved.insert state0001_0076 verified0001_0076 (
    PriceSearch.Saved.insert state0001_0077 verified0001_0077 (
    PriceSearch.Saved.insert state0001_0078 verified0001_0078 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0093 : state0001_0093.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0093 state0001_0093 (by kernel_check_true)

def state0001_0094 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1145044992⟩

private def saved0001_0094 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0064 verified0001_0064 (
    PriceSearch.Saved.insert state0001_0065 verified0001_0065 (
    PriceSearch.Saved.insert state0001_0066 verified0001_0066 (
    PriceSearch.Saved.insert state0001_0067 verified0001_0067 (
    PriceSearch.Saved.insert state0001_0068 verified0001_0068 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0094 : state0001_0094.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0094 state0001_0094 (by kernel_check_true)

def state0001_0095 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1190264832⟩

private def saved0001_0095 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0010 verified0001_0010 (
    PriceSearch.Saved.insert state0001_0011 verified0001_0011 (
    PriceSearch.Saved.insert state0001_0012 verified0001_0012 (
    PriceSearch.Saved.insert state0001_0013 verified0001_0013 (
    PriceSearch.Saved.insert state0001_0014 verified0001_0014 (
    PriceSearch.Saved.insert state0001_0015 verified0001_0015 (
    PriceSearch.Saved.insert state0001_0016 verified0001_0016 (
    PriceSearch.Saved.insert state0001_0017 verified0001_0017 (
    PriceSearch.Saved.insert state0001_0018 verified0001_0018 (
    PriceSearch.Saved.insert state0001_0019 verified0001_0019 (
    PriceSearch.Saved.insert state0001_0020 verified0001_0020 (
    PriceSearch.Saved.insert state0001_0021 verified0001_0021 (
    PriceSearch.Saved.insert state0001_0022 verified0001_0022 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))

theorem verified0001_0095 : state0001_0095.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0095 state0001_0095 (by kernel_check_true)

def state0001_0096 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1149468672⟩

private def saved0001_0096 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0028 verified0001_0028 (
    PriceSearch.Saved.insert state0001_0029 verified0001_0029 (
    PriceSearch.Saved.insert state0001_0030 verified0001_0030 (
    PriceSearch.Saved.insert state0001_0031 verified0001_0031 (
    PriceSearch.Saved.insert state0001_0032 verified0001_0032 (
    PriceSearch.Saved.insert state0001_0033 verified0001_0033 (
    PriceSearch.Saved.insert state0001_0034 verified0001_0034 (
    PriceSearch.Saved.insert state0001_0035 verified0001_0035 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0096 : state0001_0096.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0096 state0001_0096 (by kernel_check_true)

def state0001_0097 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1122435072⟩

private def saved0001_0097 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0024 verified0001_0024 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0097 : state0001_0097.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0097 state0001_0097 (by kernel_check_true)

def state0001_0098 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,4)],[0,6,7],1092943872⟩

theorem verified0001_0098 : state0001_0098.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0098 (by kernel_check_true)

def state0001_0099 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4)],[0,6,7],1106706432⟩

theorem verified0001_0099 : state0001_0099.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0099 (by kernel_check_true)

def state0001_0100 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,4)],[0,6,7],1089994752⟩

theorem verified0001_0100 : state0001_0100.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0100 (by kernel_check_true)

def state0001_0101 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,4)],[0,6,7],1086062592⟩

theorem verified0001_0101 : state0001_0101.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0101 (by kernel_check_true)

def state0001_0102 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)],[0,6,7],1086062592⟩

theorem verified0001_0102 : state0001_0102.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0102 (by kernel_check_true)

def state0001_0103 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,4)],[0,6,7],1084096512⟩

theorem verified0001_0103 : state0001_0103.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0103 (by kernel_check_true)

def state0001_0104 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,4)],[0,6,7],1084096512⟩

theorem verified0001_0104 : state0001_0104.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0104 (by kernel_check_true)

def state0001_0105 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,4)],[0,6,7],1064435712⟩

theorem verified0001_0105 : state0001_0105.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0105 (by kernel_check_true)

def state0001_0106 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,4)],[0,6,7],1080164352⟩

theorem verified0001_0106 : state0001_0106.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0106 (by kernel_check_true)

def state0001_0107 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,3)],[0,6,7],1025114112⟩

theorem verified0001_0107 : state0001_0107.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0107 (by kernel_check_true)

def state0001_0108 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,2)],[0,6,7],1027080192⟩

theorem verified0001_0108 : state0001_0108.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0108 (by kernel_check_true)

def state0001_0109 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,10)],[0,6,7],1023639552⟩

theorem verified0001_0109 : state0001_0109.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0109 (by kernel_check_true)

def state0001_0110 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,3)],[0,6,7],1023148032⟩

theorem verified0001_0110 : state0001_0110.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0110 (by kernel_check_true)

def state0001_0111 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,3)],[0,6,7],1023148032⟩

theorem verified0001_0111 : state0001_0111.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0111 (by kernel_check_true)

def state0001_0112 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,8)],[0,6,7],1021181952⟩

theorem verified0001_0112 : state0001_0112.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0112 (by kernel_check_true)

def state0001_0113 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,9)],[0,6,7],1021181952⟩

theorem verified0001_0113 : state0001_0113.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0113 (by kernel_check_true)

def state0001_0114 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,3)],[0,6,7],1021181952⟩

theorem verified0001_0114 : state0001_0114.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0114 (by kernel_check_true)

def state0001_0115 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,2)],[0,6,7],1015775232⟩

theorem verified0001_0115 : state0001_0115.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0115 (by kernel_check_true)

def state0001_0116 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,11)],[0,6,7],1033224192⟩

theorem verified0001_0116 : state0001_0116.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0116 (by kernel_check_true)

def state0001_0117 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,1)],[0,6,7],1042808832⟩

theorem verified0001_0117 : state0001_0117.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0117 (by kernel_check_true)

def state0001_0118 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,5)],[0,6,7],1035927552⟩

theorem verified0001_0118 : state0001_0118.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0118 (by kernel_check_true)

def state0001_0119 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,6)],[0,6,7],1034944512⟩

theorem verified0001_0119 : state0001_0119.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0119 (by kernel_check_true)

def state0001_0120 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,7)],[0,6,7],1034944512⟩

theorem verified0001_0120 : state0001_0120.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0120 (by kernel_check_true)

def state0001_0121 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,8)],[0,6,7],1033961472⟩

theorem verified0001_0121 : state0001_0121.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0121 (by kernel_check_true)

def state0001_0122 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,9)],[0,6,7],1033961472⟩

theorem verified0001_0122 : state0001_0122.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0122 (by kernel_check_true)

def state0001_0123 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,10)],[0,6,7],1032486912⟩

theorem verified0001_0123 : state0001_0123.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0123 (by kernel_check_true)

def state0001_0124 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,10)],[0,6,7],1032486912⟩

theorem verified0001_0124 : state0001_0124.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0124 (by kernel_check_true)

def state0001_0125 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,10)],[0,6,7],1050673152⟩

theorem verified0001_0125 : state0001_0125.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0125 (by kernel_check_true)

def state0001_0126 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,10)],[0,6,7],1041334272⟩

theorem verified0001_0126 : state0001_0126.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0126 (by kernel_check_true)

def state0001_0127 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,10)],[0,6,7],1031503872⟩

theorem verified0001_0127 : state0001_0127.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0128 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,10)],[0,6,7],1031503872⟩

theorem verified0001_0128 : state0001_0128.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0128 (by kernel_check_true)

def state0001_0129 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,10)],[0,6,7],1030520832⟩

theorem verified0001_0129 : state0001_0129.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0129 (by kernel_check_true)

def state0001_0130 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,1)],[0,6,7],1050673152⟩

theorem verified0001_0130 : state0001_0130.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0130 (by kernel_check_true)

def state0001_0131 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,1)],[0,6,7],1034944512⟩

theorem verified0001_0131 : state0001_0131.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0131 (by kernel_check_true)

def state0001_0132 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,1)],[0,6,7],1038876672⟩

theorem verified0001_0132 : state0001_0132.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0132 (by kernel_check_true)

def state0001_0133 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,1)],[0,6,7],1038876672⟩

theorem verified0001_0133 : state0001_0133.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0133 (by kernel_check_true)

def state0001_0134 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,3)],[0,6,7],1045757952⟩

theorem verified0001_0134 : state0001_0134.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0134 (by kernel_check_true)

def state0001_0135 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,5)],[0,6,7],1035927552⟩

theorem verified0001_0135 : state0001_0135.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0135 (by kernel_check_true)

def state0001_0136 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,5)],[0,6,7],1035927552⟩

theorem verified0001_0136 : state0001_0136.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0136 (by kernel_check_true)

def state0001_0137 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,6)],[0,6,7],1049690112⟩

theorem verified0001_0137 : state0001_0137.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0137 (by kernel_check_true)

def state0001_0138 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,7)],[0,6,7],1040842752⟩

theorem verified0001_0138 : state0001_0138.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0138 (by kernel_check_true)

def state0001_0139 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,5)],[0,6,7],1047724032⟩

theorem verified0001_0139 : state0001_0139.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0139 (by kernel_check_true)

def state0001_0140 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,7)],[0,6,7],1047724032⟩

theorem verified0001_0140 : state0001_0140.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0140 (by kernel_check_true)

def state0001_0141 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,8)],[0,6,7],1049690112⟩

theorem verified0001_0141 : state0001_0141.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0141 (by kernel_check_true)

def state0001_0142 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,9)],[0,6,7],1049690112⟩

theorem verified0001_0142 : state0001_0142.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0142 (by kernel_check_true)

def state0001_0143 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,5)],[0,6,7],1038876672⟩

theorem verified0001_0143 : state0001_0143.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0143 (by kernel_check_true)

def state0001_0144 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,6)],[0,6,7],1038876672⟩

theorem verified0001_0144 : state0001_0144.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0144 (by kernel_check_true)

def state0001_0145 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,8)],[0,6,7],1040842752⟩

theorem verified0001_0145 : state0001_0145.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0145 (by kernel_check_true)

def state0001_0146 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,9)],[0,6,7],1040842752⟩

theorem verified0001_0146 : state0001_0146.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0146 (by kernel_check_true)

def state0001_0147 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,6)],[0,6,7],1035927552⟩

theorem verified0001_0147 : state0001_0147.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0147 (by kernel_check_true)

def state0001_0148 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,7)],[0,6,7],1032978432⟩

theorem verified0001_0148 : state0001_0148.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0148 (by kernel_check_true)

def state0001_0149 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,9)],[0,6,7],1030029312⟩

theorem verified0001_0149 : state0001_0149.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0149 (by kernel_check_true)

def state0001_0150 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,6)],[0,6,7],1035927552⟩

theorem verified0001_0150 : state0001_0150.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0150 (by kernel_check_true)

def state0001_0151 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,7)],[0,6,7],1032978432⟩

theorem verified0001_0151 : state0001_0151.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0151 (by kernel_check_true)

def state0001_0152 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,8)],[0,6,7],1030029312⟩

theorem verified0001_0152 : state0001_0152.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0152 (by kernel_check_true)

def state0001_0153 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,8)],[0,6,7],1031995392⟩

theorem verified0001_0153 : state0001_0153.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0153 (by kernel_check_true)

def state0001_0154 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,9)],[0,6,7],1031995392⟩

theorem verified0001_0154 : state0001_0154.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0154 (by kernel_check_true)

def state0001_0155 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,1)],[0,6,7],1034944512⟩

theorem verified0001_0155 : state0001_0155.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0155 (by kernel_check_true)

def state0001_0156 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,3)],[0,6],1349517312⟩

theorem verified0001_0156 : state0001_0156.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0156 (by kernel_check_true)

def state0001_0157 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,2)],[0,6],1317076992⟩

theorem verified0001_0157 : state0001_0157.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0157 (by kernel_check_true)

def state0001_0158 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,10)],[0,6],1298890752⟩

theorem verified0001_0158 : state0001_0158.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0158 (by kernel_check_true)

def state0001_0159 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4)],[0,6,7],1142095872⟩

private def saved0001_0159 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0156 verified0001_0156 (
    PriceSearch.Saved.insert state0001_0157 verified0001_0157 (
    PriceSearch.Saved.insert state0001_0158 verified0001_0158 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_0159 : state0001_0159.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0159 state0001_0159 (by kernel_check_true)

def state0001_0160 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,10)],[0,6,7],1085571072⟩

theorem verified0001_0160 : state0001_0160.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0160 (by kernel_check_true)

def state0001_0161 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,1)],[0,6,7],1103757312⟩

theorem verified0001_0161 : state0001_0161.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0161 (by kernel_check_true)

def state0001_0162 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,8)],[0,6,7],1083113472⟩

theorem verified0001_0162 : state0001_0162.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0162 (by kernel_check_true)

def state0001_0163 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,9)],[0,6,7],1083113472⟩

theorem verified0001_0163 : state0001_0163.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0163 (by kernel_check_true)

def state0001_0164 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,3)],[0,6,7],1079181312⟩

theorem verified0001_0164 : state0001_0164.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0164 (by kernel_check_true)

def state0001_0165 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,6)],[0,6,7],1080164352⟩

theorem verified0001_0165 : state0001_0165.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0165 (by kernel_check_true)

def state0001_0166 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,7)],[0,6,7],1080164352⟩

theorem verified0001_0166 : state0001_0166.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0166 (by kernel_check_true)

def state0001_0167 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,3)],[0,6],1334771712⟩

theorem verified0001_0167 : state0001_0167.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0167 (by kernel_check_true)

def state0001_0168 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,10)],[0,6],1288568832⟩

theorem verified0001_0168 : state0001_0168.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0168 (by kernel_check_true)

def state0001_0169 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4)],[0,6,7],1137180672⟩

private def saved0001_0169 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0167 verified0001_0167 (
    PriceSearch.Saved.insert state0001_0168 verified0001_0168 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0169 : state0001_0169.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0169 state0001_0169 (by kernel_check_true)

def state0001_0170 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,10)],[0,6,7],1082621952⟩

theorem verified0001_0170 : state0001_0170.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0170 (by kernel_check_true)

def state0001_0171 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,5)],[0,6,7],1076232192⟩

theorem verified0001_0171 : state0001_0171.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0171 (by kernel_check_true)

def state0001_0172 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,8)],[0,6,7],1080164352⟩

theorem verified0001_0172 : state0001_0172.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0172 (by kernel_check_true)

def state0001_0173 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,9)],[0,6,7],1080164352⟩

theorem verified0001_0173 : state0001_0173.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0173 (by kernel_check_true)

def state0001_0174 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,6)],[0,6,7],1078198272⟩

theorem verified0001_0174 : state0001_0174.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0174 (by kernel_check_true)

def state0001_0175 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,7)],[0,6,7],1078198272⟩

theorem verified0001_0175 : state0001_0175.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0175 (by kernel_check_true)

def state0001_0176 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,10,4)],[0,6,7],1031012352⟩

theorem verified0001_0176 : state0001_0176.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0176 (by kernel_check_true)

def state0001_0177 : PriceSearch.SearchPosition := ⟨1,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,11)],[0],1528430592⟩

theorem verified0001_0177 : state0001_0177.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0177 (by kernel_check_true)

def state0001_0178 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,3)],[0],1557921792⟩

theorem verified0001_0178 : state0001_0178.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0178 (by kernel_check_true)

def state0001_0179 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,10)],[0],1542193152⟩

theorem verified0001_0179 : state0001_0179.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0179 (by kernel_check_true)

def state0001_0180 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,8)],[0],1526464512⟩

theorem verified0001_0180 : state0001_0180.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0180 (by kernel_check_true)

def state0001_0181 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,9)],[0],1526464512⟩

theorem verified0001_0181 : state0001_0181.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0181 (by kernel_check_true)

def state0001_0182 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,5)],[0],1524498432⟩

theorem verified0001_0182 : state0001_0182.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0182 (by kernel_check_true)

def state0001_0183 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,7)],[0],1524498432⟩

theorem verified0001_0183 : state0001_0183.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0183 (by kernel_check_true)

def state0001_0184 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,6)],[0],1524498432⟩

theorem verified0001_0184 : state0001_0184.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0184 (by kernel_check_true)

def state0001_0185 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4)],[0,7],1379008512⟩

private def saved0001_0185 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0177 verified0001_0177 (
    PriceSearch.Saved.insert state0001_0178 verified0001_0178 (
    PriceSearch.Saved.insert state0001_0179 verified0001_0179 (
    PriceSearch.Saved.insert state0001_0180 verified0001_0180 (
    PriceSearch.Saved.insert state0001_0181 verified0001_0181 (
    PriceSearch.Saved.insert state0001_0182 verified0001_0182 (
    PriceSearch.Saved.insert state0001_0183 verified0001_0183 (
    PriceSearch.Saved.insert state0001_0184 verified0001_0184 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0185 : state0001_0185.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0185 state0001_0185 (by kernel_check_true)

def state0001_0186 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,11)],[0,7],1301102592⟩

theorem verified0001_0186 : state0001_0186.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0186 (by kernel_check_true)

def state0001_0187 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,8)],[0,7],1298890752⟩

theorem verified0001_0187 : state0001_0187.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0187 (by kernel_check_true)

def state0001_0188 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,9)],[0,7],1298890752⟩

theorem verified0001_0188 : state0001_0188.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0188 (by kernel_check_true)

def state0001_0189 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,10)],[0,7],1295941632⟩

theorem verified0001_0189 : state0001_0189.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0189 (by kernel_check_true)

def state0001_0190 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,6)],[0,7],1297907712⟩

theorem verified0001_0190 : state0001_0190.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0190 (by kernel_check_true)

def state0001_0191 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,7)],[0,7],1296924672⟩

theorem verified0001_0191 : state0001_0191.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0192 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,5)],[0,7],1295941632⟩

theorem verified0001_0192 : state0001_0192.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0192 (by kernel_check_true)

def state0001_0193 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,3)],[0,7],1295941632⟩

theorem verified0001_0193 : state0001_0193.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0193 (by kernel_check_true)

def state0001_0194 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4)],[0,6,7],1149468672⟩

private def saved0001_0194 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0185 verified0001_0185 (
    PriceSearch.Saved.insert state0001_0186 verified0001_0186 (
    PriceSearch.Saved.insert state0001_0187 verified0001_0187 (
    PriceSearch.Saved.insert state0001_0188 verified0001_0188 (
    PriceSearch.Saved.insert state0001_0189 verified0001_0189 (
    PriceSearch.Saved.insert state0001_0190 verified0001_0190 (
    PriceSearch.Saved.insert state0001_0191 verified0001_0191 (
    PriceSearch.Saved.insert state0001_0192 verified0001_0192 (
    PriceSearch.Saved.insert state0001_0193 verified0001_0193 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))

theorem verified0001_0194 : state0001_0194.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0194 state0001_0194 (by kernel_check_true)

def state0001_0195 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,11)],[0,6,7],1091960832⟩

theorem verified0001_0195 : state0001_0195.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0195 (by kernel_check_true)

def state0001_0196 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,8)],[0,6,7],1089503232⟩

theorem verified0001_0196 : state0001_0196.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0196 (by kernel_check_true)

def state0001_0197 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,9)],[0,6,7],1089503232⟩

theorem verified0001_0197 : state0001_0197.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0197 (by kernel_check_true)

def state0001_0198 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,10)],[0,6,7],1089011712⟩

theorem verified0001_0198 : state0001_0198.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0198 (by kernel_check_true)

def state0001_0199 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,6)],[0,6,7],1088028672⟩

theorem verified0001_0199 : state0001_0199.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0199 (by kernel_check_true)

def state0001_0200 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,1)],[0,6,7],1086554112⟩

theorem verified0001_0200 : state0001_0200.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0200 (by kernel_check_true)

def state0001_0201 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,7)],[0,6,7],1087045632⟩

theorem verified0001_0201 : state0001_0201.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0201 (by kernel_check_true)

def state0001_0202 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,5)],[0,6,7],1086062592⟩

theorem verified0001_0202 : state0001_0202.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0202 (by kernel_check_true)

def state0001_0203 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,3)],[0,6,7],1082621952⟩

theorem verified0001_0203 : state0001_0203.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0203 (by kernel_check_true)

def state0001_0204 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,2)],[0,6,7],1061978112⟩

theorem verified0001_0204 : state0001_0204.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0204 (by kernel_check_true)

def state0001_0205 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,11,4)],[0,6,7],1041088512⟩

theorem verified0001_0205 : state0001_0205.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0205 (by kernel_check_true)

def state0001_0206 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,10,4)],[0,6,7],1041825792⟩

theorem verified0001_0206 : state0001_0206.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0206 (by kernel_check_true)

def state0001_0207 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,2,4)],[0,6,7],1050673152⟩

theorem verified0001_0207 : state0001_0207.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0207 (by kernel_check_true)

def state0001_0208 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,3,4)],[0,6,7],1043300352⟩

theorem verified0001_0208 : state0001_0208.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0208 (by kernel_check_true)

def state0001_0209 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,8,4)],[0,6,7],1037893632⟩

theorem verified0001_0209 : state0001_0209.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0209 (by kernel_check_true)

def state0001_0210 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,3)],[0,6],1316093952⟩

theorem verified0001_0210 : state0001_0210.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0210 (by kernel_check_true)

def state0001_0211 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,10)],[0,6],1275297792⟩

theorem verified0001_0211 : state0001_0211.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0211 (by kernel_check_true)

def state0001_0212 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4)],[0,6,7],1144061952⟩

private def saved0001_0212 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0210 verified0001_0210 (
    PriceSearch.Saved.insert state0001_0211 verified0001_0211 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0212 : state0001_0212.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0212 state0001_0212 (by kernel_check_true)

def state0001_0213 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,10)],[0,6,7],1086554112⟩

theorem verified0001_0213 : state0001_0213.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0213 (by kernel_check_true)

def state0001_0214 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,10,4)],[0,6,7],1034944512⟩

theorem verified0001_0214 : state0001_0214.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0214 (by kernel_check_true)

def state0001_0215 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,8)],[0,6,7],1084096512⟩

theorem verified0001_0215 : state0001_0215.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0215 (by kernel_check_true)

def state0001_0216 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,9)],[0,6,7],1084096512⟩

theorem verified0001_0216 : state0001_0216.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0216 (by kernel_check_true)

def state0001_0217 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,2)],[0,6,7],1056571392⟩

theorem verified0001_0217 : state0001_0217.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0217 (by kernel_check_true)

def state0001_0218 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,3)],[0,6,7],1077215232⟩

theorem verified0001_0218 : state0001_0218.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0218 (by kernel_check_true)

def state0001_0219 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,1)],[0,6,7],1066401792⟩

theorem verified0001_0219 : state0001_0219.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0219 (by kernel_check_true)

def state0001_0220 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,6)],[0,6,7],1081147392⟩

theorem verified0001_0220 : state0001_0220.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0220 (by kernel_check_true)

def state0001_0221 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,7)],[0,6,7],1081147392⟩

theorem verified0001_0221 : state0001_0221.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0221 (by kernel_check_true)

def state0001_0222 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,5)],[0,6,7],1079181312⟩

theorem verified0001_0222 : state0001_0222.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0222 (by kernel_check_true)

def state0001_0223 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,3)],[0,6],1342636032⟩

theorem verified0001_0223 : state0001_0223.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0223 (by kernel_check_true)

def state0001_0224 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,10)],[0,6],1301348352⟩

theorem verified0001_0224 : state0001_0224.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0224 (by kernel_check_true)

def state0001_0225 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,8)],[0,6],1321992192⟩

theorem verified0001_0225 : state0001_0225.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0225 (by kernel_check_true)

def state0001_0226 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,5)],[0,6],1300365312⟩

theorem verified0001_0226 : state0001_0226.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0226 (by kernel_check_true)

def state0001_0227 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,7)],[0,6],1297416192⟩

theorem verified0001_0227 : state0001_0227.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0227 (by kernel_check_true)

def state0001_0228 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,6)],[0,6],1297416192⟩

theorem verified0001_0228 : state0001_0228.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0228 (by kernel_check_true)

def state0001_0229 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4)],[0,6,7],1147011072⟩

private def saved0001_0229 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0223 verified0001_0223 (
    PriceSearch.Saved.insert state0001_0224 verified0001_0224 (
    PriceSearch.Saved.insert state0001_0225 verified0001_0225 (
    PriceSearch.Saved.insert state0001_0226 verified0001_0226 (
    PriceSearch.Saved.insert state0001_0227 verified0001_0227 (
    PriceSearch.Saved.insert state0001_0228 verified0001_0228 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0229 : state0001_0229.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0229 state0001_0229 (by kernel_check_true)

def state0001_0230 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,10)],[0,6,7],1089503232⟩

theorem verified0001_0230 : state0001_0230.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0230 (by kernel_check_true)

def state0001_0231 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,9)],[0,6,7],1089011712⟩

theorem verified0001_0231 : state0001_0231.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0231 (by kernel_check_true)

def state0001_0232 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,1)],[0,6,7],1084096512⟩

theorem verified0001_0232 : state0001_0232.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0232 (by kernel_check_true)

def state0001_0233 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,6)],[0,6,7],1085079552⟩

theorem verified0001_0233 : state0001_0233.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0233 (by kernel_check_true)

def state0001_0234 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,5)],[0,6,7],1083113472⟩

theorem verified0001_0234 : state0001_0234.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0234 (by kernel_check_true)

def state0001_0235 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,8)],[0,6,7],1084096512⟩

theorem verified0001_0235 : state0001_0235.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0235 (by kernel_check_true)

def state0001_0236 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,7)],[0,6,7],1084096512⟩

theorem verified0001_0236 : state0001_0236.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0236 (by kernel_check_true)

def state0001_0237 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,3)],[0,6,7],1080164352⟩

theorem verified0001_0237 : state0001_0237.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0237 (by kernel_check_true)

def state0001_0238 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,10,4)],[0,6,7],1039368192⟩

theorem verified0001_0238 : state0001_0238.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0238 (by kernel_check_true)

def state0001_0239 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,2)],[0,6,7],1059520512⟩

theorem verified0001_0239 : state0001_0239.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0239 (by kernel_check_true)

def state0001_0240 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,2,4)],[0,6,7],1049690112⟩

theorem verified0001_0240 : state0001_0240.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0240 (by kernel_check_true)

def state0001_0241 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,3)],[0,6],1342636032⟩

theorem verified0001_0241 : state0001_0241.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0241 (by kernel_check_true)

def state0001_0242 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,10)],[0,6],1301348352⟩

theorem verified0001_0242 : state0001_0242.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0242 (by kernel_check_true)

def state0001_0243 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,9)],[0,6],1321992192⟩

theorem verified0001_0243 : state0001_0243.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0243 (by kernel_check_true)

def state0001_0244 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,5)],[0,6],1300365312⟩

theorem verified0001_0244 : state0001_0244.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0244 (by kernel_check_true)

def state0001_0245 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,7)],[0,6],1297416192⟩

theorem verified0001_0245 : state0001_0245.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0245 (by kernel_check_true)

def state0001_0246 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,6)],[0,6],1297416192⟩

theorem verified0001_0246 : state0001_0246.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0246 (by kernel_check_true)

def state0001_0247 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0,6,7],1147011072⟩

private def saved0001_0247 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0241 verified0001_0241 (
    PriceSearch.Saved.insert state0001_0242 verified0001_0242 (
    PriceSearch.Saved.insert state0001_0243 verified0001_0243 (
    PriceSearch.Saved.insert state0001_0244 verified0001_0244 (
    PriceSearch.Saved.insert state0001_0245 verified0001_0245 (
    PriceSearch.Saved.insert state0001_0246 verified0001_0246 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0247 : state0001_0247.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0247 state0001_0247 (by kernel_check_true)

def state0001_0248 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,10)],[0,6,7],1089503232⟩

theorem verified0001_0248 : state0001_0248.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0248 (by kernel_check_true)

def state0001_0249 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,8)],[0,6,7],1089011712⟩

theorem verified0001_0249 : state0001_0249.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0249 (by kernel_check_true)

def state0001_0250 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,1)],[0,6,7],1084096512⟩

theorem verified0001_0250 : state0001_0250.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0250 (by kernel_check_true)

def state0001_0251 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,6)],[0,6,7],1085079552⟩

theorem verified0001_0251 : state0001_0251.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0251 (by kernel_check_true)

def state0001_0252 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,5)],[0,6,7],1083113472⟩

theorem verified0001_0252 : state0001_0252.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0252 (by kernel_check_true)

def state0001_0253 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,9)],[0,6,7],1084096512⟩

theorem verified0001_0253 : state0001_0253.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0253 (by kernel_check_true)

def state0001_0254 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,7)],[0,6,7],1084096512⟩

theorem verified0001_0254 : state0001_0254.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0254 (by kernel_check_true)

def state0001_0255 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,3)],[0,6,7],1080164352⟩

theorem verified0001_0255 : state0001_0255.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0256 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,10,4)],[0,6,7],1039368192⟩

theorem verified0001_0256 : state0001_0256.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0256 (by kernel_check_true)

def state0001_0257 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,2)],[0,6,7],1059520512⟩

theorem verified0001_0257 : state0001_0257.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0257 (by kernel_check_true)

def state0001_0258 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,2,4)],[0,6,7],1049690112⟩

theorem verified0001_0258 : state0001_0258.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0258 (by kernel_check_true)

def state0001_0259 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,3)],[0,6],1341652992⟩

theorem verified0001_0259 : state0001_0259.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0259 (by kernel_check_true)

def state0001_0260 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,10)],[0,6],1299382272⟩

theorem verified0001_0260 : state0001_0260.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0260 (by kernel_check_true)

def state0001_0261 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,5)],[0,6],1318060032⟩

theorem verified0001_0261 : state0001_0261.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0261 (by kernel_check_true)

def state0001_0262 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,8)],[0,6],1300365312⟩

theorem verified0001_0262 : state0001_0262.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0262 (by kernel_check_true)

def state0001_0263 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,9)],[0,6],1300365312⟩

theorem verified0001_0263 : state0001_0263.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0263 (by kernel_check_true)

def state0001_0264 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,7)],[0,6],1297416192⟩

theorem verified0001_0264 : state0001_0264.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0264 (by kernel_check_true)

def state0001_0265 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4)],[0,6,7],1145044992⟩

private def saved0001_0265 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0259 verified0001_0259 (
    PriceSearch.Saved.insert state0001_0260 verified0001_0260 (
    PriceSearch.Saved.insert state0001_0261 verified0001_0261 (
    PriceSearch.Saved.insert state0001_0262 verified0001_0262 (
    PriceSearch.Saved.insert state0001_0263 verified0001_0263 (
    PriceSearch.Saved.insert state0001_0264 verified0001_0264 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0265 : state0001_0265.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0265 state0001_0265 (by kernel_check_true)

def state0001_0266 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,10)],[0,6,7],1088028672⟩

theorem verified0001_0266 : state0001_0266.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0266 (by kernel_check_true)

def state0001_0267 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,8)],[0,6,7],1085079552⟩

theorem verified0001_0267 : state0001_0267.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0267 (by kernel_check_true)

def state0001_0268 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,9)],[0,6,7],1085079552⟩

theorem verified0001_0268 : state0001_0268.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0268 (by kernel_check_true)

def state0001_0269 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,7)],[0,6,7],1083113472⟩

theorem verified0001_0269 : state0001_0269.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0269 (by kernel_check_true)

def state0001_0270 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,3)],[0,6,7],1078198272⟩

theorem verified0001_0270 : state0001_0270.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0270 (by kernel_check_true)

def state0001_0271 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,6)],[0,6,7],1081147392⟩

theorem verified0001_0271 : state0001_0271.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0271 (by kernel_check_true)

def state0001_0272 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,1)],[0,6,7],1081147392⟩

theorem verified0001_0272 : state0001_0272.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0272 (by kernel_check_true)

def state0001_0273 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,5)],[0,6,7],1079181312⟩

theorem verified0001_0273 : state0001_0273.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0273 (by kernel_check_true)

def state0001_0274 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,10,4)],[0,6,7],1038876672⟩

theorem verified0001_0274 : state0001_0274.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0274 (by kernel_check_true)

def state0001_0275 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,2)],[0,6,7],1056571392⟩

theorem verified0001_0275 : state0001_0275.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0275 (by kernel_check_true)

def state0001_0276 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,2,4)],[0,6,7],1049690112⟩

theorem verified0001_0276 : state0001_0276.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0276 (by kernel_check_true)

def state0001_0277 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,3)],[0,6],1341652992⟩

theorem verified0001_0277 : state0001_0277.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0277 (by kernel_check_true)

def state0001_0278 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,10)],[0,6],1299382272⟩

theorem verified0001_0278 : state0001_0278.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0278 (by kernel_check_true)

def state0001_0279 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,7)],[0,6],1318060032⟩

theorem verified0001_0279 : state0001_0279.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0279 (by kernel_check_true)

def state0001_0280 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,8)],[0,6],1297416192⟩

theorem verified0001_0280 : state0001_0280.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0280 (by kernel_check_true)

def state0001_0281 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,9)],[0,6],1297416192⟩

theorem verified0001_0281 : state0001_0281.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0281 (by kernel_check_true)

def state0001_0282 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,5)],[0,6],1297416192⟩

theorem verified0001_0282 : state0001_0282.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0282 (by kernel_check_true)

def state0001_0283 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4)],[0,6,7],1145044992⟩

private def saved0001_0283 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0277 verified0001_0277 (
    PriceSearch.Saved.insert state0001_0278 verified0001_0278 (
    PriceSearch.Saved.insert state0001_0279 verified0001_0279 (
    PriceSearch.Saved.insert state0001_0280 verified0001_0280 (
    PriceSearch.Saved.insert state0001_0281 verified0001_0281 (
    PriceSearch.Saved.insert state0001_0282 verified0001_0282 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0283 : state0001_0283.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0283 state0001_0283 (by kernel_check_true)

def state0001_0284 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,10)],[0,6,7],1087045632⟩

theorem verified0001_0284 : state0001_0284.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0284 (by kernel_check_true)

def state0001_0285 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,6)],[0,6,7],1083113472⟩

theorem verified0001_0285 : state0001_0285.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0285 (by kernel_check_true)

def state0001_0286 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,8)],[0,6,7],1084096512⟩

theorem verified0001_0286 : state0001_0286.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0286 (by kernel_check_true)

def state0001_0287 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,9)],[0,6,7],1084096512⟩

theorem verified0001_0287 : state0001_0287.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0287 (by kernel_check_true)

def state0001_0288 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,5)],[0,6,7],1081147392⟩

theorem verified0001_0288 : state0001_0288.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0288 (by kernel_check_true)

def state0001_0289 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,3)],[0,6,7],1078198272⟩

theorem verified0001_0289 : state0001_0289.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0289 (by kernel_check_true)

def state0001_0290 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,1)],[0,6,7],1081147392⟩

theorem verified0001_0290 : state0001_0290.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0290 (by kernel_check_true)

def state0001_0291 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,7)],[0,6,7],1079181312⟩

theorem verified0001_0291 : state0001_0291.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0291 (by kernel_check_true)

def state0001_0292 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,10,4)],[0,6,7],1035927552⟩

theorem verified0001_0292 : state0001_0292.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0292 (by kernel_check_true)

def state0001_0293 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,2)],[0,6,7],1056571392⟩

theorem verified0001_0293 : state0001_0293.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0293 (by kernel_check_true)

def state0001_0294 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,2,4)],[0,6,7],1047724032⟩

theorem verified0001_0294 : state0001_0294.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0294 (by kernel_check_true)

def state0001_0295 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,3)],[0,6],1339686912⟩

theorem verified0001_0295 : state0001_0295.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0295 (by kernel_check_true)

def state0001_0296 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,10)],[0,6],1299382272⟩

theorem verified0001_0296 : state0001_0296.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0296 (by kernel_check_true)

def state0001_0297 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,6)],[0,6],1318060032⟩

theorem verified0001_0297 : state0001_0297.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0297 (by kernel_check_true)

def state0001_0298 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,8)],[0,6],1297416192⟩

theorem verified0001_0298 : state0001_0298.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0298 (by kernel_check_true)

def state0001_0299 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,9)],[0,6],1297416192⟩

theorem verified0001_0299 : state0001_0299.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0299 (by kernel_check_true)

def state0001_0300 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4)],[0,6,7],1143078912⟩

private def saved0001_0300 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0295 verified0001_0295 (
    PriceSearch.Saved.insert state0001_0296 verified0001_0296 (
    PriceSearch.Saved.insert state0001_0297 verified0001_0297 (
    PriceSearch.Saved.insert state0001_0298 verified0001_0298 (
    PriceSearch.Saved.insert state0001_0299 verified0001_0299 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0300 : state0001_0300.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0300 state0001_0300 (by kernel_check_true)

def state0001_0301 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,10)],[0,6,7],1086062592⟩

theorem verified0001_0301 : state0001_0301.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0301 (by kernel_check_true)

def state0001_0302 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,8)],[0,6,7],1083113472⟩

theorem verified0001_0302 : state0001_0302.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0302 (by kernel_check_true)

def state0001_0303 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,9)],[0,6,7],1083113472⟩

theorem verified0001_0303 : state0001_0303.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0303 (by kernel_check_true)

def state0001_0304 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,7)],[0,6,7],1081147392⟩

theorem verified0001_0304 : state0001_0304.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0304 (by kernel_check_true)

def state0001_0305 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,5)],[0,6,7],1077215232⟩

theorem verified0001_0305 : state0001_0305.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0305 (by kernel_check_true)

def state0001_0306 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,3)],[0,6,7],1076232192⟩

theorem verified0001_0306 : state0001_0306.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0306 (by kernel_check_true)

def state0001_0307 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,1)],[0,6,7],1079181312⟩

theorem verified0001_0307 : state0001_0307.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0307 (by kernel_check_true)

def state0001_0308 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,6)],[0,6,7],1079181312⟩

theorem verified0001_0308 : state0001_0308.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0308 (by kernel_check_true)

def state0001_0309 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,10,4)],[0,6,7],1036910592⟩

theorem verified0001_0309 : state0001_0309.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0309 (by kernel_check_true)

def state0001_0310 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,2)],[0,6,7],1054605312⟩

theorem verified0001_0310 : state0001_0310.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0310 (by kernel_check_true)

def state0001_0311 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,3),(5,0,4)],[0,6,7],1089994752⟩

theorem verified0001_0311 : state0001_0311.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0311 (by kernel_check_true)

def state0001_0312 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,3),(5,0,4)],[0,6,7],1092943872⟩

theorem verified0001_0312 : state0001_0312.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0312 (by kernel_check_true)

def state0001_0313 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],923860992⟩

private def saved0001_0313 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0169 verified0001_0169 (
    PriceSearch.Saved.insert state0001_0170 verified0001_0170 (
    PriceSearch.Saved.insert state0001_0171 verified0001_0171 (
    PriceSearch.Saved.insert state0001_0172 verified0001_0172 (
    PriceSearch.Saved.insert state0001_0173 verified0001_0173 (
    PriceSearch.Saved.insert state0001_0174 verified0001_0174 (
    PriceSearch.Saved.insert state0001_0175 verified0001_0175 (
    PriceSearch.Saved.insert state0001_0176 verified0001_0176 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0313 : state0001_0313.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0313 state0001_0313 (by kernel_check_true)

def state0001_0314 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],990707712⟩

private def saved0001_0314 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0088 verified0001_0088 (
    PriceSearch.Saved.insert state0001_0089 verified0001_0089 (
    PriceSearch.Saved.insert state0001_0090 verified0001_0090 (
    PriceSearch.Saved.insert state0001_0091 verified0001_0091 (
    PriceSearch.Saved.insert state0001_0092 verified0001_0092 (
    PriceSearch.Saved.insert state0001_0093 verified0001_0093 (
    PriceSearch.Saved.insert state0001_0094 verified0001_0094 (
    PriceSearch.Saved.insert state0001_0095 verified0001_0095 (
    PriceSearch.Saved.insert state0001_0096 verified0001_0096 (
    PriceSearch.Saved.insert state0001_0097 verified0001_0097 (
    PriceSearch.Saved.insert state0001_0098 verified0001_0098 (
    PriceSearch.Saved.insert state0001_0099 verified0001_0099 (
    PriceSearch.Saved.insert state0001_0100 verified0001_0100 (
    PriceSearch.Saved.insert state0001_0101 verified0001_0101 (
    PriceSearch.Saved.insert state0001_0102 verified0001_0102 (
    PriceSearch.Saved.insert state0001_0103 verified0001_0103 (
    PriceSearch.Saved.insert state0001_0104 verified0001_0104 (
    PriceSearch.Saved.insert state0001_0105 verified0001_0105 (
    PriceSearch.Saved.insert state0001_0106 verified0001_0106 (
    PriceSearch.Saved.insert state0001_0107 verified0001_0107 (
    PriceSearch.Saved.insert state0001_0108 verified0001_0108 (
    PriceSearch.Saved.insert state0001_0109 verified0001_0109 (
    PriceSearch.Saved.insert state0001_0110 verified0001_0110 (
    PriceSearch.Saved.insert state0001_0111 verified0001_0111 (
    PriceSearch.Saved.insert state0001_0112 verified0001_0112 (
    PriceSearch.Saved.insert state0001_0113 verified0001_0113 (
    PriceSearch.Saved.insert state0001_0114 verified0001_0114 (
    PriceSearch.Saved.insert state0001_0115 verified0001_0115 (
    PriceSearch.Saved.insert state0001_0116 verified0001_0116 (
    PriceSearch.Saved.insert state0001_0117 verified0001_0117 (
    PriceSearch.Saved.insert state0001_0118 verified0001_0118 (
    PriceSearch.Saved.insert state0001_0119 verified0001_0119 (
    PriceSearch.Saved.insert state0001_0120 verified0001_0120 (
    PriceSearch.Saved.insert state0001_0121 verified0001_0121 (
    PriceSearch.Saved.insert state0001_0122 verified0001_0122 (
    PriceSearch.Saved.insert state0001_0123 verified0001_0123 (
    PriceSearch.Saved.insert state0001_0124 verified0001_0124 (
    PriceSearch.Saved.insert state0001_0125 verified0001_0125 (
    PriceSearch.Saved.insert state0001_0126 verified0001_0126 (
    PriceSearch.Saved.insert state0001_0127 verified0001_0127 (
    PriceSearch.Saved.insert state0001_0128 verified0001_0128 (
    PriceSearch.Saved.insert state0001_0129 verified0001_0129 (
    PriceSearch.Saved.insert state0001_0130 verified0001_0130 (
    PriceSearch.Saved.insert state0001_0131 verified0001_0131 (
    PriceSearch.Saved.insert state0001_0132 verified0001_0132 (
    PriceSearch.Saved.insert state0001_0133 verified0001_0133 (
    PriceSearch.Saved.insert state0001_0134 verified0001_0134 (
    PriceSearch.Saved.insert state0001_0135 verified0001_0135 (
    PriceSearch.Saved.insert state0001_0136 verified0001_0136 (
    PriceSearch.Saved.insert state0001_0137 verified0001_0137 (
    PriceSearch.Saved.insert state0001_0138 verified0001_0138 (
    PriceSearch.Saved.insert state0001_0139 verified0001_0139 (
    PriceSearch.Saved.insert state0001_0140 verified0001_0140 (
    PriceSearch.Saved.insert state0001_0141 verified0001_0141 (
    PriceSearch.Saved.insert state0001_0142 verified0001_0142 (
    PriceSearch.Saved.insert state0001_0143 verified0001_0143 (
    PriceSearch.Saved.insert state0001_0144 verified0001_0144 (
    PriceSearch.Saved.insert state0001_0145 verified0001_0145 (
    PriceSearch.Saved.insert state0001_0146 verified0001_0146 (
    PriceSearch.Saved.insert state0001_0147 verified0001_0147 (
    PriceSearch.Saved.insert state0001_0148 verified0001_0148 (
    PriceSearch.Saved.insert state0001_0149 verified0001_0149 (
    PriceSearch.Saved.insert state0001_0150 verified0001_0150 (
    PriceSearch.Saved.insert state0001_0151 verified0001_0151 (
    PriceSearch.Saved.insert state0001_0152 verified0001_0152 (
    PriceSearch.Saved.insert state0001_0153 verified0001_0153 (
    PriceSearch.Saved.insert state0001_0154 verified0001_0154 (
    PriceSearch.Saved.insert state0001_0155 verified0001_0155 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_0314 : state0001_0314.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0314 state0001_0314 (by kernel_check_true)

def state0001_0315 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],925827072⟩

private def saved0001_0315 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0300 verified0001_0300 (
    PriceSearch.Saved.insert state0001_0301 verified0001_0301 (
    PriceSearch.Saved.insert state0001_0302 verified0001_0302 (
    PriceSearch.Saved.insert state0001_0303 verified0001_0303 (
    PriceSearch.Saved.insert state0001_0304 verified0001_0304 (
    PriceSearch.Saved.insert state0001_0305 verified0001_0305 (
    PriceSearch.Saved.insert state0001_0306 verified0001_0306 (
    PriceSearch.Saved.insert state0001_0307 verified0001_0307 (
    PriceSearch.Saved.insert state0001_0308 verified0001_0308 (
    PriceSearch.Saved.insert state0001_0309 verified0001_0309 (
    PriceSearch.Saved.insert state0001_0310 verified0001_0310 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0315 : state0001_0315.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0315 state0001_0315 (by kernel_check_true)

def state0001_0316 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],875692032⟩

theorem verified0001_0316 : state0001_0316.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0316 (by kernel_check_true)

def state0001_0317 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],926810112⟩

private def saved0001_0317 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0159 verified0001_0159 (
    PriceSearch.Saved.insert state0001_0160 verified0001_0160 (
    PriceSearch.Saved.insert state0001_0161 verified0001_0161 (
    PriceSearch.Saved.insert state0001_0162 verified0001_0162 (
    PriceSearch.Saved.insert state0001_0163 verified0001_0163 (
    PriceSearch.Saved.insert state0001_0164 verified0001_0164 (
    PriceSearch.Saved.insert state0001_0165 verified0001_0165 (
    PriceSearch.Saved.insert state0001_0166 verified0001_0166 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0317 : state0001_0317.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0317 state0001_0317 (by kernel_check_true)

def state0001_0318 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],933199872⟩

private def saved0001_0318 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0194 verified0001_0194 (
    PriceSearch.Saved.insert state0001_0195 verified0001_0195 (
    PriceSearch.Saved.insert state0001_0196 verified0001_0196 (
    PriceSearch.Saved.insert state0001_0197 verified0001_0197 (
    PriceSearch.Saved.insert state0001_0198 verified0001_0198 (
    PriceSearch.Saved.insert state0001_0199 verified0001_0199 (
    PriceSearch.Saved.insert state0001_0200 verified0001_0200 (
    PriceSearch.Saved.insert state0001_0201 verified0001_0201 (
    PriceSearch.Saved.insert state0001_0202 verified0001_0202 (
    PriceSearch.Saved.insert state0001_0203 verified0001_0203 (
    PriceSearch.Saved.insert state0001_0204 verified0001_0204 (
    PriceSearch.Saved.insert state0001_0205 verified0001_0205 (
    PriceSearch.Saved.insert state0001_0206 verified0001_0206 (
    PriceSearch.Saved.insert state0001_0207 verified0001_0207 (
    PriceSearch.Saved.insert state0001_0208 verified0001_0208 (
    PriceSearch.Saved.insert state0001_0209 verified0001_0209 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))

theorem verified0001_0318 : state0001_0318.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0318 state0001_0318 (by kernel_check_true)

def state0001_0319 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],930742272⟩

private def saved0001_0319 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0229 verified0001_0229 (
    PriceSearch.Saved.insert state0001_0230 verified0001_0230 (
    PriceSearch.Saved.insert state0001_0231 verified0001_0231 (
    PriceSearch.Saved.insert state0001_0232 verified0001_0232 (
    PriceSearch.Saved.insert state0001_0233 verified0001_0233 (
    PriceSearch.Saved.insert state0001_0234 verified0001_0234 (
    PriceSearch.Saved.insert state0001_0235 verified0001_0235 (
    PriceSearch.Saved.insert state0001_0236 verified0001_0236 (
    PriceSearch.Saved.insert state0001_0237 verified0001_0237 (
    PriceSearch.Saved.insert state0001_0238 verified0001_0238 (
    PriceSearch.Saved.insert state0001_0239 verified0001_0239 (
    PriceSearch.Saved.insert state0001_0240 verified0001_0240 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_0319 : state0001_0319.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0319 state0001_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0320 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],930742272⟩

private def saved0001_0320 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0247 verified0001_0247 (
    PriceSearch.Saved.insert state0001_0248 verified0001_0248 (
    PriceSearch.Saved.insert state0001_0249 verified0001_0249 (
    PriceSearch.Saved.insert state0001_0250 verified0001_0250 (
    PriceSearch.Saved.insert state0001_0251 verified0001_0251 (
    PriceSearch.Saved.insert state0001_0252 verified0001_0252 (
    PriceSearch.Saved.insert state0001_0253 verified0001_0253 (
    PriceSearch.Saved.insert state0001_0254 verified0001_0254 (
    PriceSearch.Saved.insert state0001_0255 verified0001_0255 (
    PriceSearch.Saved.insert state0001_0256 verified0001_0256 (
    PriceSearch.Saved.insert state0001_0257 verified0001_0257 (
    PriceSearch.Saved.insert state0001_0258 verified0001_0258 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_0320 : state0001_0320.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0320 state0001_0320 (by kernel_check_true)

def state0001_0321 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],927793152⟩

private def saved0001_0321 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0265 verified0001_0265 (
    PriceSearch.Saved.insert state0001_0266 verified0001_0266 (
    PriceSearch.Saved.insert state0001_0267 verified0001_0267 (
    PriceSearch.Saved.insert state0001_0268 verified0001_0268 (
    PriceSearch.Saved.insert state0001_0269 verified0001_0269 (
    PriceSearch.Saved.insert state0001_0270 verified0001_0270 (
    PriceSearch.Saved.insert state0001_0271 verified0001_0271 (
    PriceSearch.Saved.insert state0001_0272 verified0001_0272 (
    PriceSearch.Saved.insert state0001_0273 verified0001_0273 (
    PriceSearch.Saved.insert state0001_0274 verified0001_0274 (
    PriceSearch.Saved.insert state0001_0275 verified0001_0275 (
    PriceSearch.Saved.insert state0001_0276 verified0001_0276 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_0321 : state0001_0321.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0321 state0001_0321 (by kernel_check_true)

def state0001_0322 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],924844032⟩

private def saved0001_0322 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0212 verified0001_0212 (
    PriceSearch.Saved.insert state0001_0213 verified0001_0213 (
    PriceSearch.Saved.insert state0001_0214 verified0001_0214 (
    PriceSearch.Saved.insert state0001_0215 verified0001_0215 (
    PriceSearch.Saved.insert state0001_0216 verified0001_0216 (
    PriceSearch.Saved.insert state0001_0217 verified0001_0217 (
    PriceSearch.Saved.insert state0001_0218 verified0001_0218 (
    PriceSearch.Saved.insert state0001_0219 verified0001_0219 (
    PriceSearch.Saved.insert state0001_0220 verified0001_0220 (
    PriceSearch.Saved.insert state0001_0221 verified0001_0221 (
    PriceSearch.Saved.insert state0001_0222 verified0001_0222 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0322 : state0001_0322.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0322 state0001_0322 (by kernel_check_true)

def state0001_0323 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],927793152⟩

private def saved0001_0323 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0283 verified0001_0283 (
    PriceSearch.Saved.insert state0001_0284 verified0001_0284 (
    PriceSearch.Saved.insert state0001_0285 verified0001_0285 (
    PriceSearch.Saved.insert state0001_0286 verified0001_0286 (
    PriceSearch.Saved.insert state0001_0287 verified0001_0287 (
    PriceSearch.Saved.insert state0001_0288 verified0001_0288 (
    PriceSearch.Saved.insert state0001_0289 verified0001_0289 (
    PriceSearch.Saved.insert state0001_0290 verified0001_0290 (
    PriceSearch.Saved.insert state0001_0291 verified0001_0291 (
    PriceSearch.Saved.insert state0001_0292 verified0001_0292 (
    PriceSearch.Saved.insert state0001_0293 verified0001_0293 (
    PriceSearch.Saved.insert state0001_0294 verified0001_0294 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_0323 : state0001_0323.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0323 state0001_0323 (by kernel_check_true)

def state0001_0324 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],875692032⟩

private def saved0001_0324 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0312 verified0001_0312 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0324 : state0001_0324.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0324 state0001_0324 (by kernel_check_true)

def state0001_0325 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,3)],[0,5,6,7],881590272⟩

private def saved0001_0325 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0311 verified0001_0311 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0325 : state0001_0325.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0325 state0001_0325 (by kernel_check_true)

def state0001_0326 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],877658112⟩

theorem verified0001_0326 : state0001_0326.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0326 (by kernel_check_true)

def state0001_0327 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],877658112⟩

theorem verified0001_0327 : state0001_0327.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0327 (by kernel_check_true)

def state0001_0328 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],871759872⟩

theorem verified0001_0328 : state0001_0328.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0328 (by kernel_check_true)

def state0001_0329 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],875692032⟩

theorem verified0001_0329 : state0001_0329.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0329 (by kernel_check_true)

def state0001_0330 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],875692032⟩

theorem verified0001_0330 : state0001_0330.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0330 (by kernel_check_true)

def state0001_0331 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],864878592⟩

theorem verified0001_0331 : state0001_0331.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0331 (by kernel_check_true)

def state0001_0332 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,0)],[0,5,6,7],825065472⟩

theorem verified0001_0332 : state0001_0332.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0332 (by kernel_check_true)

def state0001_0333 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],830472192⟩

theorem verified0001_0333 : state0001_0333.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0333 (by kernel_check_true)

def state0001_0334 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,0)],[0,5,6,7],830472192⟩

theorem verified0001_0334 : state0001_0334.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0334 (by kernel_check_true)

def state0001_0335 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,4,10)],[0,5,6,7],823590912⟩

theorem verified0001_0335 : state0001_0335.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0335 (by kernel_check_true)

def state0001_0336 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,2)],[0,5,6,7],819658752⟩

theorem verified0001_0336 : state0001_0336.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0336 (by kernel_check_true)

def state0001_0337 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,7)],[0,5,6,7],824573952⟩

theorem verified0001_0337 : state0001_0337.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0337 (by kernel_check_true)

def state0001_0338 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,10,11)],[0,5,6,7],816218112⟩

theorem verified0001_0338 : state0001_0338.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0338 (by kernel_check_true)

def state0001_0339 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,5)],[0,5,6,7],822607872⟩

theorem verified0001_0339 : state0001_0339.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0339 (by kernel_check_true)

def state0001_0340 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,6)],[0,5,6,7],819167232⟩

theorem verified0001_0340 : state0001_0340.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0340 (by kernel_check_true)

def state0001_0341 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],822607872⟩

theorem verified0001_0341 : state0001_0341.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0341 (by kernel_check_true)

def state0001_0342 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,8)],[0,5,6,7],823590912⟩

theorem verified0001_0342 : state0001_0342.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0342 (by kernel_check_true)

def state0001_0343 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],823590912⟩

theorem verified0001_0343 : state0001_0343.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0343 (by kernel_check_true)

def state0001_0344 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,7)],[0,5,6,7],818184192⟩

theorem verified0001_0344 : state0001_0344.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0344 (by kernel_check_true)

def state0001_0345 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,5)],[0,5,6,7],818184192⟩

theorem verified0001_0345 : state0001_0345.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0345 (by kernel_check_true)

def state0001_0346 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,0)],[0,5,6,7],820641792⟩

theorem verified0001_0346 : state0001_0346.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0346 (by kernel_check_true)

def state0001_0347 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],820641792⟩

theorem verified0001_0347 : state0001_0347.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0347 (by kernel_check_true)

def state0001_0348 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,8)],[0,5,6,7],817201152⟩

theorem verified0001_0348 : state0001_0348.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0348 (by kernel_check_true)

def state0001_0349 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,9)],[0,5,6,7],817201152⟩

theorem verified0001_0349 : state0001_0349.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0349 (by kernel_check_true)

def state0001_0350 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,2)],[0,5,6,7],816709632⟩

theorem verified0001_0350 : state0001_0350.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0350 (by kernel_check_true)

def state0001_0351 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],816709632⟩

theorem verified0001_0351 : state0001_0351.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0351 (by kernel_check_true)

def state0001_0352 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,6)],[0,5,6,7],818675712⟩

theorem verified0001_0352 : state0001_0352.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0352 (by kernel_check_true)

def state0001_0353 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,6)],[0,5,6,7],818675712⟩

theorem verified0001_0353 : state0001_0353.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0353 (by kernel_check_true)

def state0001_0354 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,8,10)],[0,5,6,7],815235072⟩

theorem verified0001_0354 : state0001_0354.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0354 (by kernel_check_true)

def state0001_0355 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,9,10)],[0,5,6,7],815235072⟩

theorem verified0001_0355 : state0001_0355.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0355 (by kernel_check_true)

def state0001_0356 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,2,10)],[0,5,6,7],812777472⟩

theorem verified0001_0356 : state0001_0356.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0356 (by kernel_check_true)

def state0001_0357 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,5,10)],[0,5,6,7],814252032⟩

theorem verified0001_0357 : state0001_0357.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0357 (by kernel_check_true)

def state0001_0358 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,7,10)],[0,5,6,7],814252032⟩

theorem verified0001_0358 : state0001_0358.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0358 (by kernel_check_true)

def state0001_0359 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,6,10)],[0,5,6,7],813268992⟩

theorem verified0001_0359 : state0001_0359.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0359 (by kernel_check_true)

def state0001_0360 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,0)],[0,5,6,7],815726592⟩

theorem verified0001_0360 : state0001_0360.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0360 (by kernel_check_true)

def state0001_0361 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,0)],[0,5,6,7],811794432⟩

theorem verified0001_0361 : state0001_0361.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0361 (by kernel_check_true)

def state0001_0362 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,8)],[0,5,6,7],811794432⟩

theorem verified0001_0362 : state0001_0362.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0362 (by kernel_check_true)

def state0001_0363 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,9)],[0,5,6,7],811794432⟩

theorem verified0001_0363 : state0001_0363.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0363 (by kernel_check_true)

def state0001_0364 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,5)],[0,5,6,7],814743552⟩

theorem verified0001_0364 : state0001_0364.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0364 (by kernel_check_true)

def state0001_0365 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,7)],[0,5,6,7],815726592⟩

theorem verified0001_0365 : state0001_0365.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0365 (by kernel_check_true)

def state0001_0366 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,5)],[0,5,6,7],814743552⟩

theorem verified0001_0366 : state0001_0366.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0366 (by kernel_check_true)

def state0001_0367 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,7)],[0,5,6,7],815726592⟩

theorem verified0001_0367 : state0001_0367.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0367 (by kernel_check_true)

def state0001_0368 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,2)],[0,5,6,7],813760512⟩

theorem verified0001_0368 : state0001_0368.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0368 (by kernel_check_true)

def state0001_0369 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,7)],[0,5,6,7],814743552⟩

theorem verified0001_0369 : state0001_0369.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0369 (by kernel_check_true)

def state0001_0370 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,8)],[0,5,6,7],814743552⟩

theorem verified0001_0370 : state0001_0370.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0370 (by kernel_check_true)

def state0001_0371 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,9)],[0,5,6,7],814743552⟩

theorem verified0001_0371 : state0001_0371.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0371 (by kernel_check_true)

def state0001_0372 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,5)],[0,5,6,7],814743552⟩

theorem verified0001_0372 : state0001_0372.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0372 (by kernel_check_true)

def state0001_0373 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,8)],[0,5,6,7],812777472⟩

theorem verified0001_0373 : state0001_0373.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0373 (by kernel_check_true)

def state0001_0374 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,9)],[0,5,6,7],812777472⟩

theorem verified0001_0374 : state0001_0374.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0374 (by kernel_check_true)

def state0001_0375 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,0)],[0,5,6,7],815726592⟩

theorem verified0001_0375 : state0001_0375.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0375 (by kernel_check_true)

def state0001_0376 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,8)],[0,5,6,7],813760512⟩

theorem verified0001_0376 : state0001_0376.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0376 (by kernel_check_true)

def state0001_0377 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,9)],[0,5,6,7],813760512⟩

theorem verified0001_0377 : state0001_0377.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0377 (by kernel_check_true)

def state0001_0378 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,0)],[0,5,6,7],811794432⟩

theorem verified0001_0378 : state0001_0378.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0378 (by kernel_check_true)

def state0001_0379 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,5)],[0,5,6,7],810811392⟩

theorem verified0001_0379 : state0001_0379.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0379 (by kernel_check_true)

def state0001_0380 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,6)],[0,5,6,7],808845312⟩

theorem verified0001_0380 : state0001_0380.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0380 (by kernel_check_true)

def state0001_0381 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,7)],[0,5,6,7],808845312⟩

theorem verified0001_0381 : state0001_0381.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0381 (by kernel_check_true)

def state0001_0382 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,9)],[0,5,6,7],806879232⟩

theorem verified0001_0382 : state0001_0382.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0382 (by kernel_check_true)

def state0001_0383 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],806879232⟩

theorem verified0001_0383 : state0001_0383.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0384 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,6)],[0,5,6,7],810811392⟩

theorem verified0001_0384 : state0001_0384.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0384 (by kernel_check_true)

def state0001_0385 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,5)],[0,5,6,7],808845312⟩

theorem verified0001_0385 : state0001_0385.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0385 (by kernel_check_true)

def state0001_0386 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,2)],[0,5,6,7],811794432⟩

theorem verified0001_0386 : state0001_0386.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0386 (by kernel_check_true)

def state0001_0387 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,2)],[0,5,6,7],809828352⟩

theorem verified0001_0387 : state0001_0387.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0387 (by kernel_check_true)

def state0001_0388 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,4)],[0,5,6,7],808845312⟩

theorem verified0001_0388 : state0001_0388.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0388 (by kernel_check_true)

def state0001_0389 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,4)],[0,5,6,7],808845312⟩

theorem verified0001_0389 : state0001_0389.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0389 (by kernel_check_true)

def state0001_0390 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,0,10)],[0,5,6,7],807370752⟩

theorem verified0001_0390 : state0001_0390.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0390 (by kernel_check_true)

def state0001_0391 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,6)],[0,5,6,7],809828352⟩

theorem verified0001_0391 : state0001_0391.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0391 (by kernel_check_true)

def state0001_0392 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,4)],[0,5,6,7],806879232⟩

theorem verified0001_0392 : state0001_0392.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0392 (by kernel_check_true)

def state0001_0393 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,4)],[0,5,6,7],806879232⟩

theorem verified0001_0393 : state0001_0393.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0393 (by kernel_check_true)

def state0001_0394 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,7)],[0,5,6,7],807862272⟩

theorem verified0001_0394 : state0001_0394.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0394 (by kernel_check_true)

def state0001_0395 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,4)],[0,5,6,7],805896192⟩

theorem verified0001_0395 : state0001_0395.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0395 (by kernel_check_true)

def state0001_0396 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,4)],[0,5,6,7],803930112⟩

theorem verified0001_0396 : state0001_0396.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0396 (by kernel_check_true)

def state0001_0397 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4)],[0,6,7],1115553792⟩

theorem verified0001_0397 : state0001_0397.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0397 (by kernel_check_true)

def state0001_0398 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,10)],[0,6,7],1060995072⟩

theorem verified0001_0398 : state0001_0398.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0398 (by kernel_check_true)

def state0001_0399 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,3)],[0,5,6,7],904200192⟩

private def saved0001_0399 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0397 verified0001_0397 (
    PriceSearch.Saved.insert state0001_0398 verified0001_0398 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0399 : state0001_0399.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0399 state0001_0399 (by kernel_check_true)

def state0001_0400 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,3),(4,1,10)],[0,5,6,7],854065152⟩

theorem verified0001_0400 : state0001_0400.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0400 (by kernel_check_true)

def state0001_0401 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,2)],[0,5,6,7],855048192⟩

theorem verified0001_0401 : state0001_0401.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0401 (by kernel_check_true)

def state0001_0402 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,8)],[0,5,6,7],851116032⟩

theorem verified0001_0402 : state0001_0402.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0402 (by kernel_check_true)

def state0001_0403 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,9)],[0,5,6,7],851116032⟩

theorem verified0001_0403 : state0001_0403.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0403 (by kernel_check_true)

def state0001_0404 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,5)],[0,5,6,7],849149952⟩

theorem verified0001_0404 : state0001_0404.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0404 (by kernel_check_true)

def state0001_0405 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,7)],[0,5,6,7],849149952⟩

theorem verified0001_0405 : state0001_0405.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0405 (by kernel_check_true)

def state0001_0406 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,6)],[0,5,6,7],847183872⟩

theorem verified0001_0406 : state0001_0406.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0406 (by kernel_check_true)

def state0001_0407 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,0)],[0,5,6,7],850132992⟩

theorem verified0001_0407 : state0001_0407.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0407 (by kernel_check_true)

def state0001_0408 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,4)],[0,5,6,7],841285632⟩

theorem verified0001_0408 : state0001_0408.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0408 (by kernel_check_true)

def state0001_0409 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,4,3)],[0,5,6,7],804913152⟩

theorem verified0001_0409 : state0001_0409.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0409 (by kernel_check_true)

def state0001_0410 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,3),(4,10,3)],[0,5,6,7],803930112⟩

theorem verified0001_0410 : state0001_0410.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0410 (by kernel_check_true)

def state0001_0411 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,2,3)],[0,5,6,7],789184512⟩

theorem verified0001_0411 : state0001_0411.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0411 (by kernel_check_true)

def state0001_0412 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,8,3)],[0,5,6,7],799997952⟩

theorem verified0001_0412 : state0001_0412.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0412 (by kernel_check_true)

def state0001_0413 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,9,3)],[0,5,6,7],799997952⟩

theorem verified0001_0413 : state0001_0413.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0413 (by kernel_check_true)

def state0001_0414 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,5,3)],[0,5,6,7],797048832⟩

theorem verified0001_0414 : state0001_0414.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0414 (by kernel_check_true)

def state0001_0415 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,7,3)],[0,5,6,7],797048832⟩

theorem verified0001_0415 : state0001_0415.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0415 (by kernel_check_true)

def state0001_0416 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,6,3)],[0,5,6,7],793116672⟩

theorem verified0001_0416 : state0001_0416.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0416 (by kernel_check_true)

def state0001_0417 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,0,3)],[0,5,6,7],782303232⟩

theorem verified0001_0417 : state0001_0417.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0417 (by kernel_check_true)

def state0001_0418 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,3),(4,10,0)],[0,5,6,7],757727232⟩

theorem verified0001_0418 : state0001_0418.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0418 (by kernel_check_true)

def state0001_0419 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,3),(4,10,2)],[0,5,6,7],758710272⟩

theorem verified0001_0419 : state0001_0419.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0419 (by kernel_check_true)

def state0001_0420 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,3),(4,4,10)],[0,5,6,7],760676352⟩

theorem verified0001_0420 : state0001_0420.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0420 (by kernel_check_true)

def state0001_0421 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,4,2)],[0,5,6,7],775421952⟩

theorem verified0001_0421 : state0001_0421.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0421 (by kernel_check_true)

def state0001_0422 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,4,0)],[0,5,6,7],762642432⟩

theorem verified0001_0422 : state0001_0422.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0422 (by kernel_check_true)

def state0001_0423 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,4)],[0,6,7],1105723392⟩

theorem verified0001_0423 : state0001_0423.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0423 (by kernel_check_true)

def state0001_0424 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,10)],[0,6,7],1061486592⟩

theorem verified0001_0424 : state0001_0424.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0424 (by kernel_check_true)

def state0001_0425 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,8)],[0,6,7],1058537472⟩

theorem verified0001_0425 : state0001_0425.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0425 (by kernel_check_true)

def state0001_0426 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,9)],[0,6,7],1058537472⟩

theorem verified0001_0426 : state0001_0426.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0426 (by kernel_check_true)

def state0001_0427 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3)],[0,5,6,7],906166272⟩

private def saved0001_0427 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0423 verified0001_0423 (
    PriceSearch.Saved.insert state0001_0424 verified0001_0424 (
    PriceSearch.Saved.insert state0001_0425 verified0001_0425 (
    PriceSearch.Saved.insert state0001_0426 verified0001_0426 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0427 : state0001_0427.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0427 state0001_0427 (by kernel_check_true)

def state0001_0428 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,4),(4,1,10)],[0,5,6,7],842760192⟩

theorem verified0001_0428 : state0001_0428.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0428 (by kernel_check_true)

def state0001_0429 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,2)],[0,5,6,7],853082112⟩

theorem verified0001_0429 : state0001_0429.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0429 (by kernel_check_true)

def state0001_0430 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,0)],[0,5,6,7],844234752⟩

theorem verified0001_0430 : state0001_0430.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0430 (by kernel_check_true)

def state0001_0431 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,8)],[0,5,6,7],840302592⟩

theorem verified0001_0431 : state0001_0431.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0431 (by kernel_check_true)

def state0001_0432 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,9)],[0,5,6,7],840302592⟩

theorem verified0001_0432 : state0001_0432.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0432 (by kernel_check_true)

def state0001_0433 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,5)],[0,5,6,7],838336512⟩

theorem verified0001_0433 : state0001_0433.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0433 (by kernel_check_true)

def state0001_0434 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,7)],[0,5,6,7],838336512⟩

theorem verified0001_0434 : state0001_0434.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0434 (by kernel_check_true)

def state0001_0435 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,6)],[0,5,6,7],836370432⟩

theorem verified0001_0435 : state0001_0435.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0435 (by kernel_check_true)

def state0001_0436 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,4)],[0,5,6,7],816709632⟩

theorem verified0001_0436 : state0001_0436.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0436 (by kernel_check_true)

def state0001_0437 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,4),(4,10,3)],[0,5,6,7],802455552⟩

theorem verified0001_0437 : state0001_0437.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0437 (by kernel_check_true)

def state0001_0438 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,2,3)],[0,5,6,7],791150592⟩

theorem verified0001_0438 : state0001_0438.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0438 (by kernel_check_true)

def state0001_0439 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,4,3)],[0,5,6,7],801964032⟩

theorem verified0001_0439 : state0001_0439.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0439 (by kernel_check_true)

def state0001_0440 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,8,3)],[0,5,6,7],799997952⟩

theorem verified0001_0440 : state0001_0440.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0440 (by kernel_check_true)

def state0001_0441 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,9,3)],[0,5,6,7],799997952⟩

theorem verified0001_0441 : state0001_0441.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0441 (by kernel_check_true)

def state0001_0442 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,5,3)],[0,5,6,7],798031872⟩

theorem verified0001_0442 : state0001_0442.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0442 (by kernel_check_true)

def state0001_0443 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,7,3)],[0,5,6,7],799997952⟩

theorem verified0001_0443 : state0001_0443.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0443 (by kernel_check_true)

def state0001_0444 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,6,3)],[0,5,6,7],796065792⟩

theorem verified0001_0444 : state0001_0444.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0444 (by kernel_check_true)

def state0001_0445 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,3)],[0,6],1345093632⟩

theorem verified0001_0445 : state0001_0445.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0445 (by kernel_check_true)

def state0001_0446 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4)],[0,6,7],1120468992⟩

private def saved0001_0446 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0445 verified0001_0445 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0446 : state0001_0446.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0446 state0001_0446 (by kernel_check_true)

def state0001_0447 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,11)],[0,6,7],1068859392⟩

theorem verified0001_0447 : state0001_0447.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
