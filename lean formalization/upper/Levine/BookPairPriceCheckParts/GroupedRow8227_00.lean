import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part074
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part074

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack8227 : PriceSearch.ProgramReplay.Rack := ⟨111,#[
  0x2437a0812437a0612437a0412437a021255e0071255e00012589205125892031259460a125cac091270f2005270f200327110009277dc00727c8900a27ec300827ec300627ec300427ec30022885f0892885f0692885f0492885f02928a0305928a0303928c790a928ce207528ce20732906607a291f8078291f8076291f8074291f8072295430822954306429543053295430462954303529543028298c7085298c7083298c7065298c7063298c7045298c7043298c7025298c7023299e4086299e4084299e4068299e4062299e4048299e4042299e4026299e4024299f007929c6188a29c6186a29c6184a29c6182a29cc007029ef58a529ef58a32a04e8ab2a1a785a2a1a783a2a3530582a3530562a3530542a3530522a3530382a3530362a3530342a3530322a43b8a82a43b8a62a43b8a42a43b8a22a6620872a6620672a6620472a6620272a9680192ae5a0572ae5a0372ae780952ae780932b0370a72b42409a2b7e40982b7e40962b7e40942b7e40922bbe00502bbe00302be740802be740602be740402be740202c4140a02d0500182d0500162d0500142d0500122d1400152d1400132d41001a2db3c0902e8680972f8d001731178010,
  0x173480401e9d40501e9d40301f2410701f67c0901fa480801fa480201fea58a01fff70602007e010246560462512d04125a7e04825a7e04225ed4047263ed045263ed043267ad04926a9b04a2bb7a0162bf1c0912c3cc0562c3cc0362c6060812c6060212c6f60182c6f60122c7320862c7320262c95a0192ca5c0612cab60512cab60312cb2e0962cbc40572cbc40372ceee0582ceee0322cf0c0762cf2a0a62cf480522cf480382cfc00822cfc00532cfc00352cfc00282d09209a2d0920982d0920922d14605a2d14603a2d2720952d2720932d3da0592d3da0392d4340872d4340272d5ba0a72d69b0a12d6e60782d6e60722d7040682d7040622d7130a82d7130a22d8378ab2d95c08a2d95c02a2d9d401a2daa30152daa30132dab20972dab507a2dc2c0672dea20752dea20732df1a0852df1a0232df290a52df290a32df380172df740832df740252dfdd0a92e0fa0712e14506a2e2260892e2260292e3ca0652e3ca0632ea750792ec940693265a01432fba05432fba0343319a0643324e094332e4084332e402433afa07433f7d0a439af400739d4c0063a3280053a3280033a7d80083a7d80023adf000a3b1380093b3900013ff44004,
  0x173480311e9c20911e9d40811e9d40611e9d40411e9d40211fea58a11fff70512007e00120a0e071246560352512d03025e4d03725ef2039263ed038263ed036263ed034263ed03226a9b03a2bb7a0052c3cc0852c3cc0652c3cc0452c3cc0252c5ca0702c9a80072ca5c0502cab60802cab60602cab60402cab60202cc3c0892cc3c0692cc3c0492cc3c0292ceee0872ceee0672ceee0472ceee0272cf2a0a52cf480092cfc00822cfc00642cfc00462cfc00282d14608a2d14606a2d14604a2d14602a2d1be0842d1be0622d1be0482d1be0262d1fa0752d2090a92d6140952d69b0a02d7e507a2d8378ab2d86c0902d88a0a72d9980862d9980682d9980422d9980242d9d400a2daa30082daa30062daa30042daa30022dbd20592dc2c0782dc2c0762dc2c0742dc2c0722de6609a2dea20792df290a82df290a62df290a42df290a22e14505a2e3ca0582e3ca0562e3ca0542e3ca0522e44e0972e4ba0572e57a0982e57a0962e57a0942e57a0923265a00332fba08332fba06332fba04332fba0233319a0533350007333cbc09333f7d0a3397e801939d4c0153a3280183a3280163a3280143a3280123adf001a3b3900103b6240173ff44013,
  0x173480201e9d40501e9d40301f2410701f67c0901fa480601fa480401fea58a01fff70802007e010246560282512d02125a7e02625a7e02425ed4027263ed025263ed023267ad02926a9b02a2bb7a0182bf1c0912c3cc0582c3cc0382c6060612c6060412c6f60162c6f60142c7320682c7320482c95a0192ca5c0812cab60512cab60312cb2e0982cbc40572cbc40372ceee0562ceee0342cf0c0782cf2a0a82cf480542cf480362cfc00642cfc00532cfc00462cfc00352d09209a2d0920962d0920942d14605a2d14603a2d2720952d2720932d3da0592d3da0392d4340672d4340472d5ba0a72d69b0a12d6e60762d6e60742d7040862d7040842d7130a62d7130a42d8378ab2d95c06a2d95c04a2d9d401a2daa30152daa30132dab20972dab507a2dc2c0872dea20752dea20732df1a0652df1a0432df290a52df290a32df380172df740632df740452dfdd0a92e0fa0712e14508a2e2260692e2260492e3ca0852e3ca0832ea750792ec940893265a01232fba05232fba0323319a0823324e092332e4062332e404233afa07233f7d0a239af400739d4c0083a3280053a3280033a7d80063a7d80043adf000a3b1380093b3900013ff44002,
  0x173480511e9c20911e9d40811e9d40611e9d40411e9d40211fea58a11fff70312007e00120a0e071246560532512d05025e4d05725ef2059263ed058263ed056263ed054263ed05226a9b05a2bb7a0032c3cc0832c3cc0632c3cc0432c3cc0232c5ca0702c9a80072ca5c0302cab60802cab60602cab60402cab60202cc3c0892cc3c0692cc3c0492cc3c0292ceee0872ceee0672ceee0472ceee0272cf2a0a32cf480092cfc00822cfc00642cfc00462cfc00282d14608a2d14606a2d14604a2d14602a2d1be0862d1be0682d1be0422d1be0242d1fa0732d2090a92d6140932d69b0a02d7e507a2d8378ab2d86c0902d88a0a72d9980842d9980622d9980482d9980262d9d400a2daa30082daa30062daa30042daa30022dbd20392dc2c0782dc2c0762dc2c0742dc2c0722de6609a2dea20792df290a82df290a62df290a42df290a22e14503a2e3ca0382e3ca0362e3ca0342e3ca0322e44e0972e4ba0372e57a0982e57a0962e57a0942e57a0923265a00532fba08532fba06532fba04532fba0253319a0353350007533cbc09533f7d0a5397e801939d4c0133a3280183a3280163a3280143a3280123adf001a3b3900103b6240173ff44015,
  0x173480801e9d40501e9d40301f2410701f67c0901fa480601fa480401fea58a01fff70202007e010246560822512d08125a7e08625a7e08425ed4087263ed085263ed083267ad08926a9b08a2bb7a0122bf1c0912c3cc0522c3cc0322c6060612c6060412c6f60162c6f60142c7320622c7320422c95a0192ca5c0212cab60512cab60312cb2e0922cbc40572cbc40372ceee0542ceee0362cf0c0722cf2a0a22cf480562cf480342cfc00642cfc00532cfc00462cfc00352d09209a2d0920962d0920942d14605a2d14603a2d2720952d2720932d3da0592d3da0392d4340672d4340472d5ba0a72d69b0a12d6e60762d6e60742d7040262d7040242d7130a62d7130a42d8378ab2d95c06a2d95c04a2d9d401a2daa30152daa30132dab20972dab507a2dc2c0272dea20752dea20732df1a0632df1a0452df290a52df290a32df380172df740652df740432dfdd0a92e0fa0712e14502a2e2260692e2260492e3ca0252e3ca0232ea750792ec940293265a01832fba05832fba0383319a0283324e098332e4068332e404833afa07833f7d0a839af400739d4c0023a3280053a3280033a7d80063a7d80043adf000a3b1380093b3900013ff44008,
  0x13790091159da0711b3080811b3080611b3080411b3080211c0280511c0280311c0640a11eb900012120009021abe07025238095252380932563407525634073257d8098257d8096257d8094257d8092259f4078259f4076259f4074259f407225e6809a2624907a2826505028265030284f9080284f9060284f9040284f902028a7b0a02b1360852b1360832b1360652b1360632b1360452b1360432b1360252b1360232b2530862b2530842b2530682b2530622b2530482b2530422b2530262b2530242b4f60a52b4f60a32b82008a2b82006a2b82004a2b82002a2b92e0ab2ba000822ba000642ba000532ba000462ba000352ba000282ba3c0a82ba3c0a62ba3c0a42ba3c0a22bbc20582bbc20562bbc20542bbc20522bbc20382bbc20362bbc20342bbc20322bd6605a2bd6603a2be080972c5f40792d5ba0052d5ba0032e47b0082e47b0062e47b0042e47b0022e7e100a301ca087301ca067301ca047301ca0273038c0893038c0693038c0493038c0293056c0593056c0393094a0573094a03730bc00a930dbe0a731cdc00932024007381f801039ef001839ef001639ef001439ef00123a3a00153a3a00133aa3001a3d9100193e978017,
  0x173480601e9d40501e9d40301f2410701f67c0901fa480801fa480201fea58a01fff70402007e010246560642512d06125a7e06825a7e06225ed4067263ed065263ed063267ad06926a9b06a2bb7a0142bf1c0912c3cc0542c3cc0342c6060812c6060212c6f60182c6f60122c7320842c7320242c95a0192ca5c0412cab60512cab60312cb2e0942cbc40572cbc40372ceee0522ceee0382cf0c0742cf2a0a42cf480582cf480322cfc00822cfc00532cfc00352cfc00282d09209a2d0920982d0920922d14605a2d14603a2d2720952d2720932d3da0592d3da0392d4340872d4340272d5ba0a72d69b0a12d6e60782d6e60722d7040482d7040422d7130a82d7130a22d8378ab2d95c08a2d95c02a2d9d401a2daa30152daa30132dab20972dab507a2dc2c0472dea20752dea20732df1a0832df1a0252df290a52df290a32df380172df740852df740232dfdd0a92e0fa0712e14504a2e2260892e2260292e3ca0452e3ca0432ea750792ec940493265a01632fba05632fba0363319a0463324e096332e4086332e402633afa07633f7d0a639af400739d4c0043a3280053a3280033a7d80083a7d80023adf000a3b1380093b3900013ff44006]⟩

theorem rack8227_ok : rack8227.valid ledger8227 ranks8227=true := by kernel_check_true

def state8227_0000 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,6),(6,1,7)],[0,2,4],1128579072⟩

theorem verified8227_0000 : state8227_0000.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0000 (by kernel_check_true)

def state8227_0001 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,6),(6,1,9)],[0,2,4],1107197952⟩

theorem verified8227_0001 : state8227_0001.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0001 (by kernel_check_true)

def state8227_0002 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,4),(3,0,2),(5,0,8),(7,0,6),(6,1,10)],[0,2,4],1089748992⟩

theorem verified8227_0002 : state8227_0002.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0002 (by kernel_check_true)

def state8227_0003 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,6),(6,1,3)],[0,2,4],1088458752⟩

theorem verified8227_0003 : state8227_0003.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0003 (by kernel_check_true)

def state8227_0004 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,6),(6,1,2)],[0,2,4],1084710912⟩

theorem verified8227_0004 : state8227_0004.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0004 (by kernel_check_true)

def state8227_0005 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,6)],[0,2,4,6],932339712⟩

private def saved8227_0005 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0000 verified8227_0000 (
    PriceSearch.Saved.insert state8227_0001 verified8227_0001 (
    PriceSearch.Saved.insert state8227_0002 verified8227_0002 (
    PriceSearch.Saved.insert state8227_0003 verified8227_0003 (
    PriceSearch.Saved.insert state8227_0004 verified8227_0004 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0005 : state8227_0005.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0005 state8227_0005 (by kernel_check_true)

def state8227_0006 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,8),(7,0,10)],[0,2,4,6],881805312⟩

theorem verified8227_0006 : state8227_0006.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0006 (by kernel_check_true)

def state8227_0007 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,2)],[0,2,4,6],877719552⟩

theorem verified8227_0007 : state8227_0007.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0007 (by kernel_check_true)

def state8227_0008 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,1)],[0,2,4,6],878702592⟩

theorem verified8227_0008 : state8227_0008.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0008 (by kernel_check_true)

def state8227_0009 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,5)],[0,2,4,6],877596672⟩

theorem verified8227_0009 : state8227_0009.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0009 (by kernel_check_true)

def state8227_0010 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,3)],[0,2,4,6],877596672⟩

theorem verified8227_0010 : state8227_0010.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0010 (by kernel_check_true)

def state8227_0011 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,9)],[0,2,4,6],877166592⟩

theorem verified8227_0011 : state8227_0011.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0011 (by kernel_check_true)

def state8227_0012 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,7)],[0,2,4,6],878272512⟩

theorem verified8227_0012 : state8227_0012.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0012 (by kernel_check_true)

def state8227_0013 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,8)],[0,2,4,6],877719552⟩

theorem verified8227_0013 : state8227_0013.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0013 (by kernel_check_true)

def state8227_0014 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,0,4)],[0,2,4,6],862076928⟩

theorem verified8227_0014 : state8227_0014.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0014 (by kernel_check_true)

def state8227_0015 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,8),(7,10,6)],[0,2,4,6],832806912⟩

theorem verified8227_0015 : state8227_0015.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0015 (by kernel_check_true)

def state8227_0016 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,7,6)],[0,2,4,6],830472192⟩

theorem verified8227_0016 : state8227_0016.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0016 (by kernel_check_true)

def state8227_0017 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,4,6)],[0,2,4,6],825311232⟩

theorem verified8227_0017 : state8227_0017.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0017 (by kernel_check_true)

def state8227_0018 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,8),(7,9,6)],[0,2,4,6],828690432⟩

theorem verified8227_0018 : state8227_0018.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0018 (by kernel_check_true)

def state8227_0019 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,1),(6,1,7)],[0,2,4,7],880238592⟩

theorem verified8227_0019 : state8227_0019.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0019 (by kernel_check_true)

def state8227_0020 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,1),(6,1,9)],[0,2,4,7],853389312⟩

theorem verified8227_0020 : state8227_0020.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0020 (by kernel_check_true)

def state8227_0021 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,1),(6,1,2)],[0,2,4,7],842385408⟩

theorem verified8227_0021 : state8227_0021.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0021 (by kernel_check_true)

def state8227_0022 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,1),(6,1,10)],[0,2,4,7],836886528⟩

theorem verified8227_0022 : state8227_0022.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0022 (by kernel_check_true)

def state8227_0023 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,1),(6,1,3)],[0,2,4,7],832585728⟩

theorem verified8227_0023 : state8227_0023.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0023 (by kernel_check_true)

def state8227_0024 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,9),(6,1,7)],[0,2,4,7],880730112⟩

theorem verified8227_0024 : state8227_0024.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0024 (by kernel_check_true)

def state8227_0025 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,9),(6,1,9)],[0,2,4,7],855539712⟩

theorem verified8227_0025 : state8227_0025.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0025 (by kernel_check_true)

def state8227_0026 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,9),(6,1,10)],[0,2,4,7],836923392⟩

theorem verified8227_0026 : state8227_0026.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0026 (by kernel_check_true)

def state8227_0027 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,9),(6,1,3)],[0,2,4,7],834650112⟩

theorem verified8227_0027 : state8227_0027.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0027 (by kernel_check_true)

def state8227_0028 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,9),(6,1,5)],[0,2,4,7],839503872⟩

theorem verified8227_0028 : state8227_0028.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0028 (by kernel_check_true)

def state8227_0029 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,7),(7,0,6)],[0,2,4],1084065792⟩

theorem verified8227_0029 : state8227_0029.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0029 (by kernel_check_true)

def state8227_0030 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,7)],[0,2,4,7],882020352⟩

private def saved8227_0030 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0029 verified8227_0029 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0030 : state8227_0030.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0030 state8227_0030 (by kernel_check_true)

def state8227_0031 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,9)],[0,2,4,7],858642432⟩

theorem verified8227_0031 : state8227_0031.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0031 (by kernel_check_true)

def state8227_0032 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,4),(3,0,2),(5,0,10),(6,1,11)],[0,2,4,7],838013952⟩

theorem verified8227_0032 : state8227_0032.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0032 (by kernel_check_true)

def state8227_0033 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,10)],[0,2,4,7],835795968⟩

theorem verified8227_0033 : state8227_0033.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0033 (by kernel_check_true)

def state8227_0034 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,3)],[0,2,4,7],836579328⟩

theorem verified8227_0034 : state8227_0034.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0034 (by kernel_check_true)

def state8227_0035 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,5)],[0,2,4,7],838361088⟩

theorem verified8227_0035 : state8227_0035.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0035 (by kernel_check_true)

def state8227_0036 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,2)],[0,2,4,7],831541248⟩

theorem verified8227_0036 : state8227_0036.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0036 (by kernel_check_true)

def state8227_0037 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,4)],[0,2,4,7],831925248⟩

theorem verified8227_0037 : state8227_0037.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0037 (by kernel_check_true)

def state8227_0038 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,10),(6,1,6)],[0,2,4,7],834044928⟩

theorem verified8227_0038 : state8227_0038.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0038 (by kernel_check_true)

def state8227_0039 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,4),(6,1,7)],[0,2,4,7],875507712⟩

theorem verified8227_0039 : state8227_0039.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0039 (by kernel_check_true)

def state8227_0040 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,4),(6,1,10)],[0,2,4,7],831240192⟩

theorem verified8227_0040 : state8227_0040.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0040 (by kernel_check_true)

def state8227_0041 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,4),(6,1,9)],[0,2,4,7],851546112⟩

theorem verified8227_0041 : state8227_0041.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0041 (by kernel_check_true)

def state8227_0042 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,4),(6,1,3)],[0,2,4,7],830650368⟩

theorem verified8227_0042 : state8227_0042.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0042 (by kernel_check_true)

def state8227_0043 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,6),(6,1,7)],[0,2,4,7],880668672⟩

theorem verified8227_0043 : state8227_0043.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0043 (by kernel_check_true)

def state8227_0044 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,6),(6,1,9)],[0,2,4,7],860393472⟩

theorem verified8227_0044 : state8227_0044.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0044 (by kernel_check_true)

def state8227_0045 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,6),(6,1,10)],[0,2,4,7],838453248⟩

theorem verified8227_0045 : state8227_0045.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0045 (by kernel_check_true)

def state8227_0046 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,6),(6,1,3)],[0,2,4,7],836886528⟩

theorem verified8227_0046 : state8227_0046.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0046 (by kernel_check_true)

def state8227_0047 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,6),(6,1,5)],[0,2,4,7],839467008⟩

theorem verified8227_0047 : state8227_0047.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0047 (by kernel_check_true)

def state8227_0048 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,6),(6,1,2)],[0,2,4,7],830158848⟩

theorem verified8227_0048 : state8227_0048.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0048 (by kernel_check_true)

def state8227_0049 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,3),(6,1,7)],[0,2,4,7],878825472⟩

theorem verified8227_0049 : state8227_0049.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0049 (by kernel_check_true)

def state8227_0050 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,3),(6,1,9)],[0,2,4,7],852774912⟩

theorem verified8227_0050 : state8227_0050.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0050 (by kernel_check_true)

def state8227_0051 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,3),(6,1,10)],[0,2,4,7],833000448⟩

theorem verified8227_0051 : state8227_0051.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0051 (by kernel_check_true)

def state8227_0052 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,3),(6,1,5)],[0,2,4,7],832524288⟩

theorem verified8227_0052 : state8227_0052.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0052 (by kernel_check_true)

def state8227_0053 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,5),(6,1,7)],[0,2,4,7],877535232⟩

theorem verified8227_0053 : state8227_0053.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0053 (by kernel_check_true)

def state8227_0054 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,5),(6,1,9)],[0,2,4,7],856829952⟩

theorem verified8227_0054 : state8227_0054.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0054 (by kernel_check_true)

def state8227_0055 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,5),(6,1,10)],[0,2,4,7],834536448⟩

theorem verified8227_0055 : state8227_0055.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0055 (by kernel_check_true)

def state8227_0056 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,5),(6,1,3)],[0,2,4,7],832278528⟩

theorem verified8227_0056 : state8227_0056.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0056 (by kernel_check_true)

def state8227_0057 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,5),(6,1,5)],[0,2,4,7],831817728⟩

theorem verified8227_0057 : state8227_0057.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0057 (by kernel_check_true)

def state8227_0058 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,7),(6,1,7)],[0,2,4,7],877166592⟩

theorem verified8227_0058 : state8227_0058.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0058 (by kernel_check_true)

def state8227_0059 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,7),(6,1,9)],[0,2,4,7],855601152⟩

theorem verified8227_0059 : state8227_0059.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0059 (by kernel_check_true)

def state8227_0060 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,2),(5,0,7),(6,1,10)],[0,2,4,7],835027968⟩

theorem verified8227_0060 : state8227_0060.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0060 (by kernel_check_true)

def state8227_0061 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,7),(6,1,3)],[0,2,4,7],834336768⟩

theorem verified8227_0061 : state8227_0061.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0061 (by kernel_check_true)

def state8227_0062 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,2),(5,0,7),(6,1,5)],[0,2,4,7],833783808⟩

theorem verified8227_0062 : state8227_0062.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0062 (by kernel_check_true)

def state8227_0063 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,8)],[0,2,4,6,7],715702272⟩

private def saved8227_0063 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0005 verified8227_0005 (
    PriceSearch.Saved.insert state8227_0006 verified8227_0006 (
    PriceSearch.Saved.insert state8227_0007 verified8227_0007 (
    PriceSearch.Saved.insert state8227_0008 verified8227_0008 (
    PriceSearch.Saved.insert state8227_0009 verified8227_0009 (
    PriceSearch.Saved.insert state8227_0010 verified8227_0010 (
    PriceSearch.Saved.insert state8227_0011 verified8227_0011 (
    PriceSearch.Saved.insert state8227_0012 verified8227_0012 (
    PriceSearch.Saved.insert state8227_0013 verified8227_0013 (
    PriceSearch.Saved.insert state8227_0014 verified8227_0014 (
    PriceSearch.Saved.insert state8227_0015 verified8227_0015 (
    PriceSearch.Saved.insert state8227_0016 verified8227_0016 (
    PriceSearch.Saved.insert state8227_0017 verified8227_0017 (
    PriceSearch.Saved.insert state8227_0018 verified8227_0018 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))

theorem verified8227_0063 : state8227_0063.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0063 state8227_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0064 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,5)],[0,2,4,6,7],665444352⟩

private def saved8227_0064 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0053 verified8227_0053 (
    PriceSearch.Saved.insert state8227_0054 verified8227_0054 (
    PriceSearch.Saved.insert state8227_0055 verified8227_0055 (
    PriceSearch.Saved.insert state8227_0056 verified8227_0056 (
    PriceSearch.Saved.insert state8227_0057 verified8227_0057 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0064 : state8227_0064.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0064 state8227_0064 (by kernel_check_true)

def state8227_0065 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,0,10)],[0,2,4,6,7],667564032⟩

private def saved8227_0065 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0030 verified8227_0030 (
    PriceSearch.Saved.insert state8227_0031 verified8227_0031 (
    PriceSearch.Saved.insert state8227_0032 verified8227_0032 (
    PriceSearch.Saved.insert state8227_0033 verified8227_0033 (
    PriceSearch.Saved.insert state8227_0034 verified8227_0034 (
    PriceSearch.Saved.insert state8227_0035 verified8227_0035 (
    PriceSearch.Saved.insert state8227_0036 verified8227_0036 (
    PriceSearch.Saved.insert state8227_0037 verified8227_0037 (
    PriceSearch.Saved.insert state8227_0038 verified8227_0038 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0065 : state8227_0065.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0065 state8227_0065 (by kernel_check_true)

def state8227_0066 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,6)],[0,2,4,6,7],665690112⟩

private def saved8227_0066 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0043 verified8227_0043 (
    PriceSearch.Saved.insert state8227_0044 verified8227_0044 (
    PriceSearch.Saved.insert state8227_0045 verified8227_0045 (
    PriceSearch.Saved.insert state8227_0046 verified8227_0046 (
    PriceSearch.Saved.insert state8227_0047 verified8227_0047 (
    PriceSearch.Saved.insert state8227_0048 verified8227_0048 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))

theorem verified8227_0066 : state8227_0066.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0066 state8227_0066 (by kernel_check_true)

def state8227_0067 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,9)],[0,2,4,6,7],661512192⟩

private def saved8227_0067 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0024 verified8227_0024 (
    PriceSearch.Saved.insert state8227_0025 verified8227_0025 (
    PriceSearch.Saved.insert state8227_0026 verified8227_0026 (
    PriceSearch.Saved.insert state8227_0027 verified8227_0027 (
    PriceSearch.Saved.insert state8227_0028 verified8227_0028 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0067 : state8227_0067.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0067 state8227_0067 (by kernel_check_true)

def state8227_0068 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,1)],[0,2,4,6,7],665260032⟩

private def saved8227_0068 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0019 verified8227_0019 (
    PriceSearch.Saved.insert state8227_0020 verified8227_0020 (
    PriceSearch.Saved.insert state8227_0021 verified8227_0021 (
    PriceSearch.Saved.insert state8227_0022 verified8227_0022 (
    PriceSearch.Saved.insert state8227_0023 verified8227_0023 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0068 : state8227_0068.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0068 state8227_0068 (by kernel_check_true)

def state8227_0069 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,3)],[0,2,4,6,7],660897792⟩

private def saved8227_0069 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0049 verified8227_0049 (
    PriceSearch.Saved.insert state8227_0050 verified8227_0050 (
    PriceSearch.Saved.insert state8227_0051 verified8227_0051 (
    PriceSearch.Saved.insert state8227_0052 verified8227_0052 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_0069 : state8227_0069.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0069 state8227_0069 (by kernel_check_true)

def state8227_0070 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,4)],[0,2,4,6,7],658378752⟩

private def saved8227_0070 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0039 verified8227_0039 (
    PriceSearch.Saved.insert state8227_0040 verified8227_0040 (
    PriceSearch.Saved.insert state8227_0041 verified8227_0041 (
    PriceSearch.Saved.insert state8227_0042 verified8227_0042 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_0070 : state8227_0070.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0070 state8227_0070 (by kernel_check_true)

def state8227_0071 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,7)],[0,2,4,6,7],663232512⟩

private def saved8227_0071 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0058 verified8227_0058 (
    PriceSearch.Saved.insert state8227_0059 verified8227_0059 (
    PriceSearch.Saved.insert state8227_0060 verified8227_0060 (
    PriceSearch.Saved.insert state8227_0061 verified8227_0061 (
    PriceSearch.Saved.insert state8227_0062 verified8227_0062 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0071 : state8227_0071.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0071 state8227_0071 (by kernel_check_true)

def state8227_0072 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,8)],[0,2,4,6,7],618596352⟩

theorem verified8227_0072 : state8227_0072.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0072 (by kernel_check_true)

def state8227_0073 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,0,2)],[0,2,4,6,7],644370432⟩

theorem verified8227_0073 : state8227_0073.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0073 (by kernel_check_true)

def state8227_0074 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,8)],[0,2,4,6,7],614879232⟩

theorem verified8227_0074 : state8227_0074.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0074 (by kernel_check_true)

def state8227_0075 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,8)],[0,2,4,6,7],614633472⟩

theorem verified8227_0075 : state8227_0075.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0075 (by kernel_check_true)

def state8227_0076 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,9,8)],[0,2,4,6,7],615247872⟩

theorem verified8227_0076 : state8227_0076.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0076 (by kernel_check_true)

def state8227_0077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,5,8)],[0,2,4,6,7],610332672⟩

theorem verified8227_0077 : state8227_0077.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0077 (by kernel_check_true)

def state8227_0078 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,3,8)],[0,2,4,6,7],612913152⟩

theorem verified8227_0078 : state8227_0078.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0078 (by kernel_check_true)

def state8227_0079 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,4,8)],[0,2,4,6,7],610455552⟩

theorem verified8227_0079 : state8227_0079.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0079 (by kernel_check_true)

def state8227_0080 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,6,8)],[0,2,4,6,7],609964032⟩

theorem verified8227_0080 : state8227_0080.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0080 (by kernel_check_true)

def state8227_0081 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,1,8)],[0,2,4,6,7],604065792⟩

theorem verified8227_0081 : state8227_0081.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0081 (by kernel_check_true)

def state8227_0082 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,4),(3,0,2),(5,10,11)],[0,2,4,6,7],557048832⟩

theorem verified8227_0082 : state8227_0082.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0082 (by kernel_check_true)

def state8227_0083 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,9)],[0,2,4,6,7],557125632⟩

theorem verified8227_0083 : state8227_0083.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0083 (by kernel_check_true)

def state8227_0084 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,7,10)],[0,2,4,6,7],555927552⟩

theorem verified8227_0084 : state8227_0084.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0084 (by kernel_check_true)

def state8227_0085 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,1,10)],[0,2,4,6,7],553869312⟩

theorem verified8227_0085 : state8227_0085.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0085 (by kernel_check_true)

def state8227_0086 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,4,10)],[0,2,4,6,7],554360832⟩

theorem verified8227_0086 : state8227_0086.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0086 (by kernel_check_true)

def state8227_0087 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,6,10)],[0,2,4,6,7],555835392⟩

theorem verified8227_0087 : state8227_0087.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0087 (by kernel_check_true)

def state8227_0088 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,3,10)],[0,2,4,6,7],556849152⟩

theorem verified8227_0088 : state8227_0088.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0088 (by kernel_check_true)

def state8227_0089 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,5,10)],[0,2,4,6,7],553746432⟩

theorem verified8227_0089 : state8227_0089.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0089 (by kernel_check_true)

def state8227_0090 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,9,10)],[0,2,4,6,7],556972032⟩

theorem verified8227_0090 : state8227_0090.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0090 (by kernel_check_true)

def state8227_0091 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,4)],[0,2,4,6,7],559736832⟩

theorem verified8227_0091 : state8227_0091.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0091 (by kernel_check_true)

def state8227_0092 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,6)],[0,2,4,6,7],558262272⟩

theorem verified8227_0092 : state8227_0092.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0092 (by kernel_check_true)

def state8227_0093 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,1)],[0,2,4,6,7],560228352⟩

theorem verified8227_0093 : state8227_0093.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0093 (by kernel_check_true)

def state8227_0094 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,4,9)],[0,2,4,6,7],553930752⟩

theorem verified8227_0094 : state8227_0094.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0094 (by kernel_check_true)

def state8227_0095 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,6,9)],[0,2,4,6,7],554545152⟩

theorem verified8227_0095 : state8227_0095.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0095 (by kernel_check_true)

def state8227_0096 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,4,3)],[0,2,4,6,7],553623552⟩

theorem verified8227_0096 : state8227_0096.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0096 (by kernel_check_true)

def state8227_0097 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,4,5)],[0,2,4,6,7],554360832⟩

theorem verified8227_0097 : state8227_0097.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0097 (by kernel_check_true)

def state8227_0098 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,6,3)],[0,2,4,6,7],553623552⟩

theorem verified8227_0098 : state8227_0098.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0098 (by kernel_check_true)

def state8227_0099 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,3)],[0,2,4,6,7],554422272⟩

theorem verified8227_0099 : state8227_0099.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0099 (by kernel_check_true)

def state8227_0100 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,4)],[0,2,4,6,7],556019712⟩

theorem verified8227_0100 : state8227_0100.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0100 (by kernel_check_true)

def state8227_0101 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,6)],[0,2,4,6,7],555589632⟩

theorem verified8227_0101 : state8227_0101.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0101 (by kernel_check_true)

def state8227_0102 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,6,7)],[0,2,4,6,7],555405312⟩

theorem verified8227_0102 : state8227_0102.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0102 (by kernel_check_true)

def state8227_0103 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,3,9)],[0,2,4,6,7],555651072⟩

theorem verified8227_0103 : state8227_0103.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0103 (by kernel_check_true)

def state8227_0104 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,9,3)],[0,2,4,6,7],555896832⟩

theorem verified8227_0104 : state8227_0104.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0104 (by kernel_check_true)

def state8227_0105 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,9,6)],[0,2,4,6,7],556818432⟩

theorem verified8227_0105 : state8227_0105.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0105 (by kernel_check_true)

def state8227_0106 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,6,4)],[0,2,4,6,7],555773952⟩

theorem verified8227_0106 : state8227_0106.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0106 (by kernel_check_true)

def state8227_0107 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,5,6)],[0,2,4,6,7],553684992⟩

theorem verified8227_0107 : state8227_0107.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0107 (by kernel_check_true)

def state8227_0108 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,3,6)],[0,2,4,6,7],555651072⟩

theorem verified8227_0108 : state8227_0108.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0108 (by kernel_check_true)

def state8227_0109 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,3,7)],[0,2,4,6,7],556265472⟩

theorem verified8227_0109 : state8227_0109.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0109 (by kernel_check_true)

def state8227_0110 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,5,7)],[0,2,4,6,7],554975232⟩

theorem verified8227_0110 : state8227_0110.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0110 (by kernel_check_true)

def state8227_0111 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,1,7)],[0,2,4,6,7],553316352⟩

theorem verified8227_0111 : state8227_0111.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0111 (by kernel_check_true)

def state8227_0112 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,3)],[0,2,4,6,7],557248512⟩

theorem verified8227_0112 : state8227_0112.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0112 (by kernel_check_true)

def state8227_0113 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,5)],[0,2,4,6,7],560351232⟩

theorem verified8227_0113 : state8227_0113.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0113 (by kernel_check_true)

def state8227_0114 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,9)],[0,2,4,6,7],564682752⟩

theorem verified8227_0114 : state8227_0114.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0114 (by kernel_check_true)

def state8227_0115 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,4)],[0,2,4,6,7],557924352⟩

theorem verified8227_0115 : state8227_0115.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0115 (by kernel_check_true)

def state8227_0116 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,6)],[0,2,4,6,7],559460352⟩

theorem verified8227_0116 : state8227_0116.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0116 (by kernel_check_true)

def state8227_0117 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,9,4)],[0,2,4,6,7],559153152⟩

theorem verified8227_0117 : state8227_0117.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0117 (by kernel_check_true)

def state8227_0118 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,3,4)],[0,2,4,6,7],558600192⟩

theorem verified8227_0118 : state8227_0118.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0118 (by kernel_check_true)

def state8227_0119 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,2,10)],[0,2,4,6,7],562071552⟩

theorem verified8227_0119 : state8227_0119.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0119 (by kernel_check_true)

def state8227_0120 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,2),(5,10,7)],[0,2,4,6,7],558170112⟩

theorem verified8227_0120 : state8227_0120.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0120 (by kernel_check_true)

def state8227_0121 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,9)],[0,2,4,6,7],557617152⟩

theorem verified8227_0121 : state8227_0121.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0121 (by kernel_check_true)

def state8227_0122 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,3)],[0,2,4,6,7],558661632⟩

theorem verified8227_0122 : state8227_0122.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0122 (by kernel_check_true)

def state8227_0123 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,5)],[0,2,4,6,7],560934912⟩

theorem verified8227_0123 : state8227_0123.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0123 (by kernel_check_true)

def state8227_0124 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,1)],[0,2,4,6,7],557432832⟩

theorem verified8227_0124 : state8227_0124.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0124 (by kernel_check_true)

def state8227_0125 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,6,5)],[0,2,4,6,7],557862912⟩

theorem verified8227_0125 : state8227_0125.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0125 (by kernel_check_true)

def state8227_0126 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,7,5)],[0,2,4,6,7],559337472⟩

theorem verified8227_0126 : state8227_0126.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0126 (by kernel_check_true)

def state8227_0127 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,7)],[0,2,4,6,7],561057792⟩

theorem verified8227_0127 : state8227_0127.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0128 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,9,7)],[0,2,4,6,7],559706112⟩

theorem verified8227_0128 : state8227_0128.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0128 (by kernel_check_true)

def state8227_0129 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,9,5)],[0,2,4,6,7],557985792⟩

theorem verified8227_0129 : state8227_0129.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0129 (by kernel_check_true)

def state8227_0130 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,3,5)],[0,2,4,6,7],558292992⟩

theorem verified8227_0130 : state8227_0130.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0130 (by kernel_check_true)

def state8227_0131 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,2,1)],[0,2,4,6,7],557740032⟩

theorem verified8227_0131 : state8227_0131.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0131 (by kernel_check_true)

def state8227_0132 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,1,5)],[0,2,4,6,7],552333312⟩

theorem verified8227_0132 : state8227_0132.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0132 (by kernel_check_true)

def state8227_0133 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,2),(5,4,7)],[0,2,4,6,7],552886272⟩

theorem verified8227_0133 : state8227_0133.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0133 (by kernel_check_true)

def state8227_0134 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,1),(5,0,8),(6,1,7)],[0,2,4,7],880238592⟩

theorem verified8227_0134 : state8227_0134.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0134 (by kernel_check_true)

def state8227_0135 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,1),(5,0,8),(6,1,9)],[0,2,4,7],853389312⟩

theorem verified8227_0135 : state8227_0135.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0135 (by kernel_check_true)

def state8227_0136 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,1),(5,0,8),(6,1,8)],[0,2,4,7],842385408⟩

theorem verified8227_0136 : state8227_0136.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0136 (by kernel_check_true)

def state8227_0137 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,1),(5,0,8),(6,1,10)],[0,2,4,7],836886528⟩

theorem verified8227_0137 : state8227_0137.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0137 (by kernel_check_true)

def state8227_0138 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,1),(5,0,8),(6,1,3)],[0,2,4,7],838453248⟩

theorem verified8227_0138 : state8227_0138.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0138 (by kernel_check_true)

def state8227_0139 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,8)],[0,2,4,6,7],665260032⟩

private def saved8227_0139 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0134 verified8227_0134 (
    PriceSearch.Saved.insert state8227_0135 verified8227_0135 (
    PriceSearch.Saved.insert state8227_0136 verified8227_0136 (
    PriceSearch.Saved.insert state8227_0137 verified8227_0137 (
    PriceSearch.Saved.insert state8227_0138 verified8227_0138 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0139 : state8227_0139.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0139 state8227_0139 (by kernel_check_true)

def state8227_0140 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,7)],[0,2,4,6,7],634318848⟩

theorem verified8227_0140 : state8227_0140.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0140 (by kernel_check_true)

def state8227_0141 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,1),(5,0,10)],[0,2,4,6,7],617192448⟩

theorem verified8227_0141 : state8227_0141.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0141 (by kernel_check_true)

def state8227_0142 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,6)],[0,2,4,6,7],613644288⟩

theorem verified8227_0142 : state8227_0142.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0142 (by kernel_check_true)

def state8227_0143 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,9)],[0,2,4,6,7],611131392⟩

theorem verified8227_0143 : state8227_0143.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0143 (by kernel_check_true)

def state8227_0144 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,4)],[0,2,4,6,7],613343232⟩

theorem verified8227_0144 : state8227_0144.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0144 (by kernel_check_true)

def state8227_0145 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,5)],[0,2,4,6,7],613644288⟩

theorem verified8227_0145 : state8227_0145.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0145 (by kernel_check_true)

def state8227_0146 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,3)],[0,2,4,6,7],608329728⟩

theorem verified8227_0146 : state8227_0146.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0146 (by kernel_check_true)

def state8227_0147 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,2)],[0,2,4,6,7],610019328⟩

theorem verified8227_0147 : state8227_0147.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0147 (by kernel_check_true)

def state8227_0148 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,1),(5,10,8)],[0,2,4,6,7],568369152⟩

theorem verified8227_0148 : state8227_0148.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0148 (by kernel_check_true)

def state8227_0149 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,1),(5,0,1)],[0,2,4,6,7],595027968⟩

theorem verified8227_0149 : state8227_0149.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0149 (by kernel_check_true)

def state8227_0150 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,9),(5,0,8),(6,1,7)],[0,2,4,7],880730112⟩

theorem verified8227_0150 : state8227_0150.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0150 (by kernel_check_true)

def state8227_0151 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,9),(5,0,8),(6,1,9)],[0,2,4,7],855539712⟩

theorem verified8227_0151 : state8227_0151.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0151 (by kernel_check_true)

def state8227_0152 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,9),(5,0,8),(6,1,10)],[0,2,4,7],836923392⟩

theorem verified8227_0152 : state8227_0152.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0152 (by kernel_check_true)

def state8227_0153 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,9),(5,0,8),(6,1,5)],[0,2,4,7],834650112⟩

theorem verified8227_0153 : state8227_0153.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0153 (by kernel_check_true)

def state8227_0154 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,9),(5,0,8),(6,1,3)],[0,2,4,7],839503872⟩

theorem verified8227_0154 : state8227_0154.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0154 (by kernel_check_true)

def state8227_0155 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,8)],[0,2,4,6,7],661512192⟩

private def saved8227_0155 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0150 verified8227_0150 (
    PriceSearch.Saved.insert state8227_0151 verified8227_0151 (
    PriceSearch.Saved.insert state8227_0152 verified8227_0152 (
    PriceSearch.Saved.insert state8227_0153 verified8227_0153 (
    PriceSearch.Saved.insert state8227_0154 verified8227_0154 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0155 : state8227_0155.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0155 state8227_0155 (by kernel_check_true)

def state8227_0156 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,9),(5,0,10)],[0,2,4,6,7],613036032⟩

theorem verified8227_0156 : state8227_0156.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0156 (by kernel_check_true)

def state8227_0157 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,6)],[0,2,4,6,7],613527552⟩

theorem verified8227_0157 : state8227_0157.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0157 (by kernel_check_true)

def state8227_0158 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,1)],[0,2,4,6,7],611131392⟩

theorem verified8227_0158 : state8227_0158.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0158 (by kernel_check_true)

def state8227_0159 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,4)],[0,2,4,6,7],610271232⟩

theorem verified8227_0159 : state8227_0159.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0159 (by kernel_check_true)

def state8227_0160 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,5)],[0,2,4,6,7],612790272⟩

theorem verified8227_0160 : state8227_0160.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0160 (by kernel_check_true)

def state8227_0161 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,3)],[0,2,4,6,7],608299008⟩

theorem verified8227_0161 : state8227_0161.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0161 (by kernel_check_true)

def state8227_0162 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,7)],[0,2,4,6,7],611069952⟩

theorem verified8227_0162 : state8227_0162.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0162 (by kernel_check_true)

def state8227_0163 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,2)],[0,2,4,6,7],608428032⟩

theorem verified8227_0163 : state8227_0163.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0163 (by kernel_check_true)

def state8227_0164 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,0,9)],[0,2,4,6,7],588398592⟩

theorem verified8227_0164 : state8227_0164.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0164 (by kernel_check_true)

def state8227_0165 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,9),(5,10,8)],[0,2,4,6,7],562593792⟩

theorem verified8227_0165 : state8227_0165.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0165 (by kernel_check_true)

def state8227_0166 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,9),(5,7,8)],[0,2,4,6,7],556879872⟩

theorem verified8227_0166 : state8227_0166.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0166 (by kernel_check_true)

def state8227_0167 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,7),(7,0,6)],[0,2,4],1084065792⟩

theorem verified8227_0167 : state8227_0167.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0167 (by kernel_check_true)

def state8227_0168 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,7)],[0,2,4,7],882020352⟩

private def saved8227_0168 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0167 verified8227_0167 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0168 : state8227_0168.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0168 state8227_0168 (by kernel_check_true)

def state8227_0169 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,9)],[0,2,4,7],858642432⟩

theorem verified8227_0169 : state8227_0169.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0169 (by kernel_check_true)

def state8227_0170 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,4),(3,0,10),(5,0,8),(6,1,11)],[0,2,4,7],838013952⟩

theorem verified8227_0170 : state8227_0170.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0170 (by kernel_check_true)

def state8227_0171 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,10)],[0,2,4,7],835795968⟩

theorem verified8227_0171 : state8227_0171.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0171 (by kernel_check_true)

def state8227_0172 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,3)],[0,2,4,7],838361088⟩

theorem verified8227_0172 : state8227_0172.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0172 (by kernel_check_true)

def state8227_0173 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,5)],[0,2,4,7],836579328⟩

theorem verified8227_0173 : state8227_0173.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0173 (by kernel_check_true)

def state8227_0174 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,2)],[0,2,4,7],833630208⟩

theorem verified8227_0174 : state8227_0174.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0174 (by kernel_check_true)

def state8227_0175 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,4)],[0,2,4,7],831925248⟩

theorem verified8227_0175 : state8227_0175.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0175 (by kernel_check_true)

def state8227_0176 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,10),(5,0,8),(6,1,6)],[0,2,4,7],834044928⟩

theorem verified8227_0176 : state8227_0176.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0176 (by kernel_check_true)

def state8227_0177 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,8)],[0,2,4,6,7],667564032⟩

private def saved8227_0177 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0168 verified8227_0168 (
    PriceSearch.Saved.insert state8227_0169 verified8227_0169 (
    PriceSearch.Saved.insert state8227_0170 verified8227_0170 (
    PriceSearch.Saved.insert state8227_0171 verified8227_0171 (
    PriceSearch.Saved.insert state8227_0172 verified8227_0172 (
    PriceSearch.Saved.insert state8227_0173 verified8227_0173 (
    PriceSearch.Saved.insert state8227_0174 verified8227_0174 (
    PriceSearch.Saved.insert state8227_0175 verified8227_0175 (
    PriceSearch.Saved.insert state8227_0176 verified8227_0176 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0177 : state8227_0177.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0177 state8227_0177 (by kernel_check_true)

def state8227_0178 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,4),(3,0,10),(5,0,11)],[0,2,4,6,7],619195392⟩

theorem verified8227_0178 : state8227_0178.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0178 (by kernel_check_true)

def state8227_0179 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,6)],[0,2,4,6,7],619763712⟩

theorem verified8227_0179 : state8227_0179.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0179 (by kernel_check_true)

def state8227_0180 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,7)],[0,2,4,6,7],616630272⟩

theorem verified8227_0180 : state8227_0180.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0180 (by kernel_check_true)

def state8227_0181 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,9)],[0,2,4,6,7],613036032⟩

theorem verified8227_0181 : state8227_0181.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0181 (by kernel_check_true)

def state8227_0182 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,1)],[0,2,4,6,7],617192448⟩

theorem verified8227_0182 : state8227_0182.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0182 (by kernel_check_true)

def state8227_0183 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,4)],[0,2,4,6,7],611930112⟩

theorem verified8227_0183 : state8227_0183.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0183 (by kernel_check_true)

def state8227_0184 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,3)],[0,2,4,6,7],613168128⟩

theorem verified8227_0184 : state8227_0184.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0184 (by kernel_check_true)

def state8227_0185 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,5)],[0,2,4,6,7],617951232⟩

theorem verified8227_0185 : state8227_0185.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0185 (by kernel_check_true)

def state8227_0186 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,2)],[0,2,4,6,7],614212608⟩

theorem verified8227_0186 : state8227_0186.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0186 (by kernel_check_true)

def state8227_0187 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,0,10)],[0,2,4,6,7],600649728⟩

theorem verified8227_0187 : state8227_0187.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0187 (by kernel_check_true)

def state8227_0188 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,4),(3,0,10),(5,11,8)],[0,2,4,6,7],566157312⟩

theorem verified8227_0188 : state8227_0188.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0188 (by kernel_check_true)

def state8227_0189 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,1,8)],[0,2,4,6,7],556511232⟩

theorem verified8227_0189 : state8227_0189.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0189 (by kernel_check_true)

def state8227_0190 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,10,8)],[0,2,4,6,7],566341632⟩

theorem verified8227_0190 : state8227_0190.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0190 (by kernel_check_true)

def state8227_0191 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,7,8)],[0,2,4,6,7],559828992⟩

theorem verified8227_0191 : state8227_0191.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0192 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,9,8)],[0,2,4,6,7],562655232⟩

theorem verified8227_0192 : state8227_0192.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0192 (by kernel_check_true)

def state8227_0193 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,10),(5,2,8)],[0,2,4,6,7],562255872⟩

theorem verified8227_0193 : state8227_0193.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0193 (by kernel_check_true)

def state8227_0194 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,4),(6,1,7),(5,0,8)],[0,2,4,7],875507712⟩

theorem verified8227_0194 : state8227_0194.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0194 (by kernel_check_true)

def state8227_0195 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,4),(6,1,7),(5,0,10)],[0,2,4,7],823492608⟩

theorem verified8227_0195 : state8227_0195.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0195 (by kernel_check_true)

def state8227_0196 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,4),(6,1,7),(5,0,6)],[0,2,4,7],824690688⟩

theorem verified8227_0196 : state8227_0196.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0196 (by kernel_check_true)

def state8227_0197 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,4),(6,1,7),(5,0,7)],[0,2,4,7],820912128⟩

theorem verified8227_0197 : state8227_0197.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0197 (by kernel_check_true)

def state8227_0198 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,4),(6,1,7),(5,0,1)],[0,2,4,7],820389888⟩

theorem verified8227_0198 : state8227_0198.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0198 (by kernel_check_true)

def state8227_0199 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,4),(6,1,7),(5,0,9)],[0,2,4,7],819898368⟩

theorem verified8227_0199 : state8227_0199.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0199 (by kernel_check_true)

def state8227_0200 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,7)],[0,2,4,5,7],662249472⟩

private def saved8227_0200 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0194 verified8227_0194 (
    PriceSearch.Saved.insert state8227_0195 verified8227_0195 (
    PriceSearch.Saved.insert state8227_0196 verified8227_0196 (
    PriceSearch.Saved.insert state8227_0197 verified8227_0197 (
    PriceSearch.Saved.insert state8227_0198 verified8227_0198 (
    PriceSearch.Saved.insert state8227_0199 verified8227_0199 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))

theorem verified8227_0200 : state8227_0200.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0200 state8227_0200 (by kernel_check_true)

def state8227_0201 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,9)],[0,2,4,5,7],643448832⟩

theorem verified8227_0201 : state8227_0201.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0201 (by kernel_check_true)

def state8227_0202 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,4),(6,1,10)],[0,2,4,5,7],621616128⟩

theorem verified8227_0202 : state8227_0202.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0202 (by kernel_check_true)

def state8227_0203 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,5)],[0,2,4,5,7],620464128⟩

theorem verified8227_0203 : state8227_0203.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0203 (by kernel_check_true)

def state8227_0204 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,3)],[0,2,4,5,7],620126208⟩

theorem verified8227_0204 : state8227_0204.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0204 (by kernel_check_true)

def state8227_0205 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,2)],[0,2,4,5,7],615856128⟩

theorem verified8227_0205 : state8227_0205.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0205 (by kernel_check_true)

def state8227_0206 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,8)],[0,2,4,5,7],617269248⟩

theorem verified8227_0206 : state8227_0206.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0206 (by kernel_check_true)

def state8227_0207 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,4)],[0,2,4,5,7],612384768⟩

theorem verified8227_0207 : state8227_0207.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0207 (by kernel_check_true)

def state8227_0208 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,4),(6,1,6)],[0,2,4,5,7],618067968⟩

theorem verified8227_0208 : state8227_0208.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0208 (by kernel_check_true)

def state8227_0209 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,6),(5,0,8),(6,1,7)],[0,2,4,7],880668672⟩

theorem verified8227_0209 : state8227_0209.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0209 (by kernel_check_true)

def state8227_0210 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,6),(5,0,8),(6,1,9)],[0,2,4,7],860393472⟩

theorem verified8227_0210 : state8227_0210.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0210 (by kernel_check_true)

def state8227_0211 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,6),(5,0,8),(6,1,10)],[0,2,4,7],838453248⟩

theorem verified8227_0211 : state8227_0211.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0211 (by kernel_check_true)

def state8227_0212 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,6),(5,0,8),(6,1,3)],[0,2,4,7],839467008⟩

theorem verified8227_0212 : state8227_0212.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0212 (by kernel_check_true)

def state8227_0213 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,6),(5,0,8),(6,1,2)],[0,2,4,7],833568768⟩

theorem verified8227_0213 : state8227_0213.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0213 (by kernel_check_true)

def state8227_0214 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,6),(5,0,8),(6,1,5)],[0,2,4,7],836886528⟩

theorem verified8227_0214 : state8227_0214.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0214 (by kernel_check_true)

def state8227_0215 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,8)],[0,2,4,6,7],665690112⟩

private def saved8227_0215 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0209 verified8227_0209 (
    PriceSearch.Saved.insert state8227_0210 verified8227_0210 (
    PriceSearch.Saved.insert state8227_0211 verified8227_0211 (
    PriceSearch.Saved.insert state8227_0212 verified8227_0212 (
    PriceSearch.Saved.insert state8227_0213 verified8227_0213 (
    PriceSearch.Saved.insert state8227_0214 verified8227_0214 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))

theorem verified8227_0215 : state8227_0215.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0215 state8227_0215 (by kernel_check_true)

def state8227_0216 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,6),(5,0,10)],[0,2,4,6,7],619763712⟩

theorem verified8227_0216 : state8227_0216.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0216 (by kernel_check_true)

def state8227_0217 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,4)],[0,2,4,6,7],616353792⟩

theorem verified8227_0217 : state8227_0217.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0217 (by kernel_check_true)

def state8227_0218 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,9)],[0,2,4,6,7],613527552⟩

theorem verified8227_0218 : state8227_0218.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0218 (by kernel_check_true)

def state8227_0219 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,7)],[0,2,4,6,7],617644032⟩

theorem verified8227_0219 : state8227_0219.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0219 (by kernel_check_true)

def state8227_0220 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,1)],[0,2,4,6,7],613644288⟩

theorem verified8227_0220 : state8227_0220.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0220 (by kernel_check_true)

def state8227_0221 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,5)],[0,2,4,6,7],617828352⟩

theorem verified8227_0221 : state8227_0221.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0221 (by kernel_check_true)

def state8227_0222 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,3)],[0,2,4,6,7],612876288⟩

theorem verified8227_0222 : state8227_0222.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0222 (by kernel_check_true)

def state8227_0223 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,2)],[0,2,4,6,7],611923968⟩

theorem verified8227_0223 : state8227_0223.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0223 (by kernel_check_true)

def state8227_0224 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,6),(5,0,6)],[0,2,4,6,7],600526848⟩

theorem verified8227_0224 : state8227_0224.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0224 (by kernel_check_true)

def state8227_0225 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,6),(5,10,8)],[0,2,4,6,7],566833152⟩

theorem verified8227_0225 : state8227_0225.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0225 (by kernel_check_true)

def state8227_0226 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,3),(5,0,8),(6,1,7)],[0,2,4,7],877535232⟩

theorem verified8227_0226 : state8227_0226.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0226 (by kernel_check_true)

def state8227_0227 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,3),(5,0,8),(6,1,9)],[0,2,4,7],856829952⟩

theorem verified8227_0227 : state8227_0227.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0227 (by kernel_check_true)

def state8227_0228 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,3),(5,0,8),(6,1,10)],[0,2,4,7],834536448⟩

theorem verified8227_0228 : state8227_0228.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0228 (by kernel_check_true)

def state8227_0229 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,3),(5,0,8),(6,1,5)],[0,2,4,7],832278528⟩

theorem verified8227_0229 : state8227_0229.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0229 (by kernel_check_true)

def state8227_0230 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,3),(5,0,8),(6,1,3)],[0,2,4,7],831817728⟩

theorem verified8227_0230 : state8227_0230.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0230 (by kernel_check_true)

def state8227_0231 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,8)],[0,2,4,6,7],665444352⟩

private def saved8227_0231 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0226 verified8227_0226 (
    PriceSearch.Saved.insert state8227_0227 verified8227_0227 (
    PriceSearch.Saved.insert state8227_0228 verified8227_0228 (
    PriceSearch.Saved.insert state8227_0229 verified8227_0229 (
    PriceSearch.Saved.insert state8227_0230 verified8227_0230 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0231 : state8227_0231.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0231 state8227_0231 (by kernel_check_true)

def state8227_0232 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,3),(5,0,10)],[0,2,4,6,7],617951232⟩

theorem verified8227_0232 : state8227_0232.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0232 (by kernel_check_true)

def state8227_0233 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,4)],[0,2,4,6,7],610394112⟩

theorem verified8227_0233 : state8227_0233.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0233 (by kernel_check_true)

def state8227_0234 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,6)],[0,2,4,6,7],617828352⟩

theorem verified8227_0234 : state8227_0234.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0234 (by kernel_check_true)

def state8227_0235 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,7)],[0,2,4,6,7],613834752⟩

theorem verified8227_0235 : state8227_0235.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0235 (by kernel_check_true)

def state8227_0236 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,9)],[0,2,4,6,7],612790272⟩

theorem verified8227_0236 : state8227_0236.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0236 (by kernel_check_true)

def state8227_0237 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,1)],[0,2,4,6,7],613644288⟩

theorem verified8227_0237 : state8227_0237.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0237 (by kernel_check_true)

def state8227_0238 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,5)],[0,2,4,6,7],617637888⟩

theorem verified8227_0238 : state8227_0238.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0238 (by kernel_check_true)

def state8227_0239 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,2)],[0,2,4,6,7],611647488⟩

theorem verified8227_0239 : state8227_0239.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0239 (by kernel_check_true)

def state8227_0240 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,3),(5,0,3)],[0,2,4,6,7],592293888⟩

theorem verified8227_0240 : state8227_0240.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0240 (by kernel_check_true)

def state8227_0241 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,3),(5,10,8)],[0,2,4,6,7],565204992⟩

theorem verified8227_0241 : state8227_0241.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0241 (by kernel_check_true)

def state8227_0242 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,5),(5,0,8),(6,1,7)],[0,2,4,7],878825472⟩

theorem verified8227_0242 : state8227_0242.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0242 (by kernel_check_true)

def state8227_0243 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,5),(5,0,8),(6,1,9)],[0,2,4,7],852774912⟩

theorem verified8227_0243 : state8227_0243.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0243 (by kernel_check_true)

def state8227_0244 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,5),(5,0,8),(6,1,10)],[0,2,4,7],833000448⟩

theorem verified8227_0244 : state8227_0244.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0244 (by kernel_check_true)

def state8227_0245 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,5),(5,0,8),(6,1,3)],[0,2,4,7],832524288⟩

theorem verified8227_0245 : state8227_0245.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0245 (by kernel_check_true)

def state8227_0246 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,8)],[0,2,4,6,7],660897792⟩

private def saved8227_0246 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0242 verified8227_0242 (
    PriceSearch.Saved.insert state8227_0243 verified8227_0243 (
    PriceSearch.Saved.insert state8227_0244 verified8227_0244 (
    PriceSearch.Saved.insert state8227_0245 verified8227_0245 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_0246 : state8227_0246.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0246 state8227_0246 (by kernel_check_true)

def state8227_0247 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,5),(5,0,10)],[0,2,4,6,7],613168128⟩

theorem verified8227_0247 : state8227_0247.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0247 (by kernel_check_true)

def state8227_0248 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,6)],[0,2,4,6,7],612876288⟩

theorem verified8227_0248 : state8227_0248.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0248 (by kernel_check_true)

def state8227_0249 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,7)],[0,2,4,6,7],608544768⟩

theorem verified8227_0249 : state8227_0249.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0249 (by kernel_check_true)

def state8227_0250 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,9)],[0,2,4,6,7],608299008⟩

theorem verified8227_0250 : state8227_0250.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0250 (by kernel_check_true)

def state8227_0251 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,1)],[0,2,4,6,7],608329728⟩

theorem verified8227_0251 : state8227_0251.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0251 (by kernel_check_true)

def state8227_0252 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,4)],[0,2,4,6,7],606093312⟩

theorem verified8227_0252 : state8227_0252.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0252 (by kernel_check_true)

def state8227_0253 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,3)],[0,2,4,6,7],607008768⟩

theorem verified8227_0253 : state8227_0253.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0253 (by kernel_check_true)

def state8227_0254 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,2)],[0,2,4,6,7],606640128⟩

theorem verified8227_0254 : state8227_0254.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0254 (by kernel_check_true)

def state8227_0255 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,5),(5,0,5)],[0,2,4,6,7],592293888⟩

theorem verified8227_0255 : state8227_0255.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0256 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,5),(5,10,8)],[0,2,4,6,7],562163712⟩

theorem verified8227_0256 : state8227_0256.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0256 (by kernel_check_true)

def state8227_0257 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,8)],[0,2,4,6,7],644370432⟩

theorem verified8227_0257 : state8227_0257.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0257 (by kernel_check_true)

def state8227_0258 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,8),(5,0,10)],[0,2,4,6,7],614212608⟩

theorem verified8227_0258 : state8227_0258.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0258 (by kernel_check_true)

def state8227_0259 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,6)],[0,2,4,6,7],611923968⟩

theorem verified8227_0259 : state8227_0259.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0259 (by kernel_check_true)

def state8227_0260 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,9)],[0,2,4,6,7],608428032⟩

theorem verified8227_0260 : state8227_0260.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0260 (by kernel_check_true)

def state8227_0261 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,1)],[0,2,4,6,7],610019328⟩

theorem verified8227_0261 : state8227_0261.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0261 (by kernel_check_true)

def state8227_0262 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,5)],[0,2,4,6,7],611647488⟩

theorem verified8227_0262 : state8227_0262.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0262 (by kernel_check_true)

def state8227_0263 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,7)],[0,2,4,6,7],609650688⟩

theorem verified8227_0263 : state8227_0263.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0263 (by kernel_check_true)

def state8227_0264 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,4)],[0,2,4,6,7],605294592⟩

theorem verified8227_0264 : state8227_0264.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0264 (by kernel_check_true)

def state8227_0265 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,8),(5,0,3)],[0,2,4,6,7],606640128⟩

theorem verified8227_0265 : state8227_0265.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0265 (by kernel_check_true)

def state8227_0266 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,7),(5,0,8),(6,1,7)],[0,2,4,7],877166592⟩

theorem verified8227_0266 : state8227_0266.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0266 (by kernel_check_true)

def state8227_0267 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,7),(5,0,8),(6,1,9)],[0,2,4,7],855601152⟩

theorem verified8227_0267 : state8227_0267.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0267 (by kernel_check_true)

def state8227_0268 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(3,0,7),(5,0,8),(6,1,10)],[0,2,4,7],835027968⟩

theorem verified8227_0268 : state8227_0268.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0268 (by kernel_check_true)

def state8227_0269 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,7),(5,0,8),(6,1,3)],[0,2,4,7],833783808⟩

theorem verified8227_0269 : state8227_0269.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0269 (by kernel_check_true)

def state8227_0270 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(3,0,7),(5,0,8),(6,1,5)],[0,2,4,7],834336768⟩

theorem verified8227_0270 : state8227_0270.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0270 (by kernel_check_true)

def state8227_0271 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,8)],[0,2,4,6,7],663232512⟩

private def saved8227_0271 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0266 verified8227_0266 (
    PriceSearch.Saved.insert state8227_0267 verified8227_0267 (
    PriceSearch.Saved.insert state8227_0268 verified8227_0268 (
    PriceSearch.Saved.insert state8227_0269 verified8227_0269 (
    PriceSearch.Saved.insert state8227_0270 verified8227_0270 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0271 : state8227_0271.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0271 state8227_0271 (by kernel_check_true)

def state8227_0272 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,1)],[0,2,4,6,7],634318848⟩

theorem verified8227_0272 : state8227_0272.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0272 (by kernel_check_true)

def state8227_0273 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,0,7),(5,0,10)],[0,2,4,6,7],616630272⟩

theorem verified8227_0273 : state8227_0273.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0273 (by kernel_check_true)

def state8227_0274 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,6)],[0,2,4,6,7],617644032⟩

theorem verified8227_0274 : state8227_0274.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0274 (by kernel_check_true)

def state8227_0275 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,5)],[0,2,4,6,7],613834752⟩

theorem verified8227_0275 : state8227_0275.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0275 (by kernel_check_true)

def state8227_0276 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,3)],[0,2,4,6,7],608544768⟩

theorem verified8227_0276 : state8227_0276.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0276 (by kernel_check_true)

def state8227_0277 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,9)],[0,2,4,6,7],611069952⟩

theorem verified8227_0277 : state8227_0277.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0277 (by kernel_check_true)

def state8227_0278 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,4)],[0,2,4,6,7],606339072⟩

theorem verified8227_0278 : state8227_0278.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0278 (by kernel_check_true)

def state8227_0279 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,0,7),(5,0,2)],[0,2,4,6,7],609650688⟩

theorem verified8227_0279 : state8227_0279.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0279 (by kernel_check_true)

def state8227_0280 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,10,2),(6,1,7)],[0,2,4,5,7],621023232⟩

theorem verified8227_0280 : state8227_0280.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0280 (by kernel_check_true)

def state8227_0281 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,10,2),(6,1,9)],[0,2,4,5,7],594020352⟩

theorem verified8227_0281 : state8227_0281.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0281 (by kernel_check_true)

def state8227_0282 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,4),(3,10,2),(6,1,11)],[0,2,4,5,7],574405632⟩

theorem verified8227_0282 : state8227_0282.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0282 (by kernel_check_true)

def state8227_0283 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,10,2),(6,1,10)],[0,2,4,5,7],572639232⟩

theorem verified8227_0283 : state8227_0283.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0283 (by kernel_check_true)

def state8227_0284 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,7,2),(6,1,7)],[0,2,4,5,7],618381312⟩

theorem verified8227_0284 : state8227_0284.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0284 (by kernel_check_true)

def state8227_0285 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(3,7,2),(6,1,10)],[0,2,4,5,7],573530112⟩

theorem verified8227_0285 : state8227_0285.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0285 (by kernel_check_true)

def state8227_0286 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,4,2),(6,1,7)],[0,2,4,5,7],613896192⟩

theorem verified8227_0286 : state8227_0286.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0286 (by kernel_check_true)

def state8227_0287 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,6,2),(6,1,7)],[0,2,4,5,7],613158912⟩

theorem verified8227_0287 : state8227_0287.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0287 (by kernel_check_true)

def state8227_0288 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,9,2),(6,1,7)],[0,2,4,5,7],615677952⟩

theorem verified8227_0288 : state8227_0288.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0288 (by kernel_check_true)

def state8227_0289 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,8,2),(6,1,7)],[0,2,4,5,7],617951232⟩

theorem verified8227_0289 : state8227_0289.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0289 (by kernel_check_true)

def state8227_0290 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,8,2),(6,1,9)],[0,2,4,5,7],593129472⟩

theorem verified8227_0290 : state8227_0290.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0290 (by kernel_check_true)

def state8227_0291 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,3,2),(6,1,7)],[0,2,4,5,7],614756352⟩

theorem verified8227_0291 : state8227_0291.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0291 (by kernel_check_true)

def state8227_0292 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(3,5,2),(6,1,7)],[0,2,4,5,7],612913152⟩

theorem verified8227_0292 : state8227_0292.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0292 (by kernel_check_true)

def state8227_0293 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,0,10)],[0,2,4,5,6,7],452861952⟩

private def saved8227_0293 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0177 verified8227_0177 (
    PriceSearch.Saved.insert state8227_0178 verified8227_0178 (
    PriceSearch.Saved.insert state8227_0179 verified8227_0179 (
    PriceSearch.Saved.insert state8227_0180 verified8227_0180 (
    PriceSearch.Saved.insert state8227_0181 verified8227_0181 (
    PriceSearch.Saved.insert state8227_0182 verified8227_0182 (
    PriceSearch.Saved.insert state8227_0183 verified8227_0183 (
    PriceSearch.Saved.insert state8227_0184 verified8227_0184 (
    PriceSearch.Saved.insert state8227_0185 verified8227_0185 (
    PriceSearch.Saved.insert state8227_0186 verified8227_0186 (
    PriceSearch.Saved.insert state8227_0187 verified8227_0187 (
    PriceSearch.Saved.insert state8227_0188 verified8227_0188 (
    PriceSearch.Saved.insert state8227_0189 verified8227_0189 (
    PriceSearch.Saved.insert state8227_0190 verified8227_0190 (
    PriceSearch.Saved.insert state8227_0191 verified8227_0191 (
    PriceSearch.Saved.insert state8227_0192 verified8227_0192 (
    PriceSearch.Saved.insert state8227_0193 verified8227_0193 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))

theorem verified8227_0293 : state8227_0293.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0293 state8227_0293 (by kernel_check_true)

def state8227_0294 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,2)],[0,2,4,5,6,7],499249152⟩

private def saved8227_0294 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0063 verified8227_0063 (
    PriceSearch.Saved.insert state8227_0064 verified8227_0064 (
    PriceSearch.Saved.insert state8227_0065 verified8227_0065 (
    PriceSearch.Saved.insert state8227_0066 verified8227_0066 (
    PriceSearch.Saved.insert state8227_0067 verified8227_0067 (
    PriceSearch.Saved.insert state8227_0068 verified8227_0068 (
    PriceSearch.Saved.insert state8227_0069 verified8227_0069 (
    PriceSearch.Saved.insert state8227_0070 verified8227_0070 (
    PriceSearch.Saved.insert state8227_0071 verified8227_0071 (
    PriceSearch.Saved.insert state8227_0072 verified8227_0072 (
    PriceSearch.Saved.insert state8227_0073 verified8227_0073 (
    PriceSearch.Saved.insert state8227_0074 verified8227_0074 (
    PriceSearch.Saved.insert state8227_0075 verified8227_0075 (
    PriceSearch.Saved.insert state8227_0076 verified8227_0076 (
    PriceSearch.Saved.insert state8227_0077 verified8227_0077 (
    PriceSearch.Saved.insert state8227_0078 verified8227_0078 (
    PriceSearch.Saved.insert state8227_0079 verified8227_0079 (
    PriceSearch.Saved.insert state8227_0080 verified8227_0080 (
    PriceSearch.Saved.insert state8227_0081 verified8227_0081 (
    PriceSearch.Saved.insert state8227_0082 verified8227_0082 (
    PriceSearch.Saved.insert state8227_0083 verified8227_0083 (
    PriceSearch.Saved.insert state8227_0084 verified8227_0084 (
    PriceSearch.Saved.insert state8227_0085 verified8227_0085 (
    PriceSearch.Saved.insert state8227_0086 verified8227_0086 (
    PriceSearch.Saved.insert state8227_0087 verified8227_0087 (
    PriceSearch.Saved.insert state8227_0088 verified8227_0088 (
    PriceSearch.Saved.insert state8227_0089 verified8227_0089 (
    PriceSearch.Saved.insert state8227_0090 verified8227_0090 (
    PriceSearch.Saved.insert state8227_0091 verified8227_0091 (
    PriceSearch.Saved.insert state8227_0092 verified8227_0092 (
    PriceSearch.Saved.insert state8227_0093 verified8227_0093 (
    PriceSearch.Saved.insert state8227_0094 verified8227_0094 (
    PriceSearch.Saved.insert state8227_0095 verified8227_0095 (
    PriceSearch.Saved.insert state8227_0096 verified8227_0096 (
    PriceSearch.Saved.insert state8227_0097 verified8227_0097 (
    PriceSearch.Saved.insert state8227_0098 verified8227_0098 (
    PriceSearch.Saved.insert state8227_0099 verified8227_0099 (
    PriceSearch.Saved.insert state8227_0100 verified8227_0100 (
    PriceSearch.Saved.insert state8227_0101 verified8227_0101 (
    PriceSearch.Saved.insert state8227_0102 verified8227_0102 (
    PriceSearch.Saved.insert state8227_0103 verified8227_0103 (
    PriceSearch.Saved.insert state8227_0104 verified8227_0104 (
    PriceSearch.Saved.insert state8227_0105 verified8227_0105 (
    PriceSearch.Saved.insert state8227_0106 verified8227_0106 (
    PriceSearch.Saved.insert state8227_0107 verified8227_0107 (
    PriceSearch.Saved.insert state8227_0108 verified8227_0108 (
    PriceSearch.Saved.insert state8227_0109 verified8227_0109 (
    PriceSearch.Saved.insert state8227_0110 verified8227_0110 (
    PriceSearch.Saved.insert state8227_0111 verified8227_0111 (
    PriceSearch.Saved.insert state8227_0112 verified8227_0112 (
    PriceSearch.Saved.insert state8227_0113 verified8227_0113 (
    PriceSearch.Saved.insert state8227_0114 verified8227_0114 (
    PriceSearch.Saved.insert state8227_0115 verified8227_0115 (
    PriceSearch.Saved.insert state8227_0116 verified8227_0116 (
    PriceSearch.Saved.insert state8227_0117 verified8227_0117 (
    PriceSearch.Saved.insert state8227_0118 verified8227_0118 (
    PriceSearch.Saved.insert state8227_0119 verified8227_0119 (
    PriceSearch.Saved.insert state8227_0120 verified8227_0120 (
    PriceSearch.Saved.insert state8227_0121 verified8227_0121 (
    PriceSearch.Saved.insert state8227_0122 verified8227_0122 (
    PriceSearch.Saved.insert state8227_0123 verified8227_0123 (
    PriceSearch.Saved.insert state8227_0124 verified8227_0124 (
    PriceSearch.Saved.insert state8227_0125 verified8227_0125 (
    PriceSearch.Saved.insert state8227_0126 verified8227_0126 (
    PriceSearch.Saved.insert state8227_0127 verified8227_0127 (
    PriceSearch.Saved.insert state8227_0128 verified8227_0128 (
    PriceSearch.Saved.insert state8227_0129 verified8227_0129 (
    PriceSearch.Saved.insert state8227_0130 verified8227_0130 (
    PriceSearch.Saved.insert state8227_0131 verified8227_0131 (
    PriceSearch.Saved.insert state8227_0132 verified8227_0132 (
    PriceSearch.Saved.insert state8227_0133 verified8227_0133 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_0294 : state8227_0294.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0294 state8227_0294 (by kernel_check_true)

def state8227_0295 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,2)],[0,2,4,5,6,7],397658112⟩

private def saved8227_0295 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0280 verified8227_0280 (
    PriceSearch.Saved.insert state8227_0281 verified8227_0281 (
    PriceSearch.Saved.insert state8227_0282 verified8227_0282 (
    PriceSearch.Saved.insert state8227_0283 verified8227_0283 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_0295 : state8227_0295.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0295 state8227_0295 (by kernel_check_true)

def state8227_0296 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,8)],[0,2,4,5,6,7],446164992⟩

private def saved8227_0296 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0257 verified8227_0257 (
    PriceSearch.Saved.insert state8227_0258 verified8227_0258 (
    PriceSearch.Saved.insert state8227_0259 verified8227_0259 (
    PriceSearch.Saved.insert state8227_0260 verified8227_0260 (
    PriceSearch.Saved.insert state8227_0261 verified8227_0261 (
    PriceSearch.Saved.insert state8227_0262 verified8227_0262 (
    PriceSearch.Saved.insert state8227_0263 verified8227_0263 (
    PriceSearch.Saved.insert state8227_0264 verified8227_0264 (
    PriceSearch.Saved.insert state8227_0265 verified8227_0265 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0296 : state8227_0296.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0296 state8227_0296 (by kernel_check_true)

def state8227_0297 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,3)],[0,2,4,5,6,7],450281472⟩

private def saved8227_0297 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0231 verified8227_0231 (
    PriceSearch.Saved.insert state8227_0232 verified8227_0232 (
    PriceSearch.Saved.insert state8227_0233 verified8227_0233 (
    PriceSearch.Saved.insert state8227_0234 verified8227_0234 (
    PriceSearch.Saved.insert state8227_0235 verified8227_0235 (
    PriceSearch.Saved.insert state8227_0236 verified8227_0236 (
    PriceSearch.Saved.insert state8227_0237 verified8227_0237 (
    PriceSearch.Saved.insert state8227_0238 verified8227_0238 (
    PriceSearch.Saved.insert state8227_0239 verified8227_0239 (
    PriceSearch.Saved.insert state8227_0240 verified8227_0240 (
    PriceSearch.Saved.insert state8227_0241 verified8227_0241 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))

theorem verified8227_0297 : state8227_0297.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0297 state8227_0297 (by kernel_check_true)

def state8227_0298 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,1)],[0,2,4,5,6,7],451510272⟩

private def saved8227_0298 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0139 verified8227_0139 (
    PriceSearch.Saved.insert state8227_0140 verified8227_0140 (
    PriceSearch.Saved.insert state8227_0141 verified8227_0141 (
    PriceSearch.Saved.insert state8227_0142 verified8227_0142 (
    PriceSearch.Saved.insert state8227_0143 verified8227_0143 (
    PriceSearch.Saved.insert state8227_0144 verified8227_0144 (
    PriceSearch.Saved.insert state8227_0145 verified8227_0145 (
    PriceSearch.Saved.insert state8227_0146 verified8227_0146 (
    PriceSearch.Saved.insert state8227_0147 verified8227_0147 (
    PriceSearch.Saved.insert state8227_0148 verified8227_0148 (
    PriceSearch.Saved.insert state8227_0149 verified8227_0149 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))

theorem verified8227_0298 : state8227_0298.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0298 state8227_0298 (by kernel_check_true)

def state8227_0299 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,2)],[0,2,4,5,6,7],391667712⟩

private def saved8227_0299 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0288 verified8227_0288 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0299 : state8227_0299.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0299 state8227_0299 (by kernel_check_true)

def state8227_0300 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,5)],[0,2,4,5,6,7],445980672⟩

private def saved8227_0300 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0246 verified8227_0246 (
    PriceSearch.Saved.insert state8227_0247 verified8227_0247 (
    PriceSearch.Saved.insert state8227_0248 verified8227_0248 (
    PriceSearch.Saved.insert state8227_0249 verified8227_0249 (
    PriceSearch.Saved.insert state8227_0250 verified8227_0250 (
    PriceSearch.Saved.insert state8227_0251 verified8227_0251 (
    PriceSearch.Saved.insert state8227_0252 verified8227_0252 (
    PriceSearch.Saved.insert state8227_0253 verified8227_0253 (
    PriceSearch.Saved.insert state8227_0254 verified8227_0254 (
    PriceSearch.Saved.insert state8227_0255 verified8227_0255 (
    PriceSearch.Saved.insert state8227_0256 verified8227_0256 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))

theorem verified8227_0300 : state8227_0300.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0300 state8227_0300 (by kernel_check_true)

def state8227_0301 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,9)],[0,2,4,5,6,7],450772992⟩

private def saved8227_0301 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0155 verified8227_0155 (
    PriceSearch.Saved.insert state8227_0156 verified8227_0156 (
    PriceSearch.Saved.insert state8227_0157 verified8227_0157 (
    PriceSearch.Saved.insert state8227_0158 verified8227_0158 (
    PriceSearch.Saved.insert state8227_0159 verified8227_0159 (
    PriceSearch.Saved.insert state8227_0160 verified8227_0160 (
    PriceSearch.Saved.insert state8227_0161 verified8227_0161 (
    PriceSearch.Saved.insert state8227_0162 verified8227_0162 (
    PriceSearch.Saved.insert state8227_0163 verified8227_0163 (
    PriceSearch.Saved.insert state8227_0164 verified8227_0164 (
    PriceSearch.Saved.insert state8227_0165 verified8227_0165 (
    PriceSearch.Saved.insert state8227_0166 verified8227_0166 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))

theorem verified8227_0301 : state8227_0301.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0301 state8227_0301 (by kernel_check_true)

def state8227_0302 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,6)],[0,2,4,5,6,7],451694592⟩

private def saved8227_0302 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0215 verified8227_0215 (
    PriceSearch.Saved.insert state8227_0216 verified8227_0216 (
    PriceSearch.Saved.insert state8227_0217 verified8227_0217 (
    PriceSearch.Saved.insert state8227_0218 verified8227_0218 (
    PriceSearch.Saved.insert state8227_0219 verified8227_0219 (
    PriceSearch.Saved.insert state8227_0220 verified8227_0220 (
    PriceSearch.Saved.insert state8227_0221 verified8227_0221 (
    PriceSearch.Saved.insert state8227_0222 verified8227_0222 (
    PriceSearch.Saved.insert state8227_0223 verified8227_0223 (
    PriceSearch.Saved.insert state8227_0224 verified8227_0224 (
    PriceSearch.Saved.insert state8227_0225 verified8227_0225 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))

theorem verified8227_0302 : state8227_0302.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0302 state8227_0302 (by kernel_check_true)

def state8227_0303 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,2)],[0,2,4,5,6,7],395538432⟩

private def saved8227_0303 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0284 verified8227_0284 (
    PriceSearch.Saved.insert state8227_0285 verified8227_0285 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0303 : state8227_0303.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0303 state8227_0303 (by kernel_check_true)

def state8227_0304 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,7)],[0,2,4,5,6,7],445427712⟩

private def saved8227_0304 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0271 verified8227_0271 (
    PriceSearch.Saved.insert state8227_0272 verified8227_0272 (
    PriceSearch.Saved.insert state8227_0273 verified8227_0273 (
    PriceSearch.Saved.insert state8227_0274 verified8227_0274 (
    PriceSearch.Saved.insert state8227_0275 verified8227_0275 (
    PriceSearch.Saved.insert state8227_0276 verified8227_0276 (
    PriceSearch.Saved.insert state8227_0277 verified8227_0277 (
    PriceSearch.Saved.insert state8227_0278 verified8227_0278 (
    PriceSearch.Saved.insert state8227_0279 verified8227_0279 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0304 : state8227_0304.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0304 state8227_0304 (by kernel_check_true)

def state8227_0305 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,2)],[0,2,4,5,6,7],388042752⟩

private def saved8227_0305 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0291 verified8227_0291 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0305 : state8227_0305.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0305 state8227_0305 (by kernel_check_true)

def state8227_0306 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,2)],[0,2,4,5,6,7],392097792⟩

private def saved8227_0306 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0292 verified8227_0292 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0306 : state8227_0306.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0306 state8227_0306 (by kernel_check_true)

def state8227_0307 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,1,2)],[0,2,4,5,6,7],383496192⟩

theorem verified8227_0307 : state8227_0307.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0307 (by kernel_check_true)

def state8227_0308 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,2)],[0,2,4,5,6,7],390008832⟩

private def saved8227_0308 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0286 verified8227_0286 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0308 : state8227_0308.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0308 state8227_0308 (by kernel_check_true)

def state8227_0309 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,2)],[0,2,4,5,6,7],389763072⟩

private def saved8227_0309 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0287 verified8227_0287 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0309 : state8227_0309.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0309 state8227_0309 (by kernel_check_true)

def state8227_0310 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,0,4)],[0,2,4,5,6,7],439099392⟩

private def saved8227_0310 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0200 verified8227_0200 (
    PriceSearch.Saved.insert state8227_0201 verified8227_0201 (
    PriceSearch.Saved.insert state8227_0202 verified8227_0202 (
    PriceSearch.Saved.insert state8227_0203 verified8227_0203 (
    PriceSearch.Saved.insert state8227_0204 verified8227_0204 (
    PriceSearch.Saved.insert state8227_0205 verified8227_0205 (
    PriceSearch.Saved.insert state8227_0206 verified8227_0206 (
    PriceSearch.Saved.insert state8227_0207 verified8227_0207 (
    PriceSearch.Saved.insert state8227_0208 verified8227_0208 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0310 : state8227_0310.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0310 state8227_0310 (by kernel_check_true)

def state8227_0311 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,2)],[0,2,4,5,6,7],389455872⟩

private def saved8227_0311 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0289 verified8227_0289 (
    PriceSearch.Saved.insert state8227_0290 verified8227_0290 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0311 : state8227_0311.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0311 state8227_0311 (by kernel_check_true)

def state8227_0312 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,8,10)],[0,2,4,5,6,7],339382272⟩

theorem verified8227_0312 : state8227_0312.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0312 (by kernel_check_true)

def state8227_0313 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,9)],[0,2,4,5,6,7],342822912⟩

theorem verified8227_0313 : state8227_0313.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0313 (by kernel_check_true)

def state8227_0314 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,3)],[0,2,4,5,6,7],340856832⟩

theorem verified8227_0314 : state8227_0314.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0314 (by kernel_check_true)

def state8227_0315 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,5)],[0,2,4,5,6,7],336556032⟩

theorem verified8227_0315 : state8227_0315.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0315 (by kernel_check_true)

def state8227_0316 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,6)],[0,2,4,5,6,7],338829312⟩

theorem verified8227_0316 : state8227_0316.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0316 (by kernel_check_true)

def state8227_0317 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,4)],[0,2,4,5,6,7],338153472⟩

theorem verified8227_0317 : state8227_0317.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0317 (by kernel_check_true)

def state8227_0318 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,3)],[0,2,4,5,6,7],342730752⟩

theorem verified8227_0318 : state8227_0318.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0318 (by kernel_check_true)

def state8227_0319 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,4),(3,10,11)],[0,2,4,5,6,7],338353152⟩

theorem verified8227_0319 : state8227_0319.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0320 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,6)],[0,2,4,5,6,7],340948992⟩

theorem verified8227_0320 : state8227_0320.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0320 (by kernel_check_true)

def state8227_0321 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,9)],[0,2,4,5,6,7],340826112⟩

theorem verified8227_0321 : state8227_0321.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0321 (by kernel_check_true)

def state8227_0322 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,4)],[0,2,4,5,6,7],340211712⟩

theorem verified8227_0322 : state8227_0322.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0322 (by kernel_check_true)

def state8227_0323 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,1)],[0,2,4,5,6,7],340856832⟩

theorem verified8227_0323 : state8227_0323.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0323 (by kernel_check_true)

def state8227_0324 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,7,10)],[0,2,4,5,6,7],340303872⟩

theorem verified8227_0324 : state8227_0324.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0324 (by kernel_check_true)

def state8227_0325 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,9)],[0,2,4,5,6,7],344174592⟩

theorem verified8227_0325 : state8227_0325.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0325 (by kernel_check_true)

def state8227_0326 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,1)],[0,2,4,5,6,7],343990272⟩

theorem verified8227_0326 : state8227_0326.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0326 (by kernel_check_true)

def state8227_0327 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,5)],[0,2,4,5,6,7],338737152⟩

theorem verified8227_0327 : state8227_0327.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0327 (by kernel_check_true)

def state8227_0328 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,3)],[0,2,4,5,6,7],343191552⟩

theorem verified8227_0328 : state8227_0328.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0328 (by kernel_check_true)

def state8227_0329 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,6)],[0,2,4,5,6,7],342392832⟩

theorem verified8227_0329 : state8227_0329.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0329 (by kernel_check_true)

def state8227_0330 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,7)],[0,2,4,5,6,7],336402432⟩

theorem verified8227_0330 : state8227_0330.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0330 (by kernel_check_true)

def state8227_0331 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,5,10)],[0,2,4,5,6,7],337969152⟩

theorem verified8227_0331 : state8227_0331.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0331 (by kernel_check_true)

def state8227_0332 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,4)],[0,2,4,5,6,7],340611072⟩

theorem verified8227_0332 : state8227_0332.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0332 (by kernel_check_true)

def state8227_0333 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,9,10)],[0,2,4,5,6,7],335880192⟩

theorem verified8227_0333 : state8227_0333.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0333 (by kernel_check_true)

def state8227_0334 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,6)],[0,2,4,5,6,7],338706432⟩

theorem verified8227_0334 : state8227_0334.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0334 (by kernel_check_true)

def state8227_0335 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,5)],[0,2,4,5,6,7],339996672⟩

theorem verified8227_0335 : state8227_0335.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0335 (by kernel_check_true)

def state8227_0336 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,1,10)],[0,2,4,5,6,7],335849472⟩

theorem verified8227_0336 : state8227_0336.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0336 (by kernel_check_true)

def state8227_0337 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,4,10)],[0,2,4,5,6,7],336494592⟩

theorem verified8227_0337 : state8227_0337.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0337 (by kernel_check_true)

def state8227_0338 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,6,10)],[0,2,4,5,6,7],335757312⟩

theorem verified8227_0338 : state8227_0338.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0338 (by kernel_check_true)

def state8227_0339 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,4)],[0,2,4,5,6,7],337600512⟩

theorem verified8227_0339 : state8227_0339.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0339 (by kernel_check_true)

def state8227_0340 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,9)],[0,2,4,5,6,7],341839872⟩

theorem verified8227_0340 : state8227_0340.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0340 (by kernel_check_true)

def state8227_0341 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,3)],[0,2,4,5,6,7],338767872⟩

theorem verified8227_0341 : state8227_0341.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0341 (by kernel_check_true)

def state8227_0342 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,6)],[0,2,4,5,6,7],336924672⟩

theorem verified8227_0342 : state8227_0342.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0342 (by kernel_check_true)

def state8227_0343 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,4)],[0,2,4,5,6,7],337354752⟩

theorem verified8227_0343 : state8227_0343.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0343 (by kernel_check_true)

def state8227_0344 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,1,4)],[0,2,4,5,6,7],336064512⟩

theorem verified8227_0344 : state8227_0344.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0344 (by kernel_check_true)

def state8227_0345 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,9)],[0,2,4,5,6,7],338890752⟩

theorem verified8227_0345 : state8227_0345.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0345 (by kernel_check_true)

def state8227_0346 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,3)],[0,2,4,5,6,7],338644992⟩

theorem verified8227_0346 : state8227_0346.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0346 (by kernel_check_true)

def state8227_0347 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,3)],[0,2,4,5,6,7],337907712⟩

theorem verified8227_0347 : state8227_0347.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0347 (by kernel_check_true)

def state8227_0348 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,1)],[0,2,4,5,6,7],336187392⟩

theorem verified8227_0348 : state8227_0348.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0348 (by kernel_check_true)

def state8227_0349 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,1)],[0,2,4,5,6,7],337354752⟩

theorem verified8227_0349 : state8227_0349.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0349 (by kernel_check_true)

def state8227_0350 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,6)],[0,2,4,5,6,7],335818752⟩

theorem verified8227_0350 : state8227_0350.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0350 (by kernel_check_true)

def state8227_0351 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,3)],[0,2,4,5,6,7],337907712⟩

theorem verified8227_0351 : state8227_0351.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0351 (by kernel_check_true)

def state8227_0352 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,9)],[0,2,4,5,6,7],336678912⟩

theorem verified8227_0352 : state8227_0352.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0352 (by kernel_check_true)

def state8227_0353 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,3,10)],[0,2,4,5,6,7],333975552⟩

theorem verified8227_0353 : state8227_0353.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0353 (by kernel_check_true)

def state8227_0354 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,5)],[0,2,4,5,6,7],334712832⟩

theorem verified8227_0354 : state8227_0354.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0354 (by kernel_check_true)

def state8227_0355 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,4)],[0,2,4,5,6,7],334344192⟩

theorem verified8227_0355 : state8227_0355.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0355 (by kernel_check_true)

def state8227_0356 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,7)],[0,2,4,5,6,7],335327232⟩

theorem verified8227_0356 : state8227_0356.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0356 (by kernel_check_true)

def state8227_0357 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,1,7)],[0,2,4,5,6,7],335081472⟩

theorem verified8227_0357 : state8227_0357.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0357 (by kernel_check_true)

def state8227_0358 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,7)],[0,2,4,5,6,7],333299712⟩

theorem verified8227_0358 : state8227_0358.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0358 (by kernel_check_true)

def state8227_0359 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,7)],[0,2,4,5,6,7],330534912⟩

theorem verified8227_0359 : state8227_0359.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0359 (by kernel_check_true)

def state8227_0360 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,6)],[0,2,4,5,6,7],335081472⟩

theorem verified8227_0360 : state8227_0360.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0360 (by kernel_check_true)

def state8227_0361 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,5)],[0,2,4,5,6,7],334282752⟩

theorem verified8227_0361 : state8227_0361.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0361 (by kernel_check_true)

def state8227_0362 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,5)],[0,2,4,5,6,7],334405632⟩

theorem verified8227_0362 : state8227_0362.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0362 (by kernel_check_true)

def state8227_0363 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(3,10,8)],[0,2,4,5,6,7],337324032⟩

theorem verified8227_0363 : state8227_0363.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0363 (by kernel_check_true)

def state8227_0364 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,7,8)],[0,2,4,5,6,7],337170432⟩

theorem verified8227_0364 : state8227_0364.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0364 (by kernel_check_true)

def state8227_0365 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,7)],[0,2,4,5,6,7],335327232⟩

theorem verified8227_0365 : state8227_0365.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0365 (by kernel_check_true)

def state8227_0366 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,7)],[0,2,4,5,6,7],335327232⟩

theorem verified8227_0366 : state8227_0366.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0366 (by kernel_check_true)

def state8227_0367 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,9,8)],[0,2,4,5,6,7],335818752⟩

theorem verified8227_0367 : state8227_0367.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0367 (by kernel_check_true)

def state8227_0368 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,1,3)],[0,2,4,5,6,7],335142912⟩

theorem verified8227_0368 : state8227_0368.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0368 (by kernel_check_true)

def state8227_0369 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,4)],[0,2,4,5,6,7],332869632⟩

theorem verified8227_0369 : state8227_0369.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0369 (by kernel_check_true)

def state8227_0370 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,8,1)],[0,2,4,5,6,7],332746752⟩

theorem verified8227_0370 : state8227_0370.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0370 (by kernel_check_true)

def state8227_0371 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,4,7)],[0,2,4,5,6,7],329981952⟩

theorem verified8227_0371 : state8227_0371.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0371 (by kernel_check_true)

def state8227_0372 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,9)],[0,2,4,5,6,7],334958592⟩

theorem verified8227_0372 : state8227_0372.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0372 (by kernel_check_true)

def state8227_0373 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,5)],[0,2,4,5,6,7],329920512⟩

theorem verified8227_0373 : state8227_0373.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0373 (by kernel_check_true)

def state8227_0374 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,3,1)],[0,2,4,5,6,7],331395072⟩

theorem verified8227_0374 : state8227_0374.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0374 (by kernel_check_true)

def state8227_0375 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,5,8)],[0,2,4,5,6,7],333729792⟩

theorem verified8227_0375 : state8227_0375.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0375 (by kernel_check_true)

def state8227_0376 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(3,6,8)],[0,2,4,5,6,7],331579392⟩

theorem verified8227_0376 : state8227_0376.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0376 (by kernel_check_true)

def state8227_0377 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,2)],[0,2,4,5],880238592⟩

theorem verified8227_0377 : state8227_0377.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0377 (by kernel_check_true)

def state8227_0378 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,3)],[0,2,4,5],837279744⟩

theorem verified8227_0378 : state8227_0378.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0378 (by kernel_check_true)

def state8227_0379 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(7,0,6),(6,1,7),(3,0,10)],[0,2,4,5],829283328⟩

theorem verified8227_0379 : state8227_0379.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0379 (by kernel_check_true)

def state8227_0380 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,9)],[0,2,4,5],826441728⟩

theorem verified8227_0380 : state8227_0380.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0380 (by kernel_check_true)

def state8227_0381 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,4)],[0,2,4,5],825151488⟩

theorem verified8227_0381 : state8227_0381.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0381 (by kernel_check_true)

def state8227_0382 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,1)],[0,2,4,5],820697088⟩

theorem verified8227_0382 : state8227_0382.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0382 (by kernel_check_true)

def state8227_0383 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,6)],[0,2,4,5],822601728⟩

theorem verified8227_0383 : state8227_0383.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0384 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,7)],[0,2,3,4,5],658132992⟩

private def saved8227_0384 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0377 verified8227_0377 (
    PriceSearch.Saved.insert state8227_0378 verified8227_0378 (
    PriceSearch.Saved.insert state8227_0379 verified8227_0379 (
    PriceSearch.Saved.insert state8227_0380 verified8227_0380 (
    PriceSearch.Saved.insert state8227_0381 verified8227_0381 (
    PriceSearch.Saved.insert state8227_0382 verified8227_0382 (
    PriceSearch.Saved.insert state8227_0383 verified8227_0383 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_0384 : state8227_0384.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0384 state8227_0384 (by kernel_check_true)

def state8227_0385 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,9)],[0,2,3,4,5],642465792⟩

theorem verified8227_0385 : state8227_0385.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0385 (by kernel_check_true)

def state8227_0386 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(7,0,6),(6,1,10)],[0,2,3,4,5],622138368⟩

theorem verified8227_0386 : state8227_0386.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0386 (by kernel_check_true)

def state8227_0387 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,6)],[0,2,3,4,5],622239744⟩

theorem verified8227_0387 : state8227_0387.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0387 (by kernel_check_true)

def state8227_0388 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,3)],[0,2,3,4,5],622854144⟩

theorem verified8227_0388 : state8227_0388.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0388 (by kernel_check_true)

def state8227_0389 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,5)],[0,2,3,4,5],622854144⟩

theorem verified8227_0389 : state8227_0389.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0389 (by kernel_check_true)

def state8227_0390 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,4)],[0,2,3,4,5],619782144⟩

theorem verified8227_0390 : state8227_0390.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0390 (by kernel_check_true)

def state8227_0391 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,8)],[0,2,3,4,5],611770368⟩

theorem verified8227_0391 : state8227_0391.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0391 (by kernel_check_true)

def state8227_0392 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,2)],[0,2,3,4,5],611770368⟩

theorem verified8227_0392 : state8227_0392.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0392 (by kernel_check_true)

def state8227_0393 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,9),(6,1,7)],[0,2,3,4,5],611616768⟩

theorem verified8227_0393 : state8227_0393.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0393 (by kernel_check_true)

def state8227_0394 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(7,0,10),(6,1,7)],[0,2,3,4,5],608845824⟩

theorem verified8227_0394 : state8227_0394.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0394 (by kernel_check_true)

def state8227_0395 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(7,0,10),(6,1,9)],[0,2,3,4,5],602723328⟩

theorem verified8227_0395 : state8227_0395.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0395 (by kernel_check_true)

def state8227_0396 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,1),(7,0,10),(6,1,11)],[0,2,3,4,5],571244544⟩

theorem verified8227_0396 : state8227_0396.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0396 (by kernel_check_true)

def state8227_0397 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(6,1,7)],[0,2,3,4,5],608722944⟩

theorem verified8227_0397 : state8227_0397.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0397 (by kernel_check_true)

def state8227_0398 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(6,1,9)],[0,2,3,4,5],604545024⟩

theorem verified8227_0398 : state8227_0398.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0398 (by kernel_check_true)

def state8227_0399 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,8),(6,1,7)],[0,2,3,4,5],608722944⟩

theorem verified8227_0399 : state8227_0399.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0399 (by kernel_check_true)

def state8227_0400 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,8),(6,1,9)],[0,2,3,4,5],604545024⟩

theorem verified8227_0400 : state8227_0400.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0400 (by kernel_check_true)

def state8227_0401 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,3),(6,1,7)],[0,2,3,4,5],598345728⟩

theorem verified8227_0401 : state8227_0401.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0401 (by kernel_check_true)

def state8227_0402 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,5),(6,1,7)],[0,2,3,4,5],598345728⟩

theorem verified8227_0402 : state8227_0402.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0402 (by kernel_check_true)

def state8227_0403 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,7),(6,1,7)],[0,2,3,4,5],623837184⟩

theorem verified8227_0403 : state8227_0403.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0403 (by kernel_check_true)

def state8227_0404 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,7),(6,1,9)],[0,2,3,4,5],626786304⟩

theorem verified8227_0404 : state8227_0404.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0404 (by kernel_check_true)

def state8227_0405 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,7),(6,1,6)],[0,2,3,4,5],602087424⟩

theorem verified8227_0405 : state8227_0405.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0405 (by kernel_check_true)

def state8227_0406 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(7,0,7),(6,1,3)],[0,2,3,4,5],593485824⟩

theorem verified8227_0406 : state8227_0406.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0406 (by kernel_check_true)

def state8227_0407 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,7)],[0,2,3,4,5,6],420999168⟩

private def saved8227_0407 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0403 verified8227_0403 (
    PriceSearch.Saved.insert state8227_0404 verified8227_0404 (
    PriceSearch.Saved.insert state8227_0405 verified8227_0405 (
    PriceSearch.Saved.insert state8227_0406 verified8227_0406 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_0407 : state8227_0407.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0407 state8227_0407 (by kernel_check_true)

def state8227_0408 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,0,10)],[0,2,3,4,5,6],397744128⟩

private def saved8227_0408 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0394 verified8227_0394 (
    PriceSearch.Saved.insert state8227_0395 verified8227_0395 (
    PriceSearch.Saved.insert state8227_0396 verified8227_0396 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0408 : state8227_0408.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0408 state8227_0408 (by kernel_check_true)

def state8227_0409 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,9)],[0,2,3,4,5,6],391323648⟩

private def saved8227_0409 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0393 verified8227_0393 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0409 : state8227_0409.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0409 state8227_0409 (by kernel_check_true)

def state8227_0410 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,6)],[0,2,3,4,5,6],442294272⟩

private def saved8227_0410 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0384 verified8227_0384 (
    PriceSearch.Saved.insert state8227_0385 verified8227_0385 (
    PriceSearch.Saved.insert state8227_0386 verified8227_0386 (
    PriceSearch.Saved.insert state8227_0387 verified8227_0387 (
    PriceSearch.Saved.insert state8227_0388 verified8227_0388 (
    PriceSearch.Saved.insert state8227_0389 verified8227_0389 (
    PriceSearch.Saved.insert state8227_0390 verified8227_0390 (
    PriceSearch.Saved.insert state8227_0391 verified8227_0391 (
    PriceSearch.Saved.insert state8227_0392 verified8227_0392 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0410 : state8227_0410.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0410 state8227_0410 (by kernel_check_true)

def state8227_0411 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,5)],[0,2,3,4,5,6],388528128⟩

private def saved8227_0411 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0402 verified8227_0402 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0411 : state8227_0411.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0411 state8227_0411 (by kernel_check_true)

def state8227_0412 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,2)],[0,2,3,4,5,6],396632064⟩

private def saved8227_0412 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0397 verified8227_0397 (
    PriceSearch.Saved.insert state8227_0398 verified8227_0398 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0412 : state8227_0412.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0412 state8227_0412 (by kernel_check_true)

def state8227_0413 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,8)],[0,2,3,4,5,6],396632064⟩

private def saved8227_0413 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0399 verified8227_0399 (
    PriceSearch.Saved.insert state8227_0400 verified8227_0400 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0413 : state8227_0413.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0413 state8227_0413 (by kernel_check_true)

def state8227_0414 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,3)],[0,2,3,4,5,6],388528128⟩

private def saved8227_0414 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0401 verified8227_0401 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0414 : state8227_0414.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0414 state8227_0414 (by kernel_check_true)

def state8227_0415 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,4)],[0,2,3,4,5,6],387729408⟩

theorem verified8227_0415 : state8227_0415.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0415 (by kernel_check_true)

def state8227_0416 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,0,1)],[0,2,3,4,5,6],371441664⟩

theorem verified8227_0416 : state8227_0416.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0416 (by kernel_check_true)

def state8227_0417 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,6)],[0,2,3,4,5,6],346202112⟩

theorem verified8227_0417 : state8227_0417.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0417 (by kernel_check_true)

def state8227_0418 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,9,6)],[0,2,3,4,5,6],344690688⟩

theorem verified8227_0418 : state8227_0418.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0418 (by kernel_check_true)

def state8227_0419 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,4,6)],[0,2,3,4,5,6],336494592⟩

theorem verified8227_0419 : state8227_0419.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0419 (by kernel_check_true)

def state8227_0420 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,3,6)],[0,2,3,4,5,6],340672512⟩

theorem verified8227_0420 : state8227_0420.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0420 (by kernel_check_true)

def state8227_0421 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,5,6)],[0,2,3,4,5,6],340672512⟩

theorem verified8227_0421 : state8227_0421.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0421 (by kernel_check_true)

def state8227_0422 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,2,6)],[0,2,3,4,5,6],336863232⟩

theorem verified8227_0422 : state8227_0422.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0422 (by kernel_check_true)

def state8227_0423 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,8,6)],[0,2,3,4,5,6],336863232⟩

theorem verified8227_0423 : state8227_0423.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0423 (by kernel_check_true)

def state8227_0424 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,6)],[0,2,3,4,5,6],337477632⟩

theorem verified8227_0424 : state8227_0424.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0424 (by kernel_check_true)

def state8227_0425 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,7,6)],[0,2,3,4,5,6],326111232⟩

theorem verified8227_0425 : state8227_0425.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0425 (by kernel_check_true)

def state8227_0426 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,4,10)],[0,2,3,4,5,6],289655808⟩

theorem verified8227_0426 : state8227_0426.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0426 (by kernel_check_true)

def state8227_0427 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,9)],[0,2,3,4,5,6],290700288⟩

theorem verified8227_0427 : state8227_0427.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0427 (by kernel_check_true)

def state8227_0428 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,1,10)],[0,2,3,4,5,6],298518528⟩

theorem verified8227_0428 : state8227_0428.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0428 (by kernel_check_true)

def state8227_0429 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,1),(7,10,11)],[0,2,3,4,5,6],289755648⟩

theorem verified8227_0429 : state8227_0429.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0429 (by kernel_check_true)

def state8227_0430 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,2)],[0,2,3,4,5,6],292122624⟩

theorem verified8227_0430 : state8227_0430.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0430 (by kernel_check_true)

def state8227_0431 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,8)],[0,2,3,4,5,6],292122624⟩

theorem verified8227_0431 : state8227_0431.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0431 (by kernel_check_true)

def state8227_0432 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,7)],[0,2,3,4,5,6],310560768⟩

theorem verified8227_0432 : state8227_0432.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0432 (by kernel_check_true)

def state8227_0433 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,3,10)],[0,2,3,4,5,6],291836928⟩

theorem verified8227_0433 : state8227_0433.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0433 (by kernel_check_true)

def state8227_0434 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,5,10)],[0,2,3,4,5,6],291836928⟩

theorem verified8227_0434 : state8227_0434.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0434 (by kernel_check_true)

def state8227_0435 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,7)],[0,2,3,4,5,6],315076608⟩

theorem verified8227_0435 : state8227_0435.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0435 (by kernel_check_true)

def state8227_0436 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,3)],[0,2,3,4,5,6],287674368⟩

theorem verified8227_0436 : state8227_0436.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0436 (by kernel_check_true)

def state8227_0437 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,10,5)],[0,2,3,4,5,6],287674368⟩

theorem verified8227_0437 : state8227_0437.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0437 (by kernel_check_true)

def state8227_0438 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,4,7)],[0,2,3,4,5,6],312987648⟩

theorem verified8227_0438 : state8227_0438.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0438 (by kernel_check_true)

def state8227_0439 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,9,7)],[0,2,3,4,5,6],307765248⟩

theorem verified8227_0439 : state8227_0439.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0439 (by kernel_check_true)

def state8227_0440 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,3)],[0,2,3,4,5,6],292988928⟩

theorem verified8227_0440 : state8227_0440.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0440 (by kernel_check_true)

def state8227_0441 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,5)],[0,2,3,4,5,6],292988928⟩

theorem verified8227_0441 : state8227_0441.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0441 (by kernel_check_true)

def state8227_0442 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,2,10)],[0,2,3,4,5,6],286798848⟩

theorem verified8227_0442 : state8227_0442.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0442 (by kernel_check_true)

def state8227_0443 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,8,10)],[0,2,3,4,5,6],286798848⟩

theorem verified8227_0443 : state8227_0443.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0443 (by kernel_check_true)

def state8227_0444 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,4,2)],[0,2,3,4,5,6],289603584⟩

theorem verified8227_0444 : state8227_0444.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0444 (by kernel_check_true)

def state8227_0445 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,4,8)],[0,2,3,4,5,6],289603584⟩

theorem verified8227_0445 : state8227_0445.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0445 (by kernel_check_true)

def state8227_0446 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,2,7)],[0,2,3,4,5,6],305491968⟩

theorem verified8227_0446 : state8227_0446.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0446 (by kernel_check_true)

def state8227_0447 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,8,7)],[0,2,3,4,5,6],305491968⟩

theorem verified8227_0447 : state8227_0447.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
