import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part065
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part065

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack8131 : PriceSearch.ProgramReplay.Rack := ⟨91,#[
  0x257c0087257c0086257c0085257c0084257c0083257c0082257c008125d6009025d6008025d6007025d6006025d6005025d6004025d6003025d6002025d60010264e0089277a0076277a0075277a0074277a0073277a0072277a0071277a0067277a0065277a0064277a0063277a0062277a0061277a0057277a0056277a0054277a0053277a0052277a0051277a0047277a0046277a0045277a0043277a0042277a0041277a0037277a0036277a0035277a0034277a0032277a0031277a0027277a0026277a0025277a0024277a0023277a0021277a0017277a0016277a0015277a0014277a0013277a001227b6009727b6009627b6009527b6009427b6009327b6009227b6009127ea809a281f0079281f0069281f0059281f0049281f0039281f0029281f0019291e0078291e0068291e0058291e0048291e0038291e0028291e0018298700982996000729960006299600052996000429960003299600022996000129ff00092b700008,
  0x15c800101ece00801f6400701f6400601f6400501f6400401f6400301f6400201f91009023d80018246e0017246e0016246e0015246e0014246e0013246e001225d600192c6600872c6600862c6600852c6600842c6600832c6600822cfc00782cfc00682cfc00582cfc00482cfc00382cfc00282d1a00752d1a00742d1a00732d1a00722d1a00652d1a00642d1a00632d1a00622d1a00572d1a00562d1a00532d1a00522d1a00472d1a00462d1a00432d1a00422d1a00372d1a00362d1a00352d1a00342d1a00272d1a00262d1a00252d1a00242d4700972d4700962d4700952d4700942d4700932d4700922d8300892d8a809a2d9200982dce00792dce00762dce00692dce00672dce00592dce00542dce00492dce00452dce00392dce00322dce00292dce002333320081345e0071345e0061345e0051345e0041345e0031345e0021353f00913ad000083ad000073ad000063ad000053ad000043ad000033ad000023b84000941240001,
  0x15c800201ece00801f6400701f6400601f6400501f6400401f6400301f6400101f91009023d80028246e0027246e0026246e0025246e0024246e0023246e002125d600292c6600872c6600862c6600852c6600842c6600832c6600812cfc00782cfc00682cfc00582cfc00482cfc00382cfc00182d1a00762d1a00742d1a00732d1a00712d1a00672d1a00652d1a00632d1a00612d1a00562d1a00542d1a00532d1a00512d1a00472d1a00452d1a00432d1a00412d1a00372d1a00362d1a00352d1a00342d1a00172d1a00162d1a00152d1a00142d4700972d4700962d4700952d4700942d4700932d4700912d8300892d8a809a2d9200982dce00792dce00752dce00692dce00642dce00592dce00572dce00492dce00462dce00392dce00312dce00192dce001333320082345e0072345e0062345e0052345e0042345e0032345e0012353f00923ad000083ad000073ad000063ad000053ad000043ad000033ad000013b84000941240002,
  0x15c800301ece00801f6400701f6400601f6400501f6400401f6400201f6400101f91009023d80038246e0037246e0036246e0035246e0034246e0032246e003125d600392c6600872c6600862c6600852c6600842c6600822c6600812cfc00782cfc00682cfc00582cfc00482cfc00282cfc00182d1a00762d1a00752d1a00722d1a00712d1a00672d1a00642d1a00622d1a00612d1a00572d1a00542d1a00522d1a00512d1a00462d1a00452d1a00422d1a00412d1a00272d1a00262d1a00252d1a00242d1a00172d1a00162d1a00152d1a00142d4700972d4700962d4700952d4700942d4700922d4700912d8300892d8a809a2d9200982dce00792dce00742dce00692dce00652dce00592dce00562dce00492dce00472dce00292dce00212dce00192dce001233320083345e0073345e0063345e0053345e0043345e0023345e0013353f00933ad000083ad000073ad000063ad000053ad000043ad000023ad000013b84000941240003,
  0x15c800401ece00801f6400701f6400601f6400501f6400301f6400201f6400101f91009023d80048246e0047246e0046246e0045246e0043246e0042246e004125d600492c6600872c6600862c6600852c6600832c6600822c6600812cfc00782cfc00682cfc00582cfc00382cfc00282cfc00182d1a00762d1a00752d1a00722d1a00712d1a00672d1a00652d1a00632d1a00612d1a00572d1a00562d1a00532d1a00522d1a00362d1a00352d1a00322d1a00312d1a00272d1a00252d1a00232d1a00212d1a00172d1a00162d1a00132d1a00122d4700972d4700962d4700952d4700932d4700922d4700912d8300892d8a809a2d9200982dce00792dce00732dce00692dce00622dce00592dce00512dce00392dce00372dce00292dce00262dce00192dce001533320084345e0074345e0064345e0054345e0034345e0024345e0014353f00943ad000083ad000073ad000063ad000053ad000033ad000023ad000013b84000941240004,
  0x15c800501ece00801f6400701f6400601f6400401f6400301f6400201f6400101f91009023d80058246e0057246e0056246e0054246e0053246e0052246e005125d600592c6600872c6600862c6600842c6600832c6600822c6600812cfc00782cfc00682cfc00482cfc00382cfc00282cfc00182d1a00762d1a00742d1a00732d1a00712d1a00672d1a00642d1a00622d1a00612d1a00472d1a00462d1a00432d1a00422d1a00372d1a00342d1a00322d1a00312d1a00262d1a00242d1a00232d1a00212d1a00172d1a00162d1a00132d1a00122d4700972d4700962d4700942d4700932d4700922d4700912d8300892d8a809a2d9200982dce00792dce00722dce00692dce00632dce00492dce00412dce00392dce00362dce00292dce00272dce00192dce001433320085345e0075345e0065345e0045345e0035345e0025345e0015353f00953ad000083ad000073ad000063ad000043ad000033ad000023ad000013b84000941240005,
  0x15c800601ece00801f6400701f6400501f6400401f6400301f6400201f6400101f91009023d80068246e0067246e0065246e0064246e0063246e0062246e006125d600692c6600872c6600852c6600842c6600832c6600822c6600812cfc00782cfc00582cfc00482cfc00382cfc00282cfc00182d1a00752d1a00742d1a00732d1a00722d1a00572d1a00542d1a00522d1a00512d1a00472d1a00452d1a00432d1a00412d1a00372d1a00342d1a00322d1a00312d1a00272d1a00252d1a00232d1a00212d1a00152d1a00142d1a00132d1a00122d4700972d4700952d4700942d4700932d4700922d4700912d8300892d8a809a2d9200982dce00792dce00712dce00592dce00532dce00492dce00422dce00392dce00352dce00292dce00242dce00192dce001733320086345e0076345e0056345e0046345e0036345e0026345e0016353f00963ad000083ad000073ad000053ad000043ad000033ad000023ad000013b84000941240006,
  0x15c800701ece00801f6400601f6400501f6400401f6400301f6400201f6400101f91009023d80078246e0076246e0075246e0074246e0073246e0072246e007125d600792c6600862c6600852c6600842c6600832c6600822c6600812cfc00682cfc00582cfc00482cfc00382cfc00282cfc00182d1a00652d1a00642d1a00632d1a00622d1a00562d1a00542d1a00532d1a00512d1a00462d1a00452d1a00422d1a00412d1a00362d1a00352d1a00322d1a00312d1a00262d1a00242d1a00232d1a00212d1a00152d1a00142d1a00132d1a00122d4700962d4700952d4700942d4700932d4700922d4700912d8300892d8a809a2d9200982dce00692dce00612dce00592dce00522dce00492dce00432dce00392dce00342dce00292dce00252dce00192dce001633320087345e0067345e0057345e0047345e0037345e0027345e0017353f00973ad000083ad000063ad000053ad000043ad000033ad000023ad000013b84000941240007]⟩

theorem rack8131_ok : rack8131.valid ledger8131 ranks8131=true := by kernel_check_true

def state8131_0000 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,5)],[0,6,7],1162739712⟩

theorem verified8131_0000 : state8131_0000.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0000 (by kernel_check_true)

def state8131_0001 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,9)],[0,6,7],1117519872⟩

theorem verified8131_0001 : state8131_0001.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0001 (by kernel_check_true)

def state8131_0002 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,2)],[0,6,7],1119485952⟩

theorem verified8131_0002 : state8131_0002.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0002 (by kernel_check_true)

def state8131_0003 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,3)],[0,6,7],1119485952⟩

theorem verified8131_0003 : state8131_0003.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0003 (by kernel_check_true)

def state8131_0004 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,6)],[0,6,7],1107689472⟩

theorem verified8131_0004 : state8131_0004.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0004 (by kernel_check_true)

def state8131_0005 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,7)],[0,6,7],1107689472⟩

theorem verified8131_0005 : state8131_0005.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0005 (by kernel_check_true)

def state8131_0006 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4)],[0,5,6,7],952369152⟩

private def saved8131_0006 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0000 verified8131_0000 (
    PriceSearch.Saved.insert state8131_0001 verified8131_0001 (
    PriceSearch.Saved.insert state8131_0002 verified8131_0002 (
    PriceSearch.Saved.insert state8131_0003 verified8131_0003 (
    PriceSearch.Saved.insert state8131_0004 verified8131_0004 (
    PriceSearch.Saved.insert state8131_0005 verified8131_0005 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))

theorem verified8131_0006 : state8131_0006.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0006 state8131_0006 (by kernel_check_true)

def state8131_0007 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,0,9)],[0,5,6,7],898793472⟩

theorem verified8131_0007 : state8131_0007.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0007 (by kernel_check_true)

def state8131_0008 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,3)],[0,5,6,7],893386752⟩

theorem verified8131_0008 : state8131_0008.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0008 (by kernel_check_true)

def state8131_0009 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,2)],[0,5,6,7],893386752⟩

theorem verified8131_0009 : state8131_0009.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0009 (by kernel_check_true)

def state8131_0010 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,8)],[0,5,6,7],890437632⟩

theorem verified8131_0010 : state8131_0010.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0010 (by kernel_check_true)

def state8131_0011 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,1)],[0,5,6,7],893386752⟩

theorem verified8131_0011 : state8131_0011.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0011 (by kernel_check_true)

def state8131_0012 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,5)],[0,5,6,7],885522432⟩

theorem verified8131_0012 : state8131_0012.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0012 (by kernel_check_true)

def state8131_0013 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,6)],[0,5,6,7],885522432⟩

theorem verified8131_0013 : state8131_0013.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0013 (by kernel_check_true)

def state8131_0014 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,7)],[0,5,6,7],885522432⟩

theorem verified8131_0014 : state8131_0014.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0014 (by kernel_check_true)

def state8131_0015 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,4)],[0,5,6,7],853573632⟩

theorem verified8131_0015 : state8131_0015.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0015 (by kernel_check_true)

def state8131_0016 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,1,4)],[0,5,6,7],847183872⟩

theorem verified8131_0016 : state8131_0016.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0016 (by kernel_check_true)

def state8131_0017 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,5,4)],[0,5,6,7],847183872⟩

theorem verified8131_0017 : state8131_0017.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0017 (by kernel_check_true)

def state8131_0018 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,2,4)],[0,5,6,7],847183872⟩

theorem verified8131_0018 : state8131_0018.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0018 (by kernel_check_true)

def state8131_0019 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,3,4)],[0,5,6,7],847183872⟩

theorem verified8131_0019 : state8131_0019.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0019 (by kernel_check_true)

def state8131_0020 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,6,4)],[0,5,6,7],847183872⟩

theorem verified8131_0020 : state8131_0020.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0020 (by kernel_check_true)

def state8131_0021 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,7,4)],[0,5,6,7],847183872⟩

theorem verified8131_0021 : state8131_0021.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0021 (by kernel_check_true)

def state8131_0022 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,8,4)],[0,5,6,7],836370432⟩

theorem verified8131_0022 : state8131_0022.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0022 (by kernel_check_true)

def state8131_0023 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(2,0,2),(3,0,3),(4,9,10)],[0,5,6,7],784515072⟩

theorem verified8131_0023 : state8131_0023.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0023 (by kernel_check_true)

def state8131_0024 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,1,9)],[0,5,6,7],784269312⟩

theorem verified8131_0024 : state8131_0024.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0024 (by kernel_check_true)

def state8131_0025 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,2,9)],[0,5,6,7],784269312⟩

theorem verified8131_0025 : state8131_0025.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0025 (by kernel_check_true)

def state8131_0026 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,3,9)],[0,5,6,7],784269312⟩

theorem verified8131_0026 : state8131_0026.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0026 (by kernel_check_true)

def state8131_0027 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,5,9)],[0,5,6,7],792625152⟩

theorem verified8131_0027 : state8131_0027.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0027 (by kernel_check_true)

def state8131_0028 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,6,9)],[0,5,6,7],792625152⟩

theorem verified8131_0028 : state8131_0028.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0028 (by kernel_check_true)

def state8131_0029 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,7,9)],[0,5,6,7],792625152⟩

theorem verified8131_0029 : state8131_0029.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0029 (by kernel_check_true)

def state8131_0030 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,8)],[0,5,6,7],786726912⟩

theorem verified8131_0030 : state8131_0030.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0030 (by kernel_check_true)

def state8131_0031 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,8,9)],[0,5,6,7],782303232⟩

theorem verified8131_0031 : state8131_0031.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0031 (by kernel_check_true)

def state8131_0032 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,2)],[0,5,6,7],784760832⟩

theorem verified8131_0032 : state8131_0032.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0032 (by kernel_check_true)

def state8131_0033 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,3)],[0,5,6,7],784760832⟩

theorem verified8131_0033 : state8131_0033.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0033 (by kernel_check_true)

def state8131_0034 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,6)],[0,5,6,7],776404992⟩

theorem verified8131_0034 : state8131_0034.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0034 (by kernel_check_true)

def state8131_0035 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,7)],[0,5,6,7],776404992⟩

theorem verified8131_0035 : state8131_0035.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0035 (by kernel_check_true)

def state8131_0036 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,1,5)],[0,5,6,7],781320192⟩

theorem verified8131_0036 : state8131_0036.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0036 (by kernel_check_true)

def state8131_0037 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,2,6)],[0,5,6,7],781320192⟩

theorem verified8131_0037 : state8131_0037.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0037 (by kernel_check_true)

def state8131_0038 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,3,7)],[0,5,6,7],781320192⟩

theorem verified8131_0038 : state8131_0038.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0038 (by kernel_check_true)

def state8131_0039 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,5,1)],[0,5,6,7],798031872⟩

theorem verified8131_0039 : state8131_0039.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0039 (by kernel_check_true)

def state8131_0040 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,6,2)],[0,5,6,7],798031872⟩

theorem verified8131_0040 : state8131_0040.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0040 (by kernel_check_true)

def state8131_0041 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,7,3)],[0,5,6,7],798031872⟩

theorem verified8131_0041 : state8131_0041.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0041 (by kernel_check_true)

def state8131_0042 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,1)],[0,5,6,7],784760832⟩

theorem verified8131_0042 : state8131_0042.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0042 (by kernel_check_true)

def state8131_0043 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,9,5)],[0,5,6,7],776404992⟩

theorem verified8131_0043 : state8131_0043.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0043 (by kernel_check_true)

def state8131_0044 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,1,2)],[0,5,6,7],782303232⟩

theorem verified8131_0044 : state8131_0044.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0044 (by kernel_check_true)

def state8131_0045 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,1,3)],[0,5,6,7],782303232⟩

theorem verified8131_0045 : state8131_0045.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0045 (by kernel_check_true)

def state8131_0046 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,1,6)],[0,5,6,7],774438912⟩

theorem verified8131_0046 : state8131_0046.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0046 (by kernel_check_true)

def state8131_0047 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,1,7)],[0,5,6,7],774438912⟩

theorem verified8131_0047 : state8131_0047.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0047 (by kernel_check_true)

def state8131_0048 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,2,3)],[0,5,6,7],782303232⟩

theorem verified8131_0048 : state8131_0048.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0048 (by kernel_check_true)

def state8131_0049 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,3,2)],[0,5,6,7],782303232⟩

theorem verified8131_0049 : state8131_0049.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0049 (by kernel_check_true)

def state8131_0050 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,5,2)],[0,5,6,7],791150592⟩

theorem verified8131_0050 : state8131_0050.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0050 (by kernel_check_true)

def state8131_0051 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,5,3)],[0,5,6,7],791150592⟩

theorem verified8131_0051 : state8131_0051.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0051 (by kernel_check_true)

def state8131_0052 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,5,6)],[0,5,6,7],785252352⟩

theorem verified8131_0052 : state8131_0052.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0052 (by kernel_check_true)

def state8131_0053 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,5,7)],[0,5,6,7],785252352⟩

theorem verified8131_0053 : state8131_0053.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0053 (by kernel_check_true)

def state8131_0054 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,6,3)],[0,5,6,7],791150592⟩

theorem verified8131_0054 : state8131_0054.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0054 (by kernel_check_true)

def state8131_0055 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,6,5)],[0,5,6,7],785252352⟩

theorem verified8131_0055 : state8131_0055.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0055 (by kernel_check_true)

def state8131_0056 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,6,7)],[0,5,6,7],785252352⟩

theorem verified8131_0056 : state8131_0056.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0056 (by kernel_check_true)

def state8131_0057 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,7,2)],[0,5,6,7],791150592⟩

theorem verified8131_0057 : state8131_0057.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0057 (by kernel_check_true)

def state8131_0058 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,7,5)],[0,5,6,7],785252352⟩

theorem verified8131_0058 : state8131_0058.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0058 (by kernel_check_true)

def state8131_0059 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,4)],[0,5,6,7],909606912⟩

theorem verified8131_0059 : state8131_0059.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0059 (by kernel_check_true)

def state8131_0060 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(2,0,2),(3,0,9),(4,0,10)],[0,5,6,7],856031232⟩

theorem verified8131_0060 : state8131_0060.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0060 (by kernel_check_true)

def state8131_0061 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,9)],[0,5,6,7],849641472⟩

theorem verified8131_0061 : state8131_0061.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0061 (by kernel_check_true)

def state8131_0062 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,3)],[0,5,6,7],857014272⟩

theorem verified8131_0062 : state8131_0062.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0062 (by kernel_check_true)

def state8131_0063 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,2)],[0,5,6,7],849641472⟩

theorem verified8131_0063 : state8131_0063.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0064 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,6)],[0,5,6,7],843251712⟩

theorem verified8131_0064 : state8131_0064.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0064 (by kernel_check_true)

def state8131_0065 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,8)],[0,5,6,7],848658432⟩

theorem verified8131_0065 : state8131_0065.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0065 (by kernel_check_true)

def state8131_0066 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,7)],[0,5,6,7],838336512⟩

theorem verified8131_0066 : state8131_0066.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0066 (by kernel_check_true)

def state8131_0067 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,4),(4,0,4)],[0,5,6,7],901251072⟩

theorem verified8131_0067 : state8131_0067.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0067 (by kernel_check_true)

def state8131_0068 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,4),(4,0,9)],[0,5,6,7],854065152⟩

theorem verified8131_0068 : state8131_0068.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0068 (by kernel_check_true)

def state8131_0069 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,4),(4,0,3)],[0,5,6,7],855048192⟩

theorem verified8131_0069 : state8131_0069.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0069 (by kernel_check_true)

def state8131_0070 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,4),(4,0,2)],[0,5,6,7],842268672⟩

theorem verified8131_0070 : state8131_0070.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0070 (by kernel_check_true)

def state8131_0071 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,4),(4,0,7)],[0,5,6,7],839319552⟩

theorem verified8131_0071 : state8131_0071.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0071 (by kernel_check_true)

def state8131_0072 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,4),(4,0,6)],[0,5,6,7],839319552⟩

theorem verified8131_0072 : state8131_0072.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0072 (by kernel_check_true)

def state8131_0073 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,5),(4,0,4)],[0,5,6,7],906166272⟩

theorem verified8131_0073 : state8131_0073.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0073 (by kernel_check_true)

def state8131_0074 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,5),(4,0,9)],[0,5,6,7],854556672⟩

theorem verified8131_0074 : state8131_0074.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0074 (by kernel_check_true)

def state8131_0075 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,5),(4,0,2)],[0,5,6,7],850132992⟩

theorem verified8131_0075 : state8131_0075.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0075 (by kernel_check_true)

def state8131_0076 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,5),(4,0,3)],[0,5,6,7],855048192⟩

theorem verified8131_0076 : state8131_0076.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0076 (by kernel_check_true)

def state8131_0077 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,5),(4,0,8)],[0,5,6,7],845217792⟩

theorem verified8131_0077 : state8131_0077.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0077 (by kernel_check_true)

def state8131_0078 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,6),(4,0,4)],[0,5,6,7],906166272⟩

theorem verified8131_0078 : state8131_0078.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0078 (by kernel_check_true)

def state8131_0079 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,6),(4,0,9)],[0,5,6,7],854556672⟩

theorem verified8131_0079 : state8131_0079.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0079 (by kernel_check_true)

def state8131_0080 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,6),(4,0,3)],[0,5,6,7],855048192⟩

theorem verified8131_0080 : state8131_0080.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0080 (by kernel_check_true)

def state8131_0081 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,6),(4,0,2)],[0,5,6,7],846200832⟩

theorem verified8131_0081 : state8131_0081.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0081 (by kernel_check_true)

def state8131_0082 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,7),(4,0,4)],[0,5,6,7],897318912⟩

theorem verified8131_0082 : state8131_0082.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0082 (by kernel_check_true)

def state8131_0083 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,7),(4,0,9)],[0,5,6,7],840794112⟩

theorem verified8131_0083 : state8131_0083.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0083 (by kernel_check_true)

def state8131_0084 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,7),(4,0,3)],[0,5,6,7],846200832⟩

theorem verified8131_0084 : state8131_0084.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0084 (by kernel_check_true)

def state8131_0085 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,8),(4,0,4)],[0,5,6,7],902234112⟩

theorem verified8131_0085 : state8131_0085.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0085 (by kernel_check_true)

def state8131_0086 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,8),(4,0,9)],[0,5,6,7],851116032⟩

theorem verified8131_0086 : state8131_0086.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0086 (by kernel_check_true)

def state8131_0087 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,8),(4,0,2)],[0,5,6,7],844234752⟩

theorem verified8131_0087 : state8131_0087.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0087 (by kernel_check_true)

def state8131_0088 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,8),(4,0,3)],[0,5,6,7],851116032⟩

theorem verified8131_0088 : state8131_0088.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0088 (by kernel_check_true)

def state8131_0089 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,8),(4,0,8)],[0,5,6,7],837353472⟩

theorem verified8131_0089 : state8131_0089.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0089 (by kernel_check_true)

def state8131_0090 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,6)],[0,4,5,6,7],682033152⟩

private def saved8131_0090 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0078 verified8131_0078 (
    PriceSearch.Saved.insert state8131_0079 verified8131_0079 (
    PriceSearch.Saved.insert state8131_0080 verified8131_0080 (
    PriceSearch.Saved.insert state8131_0081 verified8131_0081 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))

theorem verified8131_0090 : state8131_0090.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0090 state8131_0090 (by kernel_check_true)

def state8131_0091 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,5)],[0,4,5,6,7],682033152⟩

private def saved8131_0091 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0073 verified8131_0073 (
    PriceSearch.Saved.insert state8131_0074 verified8131_0074 (
    PriceSearch.Saved.insert state8131_0075 verified8131_0075 (
    PriceSearch.Saved.insert state8131_0076 verified8131_0076 (
    PriceSearch.Saved.insert state8131_0077 verified8131_0077 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0091 : state8131_0091.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0091 state8131_0091 (by kernel_check_true)

def state8131_0092 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,7)],[0,4,5,6,7],682033152⟩

private def saved8131_0092 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0082 verified8131_0082 (
    PriceSearch.Saved.insert state8131_0083 verified8131_0083 (
    PriceSearch.Saved.insert state8131_0084 verified8131_0084 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_0092 : state8131_0092.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0092 state8131_0092 (by kernel_check_true)

def state8131_0093 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,3)],[0,4,5,6,7],717422592⟩

private def saved8131_0093 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0006 verified8131_0006 (
    PriceSearch.Saved.insert state8131_0007 verified8131_0007 (
    PriceSearch.Saved.insert state8131_0008 verified8131_0008 (
    PriceSearch.Saved.insert state8131_0009 verified8131_0009 (
    PriceSearch.Saved.insert state8131_0010 verified8131_0010 (
    PriceSearch.Saved.insert state8131_0011 verified8131_0011 (
    PriceSearch.Saved.insert state8131_0012 verified8131_0012 (
    PriceSearch.Saved.insert state8131_0013 verified8131_0013 (
    PriceSearch.Saved.insert state8131_0014 verified8131_0014 (
    PriceSearch.Saved.insert state8131_0015 verified8131_0015 (
    PriceSearch.Saved.insert state8131_0016 verified8131_0016 (
    PriceSearch.Saved.insert state8131_0017 verified8131_0017 (
    PriceSearch.Saved.insert state8131_0018 verified8131_0018 (
    PriceSearch.Saved.insert state8131_0019 verified8131_0019 (
    PriceSearch.Saved.insert state8131_0020 verified8131_0020 (
    PriceSearch.Saved.insert state8131_0021 verified8131_0021 (
    PriceSearch.Saved.insert state8131_0022 verified8131_0022 (
    PriceSearch.Saved.insert state8131_0023 verified8131_0023 (
    PriceSearch.Saved.insert state8131_0024 verified8131_0024 (
    PriceSearch.Saved.insert state8131_0025 verified8131_0025 (
    PriceSearch.Saved.insert state8131_0026 verified8131_0026 (
    PriceSearch.Saved.insert state8131_0027 verified8131_0027 (
    PriceSearch.Saved.insert state8131_0028 verified8131_0028 (
    PriceSearch.Saved.insert state8131_0029 verified8131_0029 (
    PriceSearch.Saved.insert state8131_0030 verified8131_0030 (
    PriceSearch.Saved.insert state8131_0031 verified8131_0031 (
    PriceSearch.Saved.insert state8131_0032 verified8131_0032 (
    PriceSearch.Saved.insert state8131_0033 verified8131_0033 (
    PriceSearch.Saved.insert state8131_0034 verified8131_0034 (
    PriceSearch.Saved.insert state8131_0035 verified8131_0035 (
    PriceSearch.Saved.insert state8131_0036 verified8131_0036 (
    PriceSearch.Saved.insert state8131_0037 verified8131_0037 (
    PriceSearch.Saved.insert state8131_0038 verified8131_0038 (
    PriceSearch.Saved.insert state8131_0039 verified8131_0039 (
    PriceSearch.Saved.insert state8131_0040 verified8131_0040 (
    PriceSearch.Saved.insert state8131_0041 verified8131_0041 (
    PriceSearch.Saved.insert state8131_0042 verified8131_0042 (
    PriceSearch.Saved.insert state8131_0043 verified8131_0043 (
    PriceSearch.Saved.insert state8131_0044 verified8131_0044 (
    PriceSearch.Saved.insert state8131_0045 verified8131_0045 (
    PriceSearch.Saved.insert state8131_0046 verified8131_0046 (
    PriceSearch.Saved.insert state8131_0047 verified8131_0047 (
    PriceSearch.Saved.insert state8131_0048 verified8131_0048 (
    PriceSearch.Saved.insert state8131_0049 verified8131_0049 (
    PriceSearch.Saved.insert state8131_0050 verified8131_0050 (
    PriceSearch.Saved.insert state8131_0051 verified8131_0051 (
    PriceSearch.Saved.insert state8131_0052 verified8131_0052 (
    PriceSearch.Saved.insert state8131_0053 verified8131_0053 (
    PriceSearch.Saved.insert state8131_0054 verified8131_0054 (
    PriceSearch.Saved.insert state8131_0055 verified8131_0055 (
    PriceSearch.Saved.insert state8131_0056 verified8131_0056 (
    PriceSearch.Saved.insert state8131_0057 verified8131_0057 (
    PriceSearch.Saved.insert state8131_0058 verified8131_0058 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_0093 : state8131_0093.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0093 state8131_0093 (by kernel_check_true)

def state8131_0094 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,0,9)],[0,4,5,6,7],683016192⟩

private def saved8131_0094 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0059 verified8131_0059 (
    PriceSearch.Saved.insert state8131_0060 verified8131_0060 (
    PriceSearch.Saved.insert state8131_0061 verified8131_0061 (
    PriceSearch.Saved.insert state8131_0062 verified8131_0062 (
    PriceSearch.Saved.insert state8131_0063 verified8131_0063 (
    PriceSearch.Saved.insert state8131_0064 verified8131_0064 (
    PriceSearch.Saved.insert state8131_0065 verified8131_0065 (
    PriceSearch.Saved.insert state8131_0066 verified8131_0066 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))

theorem verified8131_0094 : state8131_0094.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0094 state8131_0094 (by kernel_check_true)

def state8131_0095 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,8)],[0,4,5,6,7],678100992⟩

private def saved8131_0095 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0085 verified8131_0085 (
    PriceSearch.Saved.insert state8131_0086 verified8131_0086 (
    PriceSearch.Saved.insert state8131_0087 verified8131_0087 (
    PriceSearch.Saved.insert state8131_0088 verified8131_0088 (
    PriceSearch.Saved.insert state8131_0089 verified8131_0089 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0095 : state8131_0095.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0095 state8131_0095 (by kernel_check_true)

def state8131_0096 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,4)],[0,4,5,6,7],682033152⟩

private def saved8131_0096 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0067 verified8131_0067 (
    PriceSearch.Saved.insert state8131_0068 verified8131_0068 (
    PriceSearch.Saved.insert state8131_0069 verified8131_0069 (
    PriceSearch.Saved.insert state8131_0070 verified8131_0070 (
    PriceSearch.Saved.insert state8131_0071 verified8131_0071 (
    PriceSearch.Saved.insert state8131_0072 verified8131_0072 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))

theorem verified8131_0096 : state8131_0096.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0096 state8131_0096 (by kernel_check_true)

def state8131_0097 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,1)],[0,4,5,6,7],650575872⟩

theorem verified8131_0097 : state8131_0097.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0097 (by kernel_check_true)

def state8131_0098 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,2)],[0,4,5,6,7],650575872⟩

theorem verified8131_0098 : state8131_0098.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0098 (by kernel_check_true)

def state8131_0099 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,3)],[0,4,5,6,7],645660672⟩

theorem verified8131_0099 : state8131_0099.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0099 (by kernel_check_true)

def state8131_0100 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,3)],[0,4,5,6,7],645660672⟩

theorem verified8131_0100 : state8131_0100.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0100 (by kernel_check_true)

def state8131_0101 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,3)],[0,4,5,6,7],635338752⟩

theorem verified8131_0101 : state8131_0101.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0101 (by kernel_check_true)

def state8131_0102 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0102 : state8131_0102.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0102 (by kernel_check_true)

def state8131_0103 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0103 : state8131_0103.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0103 (by kernel_check_true)

def state8131_0104 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,8,3)],[0,4,5,6,7],617152512⟩

theorem verified8131_0104 : state8131_0104.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0104 (by kernel_check_true)

def state8131_0105 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0105 : state8131_0105.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0105 (by kernel_check_true)

def state8131_0106 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0106 : state8131_0106.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0106 (by kernel_check_true)

def state8131_0107 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,1,9)],[0,4,5,6,7],586186752⟩

theorem verified8131_0107 : state8131_0107.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0107 (by kernel_check_true)

def state8131_0108 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,2,9)],[0,4,5,6,7],586186752⟩

theorem verified8131_0108 : state8131_0108.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0108 (by kernel_check_true)

def state8131_0109 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(2,0,2),(3,9,10)],[0,4,5,6,7],572424192⟩

theorem verified8131_0109 : state8131_0109.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0109 (by kernel_check_true)

def state8131_0110 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,4,9)],[0,4,5,6,7],569475072⟩

theorem verified8131_0110 : state8131_0110.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0110 (by kernel_check_true)

def state8131_0111 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,5,9)],[0,4,5,6,7],569475072⟩

theorem verified8131_0111 : state8131_0111.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0111 (by kernel_check_true)

def state8131_0112 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,6,9)],[0,4,5,6,7],569475072⟩

theorem verified8131_0112 : state8131_0112.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0112 (by kernel_check_true)

def state8131_0113 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,7,9)],[0,4,5,6,7],569475072⟩

theorem verified8131_0113 : state8131_0113.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0113 (by kernel_check_true)

def state8131_0114 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,8)],[0,4,5,6,7],576356352⟩

theorem verified8131_0114 : state8131_0114.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0114 (by kernel_check_true)

def state8131_0115 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,8,9)],[0,4,5,6,7],568492032⟩

theorem verified8131_0115 : state8131_0115.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0115 (by kernel_check_true)

def state8131_0116 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,4)],[0,4,5,6,7],575373312⟩

theorem verified8131_0116 : state8131_0116.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0116 (by kernel_check_true)

def state8131_0117 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,5)],[0,4,5,6,7],575373312⟩

theorem verified8131_0117 : state8131_0117.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0117 (by kernel_check_true)

def state8131_0118 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,6)],[0,4,5,6,7],575373312⟩

theorem verified8131_0118 : state8131_0118.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0118 (by kernel_check_true)

def state8131_0119 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,7)],[0,4,5,6,7],575373312⟩

theorem verified8131_0119 : state8131_0119.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0119 (by kernel_check_true)

def state8131_0120 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,4)],[0,4,5,6,7],585695232⟩

theorem verified8131_0120 : state8131_0120.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0120 (by kernel_check_true)

def state8131_0121 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,4)],[0,4,5,6,7],585695232⟩

theorem verified8131_0121 : state8131_0121.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0121 (by kernel_check_true)

def state8131_0122 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,2)],[0,4,5,6,7],587661312⟩

theorem verified8131_0122 : state8131_0122.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0122 (by kernel_check_true)

def state8131_0123 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,1)],[0,4,5,6,7],587661312⟩

theorem verified8131_0123 : state8131_0123.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0123 (by kernel_check_true)

def state8131_0124 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,4)],[0,4,5,6,7],574881792⟩

theorem verified8131_0124 : state8131_0124.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0124 (by kernel_check_true)

def state8131_0125 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,1)],[0,4,5,6,7],558661632⟩

theorem verified8131_0125 : state8131_0125.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0125 (by kernel_check_true)

def state8131_0126 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,2)],[0,4,5,6,7],558661632⟩

theorem verified8131_0126 : state8131_0126.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0126 (by kernel_check_true)

def state8131_0127 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,5)],[0,4,5,6,7],585695232⟩

theorem verified8131_0127 : state8131_0127.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0128 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,6)],[0,4,5,6,7],585695232⟩

theorem verified8131_0128 : state8131_0128.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0128 (by kernel_check_true)

def state8131_0129 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,7)],[0,4,5,6,7],585695232⟩

theorem verified8131_0129 : state8131_0129.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0129 (by kernel_check_true)

def state8131_0130 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,5)],[0,4,5,6,7],585695232⟩

theorem verified8131_0130 : state8131_0130.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0130 (by kernel_check_true)

def state8131_0131 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,6)],[0,4,5,6,7],585695232⟩

theorem verified8131_0131 : state8131_0131.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0131 (by kernel_check_true)

def state8131_0132 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,7)],[0,4,5,6,7],585695232⟩

theorem verified8131_0132 : state8131_0132.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0132 (by kernel_check_true)

def state8131_0133 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,5)],[0,4,5,6,7],572915712⟩

theorem verified8131_0133 : state8131_0133.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0133 (by kernel_check_true)

def state8131_0134 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,6)],[0,4,5,6,7],572915712⟩

theorem verified8131_0134 : state8131_0134.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0134 (by kernel_check_true)

def state8131_0135 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,8)],[0,4,5,6,7],584712192⟩

theorem verified8131_0135 : state8131_0135.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0135 (by kernel_check_true)

def state8131_0136 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,8)],[0,4,5,6,7],584712192⟩

theorem verified8131_0136 : state8131_0136.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0136 (by kernel_check_true)

def state8131_0137 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,7)],[0,4,5,6,7],574881792⟩

theorem verified8131_0137 : state8131_0137.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0137 (by kernel_check_true)

def state8131_0138 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,6)],[0,4,5,6,7],574881792⟩

theorem verified8131_0138 : state8131_0138.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0138 (by kernel_check_true)

def state8131_0139 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,5)],[0,4,5,6,7],574881792⟩

theorem verified8131_0139 : state8131_0139.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0139 (by kernel_check_true)

def state8131_0140 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,5)],[0,4,5,6,7],572915712⟩

theorem verified8131_0140 : state8131_0140.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0140 (by kernel_check_true)

def state8131_0141 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,4)],[0,4,5,6,7],572915712⟩

theorem verified8131_0141 : state8131_0141.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0141 (by kernel_check_true)

def state8131_0142 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,2)],[0,4,5,6,7],552271872⟩

theorem verified8131_0142 : state8131_0142.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0142 (by kernel_check_true)

def state8131_0143 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,4)],[0,4,5,6,7],572915712⟩

theorem verified8131_0143 : state8131_0143.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0143 (by kernel_check_true)

def state8131_0144 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,7)],[0,4,5,6,7],572915712⟩

theorem verified8131_0144 : state8131_0144.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0144 (by kernel_check_true)

def state8131_0145 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,2)],[0,4,5,6,7],552271872⟩

theorem verified8131_0145 : state8131_0145.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0145 (by kernel_check_true)

def state8131_0146 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,8)],[0,4,5,6,7],566034432⟩

theorem verified8131_0146 : state8131_0146.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0146 (by kernel_check_true)

def state8131_0147 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,8)],[0,4,5,6,7],566034432⟩

theorem verified8131_0147 : state8131_0147.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0147 (by kernel_check_true)

def state8131_0148 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,8,4)],[0,4,5,6,7],564068352⟩

theorem verified8131_0148 : state8131_0148.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0148 (by kernel_check_true)

def state8131_0149 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,8,5)],[0,4,5,6,7],564068352⟩

theorem verified8131_0149 : state8131_0149.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0149 (by kernel_check_true)

def state8131_0150 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,1)],[0,4,5,6,7],552271872⟩

theorem verified8131_0150 : state8131_0150.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0150 (by kernel_check_true)

def state8131_0151 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,2)],[0,4,5,6,7],552271872⟩

theorem verified8131_0151 : state8131_0151.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0151 (by kernel_check_true)

def state8131_0152 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,6)],[0,4,5,6,7],572915712⟩

theorem verified8131_0152 : state8131_0152.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0152 (by kernel_check_true)

def state8131_0153 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,1)],[0,4,5,6,7],552271872⟩

theorem verified8131_0153 : state8131_0153.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0153 (by kernel_check_true)

def state8131_0154 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,2)],[0,4,5,6,7],552271872⟩

theorem verified8131_0154 : state8131_0154.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0154 (by kernel_check_true)

def state8131_0155 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,7)],[0,4,5,6,7],572915712⟩

theorem verified8131_0155 : state8131_0155.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0155 (by kernel_check_true)

def state8131_0156 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,4)],[0,5,6,7],909606912⟩

theorem verified8131_0156 : state8131_0156.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0156 (by kernel_check_true)

def state8131_0157 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(2,0,9),(3,0,3),(4,0,10)],[0,5,6,7],856031232⟩

theorem verified8131_0157 : state8131_0157.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0157 (by kernel_check_true)

def state8131_0158 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,9)],[0,5,6,7],849641472⟩

theorem verified8131_0158 : state8131_0158.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0158 (by kernel_check_true)

def state8131_0159 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,2)],[0,5,6,7],857014272⟩

theorem verified8131_0159 : state8131_0159.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0159 (by kernel_check_true)

def state8131_0160 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,3)],[0,5,6,7],849641472⟩

theorem verified8131_0160 : state8131_0160.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0160 (by kernel_check_true)

def state8131_0161 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,7)],[0,5,6,7],843251712⟩

theorem verified8131_0161 : state8131_0161.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0161 (by kernel_check_true)

def state8131_0162 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,8)],[0,5,6,7],848658432⟩

theorem verified8131_0162 : state8131_0162.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0162 (by kernel_check_true)

def state8131_0163 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,6)],[0,5,6,7],838336512⟩

theorem verified8131_0163 : state8131_0163.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0163 (by kernel_check_true)

def state8131_0164 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,3)],[0,4,5,6,7],683016192⟩

private def saved8131_0164 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0156 verified8131_0156 (
    PriceSearch.Saved.insert state8131_0157 verified8131_0157 (
    PriceSearch.Saved.insert state8131_0158 verified8131_0158 (
    PriceSearch.Saved.insert state8131_0159 verified8131_0159 (
    PriceSearch.Saved.insert state8131_0160 verified8131_0160 (
    PriceSearch.Saved.insert state8131_0161 verified8131_0161 (
    PriceSearch.Saved.insert state8131_0162 verified8131_0162 (
    PriceSearch.Saved.insert state8131_0163 verified8131_0163 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))

theorem verified8131_0164 : state8131_0164.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0164 state8131_0164 (by kernel_check_true)

def state8131_0165 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(2,0,9),(3,0,10)],[0,4,5,6,7],637550592⟩

theorem verified8131_0165 : state8131_0165.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0165 (by kernel_check_true)

def state8131_0166 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,4)],[0,4,5,6,7],638779392⟩

theorem verified8131_0166 : state8131_0166.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0166 (by kernel_check_true)

def state8131_0167 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,5)],[0,4,5,6,7],638779392⟩

theorem verified8131_0167 : state8131_0167.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0167 (by kernel_check_true)

def state8131_0168 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,8)],[0,4,5,6,7],635338752⟩

theorem verified8131_0168 : state8131_0168.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0168 (by kernel_check_true)

def state8131_0169 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,6)],[0,4,5,6,7],638779392⟩

theorem verified8131_0169 : state8131_0169.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0169 (by kernel_check_true)

def state8131_0170 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,9)],[0,4,5,6,7],621576192⟩

theorem verified8131_0170 : state8131_0170.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0170 (by kernel_check_true)

def state8131_0171 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,2)],[0,4,5,6,7],621084672⟩

theorem verified8131_0171 : state8131_0171.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0171 (by kernel_check_true)

def state8131_0172 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,7)],[0,4,5,6,7],638779392⟩

theorem verified8131_0172 : state8131_0172.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0172 (by kernel_check_true)

def state8131_0173 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,1)],[0,4,5,6,7],603389952⟩

theorem verified8131_0173 : state8131_0173.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0173 (by kernel_check_true)

def state8131_0174 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,2,3)],[0,4,5,6,7],593068032⟩

theorem verified8131_0174 : state8131_0174.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0174 (by kernel_check_true)

def state8131_0175 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(2,0,9),(3,10,3)],[0,4,5,6,7],584957952⟩

theorem verified8131_0175 : state8131_0175.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0175 (by kernel_check_true)

def state8131_0176 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,1,3)],[0,4,5,6,7],586678272⟩

theorem verified8131_0176 : state8131_0176.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0176 (by kernel_check_true)

def state8131_0177 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,9,3)],[0,4,5,6,7],587169792⟩

theorem verified8131_0177 : state8131_0177.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0177 (by kernel_check_true)

def state8131_0178 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,4,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0178 : state8131_0178.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0178 (by kernel_check_true)

def state8131_0179 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,5,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0179 : state8131_0179.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0179 (by kernel_check_true)

def state8131_0180 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,6,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0180 : state8131_0180.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0180 (by kernel_check_true)

def state8131_0181 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,7,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0181 : state8131_0181.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0181 (by kernel_check_true)

def state8131_0182 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,8,3)],[0,4,5,6,7],569966592⟩

theorem verified8131_0182 : state8131_0182.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0182 (by kernel_check_true)

def state8131_0183 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,1,9)],[0,4,5,6,7],546865152⟩

theorem verified8131_0183 : state8131_0183.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0183 (by kernel_check_true)

def state8131_0184 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(2,0,9),(3,1,10)],[0,4,5,6,7],536788992⟩

theorem verified8131_0184 : state8131_0184.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0184 (by kernel_check_true)

def state8131_0185 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,3)],[0,4,5,6,7],650575872⟩

theorem verified8131_0185 : state8131_0185.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0185 (by kernel_check_true)

def state8131_0186 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,1),(3,0,9)],[0,4,5,6,7],603389952⟩

theorem verified8131_0186 : state8131_0186.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0186 (by kernel_check_true)

def state8131_0187 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,5)],[0,4,5,6,7],603389952⟩

theorem verified8131_0187 : state8131_0187.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0187 (by kernel_check_true)

def state8131_0188 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,6)],[0,4,5,6,7],603389952⟩

theorem verified8131_0188 : state8131_0188.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0188 (by kernel_check_true)

def state8131_0189 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,4)],[0,4,5,6,7],603389952⟩

theorem verified8131_0189 : state8131_0189.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0189 (by kernel_check_true)

def state8131_0190 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,8)],[0,4,5,6,7],601423872⟩

theorem verified8131_0190 : state8131_0190.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0190 (by kernel_check_true)

def state8131_0191 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,7)],[0,4,5,6,7],603389952⟩

theorem verified8131_0191 : state8131_0191.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0192 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,2)],[0,4,5,6,7],588644352⟩

theorem verified8131_0192 : state8131_0192.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0192 (by kernel_check_true)

def state8131_0193 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,1),(3,9,3)],[0,4,5,6,7],562102272⟩

theorem verified8131_0193 : state8131_0193.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0193 (by kernel_check_true)

def state8131_0194 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,1,3)],[0,4,5,6,7],566034432⟩

theorem verified8131_0194 : state8131_0194.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0194 (by kernel_check_true)

def state8131_0195 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,2,3)],[0,4,5,6,7],578813952⟩

theorem verified8131_0195 : state8131_0195.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0195 (by kernel_check_true)

def state8131_0196 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,3)],[0,4,5,6,7],650575872⟩

theorem verified8131_0196 : state8131_0196.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0196 (by kernel_check_true)

def state8131_0197 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,3),(3,0,9)],[0,4,5,6,7],621084672⟩

theorem verified8131_0197 : state8131_0197.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0197 (by kernel_check_true)

def state8131_0198 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,4)],[0,4,5,6,7],620101632⟩

theorem verified8131_0198 : state8131_0198.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0198 (by kernel_check_true)

def state8131_0199 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,5)],[0,4,5,6,7],620101632⟩

theorem verified8131_0199 : state8131_0199.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0199 (by kernel_check_true)

def state8131_0200 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,6)],[0,4,5,6,7],620101632⟩

theorem verified8131_0200 : state8131_0200.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0200 (by kernel_check_true)

def state8131_0201 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,8)],[0,4,5,6,7],616169472⟩

theorem verified8131_0201 : state8131_0201.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0201 (by kernel_check_true)

def state8131_0202 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,7)],[0,4,5,6,7],620101632⟩

theorem verified8131_0202 : state8131_0202.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0202 (by kernel_check_true)

def state8131_0203 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,2)],[0,4,5,6,7],593559552⟩

theorem verified8131_0203 : state8131_0203.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0203 (by kernel_check_true)

def state8131_0204 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,1)],[0,4,5,6,7],588644352⟩

theorem verified8131_0204 : state8131_0204.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0204 (by kernel_check_true)

def state8131_0205 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,3),(3,9,3)],[0,4,5,6,7],570949632⟩

theorem verified8131_0205 : state8131_0205.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0205 (by kernel_check_true)

def state8131_0206 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,1,3)],[0,4,5,6,7],586678272⟩

theorem verified8131_0206 : state8131_0206.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0206 (by kernel_check_true)

def state8131_0207 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,4),(3,0,3),(4,0,4)],[0,5,6,7],901251072⟩

theorem verified8131_0207 : state8131_0207.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0207 (by kernel_check_true)

def state8131_0208 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,4),(3,0,3),(4,0,9)],[0,5,6,7],854065152⟩

theorem verified8131_0208 : state8131_0208.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0208 (by kernel_check_true)

def state8131_0209 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,4),(3,0,3),(4,0,2)],[0,5,6,7],855048192⟩

theorem verified8131_0209 : state8131_0209.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0209 (by kernel_check_true)

def state8131_0210 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,4),(3,0,3),(4,0,3)],[0,5,6,7],842268672⟩

theorem verified8131_0210 : state8131_0210.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0210 (by kernel_check_true)

def state8131_0211 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,4),(3,0,3),(4,0,6)],[0,5,6,7],839319552⟩

theorem verified8131_0211 : state8131_0211.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0211 (by kernel_check_true)

def state8131_0212 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,4),(3,0,3),(4,0,7)],[0,5,6,7],839319552⟩

theorem verified8131_0212 : state8131_0212.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0212 (by kernel_check_true)

def state8131_0213 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,3)],[0,4,5,6,7],682033152⟩

private def saved8131_0213 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0207 verified8131_0207 (
    PriceSearch.Saved.insert state8131_0208 verified8131_0208 (
    PriceSearch.Saved.insert state8131_0209 verified8131_0209 (
    PriceSearch.Saved.insert state8131_0210 verified8131_0210 (
    PriceSearch.Saved.insert state8131_0211 verified8131_0211 (
    PriceSearch.Saved.insert state8131_0212 verified8131_0212 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))

theorem verified8131_0213 : state8131_0213.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0213 state8131_0213 (by kernel_check_true)

def state8131_0214 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,4),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8131_0214 : state8131_0214.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0214 (by kernel_check_true)

def state8131_0215 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,5)],[0,4,5,6,7],643694592⟩

theorem verified8131_0215 : state8131_0215.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0215 (by kernel_check_true)

def state8131_0216 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,8)],[0,4,5,6,7],637796352⟩

theorem verified8131_0216 : state8131_0216.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0216 (by kernel_check_true)

def state8131_0217 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,6)],[0,4,5,6,7],640745472⟩

theorem verified8131_0217 : state8131_0217.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0217 (by kernel_check_true)

def state8131_0218 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,2)],[0,4,5,6,7],620101632⟩

theorem verified8131_0218 : state8131_0218.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0218 (by kernel_check_true)

def state8131_0219 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,4)],[0,4,5,6,7],624033792⟩

theorem verified8131_0219 : state8131_0219.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0219 (by kernel_check_true)

def state8131_0220 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,7)],[0,4,5,6,7],640745472⟩

theorem verified8131_0220 : state8131_0220.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0220 (by kernel_check_true)

def state8131_0221 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,1)],[0,4,5,6,7],603389952⟩

theorem verified8131_0221 : state8131_0221.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0221 (by kernel_check_true)

def state8131_0222 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,2,3)],[0,4,5,6,7],590610432⟩

theorem verified8131_0222 : state8131_0222.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0222 (by kernel_check_true)

def state8131_0223 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,4),(3,9,3)],[0,4,5,6,7],583237632⟩

theorem verified8131_0223 : state8131_0223.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0223 (by kernel_check_true)

def state8131_0224 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,1,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_0224 : state8131_0224.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0224 (by kernel_check_true)

def state8131_0225 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,7,3)],[0,4,5,6,7],580780032⟩

theorem verified8131_0225 : state8131_0225.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0225 (by kernel_check_true)

def state8131_0226 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,4,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0226 : state8131_0226.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0226 (by kernel_check_true)

def state8131_0227 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,6,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0227 : state8131_0227.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0227 (by kernel_check_true)

def state8131_0228 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,5),(3,0,3),(4,0,4)],[0,5,6,7],906166272⟩

theorem verified8131_0228 : state8131_0228.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0228 (by kernel_check_true)

def state8131_0229 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,5),(3,0,3),(4,0,9)],[0,5,6,7],854556672⟩

theorem verified8131_0229 : state8131_0229.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0229 (by kernel_check_true)

def state8131_0230 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,5),(3,0,3),(4,0,3)],[0,5,6,7],850132992⟩

theorem verified8131_0230 : state8131_0230.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0230 (by kernel_check_true)

def state8131_0231 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,5),(3,0,3),(4,0,2)],[0,5,6,7],855048192⟩

theorem verified8131_0231 : state8131_0231.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0231 (by kernel_check_true)

def state8131_0232 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,5),(3,0,3),(4,0,8)],[0,5,6,7],845217792⟩

theorem verified8131_0232 : state8131_0232.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0232 (by kernel_check_true)

def state8131_0233 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,3)],[0,4,5,6,7],682033152⟩

private def saved8131_0233 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0228 verified8131_0228 (
    PriceSearch.Saved.insert state8131_0229 verified8131_0229 (
    PriceSearch.Saved.insert state8131_0230 verified8131_0230 (
    PriceSearch.Saved.insert state8131_0231 verified8131_0231 (
    PriceSearch.Saved.insert state8131_0232 verified8131_0232 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0233 : state8131_0233.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0233 state8131_0233 (by kernel_check_true)

def state8131_0234 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,5),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8131_0234 : state8131_0234.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0234 (by kernel_check_true)

def state8131_0235 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,4)],[0,4,5,6,7],643694592⟩

theorem verified8131_0235 : state8131_0235.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0235 (by kernel_check_true)

def state8131_0236 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,8)],[0,4,5,6,7],637796352⟩

theorem verified8131_0236 : state8131_0236.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0236 (by kernel_check_true)

def state8131_0237 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,6)],[0,4,5,6,7],640745472⟩

theorem verified8131_0237 : state8131_0237.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0237 (by kernel_check_true)

def state8131_0238 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,2)],[0,4,5,6,7],620101632⟩

theorem verified8131_0238 : state8131_0238.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0238 (by kernel_check_true)

def state8131_0239 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,5)],[0,4,5,6,7],624033792⟩

theorem verified8131_0239 : state8131_0239.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0239 (by kernel_check_true)

def state8131_0240 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,7)],[0,4,5,6,7],640745472⟩

theorem verified8131_0240 : state8131_0240.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0240 (by kernel_check_true)

def state8131_0241 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,1)],[0,4,5,6,7],603389952⟩

theorem verified8131_0241 : state8131_0241.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0241 (by kernel_check_true)

def state8131_0242 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,2,3)],[0,4,5,6,7],590610432⟩

theorem verified8131_0242 : state8131_0242.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0242 (by kernel_check_true)

def state8131_0243 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,5),(3,9,3)],[0,4,5,6,7],583237632⟩

theorem verified8131_0243 : state8131_0243.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0243 (by kernel_check_true)

def state8131_0244 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,1,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_0244 : state8131_0244.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0244 (by kernel_check_true)

def state8131_0245 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,7,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0245 : state8131_0245.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0245 (by kernel_check_true)

def state8131_0246 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,5,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0246 : state8131_0246.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0246 (by kernel_check_true)

def state8131_0247 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,6,3)],[0,4,5,6,7],580780032⟩

theorem verified8131_0247 : state8131_0247.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0247 (by kernel_check_true)

def state8131_0248 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,6),(3,0,3),(4,0,4)],[0,5,6,7],897318912⟩

theorem verified8131_0248 : state8131_0248.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0248 (by kernel_check_true)

def state8131_0249 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,6),(3,0,3),(4,0,9)],[0,5,6,7],840794112⟩

theorem verified8131_0249 : state8131_0249.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0249 (by kernel_check_true)

def state8131_0250 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,6),(3,0,3),(4,0,2)],[0,5,6,7],846200832⟩

theorem verified8131_0250 : state8131_0250.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0250 (by kernel_check_true)

def state8131_0251 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,3)],[0,4,5,6,7],682033152⟩

private def saved8131_0251 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0248 verified8131_0248 (
    PriceSearch.Saved.insert state8131_0249 verified8131_0249 (
    PriceSearch.Saved.insert state8131_0250 verified8131_0250 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))

theorem verified8131_0251 : state8131_0251.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0251 state8131_0251 (by kernel_check_true)

def state8131_0252 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,6),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8131_0252 : state8131_0252.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0252 (by kernel_check_true)

def state8131_0253 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,4)],[0,4,5,6,7],640745472⟩

theorem verified8131_0253 : state8131_0253.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0253 (by kernel_check_true)

def state8131_0254 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,5)],[0,4,5,6,7],640745472⟩

theorem verified8131_0254 : state8131_0254.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0254 (by kernel_check_true)

def state8131_0255 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,8)],[0,4,5,6,7],637796352⟩

theorem verified8131_0255 : state8131_0255.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0256 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,6)],[0,4,5,6,7],624033792⟩

theorem verified8131_0256 : state8131_0256.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0256 (by kernel_check_true)

def state8131_0257 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,7)],[0,4,5,6,7],643694592⟩

theorem verified8131_0257 : state8131_0257.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0257 (by kernel_check_true)

def state8131_0258 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,2)],[0,4,5,6,7],620101632⟩

theorem verified8131_0258 : state8131_0258.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0258 (by kernel_check_true)

def state8131_0259 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,1)],[0,4,5,6,7],603389952⟩

theorem verified8131_0259 : state8131_0259.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0259 (by kernel_check_true)

def state8131_0260 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,2,3)],[0,4,5,6,7],590610432⟩

theorem verified8131_0260 : state8131_0260.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0260 (by kernel_check_true)

def state8131_0261 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,6),(3,9,3)],[0,4,5,6,7],583237632⟩

theorem verified8131_0261 : state8131_0261.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0261 (by kernel_check_true)

def state8131_0262 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,1,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_0262 : state8131_0262.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0262 (by kernel_check_true)

def state8131_0263 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,4,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0263 : state8131_0263.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0263 (by kernel_check_true)

def state8131_0264 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,5,3)],[0,4,5,6,7],580780032⟩

theorem verified8131_0264 : state8131_0264.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0264 (by kernel_check_true)

def state8131_0265 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,6,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0265 : state8131_0265.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0265 (by kernel_check_true)

def state8131_0266 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,7),(3,0,3),(4,0,4)],[0,5,6,7],906166272⟩

theorem verified8131_0266 : state8131_0266.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0266 (by kernel_check_true)

def state8131_0267 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,7),(3,0,3),(4,0,9)],[0,5,6,7],854556672⟩

theorem verified8131_0267 : state8131_0267.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0267 (by kernel_check_true)

def state8131_0268 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,7),(3,0,3),(4,0,2)],[0,5,6,7],855048192⟩

theorem verified8131_0268 : state8131_0268.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0268 (by kernel_check_true)

def state8131_0269 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,7),(3,0,3),(4,0,3)],[0,5,6,7],846200832⟩

theorem verified8131_0269 : state8131_0269.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0269 (by kernel_check_true)

def state8131_0270 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,3)],[0,4,5,6,7],682033152⟩

private def saved8131_0270 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0266 verified8131_0266 (
    PriceSearch.Saved.insert state8131_0267 verified8131_0267 (
    PriceSearch.Saved.insert state8131_0268 verified8131_0268 (
    PriceSearch.Saved.insert state8131_0269 verified8131_0269 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))

theorem verified8131_0270 : state8131_0270.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0270 state8131_0270 (by kernel_check_true)

def state8131_0271 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,7),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8131_0271 : state8131_0271.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0271 (by kernel_check_true)

def state8131_0272 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,5)],[0,4,5,6,7],640745472⟩

theorem verified8131_0272 : state8131_0272.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0272 (by kernel_check_true)

def state8131_0273 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,4)],[0,4,5,6,7],640745472⟩

theorem verified8131_0273 : state8131_0273.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0273 (by kernel_check_true)

def state8131_0274 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,8)],[0,4,5,6,7],637796352⟩

theorem verified8131_0274 : state8131_0274.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0274 (by kernel_check_true)

def state8131_0275 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,6)],[0,4,5,6,7],643694592⟩

theorem verified8131_0275 : state8131_0275.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0275 (by kernel_check_true)

def state8131_0276 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,2)],[0,4,5,6,7],620101632⟩

theorem verified8131_0276 : state8131_0276.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0276 (by kernel_check_true)

def state8131_0277 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,7)],[0,4,5,6,7],624033792⟩

theorem verified8131_0277 : state8131_0277.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0277 (by kernel_check_true)

def state8131_0278 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,1)],[0,4,5,6,7],603389952⟩

theorem verified8131_0278 : state8131_0278.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0278 (by kernel_check_true)

def state8131_0279 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,2,3)],[0,4,5,6,7],590610432⟩

theorem verified8131_0279 : state8131_0279.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0279 (by kernel_check_true)

def state8131_0280 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,7),(3,9,3)],[0,4,5,6,7],583237632⟩

theorem verified8131_0280 : state8131_0280.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0280 (by kernel_check_true)

def state8131_0281 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,1,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_0281 : state8131_0281.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0281 (by kernel_check_true)

def state8131_0282 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,4,3)],[0,4,5,6,7],580780032⟩

theorem verified8131_0282 : state8131_0282.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0282 (by kernel_check_true)

def state8131_0283 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,5,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0283 : state8131_0283.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0283 (by kernel_check_true)

def state8131_0284 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,7,3)],[0,4,5,6,7],576847872⟩

theorem verified8131_0284 : state8131_0284.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0284 (by kernel_check_true)

def state8131_0285 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,8),(3,0,3),(4,0,4)],[0,5,6,7],902234112⟩

theorem verified8131_0285 : state8131_0285.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0285 (by kernel_check_true)

def state8131_0286 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,0,8),(3,0,3),(4,0,9)],[0,5,6,7],851116032⟩

theorem verified8131_0286 : state8131_0286.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0286 (by kernel_check_true)

def state8131_0287 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,8),(3,0,3),(4,0,3)],[0,5,6,7],844234752⟩

theorem verified8131_0287 : state8131_0287.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0287 (by kernel_check_true)

def state8131_0288 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,8),(3,0,3),(4,0,2)],[0,5,6,7],851116032⟩

theorem verified8131_0288 : state8131_0288.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0288 (by kernel_check_true)

def state8131_0289 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,0,8),(3,0,3),(4,0,8)],[0,5,6,7],837353472⟩

theorem verified8131_0289 : state8131_0289.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0289 (by kernel_check_true)

def state8131_0290 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,3)],[0,4,5,6,7],678100992⟩

private def saved8131_0290 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0285 verified8131_0285 (
    PriceSearch.Saved.insert state8131_0286 verified8131_0286 (
    PriceSearch.Saved.insert state8131_0287 verified8131_0287 (
    PriceSearch.Saved.insert state8131_0288 verified8131_0288 (
    PriceSearch.Saved.insert state8131_0289 verified8131_0289 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0290 : state8131_0290.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0290 state8131_0290 (by kernel_check_true)

def state8131_0291 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,8),(3,0,9)],[0,4,5,6,7],635338752⟩

theorem verified8131_0291 : state8131_0291.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0291 (by kernel_check_true)

def state8131_0292 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,4)],[0,4,5,6,7],637796352⟩

theorem verified8131_0292 : state8131_0292.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0292 (by kernel_check_true)

def state8131_0293 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,5)],[0,4,5,6,7],637796352⟩

theorem verified8131_0293 : state8131_0293.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0293 (by kernel_check_true)

def state8131_0294 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,6)],[0,4,5,6,7],637796352⟩

theorem verified8131_0294 : state8131_0294.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0294 (by kernel_check_true)

def state8131_0295 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,7)],[0,4,5,6,7],637796352⟩

theorem verified8131_0295 : state8131_0295.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0295 (by kernel_check_true)

def state8131_0296 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,2)],[0,4,5,6,7],616169472⟩

theorem verified8131_0296 : state8131_0296.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0296 (by kernel_check_true)

def state8131_0297 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,8)],[0,4,5,6,7],617152512⟩

theorem verified8131_0297 : state8131_0297.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0297 (by kernel_check_true)

def state8131_0298 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,1)],[0,4,5,6,7],601423872⟩

theorem verified8131_0298 : state8131_0298.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0298 (by kernel_check_true)

def state8131_0299 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,0,8),(3,9,3)],[0,4,5,6,7],582746112⟩

theorem verified8131_0299 : state8131_0299.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0299 (by kernel_check_true)

def state8131_0300 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,1,3)],[0,4,5,6,7],585695232⟩

theorem verified8131_0300 : state8131_0300.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0300 (by kernel_check_true)

def state8131_0301 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,2,3)],[0,4,5,6,7],587661312⟩

theorem verified8131_0301 : state8131_0301.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0301 (by kernel_check_true)

def state8131_0302 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,4,3)],[0,4,5,6,7],571932672⟩

theorem verified8131_0302 : state8131_0302.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0302 (by kernel_check_true)

def state8131_0303 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,5,3)],[0,4,5,6,7],571932672⟩

theorem verified8131_0303 : state8131_0303.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0303 (by kernel_check_true)

def state8131_0304 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,9,2),(3,0,3)],[0,4,5,6,7],635338752⟩

theorem verified8131_0304 : state8131_0304.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0304 (by kernel_check_true)

def state8131_0305 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(2,9,2),(3,0,10)],[0,4,5,6,7],584957952⟩

theorem verified8131_0305 : state8131_0305.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0305 (by kernel_check_true)

def state8131_0306 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,9,2),(3,0,9)],[0,4,5,6,7],587169792⟩

theorem verified8131_0306 : state8131_0306.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0306 (by kernel_check_true)

def state8131_0307 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,9,2),(3,0,4)],[0,4,5,6,7],583237632⟩

theorem verified8131_0307 : state8131_0307.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0307 (by kernel_check_true)

def state8131_0308 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,9,2),(3,0,5)],[0,4,5,6,7],583237632⟩

theorem verified8131_0308 : state8131_0308.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0308 (by kernel_check_true)

def state8131_0309 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,9,2),(3,0,6)],[0,4,5,6,7],583237632⟩

theorem verified8131_0309 : state8131_0309.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0309 (by kernel_check_true)

def state8131_0310 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,2),(3,0,3)],[0,4,5,6,7],645660672⟩

theorem verified8131_0310 : state8131_0310.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0310 (by kernel_check_true)

def state8131_0311 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,2),(3,0,9)],[0,4,5,6,7],586678272⟩

theorem verified8131_0311 : state8131_0311.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0311 (by kernel_check_true)

def state8131_0312 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,3,2),(3,0,3)],[0,4,5,6,7],645660672⟩

theorem verified8131_0312 : state8131_0312.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0312 (by kernel_check_true)

def state8131_0313 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,3,2),(3,0,9)],[0,4,5,6,7],593068032⟩

theorem verified8131_0313 : state8131_0313.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0313 (by kernel_check_true)

def state8131_0314 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,3,2),(3,0,6)],[0,4,5,6,7],590610432⟩

theorem verified8131_0314 : state8131_0314.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0314 (by kernel_check_true)

def state8131_0315 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,3,2),(3,0,4)],[0,4,5,6,7],590610432⟩

theorem verified8131_0315 : state8131_0315.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0315 (by kernel_check_true)

def state8131_0316 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,3,2),(3,0,5)],[0,4,5,6,7],590610432⟩

theorem verified8131_0316 : state8131_0316.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0316 (by kernel_check_true)

def state8131_0317 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,4,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0317 : state8131_0317.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0317 (by kernel_check_true)

def state8131_0318 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,5,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0318 : state8131_0318.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0318 (by kernel_check_true)

def state8131_0319 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,6,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0319 : state8131_0319.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0320 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,6,2),(3,0,9)],[0,4,5,6,7],576356352⟩

theorem verified8131_0320 : state8131_0320.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0320 (by kernel_check_true)

def state8131_0321 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,7,2),(3,0,3)],[0,4,5,6,7],625999872⟩

theorem verified8131_0321 : state8131_0321.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0321 (by kernel_check_true)

def state8131_0322 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,8,2),(3,0,3)],[0,4,5,6,7],617152512⟩

theorem verified8131_0322 : state8131_0322.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0322 (by kernel_check_true)

def state8131_0323 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,0,9)],[0,3,4,5,6,7],465764352⟩

private def saved8131_0323 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0164 verified8131_0164 (
    PriceSearch.Saved.insert state8131_0165 verified8131_0165 (
    PriceSearch.Saved.insert state8131_0166 verified8131_0166 (
    PriceSearch.Saved.insert state8131_0167 verified8131_0167 (
    PriceSearch.Saved.insert state8131_0168 verified8131_0168 (
    PriceSearch.Saved.insert state8131_0169 verified8131_0169 (
    PriceSearch.Saved.insert state8131_0170 verified8131_0170 (
    PriceSearch.Saved.insert state8131_0171 verified8131_0171 (
    PriceSearch.Saved.insert state8131_0172 verified8131_0172 (
    PriceSearch.Saved.insert state8131_0173 verified8131_0173 (
    PriceSearch.Saved.insert state8131_0174 verified8131_0174 (
    PriceSearch.Saved.insert state8131_0175 verified8131_0175 (
    PriceSearch.Saved.insert state8131_0176 verified8131_0176 (
    PriceSearch.Saved.insert state8131_0177 verified8131_0177 (
    PriceSearch.Saved.insert state8131_0178 verified8131_0178 (
    PriceSearch.Saved.insert state8131_0179 verified8131_0179 (
    PriceSearch.Saved.insert state8131_0180 verified8131_0180 (
    PriceSearch.Saved.insert state8131_0181 verified8131_0181 (
    PriceSearch.Saved.insert state8131_0182 verified8131_0182 (
    PriceSearch.Saved.insert state8131_0183 verified8131_0183 (
    PriceSearch.Saved.insert state8131_0184 verified8131_0184 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))))))))

theorem verified8131_0323 : state8131_0323.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0323 state8131_0323 (by kernel_check_true)

def state8131_0324 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0324 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0312 verified8131_0312 (
    PriceSearch.Saved.insert state8131_0313 verified8131_0313 (
    PriceSearch.Saved.insert state8131_0314 verified8131_0314 (
    PriceSearch.Saved.insert state8131_0315 verified8131_0315 (
    PriceSearch.Saved.insert state8131_0316 verified8131_0316 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))

theorem verified8131_0324 : state8131_0324.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0324 state8131_0324 (by kernel_check_true)

def state8131_0325 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,3)],[0,3,4,5,6,7],453967872⟩

private def saved8131_0325 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0196 verified8131_0196 (
    PriceSearch.Saved.insert state8131_0197 verified8131_0197 (
    PriceSearch.Saved.insert state8131_0198 verified8131_0198 (
    PriceSearch.Saved.insert state8131_0199 verified8131_0199 (
    PriceSearch.Saved.insert state8131_0200 verified8131_0200 (
    PriceSearch.Saved.insert state8131_0201 verified8131_0201 (
    PriceSearch.Saved.insert state8131_0202 verified8131_0202 (
    PriceSearch.Saved.insert state8131_0203 verified8131_0203 (
    PriceSearch.Saved.insert state8131_0204 verified8131_0204 (
    PriceSearch.Saved.insert state8131_0205 verified8131_0205 (
    PriceSearch.Saved.insert state8131_0206 verified8131_0206 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))

theorem verified8131_0325 : state8131_0325.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0325 state8131_0325 (by kernel_check_true)

def state8131_0326 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0326 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0317 verified8131_0317 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0326 : state8131_0326.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0326 state8131_0326 (by kernel_check_true)

def state8131_0327 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0327 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0318 verified8131_0318 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0327 : state8131_0327.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0327 state8131_0327 (by kernel_check_true)

def state8131_0328 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0328 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0321 verified8131_0321 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0328 : state8131_0328.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0328 state8131_0328 (by kernel_check_true)

def state8131_0329 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,2)],[0,3,4,5,6,7],515899392⟩

private def saved8131_0329 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0090 verified8131_0090 (
    PriceSearch.Saved.insert state8131_0091 verified8131_0091 (
    PriceSearch.Saved.insert state8131_0092 verified8131_0092 (
    PriceSearch.Saved.insert state8131_0093 verified8131_0093 (
    PriceSearch.Saved.insert state8131_0094 verified8131_0094 (
    PriceSearch.Saved.insert state8131_0095 verified8131_0095 (
    PriceSearch.Saved.insert state8131_0096 verified8131_0096 (
    PriceSearch.Saved.insert state8131_0097 verified8131_0097 (
    PriceSearch.Saved.insert state8131_0098 verified8131_0098 (
    PriceSearch.Saved.insert state8131_0099 verified8131_0099 (
    PriceSearch.Saved.insert state8131_0100 verified8131_0100 (
    PriceSearch.Saved.insert state8131_0101 verified8131_0101 (
    PriceSearch.Saved.insert state8131_0102 verified8131_0102 (
    PriceSearch.Saved.insert state8131_0103 verified8131_0103 (
    PriceSearch.Saved.insert state8131_0104 verified8131_0104 (
    PriceSearch.Saved.insert state8131_0105 verified8131_0105 (
    PriceSearch.Saved.insert state8131_0106 verified8131_0106 (
    PriceSearch.Saved.insert state8131_0107 verified8131_0107 (
    PriceSearch.Saved.insert state8131_0108 verified8131_0108 (
    PriceSearch.Saved.insert state8131_0109 verified8131_0109 (
    PriceSearch.Saved.insert state8131_0110 verified8131_0110 (
    PriceSearch.Saved.insert state8131_0111 verified8131_0111 (
    PriceSearch.Saved.insert state8131_0112 verified8131_0112 (
    PriceSearch.Saved.insert state8131_0113 verified8131_0113 (
    PriceSearch.Saved.insert state8131_0114 verified8131_0114 (
    PriceSearch.Saved.insert state8131_0115 verified8131_0115 (
    PriceSearch.Saved.insert state8131_0116 verified8131_0116 (
    PriceSearch.Saved.insert state8131_0117 verified8131_0117 (
    PriceSearch.Saved.insert state8131_0118 verified8131_0118 (
    PriceSearch.Saved.insert state8131_0119 verified8131_0119 (
    PriceSearch.Saved.insert state8131_0120 verified8131_0120 (
    PriceSearch.Saved.insert state8131_0121 verified8131_0121 (
    PriceSearch.Saved.insert state8131_0122 verified8131_0122 (
    PriceSearch.Saved.insert state8131_0123 verified8131_0123 (
    PriceSearch.Saved.insert state8131_0124 verified8131_0124 (
    PriceSearch.Saved.insert state8131_0125 verified8131_0125 (
    PriceSearch.Saved.insert state8131_0126 verified8131_0126 (
    PriceSearch.Saved.insert state8131_0127 verified8131_0127 (
    PriceSearch.Saved.insert state8131_0128 verified8131_0128 (
    PriceSearch.Saved.insert state8131_0129 verified8131_0129 (
    PriceSearch.Saved.insert state8131_0130 verified8131_0130 (
    PriceSearch.Saved.insert state8131_0131 verified8131_0131 (
    PriceSearch.Saved.insert state8131_0132 verified8131_0132 (
    PriceSearch.Saved.insert state8131_0133 verified8131_0133 (
    PriceSearch.Saved.insert state8131_0134 verified8131_0134 (
    PriceSearch.Saved.insert state8131_0135 verified8131_0135 (
    PriceSearch.Saved.insert state8131_0136 verified8131_0136 (
    PriceSearch.Saved.insert state8131_0137 verified8131_0137 (
    PriceSearch.Saved.insert state8131_0138 verified8131_0138 (
    PriceSearch.Saved.insert state8131_0139 verified8131_0139 (
    PriceSearch.Saved.insert state8131_0140 verified8131_0140 (
    PriceSearch.Saved.insert state8131_0141 verified8131_0141 (
    PriceSearch.Saved.insert state8131_0142 verified8131_0142 (
    PriceSearch.Saved.insert state8131_0143 verified8131_0143 (
    PriceSearch.Saved.insert state8131_0144 verified8131_0144 (
    PriceSearch.Saved.insert state8131_0145 verified8131_0145 (
    PriceSearch.Saved.insert state8131_0146 verified8131_0146 (
    PriceSearch.Saved.insert state8131_0147 verified8131_0147 (
    PriceSearch.Saved.insert state8131_0148 verified8131_0148 (
    PriceSearch.Saved.insert state8131_0149 verified8131_0149 (
    PriceSearch.Saved.insert state8131_0150 verified8131_0150 (
    PriceSearch.Saved.insert state8131_0151 verified8131_0151 (
    PriceSearch.Saved.insert state8131_0152 verified8131_0152 (
    PriceSearch.Saved.insert state8131_0153 verified8131_0153 (
    PriceSearch.Saved.insert state8131_0154 verified8131_0154 (
    PriceSearch.Saved.insert state8131_0155 verified8131_0155 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_0329 : state8131_0329.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0329 state8131_0329 (by kernel_check_true)

def state8131_0330 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,1)],[0,3,4,5,6,7],456916992⟩

private def saved8131_0330 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0185 verified8131_0185 (
    PriceSearch.Saved.insert state8131_0186 verified8131_0186 (
    PriceSearch.Saved.insert state8131_0187 verified8131_0187 (
    PriceSearch.Saved.insert state8131_0188 verified8131_0188 (
    PriceSearch.Saved.insert state8131_0189 verified8131_0189 (
    PriceSearch.Saved.insert state8131_0190 verified8131_0190 (
    PriceSearch.Saved.insert state8131_0191 verified8131_0191 (
    PriceSearch.Saved.insert state8131_0192 verified8131_0192 (
    PriceSearch.Saved.insert state8131_0193 verified8131_0193 (
    PriceSearch.Saved.insert state8131_0194 verified8131_0194 (
    PriceSearch.Saved.insert state8131_0195 verified8131_0195 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))

theorem verified8131_0330 : state8131_0330.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0330 state8131_0330 (by kernel_check_true)

def state8131_0331 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,4)],[0,3,4,5,6,7],461832192⟩

private def saved8131_0331 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0213 verified8131_0213 (
    PriceSearch.Saved.insert state8131_0214 verified8131_0214 (
    PriceSearch.Saved.insert state8131_0215 verified8131_0215 (
    PriceSearch.Saved.insert state8131_0216 verified8131_0216 (
    PriceSearch.Saved.insert state8131_0217 verified8131_0217 (
    PriceSearch.Saved.insert state8131_0218 verified8131_0218 (
    PriceSearch.Saved.insert state8131_0219 verified8131_0219 (
    PriceSearch.Saved.insert state8131_0220 verified8131_0220 (
    PriceSearch.Saved.insert state8131_0221 verified8131_0221 (
    PriceSearch.Saved.insert state8131_0222 verified8131_0222 (
    PriceSearch.Saved.insert state8131_0223 verified8131_0223 (
    PriceSearch.Saved.insert state8131_0224 verified8131_0224 (
    PriceSearch.Saved.insert state8131_0225 verified8131_0225 (
    PriceSearch.Saved.insert state8131_0226 verified8131_0226 (
    PriceSearch.Saved.insert state8131_0227 verified8131_0227 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))

theorem verified8131_0331 : state8131_0331.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0331 state8131_0331 (by kernel_check_true)

def state8131_0332 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,5)],[0,3,4,5,6,7],461832192⟩

private def saved8131_0332 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0233 verified8131_0233 (
    PriceSearch.Saved.insert state8131_0234 verified8131_0234 (
    PriceSearch.Saved.insert state8131_0235 verified8131_0235 (
    PriceSearch.Saved.insert state8131_0236 verified8131_0236 (
    PriceSearch.Saved.insert state8131_0237 verified8131_0237 (
    PriceSearch.Saved.insert state8131_0238 verified8131_0238 (
    PriceSearch.Saved.insert state8131_0239 verified8131_0239 (
    PriceSearch.Saved.insert state8131_0240 verified8131_0240 (
    PriceSearch.Saved.insert state8131_0241 verified8131_0241 (
    PriceSearch.Saved.insert state8131_0242 verified8131_0242 (
    PriceSearch.Saved.insert state8131_0243 verified8131_0243 (
    PriceSearch.Saved.insert state8131_0244 verified8131_0244 (
    PriceSearch.Saved.insert state8131_0245 verified8131_0245 (
    PriceSearch.Saved.insert state8131_0246 verified8131_0246 (
    PriceSearch.Saved.insert state8131_0247 verified8131_0247 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))

theorem verified8131_0332 : state8131_0332.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0332 state8131_0332 (by kernel_check_true)

def state8131_0333 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,7)],[0,3,4,5,6,7],461832192⟩

private def saved8131_0333 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0270 verified8131_0270 (
    PriceSearch.Saved.insert state8131_0271 verified8131_0271 (
    PriceSearch.Saved.insert state8131_0272 verified8131_0272 (
    PriceSearch.Saved.insert state8131_0273 verified8131_0273 (
    PriceSearch.Saved.insert state8131_0274 verified8131_0274 (
    PriceSearch.Saved.insert state8131_0275 verified8131_0275 (
    PriceSearch.Saved.insert state8131_0276 verified8131_0276 (
    PriceSearch.Saved.insert state8131_0277 verified8131_0277 (
    PriceSearch.Saved.insert state8131_0278 verified8131_0278 (
    PriceSearch.Saved.insert state8131_0279 verified8131_0279 (
    PriceSearch.Saved.insert state8131_0280 verified8131_0280 (
    PriceSearch.Saved.insert state8131_0281 verified8131_0281 (
    PriceSearch.Saved.insert state8131_0282 verified8131_0282 (
    PriceSearch.Saved.insert state8131_0283 verified8131_0283 (
    PriceSearch.Saved.insert state8131_0284 verified8131_0284 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))

theorem verified8131_0333 : state8131_0333.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0333 state8131_0333 (by kernel_check_true)

def state8131_0334 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,6)],[0,3,4,5,6,7],461832192⟩

private def saved8131_0334 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0251 verified8131_0251 (
    PriceSearch.Saved.insert state8131_0252 verified8131_0252 (
    PriceSearch.Saved.insert state8131_0253 verified8131_0253 (
    PriceSearch.Saved.insert state8131_0254 verified8131_0254 (
    PriceSearch.Saved.insert state8131_0255 verified8131_0255 (
    PriceSearch.Saved.insert state8131_0256 verified8131_0256 (
    PriceSearch.Saved.insert state8131_0257 verified8131_0257 (
    PriceSearch.Saved.insert state8131_0258 verified8131_0258 (
    PriceSearch.Saved.insert state8131_0259 verified8131_0259 (
    PriceSearch.Saved.insert state8131_0260 verified8131_0260 (
    PriceSearch.Saved.insert state8131_0261 verified8131_0261 (
    PriceSearch.Saved.insert state8131_0262 verified8131_0262 (
    PriceSearch.Saved.insert state8131_0263 verified8131_0263 (
    PriceSearch.Saved.insert state8131_0264 verified8131_0264 (
    PriceSearch.Saved.insert state8131_0265 verified8131_0265 (
    PriceSearch.Saved.empty ledger8131 ranks8131)))))))))))))))

theorem verified8131_0334 : state8131_0334.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0334 state8131_0334 (by kernel_check_true)

def state8131_0335 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,8)],[0,3,4,5,6,7],459866112⟩

private def saved8131_0335 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0290 verified8131_0290 (
    PriceSearch.Saved.insert state8131_0291 verified8131_0291 (
    PriceSearch.Saved.insert state8131_0292 verified8131_0292 (
    PriceSearch.Saved.insert state8131_0293 verified8131_0293 (
    PriceSearch.Saved.insert state8131_0294 verified8131_0294 (
    PriceSearch.Saved.insert state8131_0295 verified8131_0295 (
    PriceSearch.Saved.insert state8131_0296 verified8131_0296 (
    PriceSearch.Saved.insert state8131_0297 verified8131_0297 (
    PriceSearch.Saved.insert state8131_0298 verified8131_0298 (
    PriceSearch.Saved.insert state8131_0299 verified8131_0299 (
    PriceSearch.Saved.insert state8131_0300 verified8131_0300 (
    PriceSearch.Saved.insert state8131_0301 verified8131_0301 (
    PriceSearch.Saved.insert state8131_0302 verified8131_0302 (
    PriceSearch.Saved.insert state8131_0303 verified8131_0303 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))

theorem verified8131_0335 : state8131_0335.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0335 state8131_0335 (by kernel_check_true)

def state8131_0336 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,2)],[0,3,4,5,6,7],415629312⟩

private def saved8131_0336 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0304 verified8131_0304 (
    PriceSearch.Saved.insert state8131_0305 verified8131_0305 (
    PriceSearch.Saved.insert state8131_0306 verified8131_0306 (
    PriceSearch.Saved.insert state8131_0307 verified8131_0307 (
    PriceSearch.Saved.insert state8131_0308 verified8131_0308 (
    PriceSearch.Saved.insert state8131_0309 verified8131_0309 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))

theorem verified8131_0336 : state8131_0336.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0336 state8131_0336 (by kernel_check_true)

def state8131_0337 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0337 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0319 verified8131_0319 (
    PriceSearch.Saved.insert state8131_0320 verified8131_0320 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_0337 : state8131_0337.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0337 state8131_0337 (by kernel_check_true)

def state8131_0338 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,2)],[0,3,4,5,6,7],407764992⟩

private def saved8131_0338 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0310 verified8131_0310 (
    PriceSearch.Saved.insert state8131_0311 verified8131_0311 (
    PriceSearch.Saved.empty ledger8131 ranks8131))

theorem verified8131_0338 : state8131_0338.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0338 state8131_0338 (by kernel_check_true)

def state8131_0339 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,2)],[0,3,4,5,6,7],397934592⟩

private def saved8131_0339 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0322 verified8131_0322 (
    PriceSearch.Saved.empty ledger8131 ranks8131)

theorem verified8131_0339 : state8131_0339.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0339 state8131_0339 (by kernel_check_true)

def state8131_0340 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,1,9)],[0,3,4,5,6,7],349765632⟩

theorem verified8131_0340 : state8131_0340.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0340 (by kernel_check_true)

def state8131_0341 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,4)],[0,3,4,5,6,7],347799552⟩

theorem verified8131_0341 : state8131_0341.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0341 (by kernel_check_true)

def state8131_0342 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,5)],[0,3,4,5,6,7],347799552⟩

theorem verified8131_0342 : state8131_0342.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0342 (by kernel_check_true)

def state8131_0343 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,6)],[0,3,4,5,6,7],347799552⟩

theorem verified8131_0343 : state8131_0343.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0343 (by kernel_check_true)

def state8131_0344 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,7)],[0,3,4,5,6,7],347799552⟩

theorem verified8131_0344 : state8131_0344.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0344 (by kernel_check_true)

def state8131_0345 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,4)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_0345 : state8131_0345.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0345 (by kernel_check_true)

def state8131_0346 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,5)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_0346 : state8131_0346.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0346 (by kernel_check_true)

def state8131_0347 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,6)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_0347 : state8131_0347.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0347 (by kernel_check_true)

def state8131_0348 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,7)],[0,3,4,5,6,7],352714752⟩

theorem verified8131_0348 : state8131_0348.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0348 (by kernel_check_true)

def state8131_0349 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,3,9)],[0,3,4,5,6,7],354680832⟩

theorem verified8131_0349 : state8131_0349.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0349 (by kernel_check_true)

def state8131_0350 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,8)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_0350 : state8131_0350.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0350 (by kernel_check_true)

def state8131_0351 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(2,9,10)],[0,3,4,5,6,7],348045312⟩

theorem verified8131_0351 : state8131_0351.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0351 (by kernel_check_true)

def state8131_0352 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,4)],[0,3,4,5,6,7],348782592⟩

theorem verified8131_0352 : state8131_0352.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0352 (by kernel_check_true)

def state8131_0353 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,5)],[0,3,4,5,6,7],348782592⟩

theorem verified8131_0353 : state8131_0353.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0353 (by kernel_check_true)

def state8131_0354 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,6)],[0,3,4,5,6,7],348782592⟩

theorem verified8131_0354 : state8131_0354.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0354 (by kernel_check_true)

def state8131_0355 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,7)],[0,3,4,5,6,7],348782592⟩

theorem verified8131_0355 : state8131_0355.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0355 (by kernel_check_true)

def state8131_0356 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,8)],[0,3,4,5,6,7],350748672⟩

theorem verified8131_0356 : state8131_0356.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0356 (by kernel_check_true)

def state8131_0357 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,4,9)],[0,3,4,5,6,7],347308032⟩

theorem verified8131_0357 : state8131_0357.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0357 (by kernel_check_true)

def state8131_0358 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,5,9)],[0,3,4,5,6,7],347308032⟩

theorem verified8131_0358 : state8131_0358.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0358 (by kernel_check_true)

def state8131_0359 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,6,9)],[0,3,4,5,6,7],347308032⟩

theorem verified8131_0359 : state8131_0359.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0359 (by kernel_check_true)

def state8131_0360 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,7,9)],[0,3,4,5,6,7],347308032⟩

theorem verified8131_0360 : state8131_0360.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0360 (by kernel_check_true)

def state8131_0361 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,8)],[0,3,4,5,6,7],350257152⟩

theorem verified8131_0361 : state8131_0361.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0361 (by kernel_check_true)

def state8131_0362 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,8,9)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_0362 : state8131_0362.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0362 (by kernel_check_true)

def state8131_0363 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,4)],[0,3,4,5,6,7],351731712⟩

theorem verified8131_0363 : state8131_0363.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0363 (by kernel_check_true)

def state8131_0364 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,1)],[0,3,4,5,6,7],346324992⟩

theorem verified8131_0364 : state8131_0364.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0364 (by kernel_check_true)

def state8131_0365 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,3)],[0,3,4,5,6,7],341409792⟩

theorem verified8131_0365 : state8131_0365.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0365 (by kernel_check_true)

def state8131_0366 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,6)],[0,3,4,5,6,7],351731712⟩

theorem verified8131_0366 : state8131_0366.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0366 (by kernel_check_true)

def state8131_0367 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,7)],[0,3,4,5,6,7],351731712⟩

theorem verified8131_0367 : state8131_0367.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0367 (by kernel_check_true)

def state8131_0368 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,5)],[0,3,4,5,6,7],351731712⟩

theorem verified8131_0368 : state8131_0368.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0368 (by kernel_check_true)

def state8131_0369 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,3,1)],[0,3,4,5,6,7],356646912⟩

theorem verified8131_0369 : state8131_0369.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0369 (by kernel_check_true)

def state8131_0370 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,7)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_0370 : state8131_0370.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0370 (by kernel_check_true)

def state8131_0371 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_0371 : state8131_0371.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0371 (by kernel_check_true)

def state8131_0372 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,5)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_0372 : state8131_0372.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0372 (by kernel_check_true)

def state8131_0373 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,5)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_0373 : state8131_0373.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0373 (by kernel_check_true)

def state8131_0374 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,4)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_0374 : state8131_0374.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0374 (by kernel_check_true)

def state8131_0375 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,3)],[0,3,4,5,6,7],337969152⟩

theorem verified8131_0375 : state8131_0375.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0375 (by kernel_check_true)

def state8131_0376 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,3)],[0,3,4,5,6,7],337969152⟩

theorem verified8131_0376 : state8131_0376.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0376 (by kernel_check_true)

def state8131_0377 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,4)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_0377 : state8131_0377.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0377 (by kernel_check_true)

def state8131_0378 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,6)],[0,3,4,5,6,7],346816512⟩

theorem verified8131_0378 : state8131_0378.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0378 (by kernel_check_true)

def state8131_0379 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,8)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0379 : state8131_0379.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0379 (by kernel_check_true)

def state8131_0380 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,8)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0380 : state8131_0380.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0380 (by kernel_check_true)

def state8131_0381 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,4)],[0,3,4,5,6,7],339935232⟩

theorem verified8131_0381 : state8131_0381.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0381 (by kernel_check_true)

def state8131_0382 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,5)],[0,3,4,5,6,7],339935232⟩

theorem verified8131_0382 : state8131_0382.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0382 (by kernel_check_true)

def state8131_0383 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,3)],[0,3,4,5,6,7],337969152⟩

theorem verified8131_0383 : state8131_0383.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_0384 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,7)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_0384 : state8131_0384.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0384 (by kernel_check_true)

def state8131_0385 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,3)],[0,3,4,5,6,7],337969152⟩

theorem verified8131_0385 : state8131_0385.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0385 (by kernel_check_true)

def state8131_0386 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,6)],[0,3,4,5,6,7],345833472⟩

theorem verified8131_0386 : state8131_0386.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0386 (by kernel_check_true)

def state8131_0387 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,8)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0387 : state8131_0387.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0387 (by kernel_check_true)

def state8131_0388 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,8)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0388 : state8131_0388.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0388 (by kernel_check_true)

def state8131_0389 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,3)],[0,3,4,5,6,7],333053952⟩

theorem verified8131_0389 : state8131_0389.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0389 (by kernel_check_true)

def state8131_0390 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,6)],[0,3,4,5,6,7],339935232⟩

theorem verified8131_0390 : state8131_0390.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0390 (by kernel_check_true)

def state8131_0391 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,7)],[0,3,4,5,6,7],339935232⟩

theorem verified8131_0391 : state8131_0391.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0391 (by kernel_check_true)

def state8131_0392 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,1)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0392 : state8131_0392.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0392 (by kernel_check_true)

def state8131_0393 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,1)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0393 : state8131_0393.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0393 (by kernel_check_true)

def state8131_0394 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,1)],[0,3,4,5,6,7],342884352⟩

theorem verified8131_0394 : state8131_0394.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0394 (by kernel_check_true)

def state8131_0395 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,4)],[0,5,6,7],909606912⟩

theorem verified8131_0395 : state8131_0395.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0395 (by kernel_check_true)

def state8131_0396 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,9),(2,0,2),(3,0,3),(4,0,10)],[0,5,6,7],856031232⟩

theorem verified8131_0396 : state8131_0396.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0396 (by kernel_check_true)

def state8131_0397 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,3)],[0,5,6,7],849641472⟩

theorem verified8131_0397 : state8131_0397.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0397 (by kernel_check_true)

def state8131_0398 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,2)],[0,5,6,7],849641472⟩

theorem verified8131_0398 : state8131_0398.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0398 (by kernel_check_true)

def state8131_0399 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,8)],[0,5,6,7],848658432⟩

theorem verified8131_0399 : state8131_0399.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0399 (by kernel_check_true)

def state8131_0400 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,6)],[0,5,6,7],843251712⟩

theorem verified8131_0400 : state8131_0400.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0400 (by kernel_check_true)

def state8131_0401 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,7)],[0,5,6,7],843251712⟩

theorem verified8131_0401 : state8131_0401.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0401 (by kernel_check_true)

def state8131_0402 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,9)],[0,5,6,7],849641472⟩

theorem verified8131_0402 : state8131_0402.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0402 (by kernel_check_true)

def state8131_0403 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,3)],[0,4,5,6,7],683016192⟩

private def saved8131_0403 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_0395 verified8131_0395 (
    PriceSearch.Saved.insert state8131_0396 verified8131_0396 (
    PriceSearch.Saved.insert state8131_0397 verified8131_0397 (
    PriceSearch.Saved.insert state8131_0398 verified8131_0398 (
    PriceSearch.Saved.insert state8131_0399 verified8131_0399 (
    PriceSearch.Saved.insert state8131_0400 verified8131_0400 (
    PriceSearch.Saved.insert state8131_0401 verified8131_0401 (
    PriceSearch.Saved.insert state8131_0402 verified8131_0402 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))

theorem verified8131_0403 : state8131_0403.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_0403 state8131_0403 (by kernel_check_true)

def state8131_0404 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,2),(3,0,10)],[0,4,5,6,7],637550592⟩

theorem verified8131_0404 : state8131_0404.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0404 (by kernel_check_true)

def state8131_0405 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,4)],[0,4,5,6,7],638779392⟩

theorem verified8131_0405 : state8131_0405.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0405 (by kernel_check_true)

def state8131_0406 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,5)],[0,4,5,6,7],638779392⟩

theorem verified8131_0406 : state8131_0406.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0406 (by kernel_check_true)

def state8131_0407 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,8)],[0,4,5,6,7],635338752⟩

theorem verified8131_0407 : state8131_0407.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0407 (by kernel_check_true)

def state8131_0408 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,9)],[0,4,5,6,7],621576192⟩

theorem verified8131_0408 : state8131_0408.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0408 (by kernel_check_true)

def state8131_0409 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,6)],[0,4,5,6,7],638779392⟩

theorem verified8131_0409 : state8131_0409.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0409 (by kernel_check_true)

def state8131_0410 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,1)],[0,4,5,6,7],621084672⟩

theorem verified8131_0410 : state8131_0410.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0410 (by kernel_check_true)

def state8131_0411 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,7)],[0,4,5,6,7],638779392⟩

theorem verified8131_0411 : state8131_0411.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0411 (by kernel_check_true)

def state8131_0412 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,2)],[0,4,5,6,7],603389952⟩

theorem verified8131_0412 : state8131_0412.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0412 (by kernel_check_true)

def state8131_0413 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,1,3)],[0,4,5,6,7],593068032⟩

theorem verified8131_0413 : state8131_0413.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0413 (by kernel_check_true)

def state8131_0414 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,2),(3,10,3)],[0,4,5,6,7],584957952⟩

theorem verified8131_0414 : state8131_0414.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0414 (by kernel_check_true)

def state8131_0415 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,2,3)],[0,4,5,6,7],586678272⟩

theorem verified8131_0415 : state8131_0415.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0415 (by kernel_check_true)

def state8131_0416 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,9,3)],[0,4,5,6,7],587169792⟩

theorem verified8131_0416 : state8131_0416.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0416 (by kernel_check_true)

def state8131_0417 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,4,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0417 : state8131_0417.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0417 (by kernel_check_true)

def state8131_0418 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,5,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0418 : state8131_0418.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0418 (by kernel_check_true)

def state8131_0419 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,6,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0419 : state8131_0419.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0419 (by kernel_check_true)

def state8131_0420 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,7,3)],[0,4,5,6,7],576356352⟩

theorem verified8131_0420 : state8131_0420.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0420 (by kernel_check_true)

def state8131_0421 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,8,3)],[0,4,5,6,7],569966592⟩

theorem verified8131_0421 : state8131_0421.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0421 (by kernel_check_true)

def state8131_0422 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,2,9)],[0,4,5,6,7],546865152⟩

theorem verified8131_0422 : state8131_0422.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0422 (by kernel_check_true)

def state8131_0423 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,2),(3,2,10)],[0,4,5,6,7],536788992⟩

theorem verified8131_0423 : state8131_0423.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0423 (by kernel_check_true)

def state8131_0424 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,9),(3,0,3)],[0,4,5,6,7],621576192⟩

theorem verified8131_0424 : state8131_0424.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0424 (by kernel_check_true)

def state8131_0425 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,9),(3,0,10)],[0,4,5,6,7],574881792⟩

theorem verified8131_0425 : state8131_0425.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0425 (by kernel_check_true)

def state8131_0426 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,3)],[0,4,5,6,7],637550592⟩

theorem verified8131_0426 : state8131_0426.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0426 (by kernel_check_true)

def state8131_0427 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,5)],[0,4,5,6,7],590856192⟩

theorem verified8131_0427 : state8131_0427.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0427 (by kernel_check_true)

def state8131_0428 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,6)],[0,4,5,6,7],590856192⟩

theorem verified8131_0428 : state8131_0428.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0428 (by kernel_check_true)

def state8131_0429 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,4)],[0,4,5,6,7],590856192⟩

theorem verified8131_0429 : state8131_0429.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0429 (by kernel_check_true)

def state8131_0430 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,7)],[0,4,5,6,7],590856192⟩

theorem verified8131_0430 : state8131_0430.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0430 (by kernel_check_true)

def state8131_0431 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,9),(2,0,10),(3,0,11)],[0,4,5,6,7],587169792⟩

theorem verified8131_0431 : state8131_0431.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0431 (by kernel_check_true)

def state8131_0432 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,8)],[0,4,5,6,7],587907072⟩

theorem verified8131_0432 : state8131_0432.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0432 (by kernel_check_true)

def state8131_0433 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,1),(3,0,3)],[0,4,5,6,7],621084672⟩

theorem verified8131_0433 : state8131_0433.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0433 (by kernel_check_true)

def state8131_0434 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,3),(3,0,3)],[0,4,5,6,7],603389952⟩

theorem verified8131_0434 : state8131_0434.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0434 (by kernel_check_true)

def state8131_0435 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,4),(3,0,3)],[0,4,5,6,7],638779392⟩

theorem verified8131_0435 : state8131_0435.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0435 (by kernel_check_true)

def state8131_0436 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,4),(3,0,5)],[0,4,5,6,7],598376448⟩

theorem verified8131_0436 : state8131_0436.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0436 (by kernel_check_true)

def state8131_0437 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,4),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8131_0437 : state8131_0437.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0437 (by kernel_check_true)

def state8131_0438 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,4),(3,0,6)],[0,4,5,6,7],594444288⟩

theorem verified8131_0438 : state8131_0438.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0438 (by kernel_check_true)

def state8131_0439 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,4),(3,0,7)],[0,4,5,6,7],594444288⟩

theorem verified8131_0439 : state8131_0439.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0439 (by kernel_check_true)

def state8131_0440 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,5),(3,0,3)],[0,4,5,6,7],638779392⟩

theorem verified8131_0440 : state8131_0440.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0440 (by kernel_check_true)

def state8131_0441 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,5),(3,0,4)],[0,4,5,6,7],598376448⟩

theorem verified8131_0441 : state8131_0441.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0441 (by kernel_check_true)

def state8131_0442 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,5),(3,0,6)],[0,4,5,6,7],594444288⟩

theorem verified8131_0442 : state8131_0442.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0442 (by kernel_check_true)

def state8131_0443 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,5),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8131_0443 : state8131_0443.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0443 (by kernel_check_true)

def state8131_0444 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,5),(3,0,7)],[0,4,5,6,7],594444288⟩

theorem verified8131_0444 : state8131_0444.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0444 (by kernel_check_true)

def state8131_0445 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,6),(3,0,3)],[0,4,5,6,7],638779392⟩

theorem verified8131_0445 : state8131_0445.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0445 (by kernel_check_true)

def state8131_0446 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,0,6),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8131_0446 : state8131_0446.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0446 (by kernel_check_true)

def state8131_0447 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,0,6),(3,0,4)],[0,4,5,6,7],594444288⟩

theorem verified8131_0447 : state8131_0447.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
