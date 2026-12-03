import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part000
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part000

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack0000 : PriceSearch.ProgramReplay.Rack := ⟨91,#[
  0x24c8008124c8007124c8006124c8005124c8000125b8009125b8004125b8003125b8002127d4000827d4000727d4000627d40005281000872810008628100085281000782810007628100075281000682810006728100065281000582810005728100056284c00092888008028880070288800602888005028a6008928a6007928a6006928a6005928a6004928a6003928a6002928c4008428c4008328c4008228c4007428c4007328c4007228c4006428c4006328c4006228c4005428c4005328c4005228c4004828c4004728c4004628c4004528c4003828c4003728c4003628c4003528c4002828c4002728c4002628c4002528c4000428c4000328c4000228e2009a291e0098291e0097291e0096291e0095291e0094291e0093291e0092293c0043293c0042293c0034293c0032293c0024293c0023297800902978004029780030297800202b9400182b9400172b9400162b9400152c0c00192c4800102c8400142c8400132c840012,
  0x17a800201e3800101f2800801f2800701f2800601f280050201800402018003020900090266c0024266c002326a8002126e4002826e4002726e4002626e40025273e00292cc000182cc000172cc000162cc000152cfc00142cfc00132d7400862d7400852d7400762d7400752d7400682d7400672d7400582d7400572d7400192db000842db000832db000812db000742db000732db000712db000642db000632db000612db000542db000532db000512dec00892dec00872dec00792dec00782dec00692dec00652dec00592dec00562e46009a2e4600942e4600932e4600492e4600392e6400482e6400472e6400462e6400452e6400432e6400382e6400372e6400362e6400352e6400342ea000982ea000972ea000962ea000952ea000412ea000312f1800913314001234400082344000723440006234400052347c0042347c0032354e00923b4800083b4800073b4800063b4800053b4800013b8400043b8400033bfc000941240002,
  0x17a800211e3800011f2800811f2800711f2800611f280051201800412018003120900091266c0024266c002326a8002026e4002826e4002726e4002626e40025273e00292cc000082cc000072cc000062cc000052cfc00042cfc00032d7400862d7400852d7400762d7400752d7400682d7400672d7400582d7400572d7400092db000842db000832db000802db000742db000732db000702db000642db000632db000602db000542db000532db000502dec00892dec00792dec00692dec00592e46009a2e4600942e4600932e4600492e4600392e6400872e6400782e6400652e6400562e6400482e6400472e6400462e6400452e6400382e6400372e6400362e6400352ea000982ea000972ea000962ea000952ea000402ea000302edc00432edc00342f1800903314000234400082344000723440006234400052347c0042347c0032354e00923b4800183b4800173b4800163b4800153b4800103b8400143b8400133bfc001941240012,
  0x102800101a7800801a7800701a7800601a7800501b6800901b6800401b6800301b6800201d8400181d8400171d8400161d8400151dfc00191e7400141e7400131e740012288800872888008628880085288800782888007628880075288800682888006728880065288800582888005728880056291e0089291e0079291e0069291e0059291e0049291e0039291e0029293c0084293c0083293c0082293c0074293c0073293c0072293c0064293c0063293c0062293c0054293c0053293c0052293c0048293c0047293c0046293c0045293c0038293c0037293c0036293c0035293c0028293c0027293c0026293c0025295a009a2996009829960097299600962996009529960094299600932996009229b4004329b4004229b4003429b4003229b4002429b4002333c8008133c8007133c8006133c8005134b8009134b8004134b8003134b8002136d4000836d4000736d4000636d40005374c000937c4000437c4000337c4000242c80001,
  0x17a800311e3800011f2800811f2800711f2800611f280051201800412018002120900091266c0034266c003226a8003026e4003826e4003726e4003626e40035273e00392cc000082cc000072cc000062cc000052cfc00042cfc00022d7400872d7400852d7400782d7400762d7400672d7400652d7400582d7400562d7400092db000842db000822db000802db000742db000722db000702db000642db000622db000602db000542db000522db000502dec00892dec00792dec00692dec00592e46009a2e4600942e4600922e4600492e4600292e6400862e6400752e6400682e6400572e6400482e6400472e6400462e6400452e6400282e6400272e6400262e6400252ea000982ea000972ea000962ea000952ea000402ea000202edc00422edc00242f1800903314000334400083344000733440006334400053347c0043347c0023354e00933b4800183b4800173b4800163b4800153b4800103b8400143b8400123bfc001941240013,
  0x17a800401e3800101f2800801f2800701f2800601f280050201800302018002020900090266c0043266c004226a8004126e4004826e4004726e4004626e40045273e00492cc000182cc000172cc000162cc000152cfc00132cfc00122d7400872d7400862d7400782d7400752d7400682d7400652d7400572d7400562d7400192db000832db000822db000812db000732db000722db000712db000632db000622db000612db000532db000522db000512dec00892dec00852dec00792dec00762dec00692dec00672dec00592dec00582e46009a2e4600932e4600922e4600392e4600292e6400382e6400372e6400362e6400352e6400322e6400282e6400272e6400262e6400252e6400232ea000982ea000972ea000962ea000952ea000312ea000212f1800913314001434400084344000743440006434400054347c0034347c0024354e00943b4800083b4800073b4800063b4800053b4800013b8400033b8400023bfc000941240004,
  0x17a800411e3800011f2800811f2800711f2800611f280051201800312018002120900091266c0043266c004226a8004026e4004826e4004726e4004626e40045273e00492cc000082cc000072cc000062cc000052cfc00032cfc00022d7400872d7400862d7400782d7400752d7400682d7400652d7400572d7400562d7400092db000832db000822db000802db000732db000722db000702db000632db000622db000602db000532db000522db000502dec00892dec00792dec00692dec00592e46009a2e4600932e4600922e4600392e4600292e6400852e6400762e6400672e6400582e6400382e6400372e6400362e6400352e6400282e6400272e6400262e6400252ea000982ea000972ea000962ea000952ea000302ea000202edc00322edc00232f1800903314000434400084344000743440006434400054347c0034347c0024354e00943b4800183b4800173b4800163b4800153b4800103b8400133b8400123bfc001941240014,
  0x17a800301e3800101f2800801f2800701f2800601f280050201800402018002020900090266c0034266c003226a8003126e4003826e4003726e4003626e40035273e00392cc000182cc000172cc000162cc000152cfc00142cfc00122d7400872d7400852d7400782d7400762d7400672d7400652d7400582d7400562d7400192db000842db000822db000812db000742db000722db000712db000642db000622db000612db000542db000522db000512dec00892dec00862dec00792dec00752dec00692dec00682dec00592dec00572e46009a2e4600942e4600922e4600492e4600292e6400482e6400472e6400462e6400452e6400422e6400282e6400272e6400262e6400252e6400242ea000982ea000972ea000962ea000952ea000412ea000212f1800913314001334400083344000733440006334400053347c0043347c0023354e00933b4800083b4800073b4800063b4800053b4800013b8400043b8400023bfc000941240003]⟩

theorem rack0000_ok : rack0000.valid ledger0000 ranks0000=true := by kernel_check_true

def state0000_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0],1571684352⟩

theorem verified0000_0000 : state0000_0000.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0000 (by kernel_check_true)

def state0000_0001 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1601175552⟩

theorem verified0000_0001 : state0000_0001.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0001 (by kernel_check_true)

def state0000_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0],1567752192⟩

theorem verified0000_0002 : state0000_0002.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0002 (by kernel_check_true)

def state0000_0003 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0],1567752192⟩

theorem verified0000_0003 : state0000_0003.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0003 (by kernel_check_true)

def state0000_0004 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0],1567752192⟩

theorem verified0000_0004 : state0000_0004.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0004 (by kernel_check_true)

def state0000_0005 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0],1567752192⟩

theorem verified0000_0005 : state0000_0005.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0005 (by kernel_check_true)

def state0000_0006 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,2)],[0],1552023552⟩

theorem verified0000_0006 : state0000_0006.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0006 (by kernel_check_true)

def state0000_0007 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,4)],[0],1552023552⟩

theorem verified0000_0007 : state0000_0007.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0007 (by kernel_check_true)

def state0000_0008 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1422262272⟩

private def saved0000_0008 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0000 verified0000_0000 (
    PriceSearch.Saved.insert state0000_0001 verified0000_0001 (
    PriceSearch.Saved.insert state0000_0002 verified0000_0002 (
    PriceSearch.Saved.insert state0000_0003 verified0000_0003 (
    PriceSearch.Saved.insert state0000_0004 verified0000_0004 (
    PriceSearch.Saved.insert state0000_0005 verified0000_0005 (
    PriceSearch.Saved.insert state0000_0006 verified0000_0006 (
    PriceSearch.Saved.insert state0000_0007 verified0000_0007 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_0008 : state0000_0008.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0008 state0000_0008 (by kernel_check_true)

def state0000_0009 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9)],[0,7],1362296832⟩

theorem verified0000_0009 : state0000_0009.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0009 (by kernel_check_true)

def state0000_0010 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0,7],1357381632⟩

theorem verified0000_0010 : state0000_0010.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0010 (by kernel_check_true)

def state0000_0011 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6)],[0,7],1357381632⟩

theorem verified0000_0011 : state0000_0011.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0011 (by kernel_check_true)

def state0000_0012 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7)],[0,7],1357381632⟩

theorem verified0000_0012 : state0000_0012.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0012 (by kernel_check_true)

def state0000_0013 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,8)],[0,7],1357381632⟩

theorem verified0000_0013 : state0000_0013.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0013 (by kernel_check_true)

def state0000_0014 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,3)],[0,7],1351483392⟩

theorem verified0000_0014 : state0000_0014.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0014 (by kernel_check_true)

def state0000_0015 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,2)],[0,7],1333788672⟩

theorem verified0000_0015 : state0000_0015.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0015 (by kernel_check_true)

def state0000_0016 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,0)],[0,7],1329856512⟩

theorem verified0000_0016 : state0000_0016.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0016 (by kernel_check_true)

def state0000_0017 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,4)],[0],1571684352⟩

theorem verified0000_0017 : state0000_0017.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0017 (by kernel_check_true)

def state0000_0018 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,10)],[0],1542193152⟩

theorem verified0000_0018 : state0000_0018.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0018 (by kernel_check_true)

def state0000_0019 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,9)],[0],1542193152⟩

theorem verified0000_0019 : state0000_0019.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0019 (by kernel_check_true)

def state0000_0020 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,5)],[0],1538260992⟩

theorem verified0000_0020 : state0000_0020.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0020 (by kernel_check_true)

def state0000_0021 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,6)],[0],1538260992⟩

theorem verified0000_0021 : state0000_0021.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0021 (by kernel_check_true)

def state0000_0022 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,7)],[0],1538260992⟩

theorem verified0000_0022 : state0000_0022.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0022 (by kernel_check_true)

def state0000_0023 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3)],[0,6],1392771072⟩

private def saved0000_0023 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0017 verified0000_0017 (
    PriceSearch.Saved.insert state0000_0018 verified0000_0018 (
    PriceSearch.Saved.insert state0000_0019 verified0000_0019 (
    PriceSearch.Saved.insert state0000_0020 verified0000_0020 (
    PriceSearch.Saved.insert state0000_0021 verified0000_0021 (
    PriceSearch.Saved.insert state0000_0022 verified0000_0022 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0023 : state0000_0023.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0023 state0000_0023 (by kernel_check_true)

def state0000_0024 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,4)],[0],1567752192⟩

theorem verified0000_0024 : state0000_0024.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0024 (by kernel_check_true)

def state0000_0025 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3)],[0,6],1388838912⟩

private def saved0000_0025 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0024 verified0000_0024 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0025 : state0000_0025.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0025 state0000_0025 (by kernel_check_true)

def state0000_0026 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,4)],[0],1567752192⟩

theorem verified0000_0026 : state0000_0026.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0026 (by kernel_check_true)

def state0000_0027 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3)],[0,6],1388838912⟩

private def saved0000_0027 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0026 verified0000_0026 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0027 : state0000_0027.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0027 state0000_0027 (by kernel_check_true)

def state0000_0028 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,4)],[0],1567752192⟩

theorem verified0000_0028 : state0000_0028.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0028 (by kernel_check_true)

def state0000_0029 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3)],[0,6],1388838912⟩

private def saved0000_0029 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0028 verified0000_0028 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0029 : state0000_0029.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0029 state0000_0029 (by kernel_check_true)

def state0000_0030 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,4)],[0],1567752192⟩

theorem verified0000_0030 : state0000_0030.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0030 (by kernel_check_true)

def state0000_0031 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3)],[0,6],1388838912⟩

private def saved0000_0031 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0030 verified0000_0030 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0031 : state0000_0031.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0031 state0000_0031 (by kernel_check_true)

def state0000_0032 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1156841472⟩

theorem verified0000_0032 : state0000_0032.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0032 (by kernel_check_true)

def state0000_0033 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1204027392⟩

private def saved0000_0033 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0008 verified0000_0008 (
    PriceSearch.Saved.insert state0000_0009 verified0000_0009 (
    PriceSearch.Saved.insert state0000_0010 verified0000_0010 (
    PriceSearch.Saved.insert state0000_0011 verified0000_0011 (
    PriceSearch.Saved.insert state0000_0012 verified0000_0012 (
    PriceSearch.Saved.insert state0000_0013 verified0000_0013 (
    PriceSearch.Saved.insert state0000_0014 verified0000_0014 (
    PriceSearch.Saved.insert state0000_0015 verified0000_0015 (
    PriceSearch.Saved.insert state0000_0016 verified0000_0016 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))

theorem verified0000_0033 : state0000_0033.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0033 state0000_0033 (by kernel_check_true)

def state0000_0034 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1135214592⟩

theorem verified0000_0034 : state0000_0034.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0034 (by kernel_check_true)

def state0000_0035 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1154875392⟩

theorem verified0000_0035 : state0000_0035.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0035 (by kernel_check_true)

def state0000_0036 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1165688832⟩

private def saved0000_0036 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0023 verified0000_0023 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0036 : state0000_0036.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0036 state0000_0036 (by kernel_check_true)

def state0000_0037 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1160773632⟩

private def saved0000_0037 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0025 verified0000_0025 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0037 : state0000_0037.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0037 state0000_0037 (by kernel_check_true)

def state0000_0038 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1160773632⟩

private def saved0000_0038 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0027 verified0000_0027 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0038 : state0000_0038.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0038 state0000_0038 (by kernel_check_true)

def state0000_0039 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1160773632⟩

private def saved0000_0039 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0029 verified0000_0029 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0039 : state0000_0039.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0039 state0000_0039 (by kernel_check_true)

def state0000_0040 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1160773632⟩

private def saved0000_0040 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0031 verified0000_0031 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0040 : state0000_0040.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0040 state0000_0040 (by kernel_check_true)

def state0000_0041 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4)],[0,6,7],1131282432⟩

theorem verified0000_0041 : state0000_0041.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0041 (by kernel_check_true)

def state0000_0042 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)],[0,6,7],1109655552⟩

theorem verified0000_0042 : state0000_0042.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0042 (by kernel_check_true)

def state0000_0043 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,4)],[0,6,7],1111621632⟩

theorem verified0000_0043 : state0000_0043.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0043 (by kernel_check_true)

def state0000_0044 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,4)],[0,6,7],1101791232⟩

theorem verified0000_0044 : state0000_0044.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0044 (by kernel_check_true)

def state0000_0045 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,6,4)],[0,6,7],1101791232⟩

theorem verified0000_0045 : state0000_0045.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0045 (by kernel_check_true)

def state0000_0046 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,7,4)],[0,6,7],1101791232⟩

theorem verified0000_0046 : state0000_0046.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0046 (by kernel_check_true)

def state0000_0047 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,4)],[0,6,7],1101791232⟩

theorem verified0000_0047 : state0000_0047.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0047 (by kernel_check_true)

def state0000_0048 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,1,4)],[0,6,7],1078198272⟩

theorem verified0000_0048 : state0000_0048.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0048 (by kernel_check_true)

def state0000_0049 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,1)],[0,6,7],1062469632⟩

theorem verified0000_0049 : state0000_0049.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0049 (by kernel_check_true)

def state0000_0050 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,9)],[0,6,7],1070333952⟩

theorem verified0000_0050 : state0000_0050.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0050 (by kernel_check_true)

def state0000_0051 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,9)],[0,6,7],1059520512⟩

theorem verified0000_0051 : state0000_0051.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0051 (by kernel_check_true)

def state0000_0052 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,1)],[0,6,7],1070333952⟩

theorem verified0000_0052 : state0000_0052.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0052 (by kernel_check_true)

def state0000_0053 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,3)],[0,6,7],1068367872⟩

theorem verified0000_0053 : state0000_0053.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0053 (by kernel_check_true)

def state0000_0054 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,3)],[0,6],1362296832⟩

theorem verified0000_0054 : state0000_0054.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0054 (by kernel_check_true)

def state0000_0055 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,10)],[0,6],1320517632⟩

theorem verified0000_0055 : state0000_0055.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0055 (by kernel_check_true)

def state0000_0056 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,9)],[0,6],1338703872⟩

theorem verified0000_0056 : state0000_0056.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0056 (by kernel_check_true)

def state0000_0057 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,5)],[0,6],1316093952⟩

theorem verified0000_0057 : state0000_0057.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0057 (by kernel_check_true)

def state0000_0058 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,6)],[0,6],1316093952⟩

theorem verified0000_0058 : state0000_0058.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0058 (by kernel_check_true)

def state0000_0059 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,7)],[0,6],1316093952⟩

theorem verified0000_0059 : state0000_0059.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0059 (by kernel_check_true)

def state0000_0060 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0,6,7],1165688832⟩

private def saved0000_0060 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0054 verified0000_0054 (
    PriceSearch.Saved.insert state0000_0055 verified0000_0055 (
    PriceSearch.Saved.insert state0000_0056 verified0000_0056 (
    PriceSearch.Saved.insert state0000_0057 verified0000_0057 (
    PriceSearch.Saved.insert state0000_0058 verified0000_0058 (
    PriceSearch.Saved.insert state0000_0059 verified0000_0059 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0060 : state0000_0060.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0060 state0000_0060 (by kernel_check_true)

def state0000_0061 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,10)],[0,6,7],1110638592⟩

theorem verified0000_0061 : state0000_0061.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0061 (by kernel_check_true)

def state0000_0062 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,5)],[0,6,7],1105723392⟩

theorem verified0000_0062 : state0000_0062.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0062 (by kernel_check_true)

def state0000_0063 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,6)],[0,6,7],1105723392⟩

theorem verified0000_0063 : state0000_0063.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0064 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,7)],[0,6,7],1105723392⟩

theorem verified0000_0064 : state0000_0064.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0064 (by kernel_check_true)

def state0000_0065 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,8)],[0,6,7],1105723392⟩

theorem verified0000_0065 : state0000_0065.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0065 (by kernel_check_true)

def state0000_0066 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,9)],[0,6,7],1109655552⟩

theorem verified0000_0066 : state0000_0066.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0066 (by kernel_check_true)

def state0000_0067 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,10,4)],[0,6,7],1061978112⟩

theorem verified0000_0067 : state0000_0067.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0067 (by kernel_check_true)

def state0000_0068 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,2)],[0,6,7],1079181312⟩

theorem verified0000_0068 : state0000_0068.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0068 (by kernel_check_true)

def state0000_0069 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4)],[0,6,7],1158807552⟩

theorem verified0000_0069 : state0000_0069.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0069 (by kernel_check_true)

def state0000_0070 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4)],[0,6,7],1156841472⟩

theorem verified0000_0070 : state0000_0070.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0070 (by kernel_check_true)

def state0000_0071 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4)],[0,6,7],1154875392⟩

theorem verified0000_0071 : state0000_0071.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0071 (by kernel_check_true)

def state0000_0072 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,3)],[0,6],1357381632⟩

theorem verified0000_0072 : state0000_0072.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0072 (by kernel_check_true)

def state0000_0073 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,9)],[0,6],1316093952⟩

theorem verified0000_0073 : state0000_0073.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0073 (by kernel_check_true)

def state0000_0074 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4)],[0,6,7],1160773632⟩

private def saved0000_0074 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0072 verified0000_0072 (
    PriceSearch.Saved.insert state0000_0073 verified0000_0073 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0074 : state0000_0074.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0074 state0000_0074 (by kernel_check_true)

def state0000_0075 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,9)],[0,6,7],1105723392⟩

theorem verified0000_0075 : state0000_0075.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0075 (by kernel_check_true)

def state0000_0076 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,9,4)],[0,6,7],1058537472⟩

theorem verified0000_0076 : state0000_0076.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0076 (by kernel_check_true)

def state0000_0077 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,3)],[0,6],1357381632⟩

theorem verified0000_0077 : state0000_0077.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0077 (by kernel_check_true)

def state0000_0078 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,9)],[0,6],1316093952⟩

theorem verified0000_0078 : state0000_0078.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0078 (by kernel_check_true)

def state0000_0079 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4)],[0,6,7],1160773632⟩

private def saved0000_0079 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0077 verified0000_0077 (
    PriceSearch.Saved.insert state0000_0078 verified0000_0078 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0079 : state0000_0079.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0079 state0000_0079 (by kernel_check_true)

def state0000_0080 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,9)],[0,6,7],1105723392⟩

theorem verified0000_0080 : state0000_0080.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0080 (by kernel_check_true)

def state0000_0081 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,9,4)],[0,6,7],1058537472⟩

theorem verified0000_0081 : state0000_0081.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0081 (by kernel_check_true)

def state0000_0082 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,3)],[0,6],1357381632⟩

theorem verified0000_0082 : state0000_0082.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0082 (by kernel_check_true)

def state0000_0083 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,9)],[0,6],1316093952⟩

theorem verified0000_0083 : state0000_0083.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0083 (by kernel_check_true)

def state0000_0084 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4)],[0,6,7],1160773632⟩

private def saved0000_0084 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0082 verified0000_0082 (
    PriceSearch.Saved.insert state0000_0083 verified0000_0083 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0084 : state0000_0084.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0084 state0000_0084 (by kernel_check_true)

def state0000_0085 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,9)],[0,6,7],1105723392⟩

theorem verified0000_0085 : state0000_0085.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0085 (by kernel_check_true)

def state0000_0086 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,9,4)],[0,6,7],1058537472⟩

theorem verified0000_0086 : state0000_0086.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0086 (by kernel_check_true)

def state0000_0087 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,3)],[0,6],1357381632⟩

theorem verified0000_0087 : state0000_0087.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0087 (by kernel_check_true)

def state0000_0088 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,9)],[0,6],1316093952⟩

theorem verified0000_0088 : state0000_0088.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0088 (by kernel_check_true)

def state0000_0089 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4)],[0,6,7],1160773632⟩

private def saved0000_0089 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0087 verified0000_0087 (
    PriceSearch.Saved.insert state0000_0088 verified0000_0088 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0089 : state0000_0089.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0089 state0000_0089 (by kernel_check_true)

def state0000_0090 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,9)],[0,6,7],1105723392⟩

theorem verified0000_0090 : state0000_0090.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0090 (by kernel_check_true)

def state0000_0091 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,9,4)],[0,6,7],1058537472⟩

theorem verified0000_0091 : state0000_0091.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0091 (by kernel_check_true)

def state0000_0092 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],946470912⟩

private def saved0000_0092 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0074 verified0000_0074 (
    PriceSearch.Saved.insert state0000_0075 verified0000_0075 (
    PriceSearch.Saved.insert state0000_0076 verified0000_0076 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0092 : state0000_0092.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0092 state0000_0092 (by kernel_check_true)

def state0000_0093 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],946470912⟩

private def saved0000_0093 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0079 verified0000_0079 (
    PriceSearch.Saved.insert state0000_0080 verified0000_0080 (
    PriceSearch.Saved.insert state0000_0081 verified0000_0081 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0093 : state0000_0093.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0093 state0000_0093 (by kernel_check_true)

def state0000_0094 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],946470912⟩

private def saved0000_0094 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0084 verified0000_0084 (
    PriceSearch.Saved.insert state0000_0085 verified0000_0085 (
    PriceSearch.Saved.insert state0000_0086 verified0000_0086 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0094 : state0000_0094.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0094 state0000_0094 (by kernel_check_true)

def state0000_0095 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],946470912⟩

private def saved0000_0095 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0089 verified0000_0089 (
    PriceSearch.Saved.insert state0000_0090 verified0000_0090 (
    PriceSearch.Saved.insert state0000_0091 verified0000_0091 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0095 : state0000_0095.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0095 state0000_0095 (by kernel_check_true)

def state0000_0096 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],1005453312⟩

private def saved0000_0096 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0032 verified0000_0032 (
    PriceSearch.Saved.insert state0000_0033 verified0000_0033 (
    PriceSearch.Saved.insert state0000_0034 verified0000_0034 (
    PriceSearch.Saved.insert state0000_0035 verified0000_0035 (
    PriceSearch.Saved.insert state0000_0036 verified0000_0036 (
    PriceSearch.Saved.insert state0000_0037 verified0000_0037 (
    PriceSearch.Saved.insert state0000_0038 verified0000_0038 (
    PriceSearch.Saved.insert state0000_0039 verified0000_0039 (
    PriceSearch.Saved.insert state0000_0040 verified0000_0040 (
    PriceSearch.Saved.insert state0000_0041 verified0000_0041 (
    PriceSearch.Saved.insert state0000_0042 verified0000_0042 (
    PriceSearch.Saved.insert state0000_0043 verified0000_0043 (
    PriceSearch.Saved.insert state0000_0044 verified0000_0044 (
    PriceSearch.Saved.insert state0000_0045 verified0000_0045 (
    PriceSearch.Saved.insert state0000_0046 verified0000_0046 (
    PriceSearch.Saved.insert state0000_0047 verified0000_0047 (
    PriceSearch.Saved.insert state0000_0048 verified0000_0048 (
    PriceSearch.Saved.insert state0000_0049 verified0000_0049 (
    PriceSearch.Saved.insert state0000_0050 verified0000_0050 (
    PriceSearch.Saved.insert state0000_0051 verified0000_0051 (
    PriceSearch.Saved.insert state0000_0052 verified0000_0052 (
    PriceSearch.Saved.insert state0000_0053 verified0000_0053 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))

theorem verified0000_0096 : state0000_0096.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0096 state0000_0096 (by kernel_check_true)

def state0000_0097 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],944504832⟩

private def saved0000_0097 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0069 verified0000_0069 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0097 : state0000_0097.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0097 state0000_0097 (by kernel_check_true)

def state0000_0098 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],951386112⟩

private def saved0000_0098 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0060 verified0000_0060 (
    PriceSearch.Saved.insert state0000_0061 verified0000_0061 (
    PriceSearch.Saved.insert state0000_0062 verified0000_0062 (
    PriceSearch.Saved.insert state0000_0063 verified0000_0063 (
    PriceSearch.Saved.insert state0000_0064 verified0000_0064 (
    PriceSearch.Saved.insert state0000_0065 verified0000_0065 (
    PriceSearch.Saved.insert state0000_0066 verified0000_0066 (
    PriceSearch.Saved.insert state0000_0067 verified0000_0067 (
    PriceSearch.Saved.insert state0000_0068 verified0000_0068 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))

theorem verified0000_0098 : state0000_0098.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0098 state0000_0098 (by kernel_check_true)

def state0000_0099 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],942538752⟩

private def saved0000_0099 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0070 verified0000_0070 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0099 : state0000_0099.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0099 state0000_0099 (by kernel_check_true)

def state0000_0100 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],940572672⟩

private def saved0000_0100 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0071 verified0000_0071 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0100 : state0000_0100.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0100 state0000_0100 (by kernel_check_true)

def state0000_0101 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],901251072⟩

theorem verified0000_0101 : state0000_0101.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0101 (by kernel_check_true)

def state0000_0102 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],893386752⟩

theorem verified0000_0102 : state0000_0102.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0102 (by kernel_check_true)

def state0000_0103 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],893386752⟩

theorem verified0000_0103 : state0000_0103.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0103 (by kernel_check_true)

def state0000_0104 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],893386752⟩

theorem verified0000_0104 : state0000_0104.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0104 (by kernel_check_true)

def state0000_0105 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],893386752⟩

theorem verified0000_0105 : state0000_0105.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0105 (by kernel_check_true)

def state0000_0106 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],893386752⟩

theorem verified0000_0106 : state0000_0106.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0106 (by kernel_check_true)

def state0000_0107 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],893386752⟩

theorem verified0000_0107 : state0000_0107.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0107 (by kernel_check_true)

def state0000_0108 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],879624192⟩

theorem verified0000_0108 : state0000_0108.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0108 (by kernel_check_true)

def state0000_0109 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],841285632⟩

theorem verified0000_0109 : state0000_0109.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0109 (by kernel_check_true)

def state0000_0110 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],838336512⟩

theorem verified0000_0110 : state0000_0110.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0110 (by kernel_check_true)

def state0000_0111 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],842268672⟩

theorem verified0000_0111 : state0000_0111.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0111 (by kernel_check_true)

def state0000_0112 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,5)],[0,5,6,7],838336512⟩

theorem verified0000_0112 : state0000_0112.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0112 (by kernel_check_true)

def state0000_0113 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],838336512⟩

theorem verified0000_0113 : state0000_0113.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0113 (by kernel_check_true)

def state0000_0114 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,7)],[0,5,6,7],838336512⟩

theorem verified0000_0114 : state0000_0114.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0114 (by kernel_check_true)

def state0000_0115 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,8)],[0,5,6,7],838336512⟩

theorem verified0000_0115 : state0000_0115.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0115 (by kernel_check_true)

def state0000_0116 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,0)],[0,5,6,7],842268672⟩

theorem verified0000_0116 : state0000_0116.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0116 (by kernel_check_true)

def state0000_0117 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],834404352⟩

theorem verified0000_0117 : state0000_0117.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0117 (by kernel_check_true)

def state0000_0118 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,9)],[0,5,6,7],832438272⟩

theorem verified0000_0118 : state0000_0118.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0118 (by kernel_check_true)

def state0000_0119 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,4)],[0,5,6,7],830472192⟩

theorem verified0000_0119 : state0000_0119.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0119 (by kernel_check_true)

def state0000_0120 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,0)],[0,5,6,7],832438272⟩

theorem verified0000_0120 : state0000_0120.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0120 (by kernel_check_true)

def state0000_0121 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,5)],[0,5,6,7],830472192⟩

theorem verified0000_0121 : state0000_0121.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0121 (by kernel_check_true)

def state0000_0122 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,6)],[0,5,6,7],830472192⟩

theorem verified0000_0122 : state0000_0122.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0122 (by kernel_check_true)

def state0000_0123 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,7)],[0,5,6,7],830472192⟩

theorem verified0000_0123 : state0000_0123.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0123 (by kernel_check_true)

def state0000_0124 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,8)],[0,5,6,7],830472192⟩

theorem verified0000_0124 : state0000_0124.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0124 (by kernel_check_true)

def state0000_0125 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,9,10)],[0,5,6,7],833421312⟩

theorem verified0000_0125 : state0000_0125.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0125 (by kernel_check_true)

def state0000_0126 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,5)],[0,5,6,7],835387392⟩

theorem verified0000_0126 : state0000_0126.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0126 (by kernel_check_true)

def state0000_0127 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,6)],[0,5,6,7],835387392⟩

theorem verified0000_0127 : state0000_0127.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0128 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,7)],[0,5,6,7],835387392⟩

theorem verified0000_0128 : state0000_0128.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0128 (by kernel_check_true)

def state0000_0129 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],835387392⟩

theorem verified0000_0129 : state0000_0129.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0129 (by kernel_check_true)

def state0000_0130 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,9)],[0,5,6,7],831455232⟩

theorem verified0000_0130 : state0000_0130.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0130 (by kernel_check_true)

def state0000_0131 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,9)],[0,5,6,7],831455232⟩

theorem verified0000_0131 : state0000_0131.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0131 (by kernel_check_true)

def state0000_0132 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,9)],[0,5,6,7],831455232⟩

theorem verified0000_0132 : state0000_0132.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0132 (by kernel_check_true)

def state0000_0133 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,9)],[0,5,6,7],831455232⟩

theorem verified0000_0133 : state0000_0133.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0133 (by kernel_check_true)

def state0000_0134 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,7)],[0,5,6,7],834404352⟩

theorem verified0000_0134 : state0000_0134.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0134 (by kernel_check_true)

def state0000_0135 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,8)],[0,5,6,7],834404352⟩

theorem verified0000_0135 : state0000_0135.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0135 (by kernel_check_true)

def state0000_0136 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,5)],[0,5,6,7],834404352⟩

theorem verified0000_0136 : state0000_0136.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0136 (by kernel_check_true)

def state0000_0137 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,6)],[0,5,6,7],834404352⟩

theorem verified0000_0137 : state0000_0137.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0137 (by kernel_check_true)

def state0000_0138 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,0)],[0,5,6,7],832438272⟩

theorem verified0000_0138 : state0000_0138.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0138 (by kernel_check_true)

def state0000_0139 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,0)],[0,5,6,7],832438272⟩

theorem verified0000_0139 : state0000_0139.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0139 (by kernel_check_true)

def state0000_0140 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,0)],[0,5,6,7],832438272⟩

theorem verified0000_0140 : state0000_0140.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0140 (by kernel_check_true)

def state0000_0141 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,0)],[0,5,6,7],832438272⟩

theorem verified0000_0141 : state0000_0141.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0141 (by kernel_check_true)

def state0000_0142 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,4)],[0,5,6,7],828506112⟩

theorem verified0000_0142 : state0000_0142.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0142 (by kernel_check_true)

def state0000_0143 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,2)],[0,5,6,7],828506112⟩

theorem verified0000_0143 : state0000_0143.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0143 (by kernel_check_true)

def state0000_0144 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,2)],[0,5,6,7],828506112⟩

theorem verified0000_0144 : state0000_0144.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0144 (by kernel_check_true)

def state0000_0145 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,2)],[0,5,6,7],828506112⟩

theorem verified0000_0145 : state0000_0145.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0145 (by kernel_check_true)

def state0000_0146 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,2)],[0,5,6,7],828506112⟩

theorem verified0000_0146 : state0000_0146.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0146 (by kernel_check_true)

def state0000_0147 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,0,9)],[0,5,6,7],825556992⟩

theorem verified0000_0147 : state0000_0147.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0147 (by kernel_check_true)

def state0000_0148 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,6)],[0,5,6,7],830472192⟩

theorem verified0000_0148 : state0000_0148.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0148 (by kernel_check_true)

def state0000_0149 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,8)],[0,5,6,7],828506112⟩

theorem verified0000_0149 : state0000_0149.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0149 (by kernel_check_true)

def state0000_0150 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4)],[0,6,7],1135214592⟩

theorem verified0000_0150 : state0000_0150.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0150 (by kernel_check_true)

def state0000_0151 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0,5,6,7],928776192⟩

private def saved0000_0151 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0150 verified0000_0150 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0151 : state0000_0151.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0151 state0000_0151 (by kernel_check_true)

def state0000_0152 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,9),(4,1,10)],[0,5,6,7],873725952⟩

theorem verified0000_0152 : state0000_0152.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0152 (by kernel_check_true)

def state0000_0153 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,5)],[0,5,6,7],868810752⟩

theorem verified0000_0153 : state0000_0153.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0153 (by kernel_check_true)

def state0000_0154 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,6)],[0,5,6,7],868810752⟩

theorem verified0000_0154 : state0000_0154.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0154 (by kernel_check_true)

def state0000_0155 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,7)],[0,5,6,7],868810752⟩

theorem verified0000_0155 : state0000_0155.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0155 (by kernel_check_true)

def state0000_0156 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,8)],[0,5,6,7],868810752⟩

theorem verified0000_0156 : state0000_0156.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0156 (by kernel_check_true)

def state0000_0157 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,9)],[0,5,6,7],865861632⟩

theorem verified0000_0157 : state0000_0157.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0157 (by kernel_check_true)

def state0000_0158 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,0)],[0,5,6,7],869793792⟩

theorem verified0000_0158 : state0000_0158.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0158 (by kernel_check_true)

def state0000_0159 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,2)],[0,5,6,7],874708992⟩

theorem verified0000_0159 : state0000_0159.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0159 (by kernel_check_true)

def state0000_0160 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4)],[0,6,7],1133248512⟩

theorem verified0000_0160 : state0000_0160.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0160 (by kernel_check_true)

def state0000_0161 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,3)],[0,5,6,7],918945792⟩

private def saved0000_0161 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0160 verified0000_0160 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0161 : state0000_0161.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0161 state0000_0161 (by kernel_check_true)

def state0000_0162 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,9)],[0,5,6,7],871759872⟩

theorem verified0000_0162 : state0000_0162.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0162 (by kernel_check_true)

def state0000_0163 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,0)],[0,5,6,7],865861632⟩

theorem verified0000_0163 : state0000_0163.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0163 (by kernel_check_true)

def state0000_0164 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,2)],[0,5,6,7],871759872⟩

theorem verified0000_0164 : state0000_0164.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0164 (by kernel_check_true)

def state0000_0165 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,4)],[0,5,6,7],863895552⟩

theorem verified0000_0165 : state0000_0165.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0165 (by kernel_check_true)

def state0000_0166 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,5)],[0,5,6,7],865861632⟩

theorem verified0000_0166 : state0000_0166.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0166 (by kernel_check_true)

def state0000_0167 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,6)],[0,5,6,7],865861632⟩

theorem verified0000_0167 : state0000_0167.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0167 (by kernel_check_true)

def state0000_0168 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,3),(4,1,7)],[0,5,6,7],865861632⟩

theorem verified0000_0168 : state0000_0168.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0168 (by kernel_check_true)

def state0000_0169 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,4),(4,1,3)],[0,5,6,7],922877952⟩

theorem verified0000_0169 : state0000_0169.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0169 (by kernel_check_true)

def state0000_0170 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,9)],[0,5,6,7],860946432⟩

theorem verified0000_0170 : state0000_0170.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0170 (by kernel_check_true)

def state0000_0171 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,4),(4,1,2)],[0,5,6,7],867827712⟩

theorem verified0000_0171 : state0000_0171.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0171 (by kernel_check_true)

def state0000_0172 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,4),(4,1,0)],[0,5,6,7],861929472⟩

theorem verified0000_0172 : state0000_0172.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0172 (by kernel_check_true)

def state0000_0173 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,4),(4,1,5)],[0,5,6,7],856031232⟩

theorem verified0000_0173 : state0000_0173.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0173 (by kernel_check_true)

def state0000_0174 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,4),(4,1,6)],[0,5,6,7],856031232⟩

theorem verified0000_0174 : state0000_0174.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0174 (by kernel_check_true)

def state0000_0175 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,0),(4,1,3)],[0,5,6,7],897318912⟩

theorem verified0000_0175 : state0000_0175.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0175 (by kernel_check_true)

def state0000_0176 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,9)],[0,5,6,7],844234752⟩

theorem verified0000_0176 : state0000_0176.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0176 (by kernel_check_true)

def state0000_0177 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,0),(4,1,5)],[0,5,6,7],838336512⟩

theorem verified0000_0177 : state0000_0177.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0177 (by kernel_check_true)

def state0000_0178 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,0),(4,1,6)],[0,5,6,7],838336512⟩

theorem verified0000_0178 : state0000_0178.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0178 (by kernel_check_true)

def state0000_0179 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,0),(4,1,7)],[0,5,6,7],838336512⟩

theorem verified0000_0179 : state0000_0179.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0179 (by kernel_check_true)

def state0000_0180 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4)],[0,6,7],1129316352⟩

theorem verified0000_0180 : state0000_0180.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0180 (by kernel_check_true)

def state0000_0181 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0181 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0180 verified0000_0180 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0181 : state0000_0181.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0181 state0000_0181 (by kernel_check_true)

def state0000_0182 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0182 : state0000_0182.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0182 (by kernel_check_true)

def state0000_0183 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,2)],[0,5,6,7],869793792⟩

theorem verified0000_0183 : state0000_0183.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0183 (by kernel_check_true)

def state0000_0184 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0184 : state0000_0184.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0184 (by kernel_check_true)

def state0000_0185 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,8)],[0,5,6,7],865861632⟩

theorem verified0000_0185 : state0000_0185.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0185 (by kernel_check_true)

def state0000_0186 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,6)],[0,5,6,7],863895552⟩

theorem verified0000_0186 : state0000_0186.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0186 (by kernel_check_true)

def state0000_0187 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,5)],[0,5,6,7],856031232⟩

theorem verified0000_0187 : state0000_0187.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0187 (by kernel_check_true)

def state0000_0188 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4)],[0,6,7],1129316352⟩

theorem verified0000_0188 : state0000_0188.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0188 (by kernel_check_true)

def state0000_0189 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0189 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0188 verified0000_0188 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0189 : state0000_0189.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0189 state0000_0189 (by kernel_check_true)

def state0000_0190 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0190 : state0000_0190.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0190 (by kernel_check_true)

def state0000_0191 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,2)],[0,5,6,7],869793792⟩

theorem verified0000_0191 : state0000_0191.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0192 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0192 : state0000_0192.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0192 (by kernel_check_true)

def state0000_0193 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,7)],[0,5,6,7],865861632⟩

theorem verified0000_0193 : state0000_0193.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0193 (by kernel_check_true)

def state0000_0194 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,5)],[0,5,6,7],863895552⟩

theorem verified0000_0194 : state0000_0194.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0194 (by kernel_check_true)

def state0000_0195 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,6),(4,1,6)],[0,5,6,7],856031232⟩

theorem verified0000_0195 : state0000_0195.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0195 (by kernel_check_true)

def state0000_0196 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4)],[0,6,7],1129316352⟩

theorem verified0000_0196 : state0000_0196.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0196 (by kernel_check_true)

def state0000_0197 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0197 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0196 verified0000_0196 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0197 : state0000_0197.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0197 state0000_0197 (by kernel_check_true)

def state0000_0198 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0198 : state0000_0198.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0198 (by kernel_check_true)

def state0000_0199 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,2)],[0,5,6,7],869793792⟩

theorem verified0000_0199 : state0000_0199.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0199 (by kernel_check_true)

def state0000_0200 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0200 : state0000_0200.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0200 (by kernel_check_true)

def state0000_0201 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,6)],[0,5,6,7],865861632⟩

theorem verified0000_0201 : state0000_0201.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0201 (by kernel_check_true)

def state0000_0202 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,8)],[0,5,6,7],863895552⟩

theorem verified0000_0202 : state0000_0202.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0202 (by kernel_check_true)

def state0000_0203 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(4,1,5)],[0,5,6,7],861929472⟩

theorem verified0000_0203 : state0000_0203.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0203 (by kernel_check_true)

def state0000_0204 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4)],[0,6,7],1129316352⟩

theorem verified0000_0204 : state0000_0204.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0204 (by kernel_check_true)

def state0000_0205 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0205 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0204 verified0000_0204 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0205 : state0000_0205.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0205 state0000_0205 (by kernel_check_true)

def state0000_0206 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0206 : state0000_0206.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0206 (by kernel_check_true)

def state0000_0207 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,2)],[0,5,6,7],869793792⟩

theorem verified0000_0207 : state0000_0207.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0207 (by kernel_check_true)

def state0000_0208 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0208 : state0000_0208.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0208 (by kernel_check_true)

def state0000_0209 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,5)],[0,5,6,7],865861632⟩

theorem verified0000_0209 : state0000_0209.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0209 (by kernel_check_true)

def state0000_0210 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,7)],[0,5,6,7],863895552⟩

theorem verified0000_0210 : state0000_0210.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0210 (by kernel_check_true)

def state0000_0211 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(4,1,6)],[0,5,6,7],861929472⟩

theorem verified0000_0211 : state0000_0211.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0211 (by kernel_check_true)

def state0000_0212 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,3)],[0,5,6,7],901251072⟩

theorem verified0000_0212 : state0000_0212.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0212 (by kernel_check_true)

def state0000_0213 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,9,2),(4,1,10)],[0,5,6,7],843743232⟩

theorem verified0000_0213 : state0000_0213.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0213 (by kernel_check_true)

def state0000_0214 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,9)],[0,5,6,7],839319552⟩

theorem verified0000_0214 : state0000_0214.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0214 (by kernel_check_true)

def state0000_0215 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,5)],[0,5,6,7],840302592⟩

theorem verified0000_0215 : state0000_0215.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0215 (by kernel_check_true)

def state0000_0216 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,6)],[0,5,6,7],840302592⟩

theorem verified0000_0216 : state0000_0216.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0216 (by kernel_check_true)

def state0000_0217 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,7)],[0,5,6,7],840302592⟩

theorem verified0000_0217 : state0000_0217.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0217 (by kernel_check_true)

def state0000_0218 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,8)],[0,5,6,7],840302592⟩

theorem verified0000_0218 : state0000_0218.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0218 (by kernel_check_true)

def state0000_0219 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,3,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0219 : state0000_0219.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0219 (by kernel_check_true)

def state0000_0220 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,9)],[0,5,6,7],840302592⟩

theorem verified0000_0220 : state0000_0220.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0220 (by kernel_check_true)

def state0000_0221 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,3,2),(4,1,5)],[0,5,6,7],836370432⟩

theorem verified0000_0221 : state0000_0221.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0221 (by kernel_check_true)

def state0000_0222 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,4,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0222 : state0000_0222.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0222 (by kernel_check_true)

def state0000_0223 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,9)],[0,5,6,7],837353472⟩

theorem verified0000_0223 : state0000_0223.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0223 (by kernel_check_true)

def state0000_0224 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,4,2),(4,1,2)],[0,5,6,7],838336512⟩

theorem verified0000_0224 : state0000_0224.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0224 (by kernel_check_true)

def state0000_0225 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,4,2),(4,1,0)],[0,5,6,7],838336512⟩

theorem verified0000_0225 : state0000_0225.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0225 (by kernel_check_true)

def state0000_0226 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,5,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0226 : state0000_0226.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0226 (by kernel_check_true)

def state0000_0227 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,6,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0227 : state0000_0227.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0227 (by kernel_check_true)

def state0000_0228 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,7,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0228 : state0000_0228.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0228 (by kernel_check_true)

def state0000_0229 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,8,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0229 : state0000_0229.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0229 (by kernel_check_true)

def state0000_0230 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],664338432⟩

private def saved0000_0230 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0212 verified0000_0212 (
    PriceSearch.Saved.insert state0000_0213 verified0000_0213 (
    PriceSearch.Saved.insert state0000_0214 verified0000_0214 (
    PriceSearch.Saved.insert state0000_0215 verified0000_0215 (
    PriceSearch.Saved.insert state0000_0216 verified0000_0216 (
    PriceSearch.Saved.insert state0000_0217 verified0000_0217 (
    PriceSearch.Saved.insert state0000_0218 verified0000_0218 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0230 : state0000_0230.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0230 state0000_0230 (by kernel_check_true)

def state0000_0231 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],692846592⟩

private def saved0000_0231 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0169 verified0000_0169 (
    PriceSearch.Saved.insert state0000_0170 verified0000_0170 (
    PriceSearch.Saved.insert state0000_0171 verified0000_0171 (
    PriceSearch.Saved.insert state0000_0172 verified0000_0172 (
    PriceSearch.Saved.insert state0000_0173 verified0000_0173 (
    PriceSearch.Saved.insert state0000_0174 verified0000_0174 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0231 : state0000_0231.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0231 state0000_0231 (by kernel_check_true)

def state0000_0232 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],767557632⟩

private def saved0000_0232 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0092 verified0000_0092 (
    PriceSearch.Saved.insert state0000_0093 verified0000_0093 (
    PriceSearch.Saved.insert state0000_0094 verified0000_0094 (
    PriceSearch.Saved.insert state0000_0095 verified0000_0095 (
    PriceSearch.Saved.insert state0000_0096 verified0000_0096 (
    PriceSearch.Saved.insert state0000_0097 verified0000_0097 (
    PriceSearch.Saved.insert state0000_0098 verified0000_0098 (
    PriceSearch.Saved.insert state0000_0099 verified0000_0099 (
    PriceSearch.Saved.insert state0000_0100 verified0000_0100 (
    PriceSearch.Saved.insert state0000_0101 verified0000_0101 (
    PriceSearch.Saved.insert state0000_0102 verified0000_0102 (
    PriceSearch.Saved.insert state0000_0103 verified0000_0103 (
    PriceSearch.Saved.insert state0000_0104 verified0000_0104 (
    PriceSearch.Saved.insert state0000_0105 verified0000_0105 (
    PriceSearch.Saved.insert state0000_0106 verified0000_0106 (
    PriceSearch.Saved.insert state0000_0107 verified0000_0107 (
    PriceSearch.Saved.insert state0000_0108 verified0000_0108 (
    PriceSearch.Saved.insert state0000_0109 verified0000_0109 (
    PriceSearch.Saved.insert state0000_0110 verified0000_0110 (
    PriceSearch.Saved.insert state0000_0111 verified0000_0111 (
    PriceSearch.Saved.insert state0000_0112 verified0000_0112 (
    PriceSearch.Saved.insert state0000_0113 verified0000_0113 (
    PriceSearch.Saved.insert state0000_0114 verified0000_0114 (
    PriceSearch.Saved.insert state0000_0115 verified0000_0115 (
    PriceSearch.Saved.insert state0000_0116 verified0000_0116 (
    PriceSearch.Saved.insert state0000_0117 verified0000_0117 (
    PriceSearch.Saved.insert state0000_0118 verified0000_0118 (
    PriceSearch.Saved.insert state0000_0119 verified0000_0119 (
    PriceSearch.Saved.insert state0000_0120 verified0000_0120 (
    PriceSearch.Saved.insert state0000_0121 verified0000_0121 (
    PriceSearch.Saved.insert state0000_0122 verified0000_0122 (
    PriceSearch.Saved.insert state0000_0123 verified0000_0123 (
    PriceSearch.Saved.insert state0000_0124 verified0000_0124 (
    PriceSearch.Saved.insert state0000_0125 verified0000_0125 (
    PriceSearch.Saved.insert state0000_0126 verified0000_0126 (
    PriceSearch.Saved.insert state0000_0127 verified0000_0127 (
    PriceSearch.Saved.insert state0000_0128 verified0000_0128 (
    PriceSearch.Saved.insert state0000_0129 verified0000_0129 (
    PriceSearch.Saved.insert state0000_0130 verified0000_0130 (
    PriceSearch.Saved.insert state0000_0131 verified0000_0131 (
    PriceSearch.Saved.insert state0000_0132 verified0000_0132 (
    PriceSearch.Saved.insert state0000_0133 verified0000_0133 (
    PriceSearch.Saved.insert state0000_0134 verified0000_0134 (
    PriceSearch.Saved.insert state0000_0135 verified0000_0135 (
    PriceSearch.Saved.insert state0000_0136 verified0000_0136 (
    PriceSearch.Saved.insert state0000_0137 verified0000_0137 (
    PriceSearch.Saved.insert state0000_0138 verified0000_0138 (
    PriceSearch.Saved.insert state0000_0139 verified0000_0139 (
    PriceSearch.Saved.insert state0000_0140 verified0000_0140 (
    PriceSearch.Saved.insert state0000_0141 verified0000_0141 (
    PriceSearch.Saved.insert state0000_0142 verified0000_0142 (
    PriceSearch.Saved.insert state0000_0143 verified0000_0143 (
    PriceSearch.Saved.insert state0000_0144 verified0000_0144 (
    PriceSearch.Saved.insert state0000_0145 verified0000_0145 (
    PriceSearch.Saved.insert state0000_0146 verified0000_0146 (
    PriceSearch.Saved.insert state0000_0147 verified0000_0147 (
    PriceSearch.Saved.insert state0000_0148 verified0000_0148 (
    PriceSearch.Saved.insert state0000_0149 verified0000_0149 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_0232 : state0000_0232.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0232 state0000_0232 (by kernel_check_true)

def state0000_0233 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],657457152⟩

private def saved0000_0233 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0222 verified0000_0222 (
    PriceSearch.Saved.insert state0000_0223 verified0000_0223 (
    PriceSearch.Saved.insert state0000_0224 verified0000_0224 (
    PriceSearch.Saved.insert state0000_0225 verified0000_0225 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))

theorem verified0000_0233 : state0000_0233.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0233 state0000_0233 (by kernel_check_true)

def state0000_0234 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],657457152⟩

private def saved0000_0234 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0219 verified0000_0219 (
    PriceSearch.Saved.insert state0000_0220 verified0000_0220 (
    PriceSearch.Saved.insert state0000_0221 verified0000_0221 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0234 : state0000_0234.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0234 state0000_0234 (by kernel_check_true)

def state0000_0235 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],696778752⟩

private def saved0000_0235 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0151 verified0000_0151 (
    PriceSearch.Saved.insert state0000_0152 verified0000_0152 (
    PriceSearch.Saved.insert state0000_0153 verified0000_0153 (
    PriceSearch.Saved.insert state0000_0154 verified0000_0154 (
    PriceSearch.Saved.insert state0000_0155 verified0000_0155 (
    PriceSearch.Saved.insert state0000_0156 verified0000_0156 (
    PriceSearch.Saved.insert state0000_0157 verified0000_0157 (
    PriceSearch.Saved.insert state0000_0158 verified0000_0158 (
    PriceSearch.Saved.insert state0000_0159 verified0000_0159 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))

theorem verified0000_0235 : state0000_0235.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0235 state0000_0235 (by kernel_check_true)

def state0000_0236 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],690880512⟩

private def saved0000_0236 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0181 verified0000_0181 (
    PriceSearch.Saved.insert state0000_0182 verified0000_0182 (
    PriceSearch.Saved.insert state0000_0183 verified0000_0183 (
    PriceSearch.Saved.insert state0000_0184 verified0000_0184 (
    PriceSearch.Saved.insert state0000_0185 verified0000_0185 (
    PriceSearch.Saved.insert state0000_0186 verified0000_0186 (
    PriceSearch.Saved.insert state0000_0187 verified0000_0187 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0236 : state0000_0236.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0236 state0000_0236 (by kernel_check_true)

def state0000_0237 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],690880512⟩

private def saved0000_0237 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0189 verified0000_0189 (
    PriceSearch.Saved.insert state0000_0190 verified0000_0190 (
    PriceSearch.Saved.insert state0000_0191 verified0000_0191 (
    PriceSearch.Saved.insert state0000_0192 verified0000_0192 (
    PriceSearch.Saved.insert state0000_0193 verified0000_0193 (
    PriceSearch.Saved.insert state0000_0194 verified0000_0194 (
    PriceSearch.Saved.insert state0000_0195 verified0000_0195 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0237 : state0000_0237.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0237 state0000_0237 (by kernel_check_true)

def state0000_0238 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],690880512⟩

private def saved0000_0238 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0197 verified0000_0197 (
    PriceSearch.Saved.insert state0000_0198 verified0000_0198 (
    PriceSearch.Saved.insert state0000_0199 verified0000_0199 (
    PriceSearch.Saved.insert state0000_0200 verified0000_0200 (
    PriceSearch.Saved.insert state0000_0201 verified0000_0201 (
    PriceSearch.Saved.insert state0000_0202 verified0000_0202 (
    PriceSearch.Saved.insert state0000_0203 verified0000_0203 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0238 : state0000_0238.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0238 state0000_0238 (by kernel_check_true)

def state0000_0239 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],690880512⟩

private def saved0000_0239 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0205 verified0000_0205 (
    PriceSearch.Saved.insert state0000_0206 verified0000_0206 (
    PriceSearch.Saved.insert state0000_0207 verified0000_0207 (
    PriceSearch.Saved.insert state0000_0208 verified0000_0208 (
    PriceSearch.Saved.insert state0000_0209 verified0000_0209 (
    PriceSearch.Saved.insert state0000_0210 verified0000_0210 (
    PriceSearch.Saved.insert state0000_0211 verified0000_0211 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0239 : state0000_0239.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0239 state0000_0239 (by kernel_check_true)

def state0000_0240 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0240 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0226 verified0000_0226 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0240 : state0000_0240.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0240 state0000_0240 (by kernel_check_true)

def state0000_0241 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0241 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0227 verified0000_0227 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0241 : state0000_0241.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0241 state0000_0241 (by kernel_check_true)

def state0000_0242 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0242 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0228 verified0000_0228 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0242 : state0000_0242.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0242 state0000_0242 (by kernel_check_true)

def state0000_0243 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0243 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0229 verified0000_0229 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0243 : state0000_0243.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0243 state0000_0243 (by kernel_check_true)

def state0000_0244 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],663355392⟩

private def saved0000_0244 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0175 verified0000_0175 (
    PriceSearch.Saved.insert state0000_0176 verified0000_0176 (
    PriceSearch.Saved.insert state0000_0177 verified0000_0177 (
    PriceSearch.Saved.insert state0000_0178 verified0000_0178 (
    PriceSearch.Saved.insert state0000_0179 verified0000_0179 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))

theorem verified0000_0244 : state0000_0244.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0244 state0000_0244 (by kernel_check_true)

def state0000_0245 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],692846592⟩

private def saved0000_0245 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0161 verified0000_0161 (
    PriceSearch.Saved.insert state0000_0162 verified0000_0162 (
    PriceSearch.Saved.insert state0000_0163 verified0000_0163 (
    PriceSearch.Saved.insert state0000_0164 verified0000_0164 (
    PriceSearch.Saved.insert state0000_0165 verified0000_0165 (
    PriceSearch.Saved.insert state0000_0166 verified0000_0166 (
    PriceSearch.Saved.insert state0000_0167 verified0000_0167 (
    PriceSearch.Saved.insert state0000_0168 verified0000_0168 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_0245 : state0000_0245.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0245 state0000_0245 (by kernel_check_true)

def state0000_0246 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_0246 : state0000_0246.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0246 (by kernel_check_true)

def state0000_0247 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,9)],[0,4,5,6,7],594542592⟩

theorem verified0000_0247 : state0000_0247.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0247 (by kernel_check_true)

def state0000_0248 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,9,10)],[0,4,5,6,7],575373312⟩

theorem verified0000_0248 : state0000_0248.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0248 (by kernel_check_true)

def state0000_0249 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,0)],[0,4,5,6,7],556204032⟩

theorem verified0000_0249 : state0000_0249.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0249 (by kernel_check_true)

def state0000_0250 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,5)],[0,4,5,6,7],576847872⟩

theorem verified0000_0250 : state0000_0250.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0250 (by kernel_check_true)

def state0000_0251 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,6)],[0,4,5,6,7],576847872⟩

theorem verified0000_0251 : state0000_0251.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0251 (by kernel_check_true)

def state0000_0252 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,7)],[0,4,5,6,7],576847872⟩

theorem verified0000_0252 : state0000_0252.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0252 (by kernel_check_true)

def state0000_0253 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,8)],[0,4,5,6,7],576847872⟩

theorem verified0000_0253 : state0000_0253.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0253 (by kernel_check_true)

def state0000_0254 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0254 : state0000_0254.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0254 (by kernel_check_true)

def state0000_0255 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0255 : state0000_0255.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0256 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,3)],[0,4,5,6,7],576847872⟩

theorem verified0000_0256 : state0000_0256.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0256 (by kernel_check_true)

def state0000_0257 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0257 : state0000_0257.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0257 (by kernel_check_true)

def state0000_0258 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0258 : state0000_0258.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0258 (by kernel_check_true)

def state0000_0259 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0259 : state0000_0259.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0259 (by kernel_check_true)

def state0000_0260 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0260 : state0000_0260.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0260 (by kernel_check_true)

def state0000_0261 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,4)],[0,4,5,6,7],576847872⟩

theorem verified0000_0261 : state0000_0261.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0261 (by kernel_check_true)

def state0000_0262 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,3)],[0,4,5,6,7],590610432⟩

theorem verified0000_0262 : state0000_0262.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0262 (by kernel_check_true)

def state0000_0263 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,4)],[0,4,5,6,7],590610432⟩

theorem verified0000_0263 : state0000_0263.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0263 (by kernel_check_true)

def state0000_0264 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,3)],[0,4,5,6,7],576847872⟩

theorem verified0000_0264 : state0000_0264.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0264 (by kernel_check_true)

def state0000_0265 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,0)],[0,4,5,6,7],549322752⟩

theorem verified0000_0265 : state0000_0265.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0265 (by kernel_check_true)

def state0000_0266 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,5)],[0,4,5,6,7],572915712⟩

theorem verified0000_0266 : state0000_0266.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0266 (by kernel_check_true)

def state0000_0267 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,6)],[0,4,5,6,7],572915712⟩

theorem verified0000_0267 : state0000_0267.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0267 (by kernel_check_true)

def state0000_0268 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,7)],[0,4,5,6,7],572915712⟩

theorem verified0000_0268 : state0000_0268.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0268 (by kernel_check_true)

def state0000_0269 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,8)],[0,4,5,6,7],572915712⟩

theorem verified0000_0269 : state0000_0269.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0269 (by kernel_check_true)

def state0000_0270 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,5)],[0,4,5,6,7],572915712⟩

theorem verified0000_0270 : state0000_0270.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0270 (by kernel_check_true)

def state0000_0271 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,6)],[0,4,5,6,7],572915712⟩

theorem verified0000_0271 : state0000_0271.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0271 (by kernel_check_true)

def state0000_0272 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,7)],[0,4,5,6,7],572915712⟩

theorem verified0000_0272 : state0000_0272.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0272 (by kernel_check_true)

def state0000_0273 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,8)],[0,4,5,6,7],572915712⟩

theorem verified0000_0273 : state0000_0273.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0273 (by kernel_check_true)

def state0000_0274 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,6)],[0,4,5,6,7],576847872⟩

theorem verified0000_0274 : state0000_0274.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0274 (by kernel_check_true)

def state0000_0275 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,5)],[0,4,5,6,7],576847872⟩

theorem verified0000_0275 : state0000_0275.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0275 (by kernel_check_true)

def state0000_0276 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,8)],[0,4,5,6,7],576847872⟩

theorem verified0000_0276 : state0000_0276.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0276 (by kernel_check_true)

def state0000_0277 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,7)],[0,4,5,6,7],576847872⟩

theorem verified0000_0277 : state0000_0277.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0277 (by kernel_check_true)

def state0000_0278 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0278 : state0000_0278.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0278 (by kernel_check_true)

def state0000_0279 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0279 : state0000_0279.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0279 (by kernel_check_true)

def state0000_0280 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0280 : state0000_0280.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0280 (by kernel_check_true)

def state0000_0281 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0281 : state0000_0281.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0281 (by kernel_check_true)

def state0000_0282 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,7)],[0,4,5,6,7],570949632⟩

theorem verified0000_0282 : state0000_0282.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0282 (by kernel_check_true)

def state0000_0283 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,8)],[0,4,5,6,7],570949632⟩

theorem verified0000_0283 : state0000_0283.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0283 (by kernel_check_true)

def state0000_0284 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,7)],[0,4,5,6,7],570949632⟩

theorem verified0000_0284 : state0000_0284.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0284 (by kernel_check_true)

def state0000_0285 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,8)],[0,4,5,6,7],570949632⟩

theorem verified0000_0285 : state0000_0285.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0285 (by kernel_check_true)

def state0000_0286 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,5)],[0,4,5,6,7],570949632⟩

theorem verified0000_0286 : state0000_0286.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0286 (by kernel_check_true)

def state0000_0287 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,6)],[0,4,5,6,7],570949632⟩

theorem verified0000_0287 : state0000_0287.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0287 (by kernel_check_true)

def state0000_0288 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,5)],[0,4,5,6,7],570949632⟩

theorem verified0000_0288 : state0000_0288.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0288 (by kernel_check_true)

def state0000_0289 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,6)],[0,4,5,6,7],570949632⟩

theorem verified0000_0289 : state0000_0289.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0289 (by kernel_check_true)

def state0000_0290 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,5)],[0,4,5,6,7],588644352⟩

theorem verified0000_0290 : state0000_0290.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0290 (by kernel_check_true)

def state0000_0291 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,6)],[0,4,5,6,7],588644352⟩

theorem verified0000_0291 : state0000_0291.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0291 (by kernel_check_true)

def state0000_0292 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,7)],[0,4,5,6,7],588644352⟩

theorem verified0000_0292 : state0000_0292.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0292 (by kernel_check_true)

def state0000_0293 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,8)],[0,4,5,6,7],588644352⟩

theorem verified0000_0293 : state0000_0293.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0293 (by kernel_check_true)

def state0000_0294 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,4)],[0,4,5,6,7],576847872⟩

theorem verified0000_0294 : state0000_0294.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0294 (by kernel_check_true)

def state0000_0295 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1133248512⟩

theorem verified0000_0295 : state0000_0295.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0295 (by kernel_check_true)

def state0000_0296 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1088028672⟩

theorem verified0000_0296 : state0000_0296.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0296 (by kernel_check_true)

def state0000_0297 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3)],[0,5,6,7],928776192⟩

private def saved0000_0297 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0295 verified0000_0295 (
    PriceSearch.Saved.insert state0000_0296 verified0000_0296 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0297 : state0000_0297.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0297 state0000_0297 (by kernel_check_true)

def state0000_0298 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,9),(2,1,2),(4,1,10)],[0,5,6,7],873725952⟩

theorem verified0000_0298 : state0000_0298.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0298 (by kernel_check_true)

def state0000_0299 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,5)],[0,5,6,7],868810752⟩

theorem verified0000_0299 : state0000_0299.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0299 (by kernel_check_true)

def state0000_0300 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,6)],[0,5,6,7],868810752⟩

theorem verified0000_0300 : state0000_0300.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0300 (by kernel_check_true)

def state0000_0301 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,7)],[0,5,6,7],868810752⟩

theorem verified0000_0301 : state0000_0301.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0301 (by kernel_check_true)

def state0000_0302 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,8)],[0,5,6,7],868810752⟩

theorem verified0000_0302 : state0000_0302.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0302 (by kernel_check_true)

def state0000_0303 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,9)],[0,5,6,7],869793792⟩

theorem verified0000_0303 : state0000_0303.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0303 (by kernel_check_true)

def state0000_0304 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,0)],[0,5,6,7],869793792⟩

theorem verified0000_0304 : state0000_0304.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0304 (by kernel_check_true)

def state0000_0305 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,2)],[0,5,6,7],870776832⟩

theorem verified0000_0305 : state0000_0305.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0305 (by kernel_check_true)

def state0000_0306 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,3),(5,0,4)],[0,6,7],1115553792⟩

theorem verified0000_0306 : state0000_0306.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0306 (by kernel_check_true)

def state0000_0307 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,3)],[0,5,6,7],904200192⟩

private def saved0000_0307 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0306 verified0000_0306 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0307 : state0000_0307.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0307 state0000_0307 (by kernel_check_true)

def state0000_0308 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,9),(2,1,9),(4,1,10)],[0,5,6,7],850624512⟩

theorem verified0000_0308 : state0000_0308.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0308 (by kernel_check_true)

def state0000_0309 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,2)],[0,5,6,7],853082112⟩

theorem verified0000_0309 : state0000_0309.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0309 (by kernel_check_true)

def state0000_0310 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,5)],[0,5,6,7],847183872⟩

theorem verified0000_0310 : state0000_0310.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0310 (by kernel_check_true)

def state0000_0311 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,6)],[0,5,6,7],847183872⟩

theorem verified0000_0311 : state0000_0311.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0311 (by kernel_check_true)

def state0000_0312 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0000_0312 : state0000_0312.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0312 (by kernel_check_true)

def state0000_0313 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,8)],[0,5,6,7],847183872⟩

theorem verified0000_0313 : state0000_0313.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0313 (by kernel_check_true)

def state0000_0314 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,9),(2,1,10),(4,1,3)],[0,5,6,7],878149632⟩

theorem verified0000_0314 : state0000_0314.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0314 (by kernel_check_true)

def state0000_0315 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,5),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0315 : state0000_0315.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0315 (by kernel_check_true)

def state0000_0316 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,6),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0316 : state0000_0316.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0316 (by kernel_check_true)

def state0000_0317 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,7),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0317 : state0000_0317.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0317 (by kernel_check_true)

def state0000_0318 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,8),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0318 : state0000_0318.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0318 (by kernel_check_true)

def state0000_0319 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0,4,5,6,7],681050112⟩

private def saved0000_0319 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0307 verified0000_0307 (
    PriceSearch.Saved.insert state0000_0308 verified0000_0308 (
    PriceSearch.Saved.insert state0000_0309 verified0000_0309 (
    PriceSearch.Saved.insert state0000_0310 verified0000_0310 (
    PriceSearch.Saved.insert state0000_0311 verified0000_0311 (
    PriceSearch.Saved.insert state0000_0312 verified0000_0312 (
    PriceSearch.Saved.insert state0000_0313 verified0000_0313 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0319 : state0000_0319.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0319 state0000_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0320 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0,4,5,6,7],696778752⟩

private def saved0000_0320 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0297 verified0000_0297 (
    PriceSearch.Saved.insert state0000_0298 verified0000_0298 (
    PriceSearch.Saved.insert state0000_0299 verified0000_0299 (
    PriceSearch.Saved.insert state0000_0300 verified0000_0300 (
    PriceSearch.Saved.insert state0000_0301 verified0000_0301 (
    PriceSearch.Saved.insert state0000_0302 verified0000_0302 (
    PriceSearch.Saved.insert state0000_0303 verified0000_0303 (
    PriceSearch.Saved.insert state0000_0304 verified0000_0304 (
    PriceSearch.Saved.insert state0000_0305 verified0000_0305 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))

theorem verified0000_0320 : state0000_0320.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0320 state0000_0320 (by kernel_check_true)

def state0000_0321 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,3)],[0,4,5,6,7],653524992⟩

theorem verified0000_0321 : state0000_0321.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0321 (by kernel_check_true)

def state0000_0322 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0,4,5,6,7],653524992⟩

private def saved0000_0322 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0314 verified0000_0314 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0322 : state0000_0322.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0322 state0000_0322 (by kernel_check_true)

def state0000_0323 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,4)],[0,4,5,6,7],653524992⟩

theorem verified0000_0323 : state0000_0323.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0323 (by kernel_check_true)

def state0000_0324 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,0)],[0,4,5,6,7],616169472⟩

theorem verified0000_0324 : state0000_0324.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0324 (by kernel_check_true)

def state0000_0325 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,5)],[0,4,5,6,7],647626752⟩

private def saved0000_0325 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0315 verified0000_0315 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0325 : state0000_0325.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0325 state0000_0325 (by kernel_check_true)

def state0000_0326 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,6)],[0,4,5,6,7],647626752⟩

private def saved0000_0326 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0316 verified0000_0316 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0326 : state0000_0326.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0326 state0000_0326 (by kernel_check_true)

def state0000_0327 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,7)],[0,4,5,6,7],647626752⟩

private def saved0000_0327 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0317 verified0000_0317 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0327 : state0000_0327.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0327 state0000_0327 (by kernel_check_true)

def state0000_0328 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,8)],[0,4,5,6,7],647626752⟩

private def saved0000_0328 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0318 verified0000_0318 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0328 : state0000_0328.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0328 state0000_0328 (by kernel_check_true)

def state0000_0329 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,0,2)],[0,4,5,6,7],594542592⟩

theorem verified0000_0329 : state0000_0329.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0329 (by kernel_check_true)

def state0000_0330 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,10,2)],[0,4,5,6,7],576356352⟩

theorem verified0000_0330 : state0000_0330.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0330 (by kernel_check_true)

def state0000_0331 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,10,9)],[0,4,5,6,7],562102272⟩

theorem verified0000_0331 : state0000_0331.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0331 (by kernel_check_true)

def state0000_0332 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,0,10)],[0,4,5,6,7],553254912⟩

theorem verified0000_0332 : state0000_0332.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0332 (by kernel_check_true)

def state0000_0333 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,3,2)],[0,4,5,6,7],573898752⟩

theorem verified0000_0333 : state0000_0333.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0333 (by kernel_check_true)

def state0000_0334 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,4,2)],[0,4,5,6,7],573898752⟩

theorem verified0000_0334 : state0000_0334.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0334 (by kernel_check_true)

def state0000_0335 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,5,2)],[0,4,5,6,7],573898752⟩

theorem verified0000_0335 : state0000_0335.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0335 (by kernel_check_true)

def state0000_0336 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,6,2)],[0,4,5,6,7],573898752⟩

theorem verified0000_0336 : state0000_0336.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0336 (by kernel_check_true)

def state0000_0337 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,7,2)],[0,4,5,6,7],573898752⟩

theorem verified0000_0337 : state0000_0337.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0337 (by kernel_check_true)

def state0000_0338 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,8,2)],[0,4,5,6,7],573898752⟩

theorem verified0000_0338 : state0000_0338.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0338 (by kernel_check_true)

def state0000_0339 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,3,9)],[0,4,5,6,7],558170112⟩

theorem verified0000_0339 : state0000_0339.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0339 (by kernel_check_true)

def state0000_0340 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,4,9)],[0,4,5,6,7],558170112⟩

theorem verified0000_0340 : state0000_0340.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0340 (by kernel_check_true)

def state0000_0341 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,5,9)],[0,4,5,6,7],559153152⟩

theorem verified0000_0341 : state0000_0341.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0341 (by kernel_check_true)

def state0000_0342 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,6,9)],[0,4,5,6,7],559153152⟩

theorem verified0000_0342 : state0000_0342.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0342 (by kernel_check_true)

def state0000_0343 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,7,9)],[0,4,5,6,7],559153152⟩

theorem verified0000_0343 : state0000_0343.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0343 (by kernel_check_true)

def state0000_0344 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,8,9)],[0,4,5,6,7],559153152⟩

theorem verified0000_0344 : state0000_0344.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0344 (by kernel_check_true)

def state0000_0345 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1133248512⟩

theorem verified0000_0345 : state0000_0345.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0345 (by kernel_check_true)

def state0000_0346 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0346 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0345 verified0000_0345 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0346 : state0000_0346.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0346 state0000_0346 (by kernel_check_true)

def state0000_0347 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,9)],[0,5,6,7],871759872⟩

theorem verified0000_0347 : state0000_0347.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0347 (by kernel_check_true)

def state0000_0348 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,0)],[0,5,6,7],865861632⟩

theorem verified0000_0348 : state0000_0348.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0348 (by kernel_check_true)

def state0000_0349 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,5)],[0,5,6,7],865861632⟩

theorem verified0000_0349 : state0000_0349.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0349 (by kernel_check_true)

def state0000_0350 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,6)],[0,5,6,7],865861632⟩

theorem verified0000_0350 : state0000_0350.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0350 (by kernel_check_true)

def state0000_0351 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,7)],[0,5,6,7],865861632⟩

theorem verified0000_0351 : state0000_0351.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0351 (by kernel_check_true)

def state0000_0352 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,8)],[0,5,6,7],865861632⟩

theorem verified0000_0352 : state0000_0352.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0352 (by kernel_check_true)

def state0000_0353 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,2),(4,1,2)],[0,5,6,7],867827712⟩

theorem verified0000_0353 : state0000_0353.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0353 (by kernel_check_true)

def state0000_0354 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,3),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0354 : state0000_0354.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0354 (by kernel_check_true)

def state0000_0355 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,9)],[0,5,6,7],849149952⟩

theorem verified0000_0355 : state0000_0355.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0355 (by kernel_check_true)

def state0000_0356 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(2,1,3),(4,1,2)],[0,5,6,7],852099072⟩

theorem verified0000_0356 : state0000_0356.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0356 (by kernel_check_true)

def state0000_0357 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,3)],[0,4,5,6,7],681050112⟩

private def saved0000_0357 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0354 verified0000_0354 (
    PriceSearch.Saved.insert state0000_0355 verified0000_0355 (
    PriceSearch.Saved.insert state0000_0356 verified0000_0356 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0357 : state0000_0357.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0357 state0000_0357 (by kernel_check_true)

def state0000_0358 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,9)],[0,4,5,6,7],653524992⟩

theorem verified0000_0358 : state0000_0358.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0358 (by kernel_check_true)

def state0000_0359 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],692846592⟩

private def saved0000_0359 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0346 verified0000_0346 (
    PriceSearch.Saved.insert state0000_0347 verified0000_0347 (
    PriceSearch.Saved.insert state0000_0348 verified0000_0348 (
    PriceSearch.Saved.insert state0000_0349 verified0000_0349 (
    PriceSearch.Saved.insert state0000_0350 verified0000_0350 (
    PriceSearch.Saved.insert state0000_0351 verified0000_0351 (
    PriceSearch.Saved.insert state0000_0352 verified0000_0352 (
    PriceSearch.Saved.insert state0000_0353 verified0000_0353 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))

theorem verified0000_0359 : state0000_0359.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0359 state0000_0359 (by kernel_check_true)

def state0000_0360 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,4)],[0,4,5,6,7],657457152⟩

theorem verified0000_0360 : state0000_0360.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0360 (by kernel_check_true)

def state0000_0361 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,5)],[0,4,5,6,7],647626752⟩

theorem verified0000_0361 : state0000_0361.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0361 (by kernel_check_true)

def state0000_0362 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,6)],[0,4,5,6,7],647626752⟩

theorem verified0000_0362 : state0000_0362.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0362 (by kernel_check_true)

def state0000_0363 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,7)],[0,4,5,6,7],647626752⟩

theorem verified0000_0363 : state0000_0363.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0363 (by kernel_check_true)

def state0000_0364 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,8)],[0,4,5,6,7],647626752⟩

theorem verified0000_0364 : state0000_0364.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0364 (by kernel_check_true)

def state0000_0365 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,1,0)],[0,4,5,6,7],612237312⟩

theorem verified0000_0365 : state0000_0365.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0365 (by kernel_check_true)

def state0000_0366 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,9,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0366 : state0000_0366.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0366 (by kernel_check_true)

def state0000_0367 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,0,2)],[0,4,5,6,7],590610432⟩

theorem verified0000_0367 : state0000_0367.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0367 (by kernel_check_true)

def state0000_0368 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,9,3)],[0,4,5,6,7],562102272⟩

theorem verified0000_0368 : state0000_0368.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0368 (by kernel_check_true)

def state0000_0369 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,4,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0369 : state0000_0369.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0369 (by kernel_check_true)

def state0000_0370 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,5,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0370 : state0000_0370.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0370 (by kernel_check_true)

def state0000_0371 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,6,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0371 : state0000_0371.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0371 (by kernel_check_true)

def state0000_0372 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,7,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0372 : state0000_0372.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0372 (by kernel_check_true)

def state0000_0373 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,8,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0373 : state0000_0373.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0373 (by kernel_check_true)

def state0000_0374 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,4,3)],[0,4,5,6,7],559153152⟩

theorem verified0000_0374 : state0000_0374.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0374 (by kernel_check_true)

def state0000_0375 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(2,5,3)],[0,4,5,6,7],557187072⟩

theorem verified0000_0375 : state0000_0375.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0375 (by kernel_check_true)

def state0000_0376 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,4),(2,1,2),(4,1,3)],[0,5,6,7],922877952⟩

theorem verified0000_0376 : state0000_0376.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0376 (by kernel_check_true)

def state0000_0377 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,9)],[0,5,6,7],860946432⟩

theorem verified0000_0377 : state0000_0377.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0377 (by kernel_check_true)

def state0000_0378 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,4),(2,1,2),(4,1,2)],[0,5,6,7],863895552⟩

theorem verified0000_0378 : state0000_0378.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0378 (by kernel_check_true)

def state0000_0379 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,4),(2,1,2),(4,1,0)],[0,5,6,7],861929472⟩

theorem verified0000_0379 : state0000_0379.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0379 (by kernel_check_true)

def state0000_0380 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,4),(2,1,2),(4,1,5)],[0,5,6,7],856031232⟩

theorem verified0000_0380 : state0000_0380.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0380 (by kernel_check_true)

def state0000_0381 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,4),(2,1,2),(4,1,6)],[0,5,6,7],856031232⟩

theorem verified0000_0381 : state0000_0381.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0381 (by kernel_check_true)

def state0000_0382 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,4),(2,1,4),(4,1,3)],[0,5,6,7],887488512⟩

theorem verified0000_0382 : state0000_0382.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0382 (by kernel_check_true)

def state0000_0383 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],692846592⟩

private def saved0000_0383 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0376 verified0000_0376 (
    PriceSearch.Saved.insert state0000_0377 verified0000_0377 (
    PriceSearch.Saved.insert state0000_0378 verified0000_0378 (
    PriceSearch.Saved.insert state0000_0379 verified0000_0379 (
    PriceSearch.Saved.insert state0000_0380 verified0000_0380 (
    PriceSearch.Saved.insert state0000_0381 verified0000_0381 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0383 : state0000_0383.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0383 state0000_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0384 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,9)],[0,4,5,6,7],653524992⟩

theorem verified0000_0384 : state0000_0384.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0384 (by kernel_check_true)

def state0000_0385 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,4)],[0,4,5,6,7],681050112⟩

private def saved0000_0385 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0382 verified0000_0382 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0385 : state0000_0385.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0385 state0000_0385 (by kernel_check_true)

def state0000_0386 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,3)],[0,4,5,6,7],657457152⟩

theorem verified0000_0386 : state0000_0386.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0386 (by kernel_check_true)

def state0000_0387 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,5)],[0,4,5,6,7],647626752⟩

theorem verified0000_0387 : state0000_0387.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0387 (by kernel_check_true)

def state0000_0388 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,6)],[0,4,5,6,7],647626752⟩

theorem verified0000_0388 : state0000_0388.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0388 (by kernel_check_true)

def state0000_0389 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,7)],[0,4,5,6,7],647626752⟩

theorem verified0000_0389 : state0000_0389.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0389 (by kernel_check_true)

def state0000_0390 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,8)],[0,4,5,6,7],647626752⟩

theorem verified0000_0390 : state0000_0390.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0390 (by kernel_check_true)

def state0000_0391 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,1,0)],[0,4,5,6,7],612237312⟩

theorem verified0000_0391 : state0000_0391.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0391 (by kernel_check_true)

def state0000_0392 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,9,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0392 : state0000_0392.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0392 (by kernel_check_true)

def state0000_0393 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,0,2)],[0,4,5,6,7],590610432⟩

theorem verified0000_0393 : state0000_0393.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0393 (by kernel_check_true)

def state0000_0394 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,3,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0394 : state0000_0394.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0394 (by kernel_check_true)

def state0000_0395 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,5,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0395 : state0000_0395.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0395 (by kernel_check_true)

def state0000_0396 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,6,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0396 : state0000_0396.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0396 (by kernel_check_true)

def state0000_0397 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,7,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0397 : state0000_0397.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0397 (by kernel_check_true)

def state0000_0398 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(2,8,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0398 : state0000_0398.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0398 (by kernel_check_true)

def state0000_0399 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(2,1,2),(4,1,3)],[0,5,6,7],897318912⟩

theorem verified0000_0399 : state0000_0399.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0399 (by kernel_check_true)

def state0000_0400 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,9)],[0,5,6,7],844234752⟩

theorem verified0000_0400 : state0000_0400.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0400 (by kernel_check_true)

def state0000_0401 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(2,1,2),(4,1,5)],[0,5,6,7],838336512⟩

theorem verified0000_0401 : state0000_0401.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0401 (by kernel_check_true)

def state0000_0402 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(2,1,2),(4,1,6)],[0,5,6,7],838336512⟩

theorem verified0000_0402 : state0000_0402.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0402 (by kernel_check_true)

def state0000_0403 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,2)],[0,4,5,6,7],663355392⟩

private def saved0000_0403 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0399 verified0000_0399 (
    PriceSearch.Saved.insert state0000_0400 verified0000_0400 (
    PriceSearch.Saved.insert state0000_0401 verified0000_0401 (
    PriceSearch.Saved.insert state0000_0402 verified0000_0402 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))

theorem verified0000_0403 : state0000_0403.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0403 state0000_0403 (by kernel_check_true)

def state0000_0404 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,9)],[0,4,5,6,7],616169472⟩

theorem verified0000_0404 : state0000_0404.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0404 (by kernel_check_true)

def state0000_0405 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,5)],[0,4,5,6,7],610271232⟩

theorem verified0000_0405 : state0000_0405.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0405 (by kernel_check_true)

def state0000_0406 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,6)],[0,4,5,6,7],610271232⟩

theorem verified0000_0406 : state0000_0406.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0406 (by kernel_check_true)

def state0000_0407 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,7)],[0,4,5,6,7],610271232⟩

theorem verified0000_0407 : state0000_0407.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0407 (by kernel_check_true)

def state0000_0408 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,8)],[0,4,5,6,7],610271232⟩

theorem verified0000_0408 : state0000_0408.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0408 (by kernel_check_true)

def state0000_0409 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,3)],[0,4,5,6,7],612237312⟩

theorem verified0000_0409 : state0000_0409.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0409 (by kernel_check_true)

def state0000_0410 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,4)],[0,4,5,6,7],612237312⟩

theorem verified0000_0410 : state0000_0410.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0410 (by kernel_check_true)

def state0000_0411 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,9,2)],[0,4,5,6,7],583729152⟩

theorem verified0000_0411 : state0000_0411.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0411 (by kernel_check_true)

def state0000_0412 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,1,0)],[0,4,5,6,7],559153152⟩

theorem verified0000_0412 : state0000_0412.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0412 (by kernel_check_true)

def state0000_0413 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,3,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0413 : state0000_0413.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0413 (by kernel_check_true)

def state0000_0414 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(2,4,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0414 : state0000_0414.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0414 (by kernel_check_true)

def state0000_0415 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1127350272⟩

theorem verified0000_0415 : state0000_0415.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0415 (by kernel_check_true)

def state0000_0416 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0416 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0415 verified0000_0415 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0416 : state0000_0416.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0416 state0000_0416 (by kernel_check_true)

def state0000_0417 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0417 : state0000_0417.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0417 (by kernel_check_true)

def state0000_0418 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,2)],[0,5,6,7],865861632⟩

theorem verified0000_0418 : state0000_0418.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0418 (by kernel_check_true)

def state0000_0419 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0419 : state0000_0419.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0419 (by kernel_check_true)

def state0000_0420 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,8)],[0,5,6,7],865861632⟩

theorem verified0000_0420 : state0000_0420.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0420 (by kernel_check_true)

def state0000_0421 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,5)],[0,5,6,7],859963392⟩

theorem verified0000_0421 : state0000_0421.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0421 (by kernel_check_true)

def state0000_0422 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,2),(4,1,6)],[0,5,6,7],863895552⟩

theorem verified0000_0422 : state0000_0422.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0422 (by kernel_check_true)

def state0000_0423 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,9),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0423 : state0000_0423.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0423 (by kernel_check_true)

def state0000_0424 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(2,1,5),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0424 : state0000_0424.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0424 (by kernel_check_true)

def state0000_0425 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,5)],[0,4,5,6,7],669253632⟩

private def saved0000_0425 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0424 verified0000_0424 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0425 : state0000_0425.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0425 state0000_0425 (by kernel_check_true)

def state0000_0426 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,2)],[0,4,5,6,7],690880512⟩

private def saved0000_0426 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0416 verified0000_0416 (
    PriceSearch.Saved.insert state0000_0417 verified0000_0417 (
    PriceSearch.Saved.insert state0000_0418 verified0000_0418 (
    PriceSearch.Saved.insert state0000_0419 verified0000_0419 (
    PriceSearch.Saved.insert state0000_0420 verified0000_0420 (
    PriceSearch.Saved.insert state0000_0421 verified0000_0421 (
    PriceSearch.Saved.insert state0000_0422 verified0000_0422 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0426 : state0000_0426.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0426 state0000_0426 (by kernel_check_true)

def state0000_0427 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,8)],[0,4,5,6,7],641728512⟩

theorem verified0000_0427 : state0000_0427.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0427 (by kernel_check_true)

def state0000_0428 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,6)],[0,4,5,6,7],641728512⟩

theorem verified0000_0428 : state0000_0428.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0428 (by kernel_check_true)

def state0000_0429 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,7)],[0,4,5,6,7],641728512⟩

theorem verified0000_0429 : state0000_0429.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0429 (by kernel_check_true)

def state0000_0430 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,3)],[0,4,5,6,7],647626752⟩

theorem verified0000_0430 : state0000_0430.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0430 (by kernel_check_true)

def state0000_0431 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,4)],[0,4,5,6,7],647626752⟩

theorem verified0000_0431 : state0000_0431.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0431 (by kernel_check_true)

def state0000_0432 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,9)],[0,4,5,6,7],647626752⟩

private def saved0000_0432 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0423 verified0000_0423 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0432 : state0000_0432.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0432 state0000_0432 (by kernel_check_true)

def state0000_0433 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,1,0)],[0,4,5,6,7],610271232⟩

theorem verified0000_0433 : state0000_0433.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0433 (by kernel_check_true)

def state0000_0434 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,9,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0434 : state0000_0434.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0434 (by kernel_check_true)

def state0000_0435 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,9,5)],[0,4,5,6,7],559153152⟩

theorem verified0000_0435 : state0000_0435.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0435 (by kernel_check_true)

def state0000_0436 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,3,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0436 : state0000_0436.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0436 (by kernel_check_true)

def state0000_0437 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,4,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0437 : state0000_0437.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0437 (by kernel_check_true)

def state0000_0438 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,6,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0438 : state0000_0438.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0438 (by kernel_check_true)

def state0000_0439 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,7,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0439 : state0000_0439.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0439 (by kernel_check_true)

def state0000_0440 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,8,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0440 : state0000_0440.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0440 (by kernel_check_true)

def state0000_0441 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,0,2)],[0,4,5,6,7],588644352⟩

theorem verified0000_0441 : state0000_0441.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0441 (by kernel_check_true)

def state0000_0442 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(2,4,5)],[0,4,5,6,7],553254912⟩

theorem verified0000_0442 : state0000_0442.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0442 (by kernel_check_true)

def state0000_0443 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1127350272⟩

theorem verified0000_0443 : state0000_0443.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0443 (by kernel_check_true)

def state0000_0444 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0444 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0443 verified0000_0443 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0444 : state0000_0444.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0444 state0000_0444 (by kernel_check_true)

def state0000_0445 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0445 : state0000_0445.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0445 (by kernel_check_true)

def state0000_0446 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,2)],[0,5,6,7],865861632⟩

theorem verified0000_0446 : state0000_0446.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0446 (by kernel_check_true)

def state0000_0447 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0447 : state0000_0447.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
