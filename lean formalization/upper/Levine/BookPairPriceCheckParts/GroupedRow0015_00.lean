import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part007
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part007

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack0015 : PriceSearch.ProgramReplay.Rack := ⟨91,#[
  0x182000211d0c00011d4800611e3800811e3800711f2800411f2800311f6400511fdc009126a8002826a8002726a80025272000242720002327200020273e0029281000262ae000052b1c00082b1c00072b9400682b9400672b9400642b9400632bd000602bee00692c0c00042c0c00032c2a00852c2a00752c2a00092c4800652c4800062c6600582c6600572cc000802cc000702cc000502cde00842cde00732cde00482cde00452cde00372cde00352cfc00892cfc00792cfc00492cfc00392d1a00832d1a00742d1a00592d1a00542d1a00532d1a00472d1a00382d3800872d3800782d47009a2d7400952d9200982d9200972d9200942d9200932db000862db000762db000462db000402db000362db000302dec00432dec00342e6400902ea000962ea0005630f8000231700062322400823224007232600052329c0042329c00323350009239a4001839a400173a1c00103a9400153a9400143a9400133ab200193ad000163f080012,
  0x12bc001019c400501b2c00801b2c00701c1c00601c1c00201c9400901c9400401c9400301fa000181fa00017201800162090001921080012214400142144001321f8001527d4005827d400572888005628c4005228e2005929000087290000782900005429000053297800282978002729b4008629b4007629b4004829b4004629b4003729b4003629d2002929f0008429f0008229f0007329f0007229f0004929f0004729f0003929f000382a0e00892a0e00792a2c00852a2c00832a2c00752a2c00742a2c00682a2c00672a4a009a2a4a00962a4a00692a6800642a6800632a8600982a8600972aa400942aa400932aa400252aa400242aa400232ac200922ae000432ae000422ae000342ae000322b1c00452b1c00352b5800652bb200952bd000262cc00062329c0081329c0071329c0051338c0061338c002134040091340400413404003137100008371000073788000638000009380000053878000238b4000438b40003419c0001,
  0x239c0081239c0071239c0051239c0001248c0061248c002125040091250400412504003127980058279800572810000828100007284c0056284c00502888008728880078288800522888000628a6005928c4005428c4005329000028290000272900000929000005293c0086293c0080293c0076293c0070293c0046293c0036295a00292978008529780082297800752978007229780049297800482978004729780039297800382978003729780002299600892996007929b4008429b4008329b4007429b4007329b4006829b4006729b4000429b4000329d2009a29d2009629d2006929f0006429f0006329f000252a0e00982a0e00972a2c00942a2c00932a2c00602a2c00242a2c00232a2c00202a4a00922a6800452a6800432a6800422a6800352a6800342a6800322aa400902aa400652aa400402aa400302afe00952b5800262c4800622db000182db000172e2800162ea000192edc00102f1800122f5400142f5400132f900015,
  0x182000201d0c00101d4800601dfc00501e3800801e3800701f2800401f2800301fdc009026a8002826a8002726a80025272000242720002327200021273e0029281000262b1c00182b1c00172b9400682b9400672b9400642b9400632bd000612bee00692c0c00142c0c00132c2a00582c2a00572c2a00192c4800652c4800162c4800152c6600852c6600752cc000872cc000812cc000782cc000712cde00842cde00832cde00742cde00732cde00592cde00542cde00532cde00482cde00472cde00382cde00372cfc00892cfc00792cfc00492cfc00392d1a00452d1a00352d47009a2d7400432d7400342d9200982d9200972d9200942d9200932db000952db000862db000762db000512db000462db000412db000362db000312e2800562e6400912ea0009630f800123170006231e800523224008232240072329c0042329c00323350009239a4000839a4000739a400053a1c00013a9400043a9400033ab200093ad000063f080002,
  0x182000411c5800811d0c00011d8400711e3800211eb000611f2800511f2800311f6400912630004626e4004726e4004526e4004326e40042272000492720004027d400482ac200872ae000052afe00862b1c00802b1c00072b3a00832b5800852b5800062b7600822b7600752b9400892bd000022bee00252c0c00702c0c00032c2a00732c2a00572c2a00092c4800262c4800082c8400502ca200792ca200722ca200562ca200522ca200292ca200272cc000362cc000202cde00782cde00762cde00652cde00532cde00372cde00352cfc00962cfc00632cfc00592cfc00392d0b009a2d1a00952d1a00932d1a00692d3800622d3800602d3800232d7400972d7400922d9200282db000302dce00672dec00902dec00322e0a00682e0a00382e2800582e82009830bc00843134000431e8007431e8002432240064329c0054329c003432f6009439a4001739e000163a1c00103a5800123a9400183a9400153a9400133ab200193f440014,
  0x182000301c5800701d0c00101d8400801dc000501e3800201eb000601f2800401f6400902630003626e4003826e4003526e4003426e40032272000392720003127d400372ac200782afe00762b1c00752b1c00712b1c00182b3a00742b5800162b7600722b9400792bb200852bd000122bee00582c0c00812c0c00142c2a00842c2a00252c2a00192c4800262c4800172c4800152c6600822c6600562c6600522c6600282ca200892ca200862ca200542ca200292cc000592cc000462cc000242cc000212cde00872cde00482cfc00962cfc00642cfc00492d0b009a2d1a00942d1a00692d1a00652d1a00452d3800622d3800612d5600952d7400982d7400922d7400572d7400512d7400422d9200682d9200272db000412dec00912e0a00672e0a00472e82009730bc00733134001331e8008331e800233224006332240053329c004332f6009339a4000839a4000539e000063a1c00013a5800023a9400073a9400043ab200093f440003,
  0x182000311c5800711d0c00011d8400811e3800211eb000611f2800511f2800411f6400912630003626e4003826e4003526e4003426e40032272000392720003027d400372ac200782ae000052afe00762b1c00702b1c00082b3a00742b5800752b5800062b7600852b7600722b9400792bd000022bee00252c0c00802c0c00042c2a00842c2a00582c2a00092c4800262c4800072c8400502ca200892ca200822ca200562ca200522ca200292ca200282cc000462cc000202cde00872cde00862cde00652cde00542cde00482cde00452cfc00962cfc00642cfc00592cfc00492d0b009a2d1a00952d1a00942d1a00692d3800622d3800602d3800242d7400982d7400922d9200272db000402dce00682dec00902dec00422e0a00672e0a00472e2800572e82009730bc00733134000331e8008331e8002332240063329c0053329c004332f6009339a4001839e000163a1c00103a5800123a9400173a9400153a9400143ab200193f440013,
  0x182000401c5800801d0c00101d8400701dc000501e3800201eb000601f2800301f6400902630004626e4004726e4004526e4004326e40042272000492720004127d400482ac200872afe00862b1c00852b1c00812b1c00172b3a00832b5800162b7600822b9400892bb200752bd000122bee00572c0c00712c0c00132c2a00732c2a00252c2a00192c4800262c4800182c4800152c6600722c6600562c6600522c6600272ca200792ca200762ca200532ca200292cc000592cc000362cc000232cc000212cde00782cde00372cfc00962cfc00632cfc00392d0b009a2d1a00932d1a00692d1a00652d1a00352d3800622d3800612d5600952d7400972d7400922d7400582d7400512d7400322d9200672d9200282db000312dec00912e0a00682e0a00382e82009830bc00843134001431e8007431e800243224006432240054329c003432f6009439a4000739a4000539e000063a1c00013a5800023a9400083a9400033ab200093f440004]⟩

theorem rack0015_ok : rack0015.valid ledger0015 ranks0015=true := by kernel_check_true

def state0015_0000 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,9)],[2],1552023552⟩

theorem verified0015_0000 : state0015_0000.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0000 (by kernel_check_true)

def state0015_0001 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,2)],[2],1593311232⟩

theorem verified0015_0001 : state0015_0001.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0001 (by kernel_check_true)

def state0015_0002 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,5)],[2],1548091392⟩

theorem verified0015_0002 : state0015_0002.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0002 (by kernel_check_true)

def state0015_0003 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,7)],[2],1546125312⟩

theorem verified0015_0003 : state0015_0003.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0003 (by kernel_check_true)

def state0015_0004 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,8)],[2],1546125312⟩

theorem verified0015_0004 : state0015_0004.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0004 (by kernel_check_true)

def state0015_0005 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,6)],[2],1536294912⟩

theorem verified0015_0005 : state0015_0005.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0005 (by kernel_check_true)

def state0015_0006 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2),(3,0,3)],[2],1534328832⟩

theorem verified0015_0006 : state0015_0006.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0006 (by kernel_check_true)

def state0015_0007 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,9),(3,0,2)],[2],1552023552⟩

theorem verified0015_0007 : state0015_0007.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0007 (by kernel_check_true)

def state0015_0008 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,9),(3,0,9)],[2],1537081344⟩

theorem verified0015_0008 : state0015_0008.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0008 (by kernel_check_true)

def state0015_0009 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,2)],[2,3],1402601472⟩

private def saved0015_0009 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0000 verified0015_0000 (
    PriceSearch.Saved.insert state0015_0001 verified0015_0001 (
    PriceSearch.Saved.insert state0015_0002 verified0015_0002 (
    PriceSearch.Saved.insert state0015_0003 verified0015_0003 (
    PriceSearch.Saved.insert state0015_0004 verified0015_0004 (
    PriceSearch.Saved.insert state0015_0005 verified0015_0005 (
    PriceSearch.Saved.insert state0015_0006 verified0015_0006 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))

theorem verified0015_0009 : state0015_0009.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0009 state0015_0009 (by kernel_check_true)

def state0015_0010 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,5)],[2,3],1369178112⟩

theorem verified0015_0010 : state0015_0010.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0010 (by kernel_check_true)

def state0015_0011 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,9)],[2,3],1374093312⟩

private def saved0015_0011 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0007 verified0015_0007 (
    PriceSearch.Saved.insert state0015_0008 verified0015_0008 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0011 : state0015_0011.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0011 state0015_0011 (by kernel_check_true)

def state0015_0012 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,7)],[2,3],1367212032⟩

theorem verified0015_0012 : state0015_0012.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0012 (by kernel_check_true)

def state0015_0013 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,8)],[2,3],1367212032⟩

theorem verified0015_0013 : state0015_0013.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0013 (by kernel_check_true)

def state0015_0014 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,6)],[2,3],1371144192⟩

theorem verified0015_0014 : state0015_0014.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0014 (by kernel_check_true)

def state0015_0015 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,3)],[2,3],1353449472⟩

theorem verified0015_0015 : state0015_0015.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0015 (by kernel_check_true)

def state0015_0016 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,4)],[2,3],1353449472⟩

theorem verified0015_0016 : state0015_0016.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0016 (by kernel_check_true)

def state0015_0017 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,1,0)],[2,3],1363279872⟩

theorem verified0015_0017 : state0015_0017.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0017 (by kernel_check_true)

def state0015_0018 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,9,2)],[2,3],1309212672⟩

theorem verified0015_0018 : state0015_0018.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0018 (by kernel_check_true)

def state0015_0019 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,3,2)],[2,3],1312161792⟩

theorem verified0015_0019 : state0015_0019.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0019 (by kernel_check_true)

def state0015_0020 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,4,2)],[2,3],1312161792⟩

theorem verified0015_0020 : state0015_0020.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0020 (by kernel_check_true)

def state0015_0021 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,5,2)],[2,3],1302331392⟩

theorem verified0015_0021 : state0015_0021.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0021 (by kernel_check_true)

def state0015_0022 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,7,2)],[2,3],1302331392⟩

theorem verified0015_0022 : state0015_0022.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0022 (by kernel_check_true)

def state0015_0023 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,8,2)],[2,3],1302331392⟩

theorem verified0015_0023 : state0015_0023.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0023 (by kernel_check_true)

def state0015_0024 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,6,2)],[2,3],1304297472⟩

theorem verified0015_0024 : state0015_0024.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0024 (by kernel_check_true)

def state0015_0025 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,0,2)],[2,3],1276772352⟩

theorem verified0015_0025 : state0015_0025.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0025 (by kernel_check_true)

def state0015_0026 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,9,0)],[2,3],1273823232⟩

theorem verified0015_0026 : state0015_0026.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0026 (by kernel_check_true)

def state0015_0027 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,3,9)],[2,3],1269891072⟩

theorem verified0015_0027 : state0015_0027.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0027 (by kernel_check_true)

def state0015_0028 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,4,9)],[2,3],1269891072⟩

theorem verified0015_0028 : state0015_0028.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0028 (by kernel_check_true)

def state0015_0029 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,3,0)],[2,3],1270874112⟩

theorem verified0015_0029 : state0015_0029.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0029 (by kernel_check_true)

def state0015_0030 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,3,6)],[2,3],1268908032⟩

theorem verified0015_0030 : state0015_0030.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0030 (by kernel_check_true)

def state0015_0031 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4),(0,4,0)],[2,3],1270874112⟩

theorem verified0015_0031 : state0015_0031.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0031 (by kernel_check_true)

def state0015_0032 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,9),(0,1,2)],[2,3],1338703872⟩

theorem verified0015_0032 : state0015_0032.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0032 (by kernel_check_true)

def state0015_0033 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1221722112⟩

private def saved0015_0033 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0009 verified0015_0009 (
    PriceSearch.Saved.insert state0015_0010 verified0015_0010 (
    PriceSearch.Saved.insert state0015_0011 verified0015_0011 (
    PriceSearch.Saved.insert state0015_0012 verified0015_0012 (
    PriceSearch.Saved.insert state0015_0013 verified0015_0013 (
    PriceSearch.Saved.insert state0015_0014 verified0015_0014 (
    PriceSearch.Saved.insert state0015_0015 verified0015_0015 (
    PriceSearch.Saved.insert state0015_0016 verified0015_0016 (
    PriceSearch.Saved.insert state0015_0017 verified0015_0017 (
    PriceSearch.Saved.insert state0015_0018 verified0015_0018 (
    PriceSearch.Saved.insert state0015_0019 verified0015_0019 (
    PriceSearch.Saved.insert state0015_0020 verified0015_0020 (
    PriceSearch.Saved.insert state0015_0021 verified0015_0021 (
    PriceSearch.Saved.insert state0015_0022 verified0015_0022 (
    PriceSearch.Saved.insert state0015_0023 verified0015_0023 (
    PriceSearch.Saved.insert state0015_0024 verified0015_0024 (
    PriceSearch.Saved.insert state0015_0025 verified0015_0025 (
    PriceSearch.Saved.insert state0015_0026 verified0015_0026 (
    PriceSearch.Saved.insert state0015_0027 verified0015_0027 (
    PriceSearch.Saved.insert state0015_0028 verified0015_0028 (
    PriceSearch.Saved.insert state0015_0029 verified0015_0029 (
    PriceSearch.Saved.insert state0015_0030 verified0015_0030 (
    PriceSearch.Saved.insert state0015_0031 verified0015_0031 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))))))))))))))))))

theorem verified0015_0033 : state0015_0033.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0033 state0015_0033 (by kernel_check_true)

def state0015_0034 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,8)],[0,2,3],1141112832⟩

theorem verified0015_0034 : state0015_0034.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0034 (by kernel_check_true)

def state0015_0035 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,6)],[0,2,3],1139146752⟩

theorem verified0015_0035 : state0015_0035.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0035 (by kernel_check_true)

def state0015_0036 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,5)],[0,2,3],1139146752⟩

theorem verified0015_0036 : state0015_0036.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0036 (by kernel_check_true)

def state0015_0037 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,7)],[0,2,3],1135214592⟩

theorem verified0015_0037 : state0015_0037.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0037 (by kernel_check_true)

def state0015_0038 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,2)],[0,2,3],1131282432⟩

theorem verified0015_0038 : state0015_0038.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0038 (by kernel_check_true)

def state0015_0039 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,3)],[0,2,3],1135214592⟩

theorem verified0015_0039 : state0015_0039.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0039 (by kernel_check_true)

def state0015_0040 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1142095872⟩

private def saved0015_0040 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0032 verified0015_0032 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0040 : state0015_0040.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0040 state0015_0040 (by kernel_check_true)

def state0015_0041 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,0,1)],[0,2,3],1109655552⟩

theorem verified0015_0041 : state0015_0041.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0041 (by kernel_check_true)

def state0015_0042 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,3,4)],[0,2,3],1109655552⟩

theorem verified0015_0042 : state0015_0042.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0042 (by kernel_check_true)

def state0015_0043 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,9,4)],[0,2,3],1114570752⟩

theorem verified0015_0043 : state0015_0043.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0043 (by kernel_check_true)

def state0015_0044 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,5,4)],[0,2,3],1109655552⟩

theorem verified0015_0044 : state0015_0044.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0044 (by kernel_check_true)

def state0015_0045 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,6,4)],[0,2,3],1109655552⟩

theorem verified0015_0045 : state0015_0045.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0045 (by kernel_check_true)

def state0015_0046 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3),(7,1,4)],[0,2,3],1103757312⟩

theorem verified0015_0046 : state0015_0046.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0046 (by kernel_check_true)

def state0015_0047 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,9),(0,1,2)],[2,3,7],1111621632⟩

theorem verified0015_0047 : state0015_0047.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0047 (by kernel_check_true)

def state0015_0048 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(4,1,4),(5,0,3),(6,1,9),(0,1,10)],[2,3,7],1064435712⟩

theorem verified0015_0048 : state0015_0048.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0048 (by kernel_check_true)

def state0015_0049 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,5),(7,0,4)],[0,2,3],1139146752⟩

theorem verified0015_0049 : state0015_0049.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0049 (by kernel_check_true)

def state0015_0050 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,7),(7,0,4)],[0,2,3],1141112832⟩

theorem verified0015_0050 : state0015_0050.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0050 (by kernel_check_true)

def state0015_0051 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,6),(7,0,4)],[0,2,3],1139146752⟩

theorem verified0015_0051 : state0015_0051.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0051 (by kernel_check_true)

def state0015_0052 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,8),(0,1,2)],[2,3,7],1105723392⟩

theorem verified0015_0052 : state0015_0052.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0052 (by kernel_check_true)

def state0015_0053 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,1,9)],[0,2,3,7],906166272⟩

private def saved0015_0053 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0047 verified0015_0047 (
    PriceSearch.Saved.insert state0015_0048 verified0015_0048 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0053 : state0015_0053.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0053 state0015_0053 (by kernel_check_true)

def state0015_0054 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,2)],[0,2,3,7],897318912⟩

theorem verified0015_0054 : state0015_0054.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0054 (by kernel_check_true)

def state0015_0055 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,3)],[0,2,3,7],983826432⟩

private def saved0015_0055 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0033 verified0015_0033 (
    PriceSearch.Saved.insert state0015_0034 verified0015_0034 (
    PriceSearch.Saved.insert state0015_0035 verified0015_0035 (
    PriceSearch.Saved.insert state0015_0036 verified0015_0036 (
    PriceSearch.Saved.insert state0015_0037 verified0015_0037 (
    PriceSearch.Saved.insert state0015_0038 verified0015_0038 (
    PriceSearch.Saved.insert state0015_0039 verified0015_0039 (
    PriceSearch.Saved.insert state0015_0040 verified0015_0040 (
    PriceSearch.Saved.insert state0015_0041 verified0015_0041 (
    PriceSearch.Saved.insert state0015_0042 verified0015_0042 (
    PriceSearch.Saved.insert state0015_0043 verified0015_0043 (
    PriceSearch.Saved.insert state0015_0044 verified0015_0044 (
    PriceSearch.Saved.insert state0015_0045 verified0015_0045 (
    PriceSearch.Saved.insert state0015_0046 verified0015_0046 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))))))

theorem verified0015_0055 : state0015_0055.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0055 state0015_0055 (by kernel_check_true)

def state0015_0056 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,4)],[0,2,3,7],897318912⟩

theorem verified0015_0056 : state0015_0056.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0056 (by kernel_check_true)

def state0015_0057 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,7)],[0,2,3,7],904200192⟩

private def saved0015_0057 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0050 verified0015_0050 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0057 : state0015_0057.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0057 state0015_0057 (by kernel_check_true)

def state0015_0058 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,8)],[0,2,3,7],898301952⟩

private def saved0015_0058 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0052 verified0015_0052 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0058 : state0015_0058.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0058 state0015_0058 (by kernel_check_true)

def state0015_0059 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,6)],[0,2,3,7],903217152⟩

private def saved0015_0059 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0051 verified0015_0051 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0059 : state0015_0059.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0059 state0015_0059 (by kernel_check_true)

def state0015_0060 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,5)],[0,2,3,7],904200192⟩

private def saved0015_0060 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0049 verified0015_0049 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0060 : state0015_0060.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0060 state0015_0060 (by kernel_check_true)

def state0015_0061 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,1,0)],[0,2,3,7],875692032⟩

theorem verified0015_0061 : state0015_0061.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0061 (by kernel_check_true)

def state0015_0062 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,9,3)],[0,2,3,7],876675072⟩

theorem verified0015_0062 : state0015_0062.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0062 (by kernel_check_true)

def state0015_0063 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,4,3)],[0,2,3,7],871759872⟩

theorem verified0015_0063 : state0015_0063.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0064 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,6,3)],[0,2,3,7],871759872⟩

theorem verified0015_0064 : state0015_0064.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0064 (by kernel_check_true)

def state0015_0065 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,5,3)],[0,2,3,7],871759872⟩

theorem verified0015_0065 : state0015_0065.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0065 (by kernel_check_true)

def state0015_0066 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,2,3)],[0,2,3,7],865861632⟩

theorem verified0015_0066 : state0015_0066.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0066 (by kernel_check_true)

def state0015_0067 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,3)],[0,2,3,7],865861632⟩

theorem verified0015_0067 : state0015_0067.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0067 (by kernel_check_true)

def state0015_0068 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,8,3)],[0,2,3,7],867827712⟩

theorem verified0015_0068 : state0015_0068.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0068 (by kernel_check_true)

def state0015_0069 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,7,3)],[0,2,3,7],859963392⟩

theorem verified0015_0069 : state0015_0069.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0069 (by kernel_check_true)

def state0015_0070 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,0,9)],[0,2,3,7],800980992⟩

theorem verified0015_0070 : state0015_0070.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0070 (by kernel_check_true)

def state0015_0071 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,6)],[0,2,3,7],799014912⟩

theorem verified0015_0071 : state0015_0071.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0071 (by kernel_check_true)

def state0015_0072 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,9,7)],[0,2,3,7],788692992⟩

theorem verified0015_0072 : state0015_0072.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0072 (by kernel_check_true)

def state0015_0073 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,4,9)],[0,2,3,7],786235392⟩

theorem verified0015_0073 : state0015_0073.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0073 (by kernel_check_true)

def state0015_0074 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,7)],[0,2,3,7],797048832⟩

theorem verified0015_0074 : state0015_0074.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0074 (by kernel_check_true)

def state0015_0075 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,5,7)],[0,2,3,7],792133632⟩

theorem verified0015_0075 : state0015_0075.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0075 (by kernel_check_true)

def state0015_0076 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,4,7)],[0,2,3,7],788201472⟩

theorem verified0015_0076 : state0015_0076.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0076 (by kernel_check_true)

def state0015_0077 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,2,7)],[0,2,3,7],789184512⟩

theorem verified0015_0077 : state0015_0077.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0077 (by kernel_check_true)

def state0015_0078 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,8,6)],[0,2,3,7],787218432⟩

theorem verified0015_0078 : state0015_0078.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0078 (by kernel_check_true)

def state0015_0079 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,4,6)],[0,2,3,7],787218432⟩

theorem verified0015_0079 : state0015_0079.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0079 (by kernel_check_true)

def state0015_0080 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,4)],[0,2,3,7],793116672⟩

theorem verified0015_0080 : state0015_0080.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0080 (by kernel_check_true)

def state0015_0081 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,2)],[0,2,3,7],787218432⟩

theorem verified0015_0081 : state0015_0081.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0081 (by kernel_check_true)

def state0015_0082 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,8)],[0,2,3,7],793116672⟩

theorem verified0015_0082 : state0015_0082.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0082 (by kernel_check_true)

def state0015_0083 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,3),(6,0,5)],[0,2,3,7],795082752⟩

theorem verified0015_0083 : state0015_0083.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0083 (by kernel_check_true)

def state0015_0084 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(4,1,4),(5,0,3),(6,9,10)],[0,2,3,7],783286272⟩

theorem verified0015_0084 : state0015_0084.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0084 (by kernel_check_true)

def state0015_0085 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,9,2)],[0,2,3,7],782303232⟩

theorem verified0015_0085 : state0015_0085.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0085 (by kernel_check_true)

def state0015_0086 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,3),(6,9,8)],[0,2,3,7],782794752⟩

theorem verified0015_0086 : state0015_0086.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0086 (by kernel_check_true)

def state0015_0087 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,3),(0,1,2)],[2,3,7],1113587712⟩

theorem verified0015_0087 : state0015_0087.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0087 (by kernel_check_true)

def state0015_0088 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(4,1,4),(5,0,9),(6,1,3),(0,1,10)],[2,3,7],1064435712⟩

theorem verified0015_0088 : state0015_0088.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0088 (by kernel_check_true)

def state0015_0089 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,3)],[0,2,3,7],906166272⟩

private def saved0015_0089 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0087 verified0015_0087 (
    PriceSearch.Saved.insert state0015_0088 verified0015_0088 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0089 : state0015_0089.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0089 state0015_0089 (by kernel_check_true)

def state0015_0090 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,9)],[0,2,3,7],880607232⟩

theorem verified0015_0090 : state0015_0090.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0090 (by kernel_check_true)

def state0015_0091 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(4,1,4),(5,0,9),(6,1,10)],[0,2,3,7],854556672⟩

theorem verified0015_0091 : state0015_0091.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0091 (by kernel_check_true)

def state0015_0092 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,5)],[0,2,3,7],852099072⟩

theorem verified0015_0092 : state0015_0092.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0092 (by kernel_check_true)

def state0015_0093 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,6)],[0,2,3,7],852099072⟩

theorem verified0015_0093 : state0015_0093.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0093 (by kernel_check_true)

def state0015_0094 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,7)],[0,2,3,7],851116032⟩

theorem verified0015_0094 : state0015_0094.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0094 (by kernel_check_true)

def state0015_0095 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,8)],[0,2,3,7],848166912⟩

theorem verified0015_0095 : state0015_0095.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0095 (by kernel_check_true)

def state0015_0096 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,9),(6,1,4)],[0,2,3,7],847183872⟩

theorem verified0015_0096 : state0015_0096.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0096 (by kernel_check_true)

def state0015_0097 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,4),(6,1,3),(7,0,4)],[0,2,3],1135214592⟩

theorem verified0015_0097 : state0015_0097.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0097 (by kernel_check_true)

def state0015_0098 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,4),(6,1,3)],[0,2,3,7],901251072⟩

private def saved0015_0098 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0097 verified0015_0097 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0098 : state0015_0098.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0098 state0015_0098 (by kernel_check_true)

def state0015_0099 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,4),(6,1,9)],[0,2,3,7],851116032⟩

theorem verified0015_0099 : state0015_0099.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0099 (by kernel_check_true)

def state0015_0100 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,4),(6,1,4)],[0,2,3,7],869793792⟩

theorem verified0015_0100 : state0015_0100.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0100 (by kernel_check_true)

def state0015_0101 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,4),(6,1,5)],[0,2,3,7],850132992⟩

theorem verified0015_0101 : state0015_0101.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0101 (by kernel_check_true)

def state0015_0102 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,4),(6,1,7)],[0,2,3,7],848166912⟩

theorem verified0015_0102 : state0015_0102.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0102 (by kernel_check_true)

def state0015_0103 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,7),(6,1,3),(7,0,4)],[0,2,3],1141112832⟩

theorem verified0015_0103 : state0015_0103.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0103 (by kernel_check_true)

def state0015_0104 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,7),(6,1,3)],[0,2,3,7],904200192⟩

private def saved0015_0104 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0103 verified0015_0103 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0104 : state0015_0104.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0104 state0015_0104 (by kernel_check_true)

def state0015_0105 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,7),(6,1,7)],[0,2,3,7],873725952⟩

theorem verified0015_0105 : state0015_0105.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0105 (by kernel_check_true)

def state0015_0106 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,7),(6,1,9)],[0,2,3,7],851116032⟩

theorem verified0015_0106 : state0015_0106.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0106 (by kernel_check_true)

def state0015_0107 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,7),(6,1,5)],[0,2,3,7],851116032⟩

theorem verified0015_0107 : state0015_0107.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0107 (by kernel_check_true)

def state0015_0108 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,7),(6,1,6)],[0,2,3,7],849149952⟩

theorem verified0015_0108 : state0015_0108.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0108 (by kernel_check_true)

def state0015_0109 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,7),(6,1,8)],[0,2,3,7],843251712⟩

theorem verified0015_0109 : state0015_0109.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0109 (by kernel_check_true)

def state0015_0110 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,2),(6,1,3)],[0,2,3,7],897318912⟩

theorem verified0015_0110 : state0015_0110.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0110 (by kernel_check_true)

def state0015_0111 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,2),(6,1,2)],[0,2,3,7],857997312⟩

theorem verified0015_0111 : state0015_0111.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0111 (by kernel_check_true)

def state0015_0112 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,2),(6,1,9)],[0,2,3,7],843251712⟩

theorem verified0015_0112 : state0015_0112.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0112 (by kernel_check_true)

def state0015_0113 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,2),(6,1,5)],[0,2,3,7],841285632⟩

theorem verified0015_0113 : state0015_0113.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0113 (by kernel_check_true)

def state0015_0114 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,1),(0,1,2)],[2,3,6,7],909115392⟩

theorem verified0015_0114 : state0015_0114.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0114 (by kernel_check_true)

def state0015_0115 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,1),(0,1,5)],[2,3,6,7],848166912⟩

theorem verified0015_0115 : state0015_0115.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0115 (by kernel_check_true)

def state0015_0116 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,6),(6,1,3),(7,0,4)],[0,2,3],1139146752⟩

theorem verified0015_0116 : state0015_0116.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0116 (by kernel_check_true)

def state0015_0117 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,6),(6,1,3)],[0,2,3,7],903217152⟩

private def saved0015_0117 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0116 verified0015_0116 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0117 : state0015_0117.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0117 state0015_0117 (by kernel_check_true)

def state0015_0118 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,6),(6,1,6)],[0,2,3,7],875692032⟩

theorem verified0015_0118 : state0015_0118.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0118 (by kernel_check_true)

def state0015_0119 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,6),(6,1,9)],[0,2,3,7],852099072⟩

theorem verified0015_0119 : state0015_0119.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0119 (by kernel_check_true)

def state0015_0120 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,6),(6,1,5)],[0,2,3,7],849149952⟩

theorem verified0015_0120 : state0015_0120.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0120 (by kernel_check_true)

def state0015_0121 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,6),(6,1,7)],[0,2,3,7],849149952⟩

theorem verified0015_0121 : state0015_0121.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0121 (by kernel_check_true)

def state0015_0122 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,6),(6,1,8)],[0,2,3,7],847183872⟩

theorem verified0015_0122 : state0015_0122.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0122 (by kernel_check_true)

def state0015_0123 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,5),(6,1,3),(7,0,4)],[0,2,3],1139146752⟩

theorem verified0015_0123 : state0015_0123.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0123 (by kernel_check_true)

def state0015_0124 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,5),(6,1,3)],[0,2,3,7],902234112⟩

private def saved0015_0124 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0123 verified0015_0123 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0124 : state0015_0124.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0124 state0015_0124 (by kernel_check_true)

def state0015_0125 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,5),(6,1,5)],[0,2,3,7],873725952⟩

theorem verified0015_0125 : state0015_0125.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0125 (by kernel_check_true)

def state0015_0126 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,5),(6,1,9)],[0,2,3,7],850132992⟩

theorem verified0015_0126 : state0015_0126.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0126 (by kernel_check_true)

def state0015_0127 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,5),(6,1,7)],[0,2,3,7],849149952⟩

theorem verified0015_0127 : state0015_0127.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0128 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,5),(6,1,6)],[0,2,3,7],847183872⟩

theorem verified0015_0128 : state0015_0128.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0128 (by kernel_check_true)

def state0015_0129 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,4),(5,0,8),(6,1,3),(7,0,4)],[0,2,3],1135214592⟩

theorem verified0015_0129 : state0015_0129.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0129 (by kernel_check_true)

def state0015_0130 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,8),(6,1,3)],[0,2,3,7],900268032⟩

private def saved0015_0130 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0129 verified0015_0129 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0130 : state0015_0130.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0130 state0015_0130 (by kernel_check_true)

def state0015_0131 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,8),(6,1,8)],[0,2,3,7],869793792⟩

theorem verified0015_0131 : state0015_0131.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0131 (by kernel_check_true)

def state0015_0132 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(5,0,8),(6,1,9)],[0,2,3,7],850132992⟩

theorem verified0015_0132 : state0015_0132.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0132 (by kernel_check_true)

def state0015_0133 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,8),(6,1,6)],[0,2,3,7],849149952⟩

theorem verified0015_0133 : state0015_0133.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0133 (by kernel_check_true)

def state0015_0134 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,4),(5,0,8),(6,1,5)],[0,2,3,7],850132992⟩

theorem verified0015_0134 : state0015_0134.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0134 (by kernel_check_true)

def state0015_0135 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,3)],[0,2,3,6,7],745930752⟩

private def saved0015_0135 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0053 verified0015_0053 (
    PriceSearch.Saved.insert state0015_0054 verified0015_0054 (
    PriceSearch.Saved.insert state0015_0055 verified0015_0055 (
    PriceSearch.Saved.insert state0015_0056 verified0015_0056 (
    PriceSearch.Saved.insert state0015_0057 verified0015_0057 (
    PriceSearch.Saved.insert state0015_0058 verified0015_0058 (
    PriceSearch.Saved.insert state0015_0059 verified0015_0059 (
    PriceSearch.Saved.insert state0015_0060 verified0015_0060 (
    PriceSearch.Saved.insert state0015_0061 verified0015_0061 (
    PriceSearch.Saved.insert state0015_0062 verified0015_0062 (
    PriceSearch.Saved.insert state0015_0063 verified0015_0063 (
    PriceSearch.Saved.insert state0015_0064 verified0015_0064 (
    PriceSearch.Saved.insert state0015_0065 verified0015_0065 (
    PriceSearch.Saved.insert state0015_0066 verified0015_0066 (
    PriceSearch.Saved.insert state0015_0067 verified0015_0067 (
    PriceSearch.Saved.insert state0015_0068 verified0015_0068 (
    PriceSearch.Saved.insert state0015_0069 verified0015_0069 (
    PriceSearch.Saved.insert state0015_0070 verified0015_0070 (
    PriceSearch.Saved.insert state0015_0071 verified0015_0071 (
    PriceSearch.Saved.insert state0015_0072 verified0015_0072 (
    PriceSearch.Saved.insert state0015_0073 verified0015_0073 (
    PriceSearch.Saved.insert state0015_0074 verified0015_0074 (
    PriceSearch.Saved.insert state0015_0075 verified0015_0075 (
    PriceSearch.Saved.insert state0015_0076 verified0015_0076 (
    PriceSearch.Saved.insert state0015_0077 verified0015_0077 (
    PriceSearch.Saved.insert state0015_0078 verified0015_0078 (
    PriceSearch.Saved.insert state0015_0079 verified0015_0079 (
    PriceSearch.Saved.insert state0015_0080 verified0015_0080 (
    PriceSearch.Saved.insert state0015_0081 verified0015_0081 (
    PriceSearch.Saved.insert state0015_0082 verified0015_0082 (
    PriceSearch.Saved.insert state0015_0083 verified0015_0083 (
    PriceSearch.Saved.insert state0015_0084 verified0015_0084 (
    PriceSearch.Saved.insert state0015_0085 verified0015_0085 (
    PriceSearch.Saved.insert state0015_0086 verified0015_0086 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))))))))))))))))))))))))))

theorem verified0015_0135 : state0015_0135.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0135 state0015_0135 (by kernel_check_true)

def state0015_0136 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,5)],[0,2,3,6,7],681050112⟩

private def saved0015_0136 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0124 verified0015_0124 (
    PriceSearch.Saved.insert state0015_0125 verified0015_0125 (
    PriceSearch.Saved.insert state0015_0126 verified0015_0126 (
    PriceSearch.Saved.insert state0015_0127 verified0015_0127 (
    PriceSearch.Saved.insert state0015_0128 verified0015_0128 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))

theorem verified0015_0136 : state0015_0136.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0136 state0015_0136 (by kernel_check_true)

def state0015_0137 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,8)],[0,2,3,6,7],679084032⟩

private def saved0015_0137 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0130 verified0015_0130 (
    PriceSearch.Saved.insert state0015_0131 verified0015_0131 (
    PriceSearch.Saved.insert state0015_0132 verified0015_0132 (
    PriceSearch.Saved.insert state0015_0133 verified0015_0133 (
    PriceSearch.Saved.insert state0015_0134 verified0015_0134 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))

theorem verified0015_0137 : state0015_0137.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0137 state0015_0137 (by kernel_check_true)

def state0015_0138 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,0,9)],[0,2,3,6,7],687931392⟩

private def saved0015_0138 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0089 verified0015_0089 (
    PriceSearch.Saved.insert state0015_0090 verified0015_0090 (
    PriceSearch.Saved.insert state0015_0091 verified0015_0091 (
    PriceSearch.Saved.insert state0015_0092 verified0015_0092 (
    PriceSearch.Saved.insert state0015_0093 verified0015_0093 (
    PriceSearch.Saved.insert state0015_0094 verified0015_0094 (
    PriceSearch.Saved.insert state0015_0095 verified0015_0095 (
    PriceSearch.Saved.insert state0015_0096 verified0015_0096 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))

theorem verified0015_0138 : state0015_0138.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0138 state0015_0138 (by kernel_check_true)

def state0015_0139 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,2)],[0,2,3,6,7],673185792⟩

private def saved0015_0139 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0110 verified0015_0110 (
    PriceSearch.Saved.insert state0015_0111 verified0015_0111 (
    PriceSearch.Saved.insert state0015_0112 verified0015_0112 (
    PriceSearch.Saved.insert state0015_0113 verified0015_0113 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0139 : state0015_0139.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0139 state0015_0139 (by kernel_check_true)

def state0015_0140 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,7)],[0,2,3,6,7],683016192⟩

private def saved0015_0140 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0104 verified0015_0104 (
    PriceSearch.Saved.insert state0015_0105 verified0015_0105 (
    PriceSearch.Saved.insert state0015_0106 verified0015_0106 (
    PriceSearch.Saved.insert state0015_0107 verified0015_0107 (
    PriceSearch.Saved.insert state0015_0108 verified0015_0108 (
    PriceSearch.Saved.insert state0015_0109 verified0015_0109 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))

theorem verified0015_0140 : state0015_0140.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0140 state0015_0140 (by kernel_check_true)

def state0015_0141 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,1)],[0,2,3,6,7],677117952⟩

private def saved0015_0141 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0114 verified0015_0114 (
    PriceSearch.Saved.insert state0015_0115 verified0015_0115 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0141 : state0015_0141.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0141 state0015_0141 (by kernel_check_true)

def state0015_0142 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,3)],[0,2,3,6,7],637796352⟩

theorem verified0015_0142 : state0015_0142.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0142 (by kernel_check_true)

def state0015_0143 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,6)],[0,2,3,6,7],686948352⟩

private def saved0015_0143 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0117 verified0015_0117 (
    PriceSearch.Saved.insert state0015_0118 verified0015_0118 (
    PriceSearch.Saved.insert state0015_0119 verified0015_0119 (
    PriceSearch.Saved.insert state0015_0120 verified0015_0120 (
    PriceSearch.Saved.insert state0015_0121 verified0015_0121 (
    PriceSearch.Saved.insert state0015_0122 verified0015_0122 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))

theorem verified0015_0143 : state0015_0143.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0143 state0015_0143 (by kernel_check_true)

def state0015_0144 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,0,4)],[0,2,3,6,7],679084032⟩

private def saved0015_0144 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0098 verified0015_0098 (
    PriceSearch.Saved.insert state0015_0099 verified0015_0099 (
    PriceSearch.Saved.insert state0015_0100 verified0015_0100 (
    PriceSearch.Saved.insert state0015_0101 verified0015_0101 (
    PriceSearch.Saved.insert state0015_0102 verified0015_0102 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))

theorem verified0015_0144 : state0015_0144.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0144 state0015_0144 (by kernel_check_true)

def state0015_0145 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,4,3)],[0,2,3,6,7],633864192⟩

theorem verified0015_0145 : state0015_0145.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0145 (by kernel_check_true)

def state0015_0146 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,3)],[0,2,3,6,7],620101632⟩

theorem verified0015_0146 : state0015_0146.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0146 (by kernel_check_true)

def state0015_0147 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,6,3)],[0,2,3,6,7],631898112⟩

theorem verified0015_0147 : state0015_0147.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0147 (by kernel_check_true)

def state0015_0148 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,2,3)],[0,2,3,6,7],627965952⟩

theorem verified0015_0148 : state0015_0148.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0148 (by kernel_check_true)

def state0015_0149 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,5,3)],[0,2,3,6,7],633864192⟩

theorem verified0015_0149 : state0015_0149.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0149 (by kernel_check_true)

def state0015_0150 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,8,3)],[0,2,3,6,7],629932032⟩

theorem verified0015_0150 : state0015_0150.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0150 (by kernel_check_true)

def state0015_0151 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,7,3)],[0,2,3,6,7],622067712⟩

theorem verified0015_0151 : state0015_0151.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0151 (by kernel_check_true)

def state0015_0152 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,1,9)],[0,2,3,6,7],562102272⟩

theorem verified0015_0152 : state0015_0152.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0152 (by kernel_check_true)

def state0015_0153 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,5)],[0,2,3,6,7],561119232⟩

theorem verified0015_0153 : state0015_0153.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0153 (by kernel_check_true)

def state0015_0154 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,6)],[0,2,3,6,7],561119232⟩

theorem verified0015_0154 : state0015_0154.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0154 (by kernel_check_true)

def state0015_0155 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,7)],[0,2,3,6,7],574881792⟩

theorem verified0015_0155 : state0015_0155.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0155 (by kernel_check_true)

def state0015_0156 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,2,7)],[0,2,3,6,7],582746112⟩

theorem verified0015_0156 : state0015_0156.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0156 (by kernel_check_true)

def state0015_0157 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,7)],[0,2,3,6,7],557187072⟩

theorem verified0015_0157 : state0015_0157.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0157 (by kernel_check_true)

def state0015_0158 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,4,6)],[0,2,3,6,7],570949632⟩

theorem verified0015_0158 : state0015_0158.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0158 (by kernel_check_true)

def state0015_0159 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,2,9)],[0,2,3,6,7],578813952⟩

theorem verified0015_0159 : state0015_0159.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0159 (by kernel_check_true)

def state0015_0160 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,4,7)],[0,2,3,6,7],567017472⟩

theorem verified0015_0160 : state0015_0160.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0160 (by kernel_check_true)

def state0015_0161 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,6,8)],[0,2,3,6,7],568983552⟩

theorem verified0015_0161 : state0015_0161.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0161 (by kernel_check_true)

def state0015_0162 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,4,2)],[0,2,3,6,7],561119232⟩

theorem verified0015_0162 : state0015_0162.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0162 (by kernel_check_true)

def state0015_0163 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,5,7)],[0,2,3,6,7],572915712⟩

theorem verified0015_0163 : state0015_0163.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0163 (by kernel_check_true)

def state0015_0164 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,4),(5,9,10)],[0,2,3,6,7],569966592⟩

theorem verified0015_0164 : state0015_0164.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0164 (by kernel_check_true)

def state0015_0165 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,2,4)],[0,2,3,6,7],582746112⟩

theorem verified0015_0165 : state0015_0165.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0165 (by kernel_check_true)

def state0015_0166 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,8,6)],[0,2,3,6,7],574881792⟩

theorem verified0015_0166 : state0015_0166.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0166 (by kernel_check_true)

def state0015_0167 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,2,8)],[0,2,3,6,7],576847872⟩

theorem verified0015_0167 : state0015_0167.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0167 (by kernel_check_true)

def state0015_0168 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,4)],[0,2,3,6,7],555220992⟩

theorem verified0015_0168 : state0015_0168.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0168 (by kernel_check_true)

def state0015_0169 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,8)],[0,2,3,6,7],555220992⟩

theorem verified0015_0169 : state0015_0169.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0169 (by kernel_check_true)

def state0015_0170 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,2)],[0,2,3,6,7],561119232⟩

theorem verified0015_0170 : state0015_0170.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0170 (by kernel_check_true)

def state0015_0171 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,8)],[0,2,3,6,7],571932672⟩

theorem verified0015_0171 : state0015_0171.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0171 (by kernel_check_true)

def state0015_0172 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,5)],[0,2,3,6,7],569966592⟩

theorem verified0015_0172 : state0015_0172.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0172 (by kernel_check_true)

def state0015_0173 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,4)],[0,2,3,6,7],571932672⟩

theorem verified0015_0173 : state0015_0173.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0173 (by kernel_check_true)

def state0015_0174 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,4,9)],[0,2,3,6,7],568000512⟩

theorem verified0015_0174 : state0015_0174.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0174 (by kernel_check_true)

def state0015_0175 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,9,6)],[0,2,3,6,7],574881792⟩

theorem verified0015_0175 : state0015_0175.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0175 (by kernel_check_true)

def state0015_0176 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,5,9)],[0,2,3,6,7],569966592⟩

theorem verified0015_0176 : state0015_0176.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0176 (by kernel_check_true)

def state0015_0177 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,8,9)],[0,2,3,6,7],568000512⟩

theorem verified0015_0177 : state0015_0177.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0177 (by kernel_check_true)

def state0015_0178 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,7,9)],[0,2,3,6,7],565051392⟩

theorem verified0015_0178 : state0015_0178.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0178 (by kernel_check_true)

def state0015_0179 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,6,7)],[0,2,3,6,7],568983552⟩

theorem verified0015_0179 : state0015_0179.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0179 (by kernel_check_true)

def state0015_0180 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(5,6,9)],[0,2,3,6,7],565051392⟩

theorem verified0015_0180 : state0015_0180.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0180 (by kernel_check_true)

def state0015_0181 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,2,6)],[0,2,3,6,7],570949632⟩

theorem verified0015_0181 : state0015_0181.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0181 (by kernel_check_true)

def state0015_0182 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,4,5)],[0,2,3,6,7],563085312⟩

theorem verified0015_0182 : state0015_0182.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0182 (by kernel_check_true)

def state0015_0183 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,6,4)],[0,2,3,6,7],565051392⟩

theorem verified0015_0183 : state0015_0183.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0183 (by kernel_check_true)

def state0015_0184 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,8,7)],[0,2,3,6,7],565051392⟩

theorem verified0015_0184 : state0015_0184.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0184 (by kernel_check_true)

def state0015_0185 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,8,2)],[0,2,3,6,7],555220992⟩

theorem verified0015_0185 : state0015_0185.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0185 (by kernel_check_true)

def state0015_0186 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,2,5)],[0,2,3,6,7],572915712⟩

theorem verified0015_0186 : state0015_0186.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0186 (by kernel_check_true)

def state0015_0187 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,8,4)],[0,2,3,6,7],565051392⟩

theorem verified0015_0187 : state0015_0187.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0187 (by kernel_check_true)

def state0015_0188 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,1,2)],[0,2,3,6,7],547356672⟩

theorem verified0015_0188 : state0015_0188.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0188 (by kernel_check_true)

def state0015_0189 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,7,5)],[0,2,3,6,7],563085312⟩

theorem verified0015_0189 : state0015_0189.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0189 (by kernel_check_true)

def state0015_0190 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,6,5)],[0,2,3,6,7],563085312⟩

theorem verified0015_0190 : state0015_0190.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0190 (by kernel_check_true)

def state0015_0191 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,4,8)],[0,2,3,6,7],565051392⟩

theorem verified0015_0191 : state0015_0191.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0192 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,4),(5,5,4)],[0,2,3,6,7],567017472⟩

theorem verified0015_0192 : state0015_0192.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0192 (by kernel_check_true)

def state0015_0193 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,4),(0,1,2)],[2,3],1338703872⟩

theorem verified0015_0193 : state0015_0193.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0193 (by kernel_check_true)

def state0015_0194 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1114570752⟩

theorem verified0015_0194 : state0015_0194.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0194 (by kernel_check_true)

def state0015_0195 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1142095872⟩

private def saved0015_0195 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0193 verified0015_0193 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0195 : state0015_0195.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0195 state0015_0195 (by kernel_check_true)

def state0015_0196 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,10)],[0,2,3],1088520192⟩

theorem verified0015_0196 : state0015_0196.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0196 (by kernel_check_true)

def state0015_0197 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,8)],[0,2,3],1083113472⟩

theorem verified0015_0197 : state0015_0197.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0197 (by kernel_check_true)

def state0015_0198 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,6)],[0,2,3],1086062592⟩

theorem verified0015_0198 : state0015_0198.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0198 (by kernel_check_true)

def state0015_0199 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3),(7,0,5)],[0,2,3],1085079552⟩

theorem verified0015_0199 : state0015_0199.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0199 (by kernel_check_true)

def state0015_0200 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,3)],[0,2,3,7],926810112⟩

private def saved0015_0200 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0194 verified0015_0194 (
    PriceSearch.Saved.insert state0015_0195 verified0015_0195 (
    PriceSearch.Saved.insert state0015_0196 verified0015_0196 (
    PriceSearch.Saved.insert state0015_0197 verified0015_0197 (
    PriceSearch.Saved.insert state0015_0198 verified0015_0198 (
    PriceSearch.Saved.insert state0015_0199 verified0015_0199 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))

theorem verified0015_0200 : state0015_0200.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0200 state0015_0200 (by kernel_check_true)

def state0015_0201 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(4,1,9),(5,0,3),(6,1,10)],[0,2,3,7],848658432⟩

theorem verified0015_0201 : state0015_0201.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0201 (by kernel_check_true)

def state0015_0202 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,7)],[0,2,3,7],849149952⟩

theorem verified0015_0202 : state0015_0202.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0202 (by kernel_check_true)

def state0015_0203 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,5)],[0,2,3,7],846200832⟩

theorem verified0015_0203 : state0015_0203.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0203 (by kernel_check_true)

def state0015_0204 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,8)],[0,2,3,7],842268672⟩

theorem verified0015_0204 : state0015_0204.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0204 (by kernel_check_true)

def state0015_0205 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,4)],[0,2,3,7],848166912⟩

theorem verified0015_0205 : state0015_0205.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0205 (by kernel_check_true)

def state0015_0206 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,6)],[0,2,3,7],844234752⟩

theorem verified0015_0206 : state0015_0206.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0206 (by kernel_check_true)

def state0015_0207 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,9),(5,0,3),(6,1,9)],[0,2,3,7],840302592⟩

theorem verified0015_0207 : state0015_0207.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0207 (by kernel_check_true)

def state0015_0208 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,3)],[0,2,3,6,7],687931392⟩

private def saved0015_0208 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0200 verified0015_0200 (
    PriceSearch.Saved.insert state0015_0201 verified0015_0201 (
    PriceSearch.Saved.insert state0015_0202 verified0015_0202 (
    PriceSearch.Saved.insert state0015_0203 verified0015_0203 (
    PriceSearch.Saved.insert state0015_0204 verified0015_0204 (
    PriceSearch.Saved.insert state0015_0205 verified0015_0205 (
    PriceSearch.Saved.insert state0015_0206 verified0015_0206 (
    PriceSearch.Saved.insert state0015_0207 verified0015_0207 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))

theorem verified0015_0208 : state0015_0208.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0208 state0015_0208 (by kernel_check_true)

def state0015_0209 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,9),(5,0,10)],[0,2,3,6,7],632881152⟩

theorem verified0015_0209 : state0015_0209.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0209 (by kernel_check_true)

def state0015_0210 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,7)],[0,2,3,6,7],630915072⟩

theorem verified0015_0210 : state0015_0210.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0210 (by kernel_check_true)

def state0015_0211 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,4)],[0,2,3,6,7],634847232⟩

theorem verified0015_0211 : state0015_0211.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0211 (by kernel_check_true)

def state0015_0212 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,6)],[0,2,3,6,7],633864192⟩

theorem verified0015_0212 : state0015_0212.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0212 (by kernel_check_true)

def state0015_0213 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,5)],[0,2,3,6,7],625999872⟩

theorem verified0015_0213 : state0015_0213.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0213 (by kernel_check_true)

def state0015_0214 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,8)],[0,2,3,6,7],625016832⟩

theorem verified0015_0214 : state0015_0214.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0214 (by kernel_check_true)

def state0015_0215 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,9)],[0,2,3,6,7],622067712⟩

theorem verified0015_0215 : state0015_0215.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0215 (by kernel_check_true)

def state0015_0216 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,2)],[0,2,3,6,7],608305152⟩

theorem verified0015_0216 : state0015_0216.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0216 (by kernel_check_true)

def state0015_0217 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,0,1)],[0,2,3,6,7],625016832⟩

theorem verified0015_0217 : state0015_0217.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0217 (by kernel_check_true)

def state0015_0218 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,1,9),(5,10,3)],[0,2,3,6,7],580780032⟩

theorem verified0015_0218 : state0015_0218.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0218 (by kernel_check_true)

def state0015_0219 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,9,3)],[0,2,3,6,7],580780032⟩

theorem verified0015_0219 : state0015_0219.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0219 (by kernel_check_true)

def state0015_0220 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,4,3)],[0,2,3,6,7],576847872⟩

theorem verified0015_0220 : state0015_0220.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0220 (by kernel_check_true)

def state0015_0221 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,5,3)],[0,2,3,6,7],575864832⟩

theorem verified0015_0221 : state0015_0221.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0221 (by kernel_check_true)

def state0015_0222 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(5,6,3)],[0,2,3,6,7],569966592⟩

theorem verified0015_0222 : state0015_0222.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0222 (by kernel_check_true)

def state0015_0223 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,3),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1135214592⟩

theorem verified0015_0223 : state0015_0223.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0223 (by kernel_check_true)

def state0015_0224 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,3),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1080164352⟩

theorem verified0015_0224 : state0015_0224.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0224 (by kernel_check_true)

def state0015_0225 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,3),(5,0,3),(6,1,3)],[0,2,3,7],918945792⟩

private def saved0015_0225 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0223 verified0015_0223 (
    PriceSearch.Saved.insert state0015_0224 verified0015_0224 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0225 : state0015_0225.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0225 state0015_0225 (by kernel_check_true)

def state0015_0226 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,3),(5,0,3),(6,1,9)],[0,2,3,7],849149952⟩

theorem verified0015_0226 : state0015_0226.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0226 (by kernel_check_true)

def state0015_0227 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,3),(5,0,3),(6,1,7)],[0,2,3,7],848166912⟩

theorem verified0015_0227 : state0015_0227.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0227 (by kernel_check_true)

def state0015_0228 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,3),(5,0,3),(6,1,5)],[0,2,3,7],848166912⟩

theorem verified0015_0228 : state0015_0228.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0228 (by kernel_check_true)

def state0015_0229 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,3)],[0,2,3,6,7],679084032⟩

private def saved0015_0229 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0225 verified0015_0225 (
    PriceSearch.Saved.insert state0015_0226 verified0015_0226 (
    PriceSearch.Saved.insert state0015_0227 verified0015_0227 (
    PriceSearch.Saved.insert state0015_0228 verified0015_0228 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0229 : state0015_0229.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0229 state0015_0229 (by kernel_check_true)

def state0015_0230 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,3),(5,0,9)],[0,2,3,6,7],634847232⟩

theorem verified0015_0230 : state0015_0230.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0230 (by kernel_check_true)

def state0015_0231 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,7)],[0,2,3,6,7],631898112⟩

theorem verified0015_0231 : state0015_0231.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0231 (by kernel_check_true)

def state0015_0232 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,6)],[0,2,3,6,7],637796352⟩

theorem verified0015_0232 : state0015_0232.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0232 (by kernel_check_true)

def state0015_0233 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,5)],[0,2,3,6,7],627965952⟩

theorem verified0015_0233 : state0015_0233.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0233 (by kernel_check_true)

def state0015_0234 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,4)],[0,2,3,6,7],639762432⟩

theorem verified0015_0234 : state0015_0234.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0234 (by kernel_check_true)

def state0015_0235 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,8)],[0,2,3,6,7],624033792⟩

theorem verified0015_0235 : state0015_0235.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0235 (by kernel_check_true)

def state0015_0236 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,2)],[0,2,3,6,7],608305152⟩

theorem verified0015_0236 : state0015_0236.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0236 (by kernel_check_true)

def state0015_0237 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,0,1)],[0,2,3,6,7],624033792⟩

theorem verified0015_0237 : state0015_0237.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0237 (by kernel_check_true)

def state0015_0238 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,3),(5,9,3)],[0,2,3,6,7],579796992⟩

theorem verified0015_0238 : state0015_0238.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0238 (by kernel_check_true)

def state0015_0239 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,3),(5,4,3)],[0,2,3,6,7],570949632⟩

theorem verified0015_0239 : state0015_0239.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0239 (by kernel_check_true)

def state0015_0240 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,5),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1139146752⟩

theorem verified0015_0240 : state0015_0240.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0240 (by kernel_check_true)

def state0015_0241 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,5),(5,0,3),(6,1,3),(7,0,5)],[0,2,3],1107689472⟩

theorem verified0015_0241 : state0015_0241.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0241 (by kernel_check_true)

def state0015_0242 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,5),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1085079552⟩

theorem verified0015_0242 : state0015_0242.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0242 (by kernel_check_true)

def state0015_0243 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,5),(5,0,3),(6,1,3)],[0,2,3,7],926810112⟩

private def saved0015_0243 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0240 verified0015_0240 (
    PriceSearch.Saved.insert state0015_0241 verified0015_0241 (
    PriceSearch.Saved.insert state0015_0242 verified0015_0242 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0243 : state0015_0243.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0243 state0015_0243 (by kernel_check_true)

def state0015_0244 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,5),(5,0,3),(6,1,9)],[0,2,3,7],847183872⟩

theorem verified0015_0244 : state0015_0244.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0244 (by kernel_check_true)

def state0015_0245 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,5),(5,0,3),(6,1,7)],[0,2,3,7],852099072⟩

theorem verified0015_0245 : state0015_0245.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0245 (by kernel_check_true)

def state0015_0246 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,5),(5,0,3),(6,1,4)],[0,2,3,7],847183872⟩

theorem verified0015_0246 : state0015_0246.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0246 (by kernel_check_true)

def state0015_0247 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,3)],[0,2,3,6,7],686948352⟩

private def saved0015_0247 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0243 verified0015_0243 (
    PriceSearch.Saved.insert state0015_0244 verified0015_0244 (
    PriceSearch.Saved.insert state0015_0245 verified0015_0245 (
    PriceSearch.Saved.insert state0015_0246 verified0015_0246 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0247 : state0015_0247.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0247 state0015_0247 (by kernel_check_true)

def state0015_0248 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,5),(5,0,9)],[0,2,3,6,7],631898112⟩

theorem verified0015_0248 : state0015_0248.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0248 (by kernel_check_true)

def state0015_0249 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,7)],[0,2,3,6,7],631898112⟩

theorem verified0015_0249 : state0015_0249.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0249 (by kernel_check_true)

def state0015_0250 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,4)],[0,2,3,6,7],633864192⟩

theorem verified0015_0250 : state0015_0250.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0250 (by kernel_check_true)

def state0015_0251 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,6)],[0,2,3,6,7],633864192⟩

theorem verified0015_0251 : state0015_0251.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0251 (by kernel_check_true)

def state0015_0252 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,8)],[0,2,3,6,7],622067712⟩

theorem verified0015_0252 : state0015_0252.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0252 (by kernel_check_true)

def state0015_0253 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,5)],[0,2,3,6,7],614203392⟩

theorem verified0015_0253 : state0015_0253.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0253 (by kernel_check_true)

def state0015_0254 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,2)],[0,2,3,6,7],608305152⟩

theorem verified0015_0254 : state0015_0254.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0254 (by kernel_check_true)

def state0015_0255 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,5),(5,0,1)],[0,2,3,6,7],624033792⟩

theorem verified0015_0255 : state0015_0255.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0256 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,5),(5,9,3)],[0,2,3,6,7],579796992⟩

theorem verified0015_0256 : state0015_0256.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0256 (by kernel_check_true)

def state0015_0257 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,8),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1141112832⟩

theorem verified0015_0257 : state0015_0257.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0257 (by kernel_check_true)

def state0015_0258 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,8),(5,0,3),(6,1,3),(7,0,8)],[0,2,3],1103757312⟩

theorem verified0015_0258 : state0015_0258.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0258 (by kernel_check_true)

def state0015_0259 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,8),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1083113472⟩

theorem verified0015_0259 : state0015_0259.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0259 (by kernel_check_true)

def state0015_0260 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,8),(5,0,3),(6,1,3)],[0,2,3,7],920911872⟩

private def saved0015_0260 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0257 verified0015_0257 (
    PriceSearch.Saved.insert state0015_0258 verified0015_0258 (
    PriceSearch.Saved.insert state0015_0259 verified0015_0259 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0260 : state0015_0260.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0260 state0015_0260 (by kernel_check_true)

def state0015_0261 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,8),(5,0,3),(6,1,9)],[0,2,3,7],845217792⟩

theorem verified0015_0261 : state0015_0261.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0261 (by kernel_check_true)

def state0015_0262 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,8),(5,0,3),(6,1,6)],[0,2,3,7],841285632⟩

theorem verified0015_0262 : state0015_0262.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0262 (by kernel_check_true)

def state0015_0263 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,8),(5,0,3),(6,1,5)],[0,2,3,7],841285632⟩

theorem verified0015_0263 : state0015_0263.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0263 (by kernel_check_true)

def state0015_0264 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,3)],[0,2,3,6,7],683016192⟩

private def saved0015_0264 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0260 verified0015_0260 (
    PriceSearch.Saved.insert state0015_0261 verified0015_0261 (
    PriceSearch.Saved.insert state0015_0262 verified0015_0262 (
    PriceSearch.Saved.insert state0015_0263 verified0015_0263 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0264 : state0015_0264.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0264 state0015_0264 (by kernel_check_true)

def state0015_0265 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,8),(5,0,9)],[0,2,3,6,7],630915072⟩

theorem verified0015_0265 : state0015_0265.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0265 (by kernel_check_true)

def state0015_0266 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,7)],[0,2,3,6,7],627965952⟩

theorem verified0015_0266 : state0015_0266.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0266 (by kernel_check_true)

def state0015_0267 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,6)],[0,2,3,6,7],631898112⟩

theorem verified0015_0267 : state0015_0267.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0267 (by kernel_check_true)

def state0015_0268 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,4)],[0,2,3,6,7],631898112⟩

theorem verified0015_0268 : state0015_0268.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0268 (by kernel_check_true)

def state0015_0269 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,5)],[0,2,3,6,7],622067712⟩

theorem verified0015_0269 : state0015_0269.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0269 (by kernel_check_true)

def state0015_0270 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,2)],[0,2,3,6,7],604372992⟩

theorem verified0015_0270 : state0015_0270.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0270 (by kernel_check_true)

def state0015_0271 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,8)],[0,2,3,6,7],612237312⟩

theorem verified0015_0271 : state0015_0271.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0271 (by kernel_check_true)

def state0015_0272 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,8),(5,0,1)],[0,2,3,6,7],622067712⟩

theorem verified0015_0272 : state0015_0272.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0272 (by kernel_check_true)

def state0015_0273 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,8),(5,9,3)],[0,2,3,6,7],578813952⟩

theorem verified0015_0273 : state0015_0273.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0273 (by kernel_check_true)

def state0015_0274 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,2),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1131282432⟩

theorem verified0015_0274 : state0015_0274.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0274 (by kernel_check_true)

def state0015_0275 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,2),(5,0,3),(6,1,3)],[0,2,3,7],915013632⟩

private def saved0015_0275 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0274 verified0015_0274 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0275 : state0015_0275.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0275 state0015_0275 (by kernel_check_true)

def state0015_0276 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,2),(5,0,3),(6,1,9)],[0,2,3,7],828506112⟩

theorem verified0015_0276 : state0015_0276.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0276 (by kernel_check_true)

def state0015_0277 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,2),(5,0,3),(6,1,4)],[0,2,3,7],832438272⟩

theorem verified0015_0277 : state0015_0277.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0277 (by kernel_check_true)

def state0015_0278 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,3)],[0,2,3,6,7],679084032⟩

private def saved0015_0278 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0275 verified0015_0275 (
    PriceSearch.Saved.insert state0015_0276 verified0015_0276 (
    PriceSearch.Saved.insert state0015_0277 verified0015_0277 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0278 : state0015_0278.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0278 state0015_0278 (by kernel_check_true)

def state0015_0279 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,4)],[0,2,3,6,7],637796352⟩

theorem verified0015_0279 : state0015_0279.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0279 (by kernel_check_true)

def state0015_0280 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,2),(5,0,9)],[0,2,3,6,7],625999872⟩

theorem verified0015_0280 : state0015_0280.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0280 (by kernel_check_true)

def state0015_0281 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,6)],[0,2,3,6,7],635830272⟩

theorem verified0015_0281 : state0015_0281.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0281 (by kernel_check_true)

def state0015_0282 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,7)],[0,2,3,6,7],622067712⟩

theorem verified0015_0282 : state0015_0282.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0282 (by kernel_check_true)

def state0015_0283 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,5)],[0,2,3,6,7],620101632⟩

theorem verified0015_0283 : state0015_0283.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0283 (by kernel_check_true)

def state0015_0284 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,8)],[0,2,3,6,7],616169472⟩

theorem verified0015_0284 : state0015_0284.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0284 (by kernel_check_true)

def state0015_0285 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,1)],[0,2,3,6,7],639762432⟩

theorem verified0015_0285 : state0015_0285.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0285 (by kernel_check_true)

def state0015_0286 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,2),(5,9,3)],[0,2,3,6,7],573898752⟩

theorem verified0015_0286 : state0015_0286.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0286 (by kernel_check_true)

def state0015_0287 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,2),(5,0,2)],[0,2,3,6,7],590610432⟩

theorem verified0015_0287 : state0015_0287.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0287 (by kernel_check_true)

def state0015_0288 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,0),(5,0,3),(0,1,2),(6,1,3)],[2,3,7],1135214592⟩

theorem verified0015_0288 : state0015_0288.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0288 (by kernel_check_true)

def state0015_0289 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,0),(5,0,3),(0,1,2)],[2,3,6,7],909115392⟩

private def saved0015_0289 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0288 verified0015_0288 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0289 : state0015_0289.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0289 state0015_0289 (by kernel_check_true)

def state0015_0290 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,0),(5,0,3),(0,1,9)],[2,3,6,7],849149952⟩

theorem verified0015_0290 : state0015_0290.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0290 (by kernel_check_true)

def state0015_0291 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,0),(5,0,3),(0,1,6)],[2,3,6,7],844234752⟩

theorem verified0015_0291 : state0015_0291.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0291 (by kernel_check_true)

def state0015_0292 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,0),(5,0,3),(0,1,7)],[2,3,6,7],844234752⟩

theorem verified0015_0292 : state0015_0292.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0292 (by kernel_check_true)

def state0015_0293 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,3)],[0,2,3,6,7],677117952⟩

private def saved0015_0293 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0289 verified0015_0289 (
    PriceSearch.Saved.insert state0015_0290 verified0015_0290 (
    PriceSearch.Saved.insert state0015_0291 verified0015_0291 (
    PriceSearch.Saved.insert state0015_0292 verified0015_0292 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0293 : state0015_0293.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0293 state0015_0293 (by kernel_check_true)

def state0015_0294 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,0),(5,0,9)],[0,2,3,6,7],625016832⟩

theorem verified0015_0294 : state0015_0294.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0294 (by kernel_check_true)

def state0015_0295 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,7)],[0,2,3,6,7],622067712⟩

theorem verified0015_0295 : state0015_0295.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0295 (by kernel_check_true)

def state0015_0296 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,4)],[0,2,3,6,7],624033792⟩

theorem verified0015_0296 : state0015_0296.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0296 (by kernel_check_true)

def state0015_0297 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,6)],[0,2,3,6,7],624033792⟩

theorem verified0015_0297 : state0015_0297.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0297 (by kernel_check_true)

def state0015_0298 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,5)],[0,2,3,6,7],616169472⟩

theorem verified0015_0298 : state0015_0298.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0298 (by kernel_check_true)

def state0015_0299 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,8)],[0,2,3,6,7],616169472⟩

theorem verified0015_0299 : state0015_0299.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0299 (by kernel_check_true)

def state0015_0300 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,0),(5,0,2)],[0,2,3,6,7],604372992⟩

theorem verified0015_0300 : state0015_0300.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0300 (by kernel_check_true)

def state0015_0301 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,6),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1139146752⟩

theorem verified0015_0301 : state0015_0301.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0301 (by kernel_check_true)

def state0015_0302 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,6),(5,0,3),(6,1,3),(7,0,6)],[0,2,3],1109655552⟩

theorem verified0015_0302 : state0015_0302.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0302 (by kernel_check_true)

def state0015_0303 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,6),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1086062592⟩

theorem verified0015_0303 : state0015_0303.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0303 (by kernel_check_true)

def state0015_0304 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,6),(5,0,3),(6,1,3)],[0,2,3,7],924844032⟩

private def saved0015_0304 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0301 verified0015_0301 (
    PriceSearch.Saved.insert state0015_0302 verified0015_0302 (
    PriceSearch.Saved.insert state0015_0303 verified0015_0303 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0304 : state0015_0304.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0304 state0015_0304 (by kernel_check_true)

def state0015_0305 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,6),(5,0,3),(6,1,9)],[0,2,3,7],849149952⟩

theorem verified0015_0305 : state0015_0305.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0305 (by kernel_check_true)

def state0015_0306 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,6),(5,0,3),(6,1,7)],[0,2,3,7],849149952⟩

theorem verified0015_0306 : state0015_0306.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0306 (by kernel_check_true)

def state0015_0307 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,6),(5,0,3),(6,1,4)],[0,2,3,7],850132992⟩

theorem verified0015_0307 : state0015_0307.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0307 (by kernel_check_true)

def state0015_0308 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,3)],[0,2,3,6,7],684982272⟩

private def saved0015_0308 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0304 verified0015_0304 (
    PriceSearch.Saved.insert state0015_0305 verified0015_0305 (
    PriceSearch.Saved.insert state0015_0306 verified0015_0306 (
    PriceSearch.Saved.insert state0015_0307 verified0015_0307 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0308 : state0015_0308.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0308 state0015_0308 (by kernel_check_true)

def state0015_0309 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,6),(5,0,9)],[0,2,3,6,7],627965952⟩

theorem verified0015_0309 : state0015_0309.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0309 (by kernel_check_true)

def state0015_0310 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,7)],[0,2,3,6,7],625999872⟩

theorem verified0015_0310 : state0015_0310.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0310 (by kernel_check_true)

def state0015_0311 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,4)],[0,2,3,6,7],627965952⟩

theorem verified0015_0311 : state0015_0311.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0311 (by kernel_check_true)

def state0015_0312 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,5)],[0,2,3,6,7],622067712⟩

theorem verified0015_0312 : state0015_0312.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0312 (by kernel_check_true)

def state0015_0313 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,8)],[0,2,3,6,7],620101632⟩

theorem verified0015_0313 : state0015_0313.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0313 (by kernel_check_true)

def state0015_0314 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,6)],[0,2,3,6,7],618135552⟩

theorem verified0015_0314 : state0015_0314.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0314 (by kernel_check_true)

def state0015_0315 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,1)],[0,2,3,6,7],612237312⟩

theorem verified0015_0315 : state0015_0315.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0315 (by kernel_check_true)

def state0015_0316 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,6),(5,0,2)],[0,2,3,6,7],612237312⟩

theorem verified0015_0316 : state0015_0316.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0316 (by kernel_check_true)

def state0015_0317 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,6),(5,9,3)],[0,2,3,6,7],575864832⟩

theorem verified0015_0317 : state0015_0317.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0317 (by kernel_check_true)

def state0015_0318 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,7),(5,0,3),(6,1,3),(7,0,4)],[0,2,3],1135214592⟩

theorem verified0015_0318 : state0015_0318.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0318 (by kernel_check_true)

def state0015_0319 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(4,1,7),(5,0,3),(6,1,3),(7,0,9)],[0,2,3],1083113472⟩

theorem verified0015_0319 : state0015_0319.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0320 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(4,1,7),(5,0,3),(6,1,3),(7,0,7)],[0,2,3],1102577664⟩

theorem verified0015_0320 : state0015_0320.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0320 (by kernel_check_true)

def state0015_0321 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,7),(5,0,3),(6,1,3)],[0,2,3,7],918945792⟩

private def saved0015_0321 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0318 verified0015_0318 (
    PriceSearch.Saved.insert state0015_0319 verified0015_0319 (
    PriceSearch.Saved.insert state0015_0320 verified0015_0320 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0321 : state0015_0321.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0321 state0015_0321 (by kernel_check_true)

def state0015_0322 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(4,1,7),(5,0,3),(6,1,9)],[0,2,3,7],842268672⟩

theorem verified0015_0322 : state0015_0322.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0322 (by kernel_check_true)

def state0015_0323 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,7),(5,0,3),(6,1,6)],[0,2,3,7],837353472⟩

theorem verified0015_0323 : state0015_0323.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0323 (by kernel_check_true)

def state0015_0324 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(4,1,7),(5,0,3),(6,1,4)],[0,2,3,7],839319552⟩

theorem verified0015_0324 : state0015_0324.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0324 (by kernel_check_true)

def state0015_0325 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,3)],[0,2,3,6,7],679084032⟩

private def saved0015_0325 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0321 verified0015_0321 (
    PriceSearch.Saved.insert state0015_0322 verified0015_0322 (
    PriceSearch.Saved.insert state0015_0323 verified0015_0323 (
    PriceSearch.Saved.insert state0015_0324 verified0015_0324 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0325 : state0015_0325.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0325 state0015_0325 (by kernel_check_true)

def state0015_0326 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,7),(5,0,9)],[0,2,3,6,7],625016832⟩

theorem verified0015_0326 : state0015_0326.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0326 (by kernel_check_true)

def state0015_0327 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,5)],[0,2,3,6,7],620101632⟩

theorem verified0015_0327 : state0015_0327.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0327 (by kernel_check_true)

def state0015_0328 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,6)],[0,2,3,6,7],625999872⟩

theorem verified0015_0328 : state0015_0328.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0328 (by kernel_check_true)

def state0015_0329 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,4)],[0,2,3,6,7],624033792⟩

theorem verified0015_0329 : state0015_0329.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0329 (by kernel_check_true)

def state0015_0330 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,7)],[0,2,3,6,7],612237312⟩

theorem verified0015_0330 : state0015_0330.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0330 (by kernel_check_true)

def state0015_0331 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,1)],[0,2,3,6,7],616169472⟩

theorem verified0015_0331 : state0015_0331.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0331 (by kernel_check_true)

def state0015_0332 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,8)],[0,2,3,6,7],616169472⟩

theorem verified0015_0332 : state0015_0332.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0332 (by kernel_check_true)

def state0015_0333 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,1,7),(5,0,2)],[0,2,3,6,7],598474752⟩

theorem verified0015_0333 : state0015_0333.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0333 (by kernel_check_true)

def state0015_0334 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,1,7),(5,9,3)],[0,2,3,6,7],574881792⟩

theorem verified0015_0334 : state0015_0334.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0334 (by kernel_check_true)

def state0015_0335 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,9,4),(6,1,3)],[0,2,3,5,7],637796352⟩

theorem verified0015_0335 : state0015_0335.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0335 (by kernel_check_true)

def state0015_0336 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(4,9,4),(6,1,9)],[0,2,3,5,7],580780032⟩

theorem verified0015_0336 : state0015_0336.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0336 (by kernel_check_true)

def state0015_0337 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(4,9,4),(6,1,10)],[0,2,3,5,7],580780032⟩

theorem verified0015_0337 : state0015_0337.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0337 (by kernel_check_true)

def state0015_0338 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,3,4),(5,0,3)],[0,2,3,6,7],633864192⟩

theorem verified0015_0338 : state0015_0338.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0338 (by kernel_check_true)

def state0015_0339 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,5,4),(5,0,3)],[0,2,3,6,7],633864192⟩

theorem verified0015_0339 : state0015_0339.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0339 (by kernel_check_true)

def state0015_0340 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,6,4),(6,1,3)],[0,2,3,5,7],631898112⟩

theorem verified0015_0340 : state0015_0340.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0340 (by kernel_check_true)

def state0015_0341 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,2,4),(6,1,3)],[0,2,3,5,7],627965952⟩

theorem verified0015_0341 : state0015_0341.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0341 (by kernel_check_true)

def state0015_0342 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(4,7,4),(6,1,3)],[0,2,3,5,7],629932032⟩

theorem verified0015_0342 : state0015_0342.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0342 (by kernel_check_true)

def state0015_0343 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,8)],[0,2,3,5,6,7],458883072⟩

private def saved0015_0343 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0264 verified0015_0264 (
    PriceSearch.Saved.insert state0015_0265 verified0015_0265 (
    PriceSearch.Saved.insert state0015_0266 verified0015_0266 (
    PriceSearch.Saved.insert state0015_0267 verified0015_0267 (
    PriceSearch.Saved.insert state0015_0268 verified0015_0268 (
    PriceSearch.Saved.insert state0015_0269 verified0015_0269 (
    PriceSearch.Saved.insert state0015_0270 verified0015_0270 (
    PriceSearch.Saved.insert state0015_0271 verified0015_0271 (
    PriceSearch.Saved.insert state0015_0272 verified0015_0272 (
    PriceSearch.Saved.insert state0015_0273 verified0015_0273 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))

theorem verified0015_0343 : state0015_0343.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0343 state0015_0343 (by kernel_check_true)

def state0015_0344 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,0)],[0,2,3,5,6,7],443154432⟩

private def saved0015_0344 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0293 verified0015_0293 (
    PriceSearch.Saved.insert state0015_0294 verified0015_0294 (
    PriceSearch.Saved.insert state0015_0295 verified0015_0295 (
    PriceSearch.Saved.insert state0015_0296 verified0015_0296 (
    PriceSearch.Saved.insert state0015_0297 verified0015_0297 (
    PriceSearch.Saved.insert state0015_0298 verified0015_0298 (
    PriceSearch.Saved.insert state0015_0299 verified0015_0299 (
    PriceSearch.Saved.insert state0015_0300 verified0015_0300 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))

theorem verified0015_0344 : state0015_0344.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0344 state0015_0344 (by kernel_check_true)

def state0015_0345 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,8,4)],[0,2,3,5,6,7],390070272⟩

theorem verified0015_0345 : state0015_0345.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0345 (by kernel_check_true)

def state0015_0346 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,5)],[0,2,3,5,6,7],458883072⟩

private def saved0015_0346 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0247 verified0015_0247 (
    PriceSearch.Saved.insert state0015_0248 verified0015_0248 (
    PriceSearch.Saved.insert state0015_0249 verified0015_0249 (
    PriceSearch.Saved.insert state0015_0250 verified0015_0250 (
    PriceSearch.Saved.insert state0015_0251 verified0015_0251 (
    PriceSearch.Saved.insert state0015_0252 verified0015_0252 (
    PriceSearch.Saved.insert state0015_0253 verified0015_0253 (
    PriceSearch.Saved.insert state0015_0254 verified0015_0254 (
    PriceSearch.Saved.insert state0015_0255 verified0015_0255 (
    PriceSearch.Saved.insert state0015_0256 verified0015_0256 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))

theorem verified0015_0346 : state0015_0346.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0346 state0015_0346 (by kernel_check_true)

def state0015_0347 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,6)],[0,2,3,5,6,7],454950912⟩

private def saved0015_0347 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0308 verified0015_0308 (
    PriceSearch.Saved.insert state0015_0309 verified0015_0309 (
    PriceSearch.Saved.insert state0015_0310 verified0015_0310 (
    PriceSearch.Saved.insert state0015_0311 verified0015_0311 (
    PriceSearch.Saved.insert state0015_0312 verified0015_0312 (
    PriceSearch.Saved.insert state0015_0313 verified0015_0313 (
    PriceSearch.Saved.insert state0015_0314 verified0015_0314 (
    PriceSearch.Saved.insert state0015_0315 verified0015_0315 (
    PriceSearch.Saved.insert state0015_0316 verified0015_0316 (
    PriceSearch.Saved.insert state0015_0317 verified0015_0317 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))

theorem verified0015_0347 : state0015_0347.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0347 state0015_0347 (by kernel_check_true)

def state0015_0348 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],513933312⟩

private def saved0015_0348 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0135 verified0015_0135 (
    PriceSearch.Saved.insert state0015_0136 verified0015_0136 (
    PriceSearch.Saved.insert state0015_0137 verified0015_0137 (
    PriceSearch.Saved.insert state0015_0138 verified0015_0138 (
    PriceSearch.Saved.insert state0015_0139 verified0015_0139 (
    PriceSearch.Saved.insert state0015_0140 verified0015_0140 (
    PriceSearch.Saved.insert state0015_0141 verified0015_0141 (
    PriceSearch.Saved.insert state0015_0142 verified0015_0142 (
    PriceSearch.Saved.insert state0015_0143 verified0015_0143 (
    PriceSearch.Saved.insert state0015_0144 verified0015_0144 (
    PriceSearch.Saved.insert state0015_0145 verified0015_0145 (
    PriceSearch.Saved.insert state0015_0146 verified0015_0146 (
    PriceSearch.Saved.insert state0015_0147 verified0015_0147 (
    PriceSearch.Saved.insert state0015_0148 verified0015_0148 (
    PriceSearch.Saved.insert state0015_0149 verified0015_0149 (
    PriceSearch.Saved.insert state0015_0150 verified0015_0150 (
    PriceSearch.Saved.insert state0015_0151 verified0015_0151 (
    PriceSearch.Saved.insert state0015_0152 verified0015_0152 (
    PriceSearch.Saved.insert state0015_0153 verified0015_0153 (
    PriceSearch.Saved.insert state0015_0154 verified0015_0154 (
    PriceSearch.Saved.insert state0015_0155 verified0015_0155 (
    PriceSearch.Saved.insert state0015_0156 verified0015_0156 (
    PriceSearch.Saved.insert state0015_0157 verified0015_0157 (
    PriceSearch.Saved.insert state0015_0158 verified0015_0158 (
    PriceSearch.Saved.insert state0015_0159 verified0015_0159 (
    PriceSearch.Saved.insert state0015_0160 verified0015_0160 (
    PriceSearch.Saved.insert state0015_0161 verified0015_0161 (
    PriceSearch.Saved.insert state0015_0162 verified0015_0162 (
    PriceSearch.Saved.insert state0015_0163 verified0015_0163 (
    PriceSearch.Saved.insert state0015_0164 verified0015_0164 (
    PriceSearch.Saved.insert state0015_0165 verified0015_0165 (
    PriceSearch.Saved.insert state0015_0166 verified0015_0166 (
    PriceSearch.Saved.insert state0015_0167 verified0015_0167 (
    PriceSearch.Saved.insert state0015_0168 verified0015_0168 (
    PriceSearch.Saved.insert state0015_0169 verified0015_0169 (
    PriceSearch.Saved.insert state0015_0170 verified0015_0170 (
    PriceSearch.Saved.insert state0015_0171 verified0015_0171 (
    PriceSearch.Saved.insert state0015_0172 verified0015_0172 (
    PriceSearch.Saved.insert state0015_0173 verified0015_0173 (
    PriceSearch.Saved.insert state0015_0174 verified0015_0174 (
    PriceSearch.Saved.insert state0015_0175 verified0015_0175 (
    PriceSearch.Saved.insert state0015_0176 verified0015_0176 (
    PriceSearch.Saved.insert state0015_0177 verified0015_0177 (
    PriceSearch.Saved.insert state0015_0178 verified0015_0178 (
    PriceSearch.Saved.insert state0015_0179 verified0015_0179 (
    PriceSearch.Saved.insert state0015_0180 verified0015_0180 (
    PriceSearch.Saved.insert state0015_0181 verified0015_0181 (
    PriceSearch.Saved.insert state0015_0182 verified0015_0182 (
    PriceSearch.Saved.insert state0015_0183 verified0015_0183 (
    PriceSearch.Saved.insert state0015_0184 verified0015_0184 (
    PriceSearch.Saved.insert state0015_0185 verified0015_0185 (
    PriceSearch.Saved.insert state0015_0186 verified0015_0186 (
    PriceSearch.Saved.insert state0015_0187 verified0015_0187 (
    PriceSearch.Saved.insert state0015_0188 verified0015_0188 (
    PriceSearch.Saved.insert state0015_0189 verified0015_0189 (
    PriceSearch.Saved.insert state0015_0190 verified0015_0190 (
    PriceSearch.Saved.insert state0015_0191 verified0015_0191 (
    PriceSearch.Saved.insert state0015_0192 verified0015_0192 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0015_0348 : state0015_0348.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0348 state0015_0348 (by kernel_check_true)

def state0015_0349 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,2)],[0,2,3,5,6,7],458883072⟩

private def saved0015_0349 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0278 verified0015_0278 (
    PriceSearch.Saved.insert state0015_0279 verified0015_0279 (
    PriceSearch.Saved.insert state0015_0280 verified0015_0280 (
    PriceSearch.Saved.insert state0015_0281 verified0015_0281 (
    PriceSearch.Saved.insert state0015_0282 verified0015_0282 (
    PriceSearch.Saved.insert state0015_0283 verified0015_0283 (
    PriceSearch.Saved.insert state0015_0284 verified0015_0284 (
    PriceSearch.Saved.insert state0015_0285 verified0015_0285 (
    PriceSearch.Saved.insert state0015_0286 verified0015_0286 (
    PriceSearch.Saved.insert state0015_0287 verified0015_0287 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))

theorem verified0015_0349 : state0015_0349.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0349 state0015_0349 (by kernel_check_true)

def state0015_0350 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],460849152⟩

private def saved0015_0350 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0229 verified0015_0229 (
    PriceSearch.Saved.insert state0015_0230 verified0015_0230 (
    PriceSearch.Saved.insert state0015_0231 verified0015_0231 (
    PriceSearch.Saved.insert state0015_0232 verified0015_0232 (
    PriceSearch.Saved.insert state0015_0233 verified0015_0233 (
    PriceSearch.Saved.insert state0015_0234 verified0015_0234 (
    PriceSearch.Saved.insert state0015_0235 verified0015_0235 (
    PriceSearch.Saved.insert state0015_0236 verified0015_0236 (
    PriceSearch.Saved.insert state0015_0237 verified0015_0237 (
    PriceSearch.Saved.insert state0015_0238 verified0015_0238 (
    PriceSearch.Saved.insert state0015_0239 verified0015_0239 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))))))

theorem verified0015_0350 : state0015_0350.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0350 state0015_0350 (by kernel_check_true)

def state0015_0351 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,1,9)],[0,2,3,5,6,7],461832192⟩

private def saved0015_0351 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0208 verified0015_0208 (
    PriceSearch.Saved.insert state0015_0209 verified0015_0209 (
    PriceSearch.Saved.insert state0015_0210 verified0015_0210 (
    PriceSearch.Saved.insert state0015_0211 verified0015_0211 (
    PriceSearch.Saved.insert state0015_0212 verified0015_0212 (
    PriceSearch.Saved.insert state0015_0213 verified0015_0213 (
    PriceSearch.Saved.insert state0015_0214 verified0015_0214 (
    PriceSearch.Saved.insert state0015_0215 verified0015_0215 (
    PriceSearch.Saved.insert state0015_0216 verified0015_0216 (
    PriceSearch.Saved.insert state0015_0217 verified0015_0217 (
    PriceSearch.Saved.insert state0015_0218 verified0015_0218 (
    PriceSearch.Saved.insert state0015_0219 verified0015_0219 (
    PriceSearch.Saved.insert state0015_0220 verified0015_0220 (
    PriceSearch.Saved.insert state0015_0221 verified0015_0221 (
    PriceSearch.Saved.insert state0015_0222 verified0015_0222 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))))))))))

theorem verified0015_0351 : state0015_0351.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0351 state0015_0351 (by kernel_check_true)

def state0015_0352 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,7)],[0,2,3,5,6,7],452984832⟩

private def saved0015_0352 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0325 verified0015_0325 (
    PriceSearch.Saved.insert state0015_0326 verified0015_0326 (
    PriceSearch.Saved.insert state0015_0327 verified0015_0327 (
    PriceSearch.Saved.insert state0015_0328 verified0015_0328 (
    PriceSearch.Saved.insert state0015_0329 verified0015_0329 (
    PriceSearch.Saved.insert state0015_0330 verified0015_0330 (
    PriceSearch.Saved.insert state0015_0331 verified0015_0331 (
    PriceSearch.Saved.insert state0015_0332 verified0015_0332 (
    PriceSearch.Saved.insert state0015_0333 verified0015_0333 (
    PriceSearch.Saved.insert state0015_0334 verified0015_0334 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))

theorem verified0015_0352 : state0015_0352.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0352 state0015_0352 (by kernel_check_true)

def state0015_0353 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,4)],[0,2,3,5,6,7],406781952⟩

private def saved0015_0353 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0335 verified0015_0335 (
    PriceSearch.Saved.insert state0015_0336 verified0015_0336 (
    PriceSearch.Saved.insert state0015_0337 verified0015_0337 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0353 : state0015_0353.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0353 state0015_0353 (by kernel_check_true)

def state0015_0354 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,0,4)],[0,2,3,5,6,7],388104192⟩

theorem verified0015_0354 : state0015_0354.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0354 (by kernel_check_true)

def state0015_0355 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,4)],[0,2,3,5,6,7],403832832⟩

private def saved0015_0355 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0338 verified0015_0338 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0355 : state0015_0355.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0355 state0015_0355 (by kernel_check_true)

def state0015_0356 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,4)],[0,2,3,5,6,7],401866752⟩

private def saved0015_0356 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0339 verified0015_0339 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0356 : state0015_0356.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0356 state0015_0356 (by kernel_check_true)

def state0015_0357 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,4)],[0,2,3,5,6,7],397934592⟩

private def saved0015_0357 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0341 verified0015_0341 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0357 : state0015_0357.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0357 state0015_0357 (by kernel_check_true)

def state0015_0358 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,4)],[0,2,3,5,6,7],397934592⟩

private def saved0015_0358 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0342 verified0015_0342 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0358 : state0015_0358.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0358 state0015_0358 (by kernel_check_true)

def state0015_0359 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,6,4)],[0,2,3,5,6,7],399900672⟩

private def saved0015_0359 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0340 verified0015_0340 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0359 : state0015_0359.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0359 state0015_0359 (by kernel_check_true)

def state0015_0360 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(4,9,10)],[0,2,3,5,6,7],345341952⟩

theorem verified0015_0360 : state0015_0360.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0360 (by kernel_check_true)

def state0015_0361 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,8)],[0,2,3,5,6,7],354680832⟩

theorem verified0015_0361 : state0015_0361.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0361 (by kernel_check_true)

def state0015_0362 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,0)],[0,2,3,5,6,7],354680832⟩

theorem verified0015_0362 : state0015_0362.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0362 (by kernel_check_true)

def state0015_0363 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,2)],[0,2,3,5,6,7],348782592⟩

theorem verified0015_0363 : state0015_0363.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0363 (by kernel_check_true)

def state0015_0364 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,7)],[0,2,3,5,6,7],348782592⟩

theorem verified0015_0364 : state0015_0364.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0364 (by kernel_check_true)

def state0015_0365 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,6,9)],[0,2,3,5,6,7],345833472⟩

theorem verified0015_0365 : state0015_0365.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0365 (by kernel_check_true)

def state0015_0366 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,3)],[0,2,3,5,6,7],345833472⟩

theorem verified0015_0366 : state0015_0366.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0366 (by kernel_check_true)

def state0015_0367 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,5)],[0,2,3,5,6,7],346816512⟩

theorem verified0015_0367 : state0015_0367.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0367 (by kernel_check_true)

def state0015_0368 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,9,6)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0368 : state0015_0368.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0368 (by kernel_check_true)

def state0015_0369 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,2,9)],[0,2,3,5,6,7],341901312⟩

theorem verified0015_0369 : state0015_0369.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0369 (by kernel_check_true)

def state0015_0370 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,3,9)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0370 : state0015_0370.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0370 (by kernel_check_true)

def state0015_0371 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,5,9)],[0,2,3,5,6,7],343867392⟩

theorem verified0015_0371 : state0015_0371.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0371 (by kernel_check_true)

def state0015_0372 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,7,9)],[0,2,3,5,6,7],341901312⟩

theorem verified0015_0372 : state0015_0372.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0372 (by kernel_check_true)

def state0015_0373 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,8)],[0,2,3,5,6,7],350748672⟩

theorem verified0015_0373 : state0015_0373.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0373 (by kernel_check_true)

def state0015_0374 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,6,8)],[0,2,3,5,6,7],350748672⟩

theorem verified0015_0374 : state0015_0374.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0374 (by kernel_check_true)

def state0015_0375 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,6,7)],[0,2,3,5,6,7],350748672⟩

theorem verified0015_0375 : state0015_0375.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0375 (by kernel_check_true)

def state0015_0376 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,0)],[0,2,3,5,6,7],352714752⟩

theorem verified0015_0376 : state0015_0376.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0376 (by kernel_check_true)

def state0015_0377 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,0,9)],[0,2,3,5,6,7],336003072⟩

theorem verified0015_0377 : state0015_0377.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0377 (by kernel_check_true)

def state0015_0378 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,8)],[0,2,3,5,6,7],348782592⟩

theorem verified0015_0378 : state0015_0378.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0378 (by kernel_check_true)

def state0015_0379 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,8)],[0,2,3,5,6,7],346816512⟩

theorem verified0015_0379 : state0015_0379.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0379 (by kernel_check_true)

def state0015_0380 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,3)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0380 : state0015_0380.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0380 (by kernel_check_true)

def state0015_0381 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,2)],[0,2,3,5,6,7],350748672⟩

theorem verified0015_0381 : state0015_0381.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0381 (by kernel_check_true)

def state0015_0382 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,6,0)],[0,2,3,5,6,7],348782592⟩

theorem verified0015_0382 : state0015_0382.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0382 (by kernel_check_true)

def state0015_0383 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,6,3)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0383 : state0015_0383.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0384 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,3)],[0,2,3,5,6,7],342884352⟩

theorem verified0015_0384 : state0015_0384.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0384 (by kernel_check_true)

def state0015_0385 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,6,5)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0385 : state0015_0385.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0385 (by kernel_check_true)

def state0015_0386 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,7)],[0,2,3,5,6,7],346816512⟩

theorem verified0015_0386 : state0015_0386.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0386 (by kernel_check_true)

def state0015_0387 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,6)],[0,2,3,5,6,7],342884352⟩

theorem verified0015_0387 : state0015_0387.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0387 (by kernel_check_true)

def state0015_0388 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,8)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0388 : state0015_0388.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0388 (by kernel_check_true)

def state0015_0389 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,0)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0389 : state0015_0389.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0389 (by kernel_check_true)

def state0015_0390 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,6)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0390 : state0015_0390.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0390 (by kernel_check_true)

def state0015_0391 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,0)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0391 : state0015_0391.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0391 (by kernel_check_true)

def state0015_0392 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,3)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0392 : state0015_0392.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0392 (by kernel_check_true)

def state0015_0393 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,5)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0393 : state0015_0393.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0393 (by kernel_check_true)

def state0015_0394 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,3,6)],[0,2,3,5,6,7],342884352⟩

theorem verified0015_0394 : state0015_0394.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0394 (by kernel_check_true)

def state0015_0395 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,7)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0395 : state0015_0395.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0395 (by kernel_check_true)

def state0015_0396 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,2)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0396 : state0015_0396.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0396 (by kernel_check_true)

def state0015_0397 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,2)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0397 : state0015_0397.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0397 (by kernel_check_true)

def state0015_0398 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,0)],[0,2,3,5,6,7],338952192⟩

theorem verified0015_0398 : state0015_0398.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0398 (by kernel_check_true)

def state0015_0399 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,5)],[0,2,3,5,6,7],336986112⟩

theorem verified0015_0399 : state0015_0399.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0399 (by kernel_check_true)

def state0015_0400 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(4,8,9)],[0,2,3,5,6,7],336003072⟩

theorem verified0015_0400 : state0015_0400.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0400 (by kernel_check_true)

def state0015_0401 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,2,6)],[0,2,3,5,6,7],329121792⟩

theorem verified0015_0401 : state0015_0401.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0401 (by kernel_check_true)

def state0015_0402 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,5,7)],[0,2,3,5,6,7],336986112⟩

theorem verified0015_0402 : state0015_0402.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0402 (by kernel_check_true)

def state0015_0403 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,7,5)],[0,2,3,5,6,7],333053952⟩

theorem verified0015_0403 : state0015_0403.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0403 (by kernel_check_true)

def state0015_0404 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,0,6)],[0,2,3,5,6,7],329121792⟩

theorem verified0015_0404 : state0015_0404.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0404 (by kernel_check_true)

def state0015_0405 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,8,5)],[0,2,3,5,6,7],333053952⟩

theorem verified0015_0405 : state0015_0405.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0405 (by kernel_check_true)

def state0015_0406 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,8,2)],[0,2,3,5,6,7],335020032⟩

theorem verified0015_0406 : state0015_0406.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0406 (by kernel_check_true)

def state0015_0407 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,8,3)],[0,2,3,5,6,7],333053952⟩

theorem verified0015_0407 : state0015_0407.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0407 (by kernel_check_true)

def state0015_0408 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,8,0)],[0,2,3,5,6,7],333053952⟩

theorem verified0015_0408 : state0015_0408.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0408 (by kernel_check_true)

def state0015_0409 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,0,3)],[0,2,3,5,6,7],335020032⟩

theorem verified0015_0409 : state0015_0409.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0409 (by kernel_check_true)

def state0015_0410 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,0,8)],[0,2,3,5,6,7],333053952⟩

theorem verified0015_0410 : state0015_0410.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0410 (by kernel_check_true)

def state0015_0411 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,4),(5,0,3)],[0,2,3,6,7],620101632⟩

theorem verified0015_0411 : state0015_0411.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0411 (by kernel_check_true)

def state0015_0412 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,4)],[0,2,3,5,6,7],425459712⟩

private def saved0015_0412 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0411 verified0015_0411 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0412 : state0015_0412.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0412 state0015_0412 (by kernel_check_true)

def state0015_0413 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,2)],[0,2,3,5,6,7],413663232⟩

theorem verified0015_0413 : state0015_0413.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0413 (by kernel_check_true)

def state0015_0414 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,3)],[0,2,3,5,6,7],403832832⟩

theorem verified0015_0414 : state0015_0414.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0414 (by kernel_check_true)

def state0015_0415 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,5)],[0,2,3,5,6,7],394002432⟩

theorem verified0015_0415 : state0015_0415.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0415 (by kernel_check_true)

def state0015_0416 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,7)],[0,2,3,5,6,7],390070272⟩

theorem verified0015_0416 : state0015_0416.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0416 (by kernel_check_true)

def state0015_0417 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,9)],[0,2,3,5,6,7],395968512⟩

theorem verified0015_0417 : state0015_0417.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0417 (by kernel_check_true)

def state0015_0418 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,0)],[0,2,3,5,6,7],382205952⟩

theorem verified0015_0418 : state0015_0418.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0418 (by kernel_check_true)

def state0015_0419 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,6)],[0,2,3,5,6,7],384172032⟩

theorem verified0015_0419 : state0015_0419.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0419 (by kernel_check_true)

def state0015_0420 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,8)],[0,2,3,5,6,7],395968512⟩

theorem verified0015_0420 : state0015_0420.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0420 (by kernel_check_true)

def state0015_0421 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,4),(6,1,3)],[0,2,3,5,7],620101632⟩

theorem verified0015_0421 : state0015_0421.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0421 (by kernel_check_true)

def state0015_0422 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,4)],[0,2,3,5,6,7],397934592⟩

private def saved0015_0422 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0421 verified0015_0421 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0422 : state0015_0422.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0422 state0015_0422 (by kernel_check_true)

def state0015_0423 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,3)],[0,2,3,5,6,7],372375552⟩

theorem verified0015_0423 : state0015_0423.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0423 (by kernel_check_true)

def state0015_0424 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,0)],[0,2,3,5,6,7],368443392⟩

theorem verified0015_0424 : state0015_0424.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0424 (by kernel_check_true)

def state0015_0425 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,2)],[0,2,3,5,6,7],370409472⟩

theorem verified0015_0425 : state0015_0425.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0425 (by kernel_check_true)

def state0015_0426 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,1,9)],[0,2,3,5,6,7],366477312⟩

theorem verified0015_0426 : state0015_0426.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0426 (by kernel_check_true)

def state0015_0427 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,5)],[0,2,3,5,6,7],362545152⟩

theorem verified0015_0427 : state0015_0427.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0427 (by kernel_check_true)

def state0015_0428 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,8)],[0,2,3,5,6,7],366477312⟩

theorem verified0015_0428 : state0015_0428.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0428 (by kernel_check_true)

def state0015_0429 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,7)],[0,2,3,5,6,7],360579072⟩

theorem verified0015_0429 : state0015_0429.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0429 (by kernel_check_true)

def state0015_0430 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,4),(5,0,3)],[0,2,3,6,7],627965952⟩

theorem verified0015_0430 : state0015_0430.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0430 (by kernel_check_true)

def state0015_0431 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,4),(5,0,9)],[0,2,3,6,7],601423872⟩

theorem verified0015_0431 : state0015_0431.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0431 (by kernel_check_true)

def state0015_0432 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,4),(5,0,4)],[0,2,3,6,7],608305152⟩

theorem verified0015_0432 : state0015_0432.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0432 (by kernel_check_true)

def state0015_0433 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,4)],[0,2,3,5,6,7],423493632⟩

private def saved0015_0433 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0430 verified0015_0430 (
    PriceSearch.Saved.insert state0015_0431 verified0015_0431 (
    PriceSearch.Saved.insert state0015_0432 verified0015_0432 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0433 : state0015_0433.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0433 state0015_0433 (by kernel_check_true)

def state0015_0434 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,3)],[0,2,3,5,6,7],413663232⟩

theorem verified0015_0434 : state0015_0434.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0434 (by kernel_check_true)

def state0015_0435 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,9)],[0,2,3,5,6,7],394002432⟩

theorem verified0015_0435 : state0015_0435.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0435 (by kernel_check_true)

def state0015_0436 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,0)],[0,2,3,5,6,7],380239872⟩

theorem verified0015_0436 : state0015_0436.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0436 (by kernel_check_true)

def state0015_0437 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,8)],[0,2,3,5,6,7],394002432⟩

theorem verified0015_0437 : state0015_0437.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0437 (by kernel_check_true)

def state0015_0438 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,5)],[0,2,3,5,6,7],392036352⟩

theorem verified0015_0438 : state0015_0438.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0438 (by kernel_check_true)

def state0015_0439 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,6)],[0,2,3,5,6,7],382205952⟩

theorem verified0015_0439 : state0015_0439.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0439 (by kernel_check_true)

def state0015_0440 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,7)],[0,2,3,5,6,7],386138112⟩

theorem verified0015_0440 : state0015_0440.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0440 (by kernel_check_true)

def state0015_0441 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,2)],[0,2,3,5,6,7],399900672⟩

theorem verified0015_0441 : state0015_0441.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0441 (by kernel_check_true)

def state0015_0442 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(4,1,4),(6,1,3)],[0,2,3,5,7],624033792⟩

theorem verified0015_0442 : state0015_0442.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0442 (by kernel_check_true)

def state0015_0443 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,4)],[0,2,3,5,6,7],411697152⟩

private def saved0015_0443 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0442 verified0015_0442 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0443 : state0015_0443.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0443 state0015_0443 (by kernel_check_true)

def state0015_0444 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(4,1,9)],[0,2,3,5,6,7],385155072⟩

theorem verified0015_0444 : state0015_0444.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0444 (by kernel_check_true)

def state0015_0445 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,3)],[0,2,3,5,6,7],390070272⟩

theorem verified0015_0445 : state0015_0445.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0445 (by kernel_check_true)

def state0015_0446 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,0)],[0,2,3,5,6,7],378273792⟩

theorem verified0015_0446 : state0015_0446.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0446 (by kernel_check_true)

def state0015_0447 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,5)],[0,2,3,5,6,7],386138112⟩

theorem verified0015_0447 : state0015_0447.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
