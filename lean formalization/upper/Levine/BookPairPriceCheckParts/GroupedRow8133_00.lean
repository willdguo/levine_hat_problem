import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part067
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part067

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack8133 : PriceSearch.ProgramReplay.Rack := ⟨111,#[
  0x255e0080255e0070258920602589205025892040258920302589202025892010259460a025cac090270f2086270f2085270f2084270f2083270f2082270f208127110089277dc08727c8908a28a0306928a0305928a0304928a0303928a0302928a0301928c790a928ce207628ce207528ce207428ce207328ce207228ce20712906607a295430612954305229543043295430342954302529543016299e4065299e4064299e4063299e4062299e4056299e4054299e4053299e4051299e4046299e4045299e4042299e4041299e4036299e4035299e4032299e4031299e4026299e4024299e4023299e4021299e4015299e4014299e4013299e4012299f007929cc007829ef58a629ef58a529ef58a429ef58a329ef58a229ef58a12a04e8ab2a1a786a2a1a785a2a1a784a2a1a783a2a1a782a2a1a781a2a9680092ae5a0672ae5a0572ae5a0472ae5a0372ae5a0272ae5a0172ae780962ae780952ae780942ae780932ae780922ae780912b0370a72b42409a2bbe00682bbe00582bbe00482bbe00382bbe00282bbe00182c4140a82d1400062d1400052d1400042d1400032d1400022d1400012d41000a2db3c0982e8680972f8d000731178008,
  0x173480101e9c20901fa480501fa480401fa480301fa480201fea58a01fff70602007e08020a0e070246560162512d01825a7e01525a7e01425a7e01325a7e01225e4d01725ef201926a9b01a2bb7a0862c5ca0782c6060582c6060482c6060382c6060282c6f60852c6f60842c6f60832c6f60822c7320562c7320462c7320362c7320262c9a80872ca5c0682ce1c0592ce1c0492ce1c0392ce1c0292cf2a0a62cf480892cfc00522cfc00432cfc00342cfc00252d1be0532d1be0422d1be0352d1be0242d1fa0762d2090a92d3bc0752d3bc0742d3bc0732d3bc0722d6140962d69b0a82d6aa0572d6aa0472d6aa0372d6aa0272d7040652d7040642d7040632d7040622d7130a52d7130a42d7130a32d7130a22d7e507a2d8300952d8300942d8300932d8300922d8378ab2d86c0982d88a0a72d95c05a2d95c04a2d95c03a2d95c02a2d9980542d9980452d9980322d9980232d9d408a2dbd20692de6609a2dea20792e14506a2e44e0972e4ba0673265a0813319a061332e4051332e4041332e4031332e40213350007133cbc09133f7d0a1397e800939d4c0063a7d80053a7d80043a7d80033a7d80023adf000a3b3900083b6240073ff44001,
  0x173480201e9c20901fa480601fa480401fa480301fa480101fea58a01fff70502007e08020a0e070246560252512d02825a7e02625a7e02425a7e02325a7e02125e4d02725ef202926a9b02a2bb7a0852c5ca0782c6060682c6060482c6060382c6060182c6f60862c6f60842c6f60832c6f60812c7320652c7320452c7320352c7320152c9a80872ca5c0582ce1c0692ce1c0492ce1c0392ce1c0192cf2a0a52cf480892cfc00612cfc00432cfc00342cfc00162d1be0632d1be0412d1be0362d1be0142d1fa0752d2090a92d3bc0762d3bc0742d3bc0732d3bc0712d6140952d69b0a82d6aa0672d6aa0472d6aa0372d6aa0172d7040562d7040542d7040532d7040512d7130a62d7130a42d7130a32d7130a12d7e507a2d8300962d8300942d8300932d8300912d8378ab2d86c0982d88a0a72d95c06a2d95c04a2d95c03a2d95c01a2d9980642d9980462d9980312d9980132d9d408a2dbd20592de6609a2dea20792e14505a2e44e0972e4ba0573265a0823319a052332e4062332e4042332e4032332e40123350007233cbc09233f7d0a2397e800939d4c0053a7d80063a7d80043a7d80033a7d80013adf000a3b3900083b6240073ff44002,
  0x173480301e9c20901fa480601fa480501fa480201fa480101fea58a01fff70402007e08020a0e070246560342512d03825a7e03625a7e03525a7e03225a7e03125e4d03725ef203926a9b03a2bb7a0842c5ca0782c6060682c6060582c6060282c6060182c6f60862c6f60852c6f60822c6f60812c7320642c7320542c7320242c7320142c9a80872ca5c0482ce1c0692ce1c0592ce1c0292ce1c0192cf2a0a42cf480892cfc00612cfc00522cfc00252cfc00162d1be0622d1be0512d1be0262d1be0152d1fa0742d2090a92d3bc0762d3bc0752d3bc0722d3bc0712d6140942d69b0a82d6aa0672d6aa0572d6aa0272d6aa0172d7040462d7040452d7040422d7040412d7130a62d7130a52d7130a22d7130a12d7e507a2d8300962d8300952d8300922d8300912d8378ab2d86c0982d88a0a72d95c06a2d95c05a2d95c02a2d95c01a2d9980652d9980562d9980212d9980122d9d408a2dbd20492de6609a2dea20792e14504a2e44e0972e4ba0473265a0833319a043332e4063332e4053332e4023332e40133350007333cbc09333f7d0a3397e800939d4c0043a7d80063a7d80053a7d80023a7d80013adf000a3b3900083b6240073ff44003,
  0x173480401e9c20901fa480601fa480501fa480201fa480101fea58a01fff70302007e08020a0e070246560432512d04825a7e04625a7e04525a7e04225a7e04125e4d04725ef204926a9b04a2bb7a0832c5ca0782c6060682c6060582c6060282c6060182c6f60862c6f60852c6f60822c6f60812c7320632c7320532c7320232c7320132c9a80872ca5c0382ce1c0692ce1c0592ce1c0292ce1c0192cf2a0a32cf480892cfc00612cfc00522cfc00252cfc00162d1be0652d1be0562d1be0212d1be0122d1fa0732d2090a92d3bc0762d3bc0752d3bc0722d3bc0712d6140932d69b0a82d6aa0672d6aa0572d6aa0272d6aa0172d7040362d7040352d7040322d7040312d7130a62d7130a52d7130a22d7130a12d7e507a2d8300962d8300952d8300922d8300912d8378ab2d86c0982d88a0a72d95c06a2d95c05a2d95c02a2d95c01a2d9980622d9980512d9980262d9980152d9d408a2dbd20392de6609a2dea20792e14503a2e44e0972e4ba0373265a0843319a034332e4064332e4054332e4024332e40143350007433cbc09433f7d0a4397e800939d4c0033a7d80063a7d80053a7d80023a7d80013adf000a3b3900083b6240073ff44004,
  0x173480501e9c20901fa480601fa480401fa480301fa480101fea58a01fff70202007e08020a0e070246560522512d05825a7e05625a7e05425a7e05325a7e05125e4d05725ef205926a9b05a2bb7a0822c5ca0782c6060682c6060482c6060382c6060182c6f60862c6f60842c6f60832c6f60812c7320622c7320422c7320322c7320122c9a80872ca5c0282ce1c0692ce1c0492ce1c0392ce1c0192cf2a0a22cf480892cfc00612cfc00432cfc00342cfc00162d1be0642d1be0462d1be0312d1be0132d1fa0722d2090a92d3bc0762d3bc0742d3bc0732d3bc0712d6140922d69b0a82d6aa0672d6aa0472d6aa0372d6aa0172d7040262d7040242d7040232d7040212d7130a62d7130a42d7130a32d7130a12d7e507a2d8300962d8300942d8300932d8300912d8378ab2d86c0982d88a0a72d95c06a2d95c04a2d95c03a2d95c01a2d9980632d9980412d9980362d9980142d9d408a2dbd20292de6609a2dea20792e14502a2e44e0972e4ba0273265a0853319a025332e4065332e4045332e4035332e40153350007533cbc09533f7d0a5397e800939d4c0023a7d80063a7d80043a7d80033a7d80013adf000a3b3900083b6240073ff44005,
  0x173480601e9c20901fa480501fa480401fa480301fa480201fea58a01fff70102007e08020a0e070246560612512d06825a7e06525a7e06425a7e06325a7e06225e4d06725ef206926a9b06a2bb7a0812c5ca0782c6060582c6060482c6060382c6060282c6f60852c6f60842c6f60832c6f60822c7320512c7320412c7320312c7320212c9a80872ca5c0182ce1c0592ce1c0492ce1c0392ce1c0292cf2a0a12cf480892cfc00522cfc00432cfc00342cfc00252d1be0542d1be0452d1be0322d1be0232d1fa0712d2090a92d3bc0752d3bc0742d3bc0732d3bc0722d6140912d69b0a82d6aa0572d6aa0472d6aa0372d6aa0272d7040152d7040142d7040132d7040122d7130a52d7130a42d7130a32d7130a22d7e507a2d8300952d8300942d8300932d8300922d8378ab2d86c0982d88a0a72d95c05a2d95c04a2d95c03a2d95c02a2d9980532d9980422d9980352d9980242d9d408a2dbd20192de6609a2dea20792e14501a2e44e0972e4ba0173265a0863319a016332e4056332e4046332e4036332e40263350007633cbc09633f7d0a6397e800939d4c0013a7d80053a7d80043a7d80033a7d80023adf000a3b3900083b6240073ff44006,
  0x13790090159da0701c0280601c0280501c0280401c0280301c0280201c0280101c0640a01eb900802120009821abe07825238096252380952523809425238093252380922523809125634076256340752563407425634073256340722563407125e6809a2624907a28265068282650582826504828265038282650282826501828a7b0a82b2530652b2530642b2530632b2530622b2530562b2530542b2530532b2530512b2530462b2530452b2530422b2530412b2530362b2530352b2530322b2530312b2530262b2530242b2530232b2530212b2530152b2530142b2530132b2530122b4f60a62b4f60a52b4f60a42b4f60a32b4f60a22b4f60a12b92e0ab2ba000612ba000522ba000432ba000342ba000252ba000162bd6606a2bd6605a2bd6604a2bd6603a2bd6602a2bd6601a2be080972c5f40792d5ba0862d5ba0852d5ba0842d5ba0832d5ba0822d5ba0812e7e108a3056c0693056c0593056c0493056c0393056c0293056c0193094a0673094a0573094a0473094a0373094a0273094a01730bc00a930dbe0a731cdc08932024087381f80083a3a00063a3a00053a3a00043a3a00033a3a00023a3a00013aa3000a3d9100093e978007]⟩

theorem rack8133_ok : rack8133.valid ledger8133 ranks8133=true := by kernel_check_true

def state8133_0000 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,7)],[0,3,4],1128579072⟩

theorem verified8133_0000 : state8133_0000.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0000 (by kernel_check_true)

def state8133_0001 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,9)],[0,3,4],1107197952⟩

theorem verified8133_0001 : state8133_0001.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0001 (by kernel_check_true)

def state8133_0002 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,10)],[0,3,4],1089748992⟩

theorem verified8133_0002 : state8133_0002.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0002 (by kernel_check_true)

def state8133_0003 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,3)],[0,3,4],1088458752⟩

theorem verified8133_0003 : state8133_0003.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0003 (by kernel_check_true)

def state8133_0004 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,4)],[0,3,4],1088458752⟩

theorem verified8133_0004 : state8133_0004.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0004 (by kernel_check_true)

def state8133_0005 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5)],[0,3,4,7],932339712⟩

private def saved8133_0005 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0000 verified8133_0000 (
    PriceSearch.Saved.insert state8133_0001 verified8133_0001 (
    PriceSearch.Saved.insert state8133_0002 verified8133_0002 (
    PriceSearch.Saved.insert state8133_0003 verified8133_0003 (
    PriceSearch.Saved.insert state8133_0004 verified8133_0004 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0005 : state8133_0005.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0005 state8133_0005 (by kernel_check_true)

def state8133_0006 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,2),(5,0,10)],[0,3,4,7],881805312⟩

theorem verified8133_0006 : state8133_0006.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0006 (by kernel_check_true)

def state8133_0007 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,1)],[0,3,4,7],877719552⟩

theorem verified8133_0007 : state8133_0007.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0007 (by kernel_check_true)

def state8133_0008 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,8)],[0,3,4,7],878702592⟩

theorem verified8133_0008 : state8133_0008.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0008 (by kernel_check_true)

def state8133_0009 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,6)],[0,3,4,7],877719552⟩

theorem verified8133_0009 : state8133_0009.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0009 (by kernel_check_true)

def state8133_0010 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,9)],[0,3,4,7],874887168⟩

theorem verified8133_0010 : state8133_0010.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0010 (by kernel_check_true)

def state8133_0011 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,4)],[0,3,4,7],869916672⟩

theorem verified8133_0011 : state8133_0011.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0011 (by kernel_check_true)

def state8133_0012 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,2)],[0,3,4,7],862076928⟩

theorem verified8133_0012 : state8133_0012.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0012 (by kernel_check_true)

def state8133_0013 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,3)],[0,3,4,7],869916672⟩

theorem verified8133_0013 : state8133_0013.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0013 (by kernel_check_true)

def state8133_0014 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,7)],[0,3,4,7],868995072⟩

theorem verified8133_0014 : state8133_0014.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0014 (by kernel_check_true)

def state8133_0015 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,7,5)],[0,3,4,7],837599232⟩

theorem verified8133_0015 : state8133_0015.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0015 (by kernel_check_true)

def state8133_0016 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,2),(5,10,5)],[0,3,4,7],832806912⟩

theorem verified8133_0016 : state8133_0016.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0016 (by kernel_check_true)

def state8133_0017 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,9,5)],[0,3,4,7],835203072⟩

theorem verified8133_0017 : state8133_0017.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0017 (by kernel_check_true)

def state8133_0018 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,2,5)],[0,3,4,7],825311232⟩

theorem verified8133_0018 : state8133_0018.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0018 (by kernel_check_true)

def state8133_0019 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,3,5)],[0,3,4,7],830595072⟩

theorem verified8133_0019 : state8133_0019.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0019 (by kernel_check_true)

def state8133_0020 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,4,5)],[0,3,4,7],830595072⟩

theorem verified8133_0020 : state8133_0020.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0020 (by kernel_check_true)

def state8133_0021 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,6,5)],[0,3,4,7],821747712⟩

theorem verified8133_0021 : state8133_0021.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0021 (by kernel_check_true)

def state8133_0022 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,1,5)],[0,3,4,7],821747712⟩

theorem verified8133_0022 : state8133_0022.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0022 (by kernel_check_true)

def state8133_0023 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,8,5)],[0,3,4,7],817569792⟩

theorem verified8133_0023 : state8133_0023.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0023 (by kernel_check_true)

def state8133_0024 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,2),(5,7,10)],[0,3,4,7],776650752⟩

theorem verified8133_0024 : state8133_0024.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0024 (by kernel_check_true)

def state8133_0025 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,3,6)],[0,3,4,7],780883968⟩

theorem verified8133_0025 : state8133_0025.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0025 (by kernel_check_true)

def state8133_0026 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,4,1)],[0,3,4,7],780883968⟩

theorem verified8133_0026 : state8133_0026.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0026 (by kernel_check_true)

def state8133_0027 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,7,1)],[0,3,4,7],781873152⟩

theorem verified8133_0027 : state8133_0027.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0027 (by kernel_check_true)

def state8133_0028 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,7,6)],[0,3,4,7],781873152⟩

theorem verified8133_0028 : state8133_0028.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0028 (by kernel_check_true)

def state8133_0029 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,7,2)],[0,3,4,7],779470848⟩

theorem verified8133_0029 : state8133_0029.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0029 (by kernel_check_true)

def state8133_0030 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,3,1)],[0,3,4,7],779593728⟩

theorem verified8133_0030 : state8133_0030.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0030 (by kernel_check_true)

def state8133_0031 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,4,6)],[0,3,4,7],779593728⟩

theorem verified8133_0031 : state8133_0031.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0031 (by kernel_check_true)

def state8133_0032 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,7),(7,0,7)],[0,3,4,5],872804352⟩

theorem verified8133_0032 : state8133_0032.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0032 (by kernel_check_true)

def state8133_0033 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,7),(7,0,9)],[0,3,4,5],860516352⟩

theorem verified8133_0033 : state8133_0033.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0033 (by kernel_check_true)

def state8133_0034 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,7),(7,0,10)],[0,3,4,5],840087552⟩

theorem verified8133_0034 : state8133_0034.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0034 (by kernel_check_true)

def state8133_0035 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,7),(7,0,2)],[0,3,4,5],842452992⟩

theorem verified8133_0035 : state8133_0035.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0035 (by kernel_check_true)

def state8133_0036 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,7),(7,0,3)],[0,3,4,5],841039872⟩

theorem verified8133_0036 : state8133_0036.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0036 (by kernel_check_true)

def state8133_0037 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,8),(7,0,7)],[0,3,4,5],866906112⟩

theorem verified8133_0037 : state8133_0037.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0037 (by kernel_check_true)

def state8133_0038 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,8),(7,0,9)],[0,3,4,5],849272832⟩

theorem verified8133_0038 : state8133_0038.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0038 (by kernel_check_true)

def state8133_0039 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,10),(7,0,7)],[0,3,4,5],872036352⟩

theorem verified8133_0039 : state8133_0039.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0039 (by kernel_check_true)

def state8133_0040 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,10),(7,0,9)],[0,3,4,5],854556672⟩

theorem verified8133_0040 : state8133_0040.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0040 (by kernel_check_true)

def state8133_0041 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,10),(7,0,10)],[0,3,4,5],829704192⟩

theorem verified8133_0041 : state8133_0041.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0041 (by kernel_check_true)

def state8133_0042 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,1),(6,0,6),(2,0,10),(7,0,11)],[0,3,4,5],834511872⟩

theorem verified8133_0042 : state8133_0042.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0042 (by kernel_check_true)

def state8133_0043 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,10),(7,0,2)],[0,3,4,5],833107968⟩

theorem verified8133_0043 : state8133_0043.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0043 (by kernel_check_true)

def state8133_0044 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,10),(7,0,3)],[0,3,4,5],834336768⟩

theorem verified8133_0044 : state8133_0044.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0044 (by kernel_check_true)

def state8133_0045 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,1),(7,0,7)],[0,3,4,5],866353152⟩

theorem verified8133_0045 : state8133_0045.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0045 (by kernel_check_true)

def state8133_0046 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,6),(7,0,7)],[0,3,4,5],866353152⟩

theorem verified8133_0046 : state8133_0046.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0046 (by kernel_check_true)

def state8133_0047 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,6),(7,0,9)],[0,3,4,5],847552512⟩

theorem verified8133_0047 : state8133_0047.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0047 (by kernel_check_true)

def state8133_0048 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,6),(7,0,10)],[0,3,4,5],828782592⟩

theorem verified8133_0048 : state8133_0048.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0048 (by kernel_check_true)

def state8133_0049 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,9),(7,0,7)],[0,3,4,5],867090432⟩

theorem verified8133_0049 : state8133_0049.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0049 (by kernel_check_true)

def state8133_0050 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,9),(7,0,9)],[0,3,4,5],844419072⟩

theorem verified8133_0050 : state8133_0050.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0050 (by kernel_check_true)

def state8133_0051 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,9),(7,0,2)],[0,3,4,5],824444928⟩

theorem verified8133_0051 : state8133_0051.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0051 (by kernel_check_true)

def state8133_0052 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,2)],[0,3,4,5,7],715702272⟩

private def saved8133_0052 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0005 verified8133_0005 (
    PriceSearch.Saved.insert state8133_0006 verified8133_0006 (
    PriceSearch.Saved.insert state8133_0007 verified8133_0007 (
    PriceSearch.Saved.insert state8133_0008 verified8133_0008 (
    PriceSearch.Saved.insert state8133_0009 verified8133_0009 (
    PriceSearch.Saved.insert state8133_0010 verified8133_0010 (
    PriceSearch.Saved.insert state8133_0011 verified8133_0011 (
    PriceSearch.Saved.insert state8133_0012 verified8133_0012 (
    PriceSearch.Saved.insert state8133_0013 verified8133_0013 (
    PriceSearch.Saved.insert state8133_0014 verified8133_0014 (
    PriceSearch.Saved.insert state8133_0015 verified8133_0015 (
    PriceSearch.Saved.insert state8133_0016 verified8133_0016 (
    PriceSearch.Saved.insert state8133_0017 verified8133_0017 (
    PriceSearch.Saved.insert state8133_0018 verified8133_0018 (
    PriceSearch.Saved.insert state8133_0019 verified8133_0019 (
    PriceSearch.Saved.insert state8133_0020 verified8133_0020 (
    PriceSearch.Saved.insert state8133_0021 verified8133_0021 (
    PriceSearch.Saved.insert state8133_0022 verified8133_0022 (
    PriceSearch.Saved.insert state8133_0023 verified8133_0023 (
    PriceSearch.Saved.insert state8133_0024 verified8133_0024 (
    PriceSearch.Saved.insert state8133_0025 verified8133_0025 (
    PriceSearch.Saved.insert state8133_0026 verified8133_0026 (
    PriceSearch.Saved.insert state8133_0027 verified8133_0027 (
    PriceSearch.Saved.insert state8133_0028 verified8133_0028 (
    PriceSearch.Saved.insert state8133_0029 verified8133_0029 (
    PriceSearch.Saved.insert state8133_0030 verified8133_0030 (
    PriceSearch.Saved.insert state8133_0031 verified8133_0031 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))))))))))

theorem verified8133_0052 : state8133_0052.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0052 state8133_0052 (by kernel_check_true)

def state8133_0053 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,5)],[0,3,4,5,7],657948672⟩

theorem verified8133_0053 : state8133_0053.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0053 (by kernel_check_true)

def state8133_0054 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,9)],[0,3,4,5,7],660897792⟩

private def saved8133_0054 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0049 verified8133_0049 (
    PriceSearch.Saved.insert state8133_0050 verified8133_0050 (
    PriceSearch.Saved.insert state8133_0051 verified8133_0051 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0054 : state8133_0054.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0054 state8133_0054 (by kernel_check_true)

def state8133_0055 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,8)],[0,3,4,5,7],659607552⟩

private def saved8133_0055 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0037 verified8133_0037 (
    PriceSearch.Saved.insert state8133_0038 verified8133_0038 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0055 : state8133_0055.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0055 state8133_0055 (by kernel_check_true)

def state8133_0056 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,0,10)],[0,3,4,5,7],664891392⟩

private def saved8133_0056 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0039 verified8133_0039 (
    PriceSearch.Saved.insert state8133_0040 verified8133_0040 (
    PriceSearch.Saved.insert state8133_0041 verified8133_0041 (
    PriceSearch.Saved.insert state8133_0042 verified8133_0042 (
    PriceSearch.Saved.insert state8133_0043 verified8133_0043 (
    PriceSearch.Saved.insert state8133_0044 verified8133_0044 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0056 : state8133_0056.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0056 state8133_0056 (by kernel_check_true)

def state8133_0057 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,7)],[0,3,4,5,7],665935872⟩

private def saved8133_0057 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0032 verified8133_0032 (
    PriceSearch.Saved.insert state8133_0033 verified8133_0033 (
    PriceSearch.Saved.insert state8133_0034 verified8133_0034 (
    PriceSearch.Saved.insert state8133_0035 verified8133_0035 (
    PriceSearch.Saved.insert state8133_0036 verified8133_0036 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0057 : state8133_0057.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0057 state8133_0057 (by kernel_check_true)

def state8133_0058 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,6)],[0,3,4,5,7],656412672⟩

private def saved8133_0058 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0046 verified8133_0046 (
    PriceSearch.Saved.insert state8133_0047 verified8133_0047 (
    PriceSearch.Saved.insert state8133_0048 verified8133_0048 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0058 : state8133_0058.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0058 state8133_0058 (by kernel_check_true)

def state8133_0059 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,1)],[0,3,4,5,7],656412672⟩

private def saved8133_0059 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0045 verified8133_0045 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0059 : state8133_0059.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0059 state8133_0059 (by kernel_check_true)

def state8133_0060 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,4)],[0,3,4,5,7],651313152⟩

theorem verified8133_0060 : state8133_0060.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0060 (by kernel_check_true)

def state8133_0061 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,3)],[0,3,4,5,7],651313152⟩

theorem verified8133_0061 : state8133_0061.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0061 (by kernel_check_true)

def state8133_0062 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,2)],[0,3,4,5,7],614172672⟩

theorem verified8133_0062 : state8133_0062.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0062 (by kernel_check_true)

def state8133_0063 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,9,2)],[0,3,4,5,7],613343232⟩

theorem verified8133_0063 : state8133_0063.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0064 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,2)],[0,3,4,5,7],611807232⟩

theorem verified8133_0064 : state8133_0064.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0064 (by kernel_check_true)

def state8133_0065 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,2)],[0,3,4,5,7],611807232⟩

theorem verified8133_0065 : state8133_0065.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0065 (by kernel_check_true)

def state8133_0066 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,5,2)],[0,3,4,5,7],604680192⟩

theorem verified8133_0066 : state8133_0066.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0066 (by kernel_check_true)

def state8133_0067 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,2)],[0,3,4,5,7],607137792⟩

theorem verified8133_0067 : state8133_0067.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0067 (by kernel_check_true)

def state8133_0068 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,1,2)],[0,3,4,5,7],606339072⟩

theorem verified8133_0068 : state8133_0068.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0068 (by kernel_check_true)

def state8133_0069 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,6,2)],[0,3,4,5,7],606339072⟩

theorem verified8133_0069 : state8133_0069.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0069 (by kernel_check_true)

def state8133_0070 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,3,10)],[0,3,4,5,7],559183872⟩

theorem verified8133_0070 : state8133_0070.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0070 (by kernel_check_true)

def state8133_0071 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,8,2)],[0,3,4,5,7],600133632⟩

theorem verified8133_0071 : state8133_0071.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0071 (by kernel_check_true)

def state8133_0072 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,4,10)],[0,3,4,5,7],559183872⟩

theorem verified8133_0072 : state8133_0072.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0072 (by kernel_check_true)

def state8133_0073 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,6)],[0,3,4,5,7],562925568⟩

theorem verified8133_0073 : state8133_0073.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0073 (by kernel_check_true)

def state8133_0074 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,7,10)],[0,3,4,5,7],547141632⟩

theorem verified8133_0074 : state8133_0074.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0074 (by kernel_check_true)

def state8133_0075 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,7)],[0,3,4,5,7],560498688⟩

theorem verified8133_0075 : state8133_0075.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0075 (by kernel_check_true)

def state8133_0076 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,7)],[0,3,4,5,7],560498688⟩

theorem verified8133_0076 : state8133_0076.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0076 (by kernel_check_true)

def state8133_0077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,6)],[0,3,4,5,7],558409728⟩

theorem verified8133_0077 : state8133_0077.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0077 (by kernel_check_true)

def state8133_0078 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,1)],[0,3,4,5,7],552978432⟩

theorem verified8133_0078 : state8133_0078.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0078 (by kernel_check_true)

def state8133_0079 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,6)],[0,3,4,5,7],552978432⟩

theorem verified8133_0079 : state8133_0079.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0079 (by kernel_check_true)

def state8133_0080 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,8)],[0,3,4,5,7],553777152⟩

theorem verified8133_0080 : state8133_0080.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0080 (by kernel_check_true)

def state8133_0081 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,9)],[0,3,4,5,7],557150208⟩

theorem verified8133_0081 : state8133_0081.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0081 (by kernel_check_true)

def state8133_0082 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,9)],[0,3,4,5,7],557150208⟩

theorem verified8133_0082 : state8133_0082.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0082 (by kernel_check_true)

def state8133_0083 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,5,7)],[0,3,4,5,7],558071808⟩

theorem verified8133_0083 : state8133_0083.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0083 (by kernel_check_true)

def state8133_0084 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,9,10)],[0,3,4,5,7],551903232⟩

theorem verified8133_0084 : state8133_0084.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0084 (by kernel_check_true)

def state8133_0085 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,1)],[0,3,4,5,7],562925568⟩

theorem verified8133_0085 : state8133_0085.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0085 (by kernel_check_true)

def state8133_0086 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,1)],[0,3,4,5,7],551596032⟩

theorem verified8133_0086 : state8133_0086.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0086 (by kernel_check_true)

def state8133_0087 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,6)],[0,3,4,5,7],551596032⟩

theorem verified8133_0087 : state8133_0087.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0087 (by kernel_check_true)

def state8133_0088 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,5)],[0,3,4,5,7],548831232⟩

theorem verified8133_0088 : state8133_0088.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0088 (by kernel_check_true)

def state8133_0089 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,8)],[0,3,4,5,7],555651072⟩

theorem verified8133_0089 : state8133_0089.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0089 (by kernel_check_true)

def state8133_0090 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,8)],[0,3,4,5,7],555651072⟩

theorem verified8133_0090 : state8133_0090.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0090 (by kernel_check_true)

def state8133_0091 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,8)],[0,3,4,5,7],546865152⟩

theorem verified8133_0091 : state8133_0091.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0091 (by kernel_check_true)

def state8133_0092 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,5,9)],[0,3,4,5,7],552824832⟩

theorem verified8133_0092 : state8133_0092.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0092 (by kernel_check_true)

def state8133_0093 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,9,5)],[0,3,4,5,7],552763392⟩

theorem verified8133_0093 : state8133_0093.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0093 (by kernel_check_true)

def state8133_0094 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,9,8)],[0,3,4,5,7],550858752⟩

theorem verified8133_0094 : state8133_0094.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0094 (by kernel_check_true)

def state8133_0095 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,5,1)],[0,3,4,5,7],551104512⟩

theorem verified8133_0095 : state8133_0095.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0095 (by kernel_check_true)

def state8133_0096 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,5,6)],[0,3,4,5,7],551104512⟩

theorem verified8133_0096 : state8133_0096.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0096 (by kernel_check_true)

def state8133_0097 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,9)],[0,3,4,5,7],542625792⟩

theorem verified8133_0097 : state8133_0097.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0097 (by kernel_check_true)

def state8133_0098 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,1)],[0,3,4,5,7],558409728⟩

theorem verified8133_0098 : state8133_0098.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0098 (by kernel_check_true)

def state8133_0099 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,7)],[0,3,4,5,7],554185728⟩

theorem verified8133_0099 : state8133_0099.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0099 (by kernel_check_true)

def state8133_0100 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,1),(6,0,6),(2,10,11)],[0,3,4,5,7],550720512⟩

theorem verified8133_0100 : state8133_0100.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0100 (by kernel_check_true)

def state8133_0101 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,5,10)],[0,3,4,5,7],551933952⟩

theorem verified8133_0101 : state8133_0101.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0101 (by kernel_check_true)

def state8133_0102 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,8,10)],[0,3,4,5,7],547663872⟩

theorem verified8133_0102 : state8133_0102.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0102 (by kernel_check_true)

def state8133_0103 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,1,10)],[0,3,4,5,7],548462592⟩

theorem verified8133_0103 : state8133_0103.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0103 (by kernel_check_true)

def state8133_0104 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,6,10)],[0,3,4,5,7],548462592⟩

theorem verified8133_0104 : state8133_0104.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0104 (by kernel_check_true)

def state8133_0105 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,1,7)],[0,3,4,5,7],554237952⟩

theorem verified8133_0105 : state8133_0105.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0105 (by kernel_check_true)

def state8133_0106 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,6,7)],[0,3,4,5,7],554237952⟩

theorem verified8133_0106 : state8133_0106.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0106 (by kernel_check_true)

def state8133_0107 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,3)],[0,3,4,5,7],537710592⟩

theorem verified8133_0107 : state8133_0107.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0107 (by kernel_check_true)

def state8133_0108 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,4)],[0,3,4,5,7],537710592⟩

theorem verified8133_0108 : state8133_0108.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0108 (by kernel_check_true)

def state8133_0109 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,9)],[0,3,4,5,7],549537792⟩

theorem verified8133_0109 : state8133_0109.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0109 (by kernel_check_true)

def state8133_0110 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,7)],[0,2,3,4,5],632082432⟩

theorem verified8133_0110 : state8133_0110.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0110 (by kernel_check_true)

def state8133_0111 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,9)],[0,2,3,4,5],626245632⟩

theorem verified8133_0111 : state8133_0111.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0111 (by kernel_check_true)

def state8133_0112 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,7),(7,0,10)],[0,2,3,4,5],602376192⟩

theorem verified8133_0112 : state8133_0112.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0112 (by kernel_check_true)

def state8133_0113 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,3)],[0,2,3,4,5],603205632⟩

theorem verified8133_0113 : state8133_0113.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0113 (by kernel_check_true)

def state8133_0114 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,4)],[0,2,3,4,5],603205632⟩

theorem verified8133_0114 : state8133_0114.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0114 (by kernel_check_true)

def state8133_0115 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,2)],[0,2,3,4,5],603205632⟩

theorem verified8133_0115 : state8133_0115.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0115 (by kernel_check_true)

def state8133_0116 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,8),(7,0,7),(2,0,2)],[0,3,4,5],880238592⟩

theorem verified8133_0116 : state8133_0116.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0116 (by kernel_check_true)

def state8133_0117 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,8),(7,0,7),(2,0,7)],[0,3,4,5],829575168⟩

theorem verified8133_0117 : state8133_0117.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0117 (by kernel_check_true)

def state8133_0118 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,8),(7,0,7),(2,0,10)],[0,3,4,5],829283328⟩

theorem verified8133_0118 : state8133_0118.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0118 (by kernel_check_true)

def state8133_0119 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,8),(7,0,7),(2,0,9)],[0,3,4,5],823707648⟩

theorem verified8133_0119 : state8133_0119.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0119 (by kernel_check_true)

def state8133_0120 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,8),(7,0,7),(2,0,8)],[0,3,4,5],820697088⟩

theorem verified8133_0120 : state8133_0120.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0120 (by kernel_check_true)

def state8133_0121 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,8),(7,0,7),(2,0,6)],[0,3,4,5],825151488⟩

theorem verified8133_0121 : state8133_0121.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0121 (by kernel_check_true)

def state8133_0122 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,7)],[0,2,3,4,5],658132992⟩

private def saved8133_0122 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0116 verified8133_0116 (
    PriceSearch.Saved.insert state8133_0117 verified8133_0117 (
    PriceSearch.Saved.insert state8133_0118 verified8133_0118 (
    PriceSearch.Saved.insert state8133_0119 verified8133_0119 (
    PriceSearch.Saved.insert state8133_0120 verified8133_0120 (
    PriceSearch.Saved.insert state8133_0121 verified8133_0121 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0122 : state8133_0122.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0122 state8133_0122 (by kernel_check_true)

def state8133_0123 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,9)],[0,2,3,4,5],642465792⟩

theorem verified8133_0123 : state8133_0123.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0123 (by kernel_check_true)

def state8133_0124 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,8),(7,0,10)],[0,2,3,4,5],622138368⟩

theorem verified8133_0124 : state8133_0124.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0124 (by kernel_check_true)

def state8133_0125 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,2)],[0,2,3,4,5],622854144⟩

theorem verified8133_0125 : state8133_0125.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0125 (by kernel_check_true)

def state8133_0126 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,3)],[0,2,3,4,5],622854144⟩

theorem verified8133_0126 : state8133_0126.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0126 (by kernel_check_true)

def state8133_0127 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,4)],[0,2,3,4,5],622854144⟩

theorem verified8133_0127 : state8133_0127.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0128 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,5)],[0,2,3,4,5],622854144⟩

theorem verified8133_0128 : state8133_0128.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0128 (by kernel_check_true)

def state8133_0129 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,6)],[0,2,3,4,5],604864512⟩

theorem verified8133_0129 : state8133_0129.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0129 (by kernel_check_true)

def state8133_0130 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,1)],[0,2,3,4,5],597368832⟩

theorem verified8133_0130 : state8133_0130.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0130 (by kernel_check_true)

def state8133_0131 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,8)],[0,2,3,4,5],596557824⟩

theorem verified8133_0131 : state8133_0131.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0131 (by kernel_check_true)

def state8133_0132 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,2),(3,0,3)],[0,4,5],1089626112⟩

theorem verified8133_0132 : state8133_0132.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0132 (by kernel_check_true)

def state8133_0133 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,2)],[0,3,4,5],882020352⟩

private def saved8133_0133 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0132 verified8133_0132 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0133 : state8133_0133.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0133 state8133_0133 (by kernel_check_true)

def state8133_0134 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,7)],[0,3,4,5],832186368⟩

theorem verified8133_0134 : state8133_0134.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0134 (by kernel_check_true)

def state8133_0135 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,1),(6,0,10),(7,0,7),(2,0,11)],[0,3,4,5],830289408⟩

theorem verified8133_0135 : state8133_0135.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0135 (by kernel_check_true)

def state8133_0136 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,6)],[0,3,4,5],829728768⟩

theorem verified8133_0136 : state8133_0136.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0136 (by kernel_check_true)

def state8133_0137 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,8)],[0,3,4,5],826395648⟩

theorem verified8133_0137 : state8133_0137.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0137 (by kernel_check_true)

def state8133_0138 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,10)],[0,3,4,5],825596928⟩

theorem verified8133_0138 : state8133_0138.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0138 (by kernel_check_true)

def state8133_0139 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,9)],[0,3,4,5],823354368⟩

theorem verified8133_0139 : state8133_0139.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0139 (by kernel_check_true)

def state8133_0140 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,3)],[0,3,4,5],819283968⟩

theorem verified8133_0140 : state8133_0140.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0140 (by kernel_check_true)

def state8133_0141 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,1)],[0,3,4,5],825643008⟩

theorem verified8133_0141 : state8133_0141.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0141 (by kernel_check_true)

def state8133_0142 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,4)],[0,3,4,5],815726592⟩

theorem verified8133_0142 : state8133_0142.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0142 (by kernel_check_true)

def state8133_0143 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,9),(2,0,2)],[0,3,4,5],858642432⟩

theorem verified8133_0143 : state8133_0143.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0143 (by kernel_check_true)

def state8133_0144 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,7)],[0,2,3,4,5],658286592⟩

private def saved8133_0144 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0133 verified8133_0133 (
    PriceSearch.Saved.insert state8133_0134 verified8133_0134 (
    PriceSearch.Saved.insert state8133_0135 verified8133_0135 (
    PriceSearch.Saved.insert state8133_0136 verified8133_0136 (
    PriceSearch.Saved.insert state8133_0137 verified8133_0137 (
    PriceSearch.Saved.insert state8133_0138 verified8133_0138 (
    PriceSearch.Saved.insert state8133_0139 verified8133_0139 (
    PriceSearch.Saved.insert state8133_0140 verified8133_0140 (
    PriceSearch.Saved.insert state8133_0141 verified8133_0141 (
    PriceSearch.Saved.insert state8133_0142 verified8133_0142 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0144 : state8133_0144.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0144 state8133_0144 (by kernel_check_true)

def state8133_0145 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,1),(6,0,10),(7,0,11)],[0,2,3,4,5],621116928⟩

theorem verified8133_0145 : state8133_0145.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0145 (by kernel_check_true)

def state8133_0146 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,9)],[0,2,3,4,5],646060032⟩

private def saved8133_0146 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0143 verified8133_0143 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0146 : state8133_0146.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0146 state8133_0146 (by kernel_check_true)

def state8133_0147 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,2)],[0,2,3,4,5],622030848⟩

theorem verified8133_0147 : state8133_0147.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0147 (by kernel_check_true)

def state8133_0148 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,3)],[0,2,3,4,5],622030848⟩

theorem verified8133_0148 : state8133_0148.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0148 (by kernel_check_true)

def state8133_0149 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,10)],[0,2,3,4,5],616086528⟩

theorem verified8133_0149 : state8133_0149.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0149 (by kernel_check_true)

def state8133_0150 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,4)],[0,2,3,4,5],622030848⟩

theorem verified8133_0150 : state8133_0150.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0150 (by kernel_check_true)

def state8133_0151 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,5)],[0,2,3,4,5],622030848⟩

theorem verified8133_0151 : state8133_0151.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0151 (by kernel_check_true)

def state8133_0152 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,6)],[0,2,3,4,5],604311552⟩

theorem verified8133_0152 : state8133_0152.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0152 (by kernel_check_true)

def state8133_0153 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,1)],[0,2,3,4,5],595617792⟩

theorem verified8133_0153 : state8133_0153.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0153 (by kernel_check_true)

def state8133_0154 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,8)],[0,2,3,4,5],600735744⟩

theorem verified8133_0154 : state8133_0154.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0154 (by kernel_check_true)

def state8133_0155 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,8,7)],[0,2,3,4,5],548984832⟩

theorem verified8133_0155 : state8133_0155.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0155 (by kernel_check_true)

def state8133_0156 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,1),(6,0,10),(7,11,7)],[0,2,3,4,5],539831808⟩

theorem verified8133_0156 : state8133_0156.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0156 (by kernel_check_true)

def state8133_0157 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,1,7)],[0,2,3,4,5],544708608⟩

theorem verified8133_0157 : state8133_0157.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0157 (by kernel_check_true)

def state8133_0158 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,6,7)],[0,2,3,4,5],544723968⟩

theorem verified8133_0158 : state8133_0158.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0158 (by kernel_check_true)

def state8133_0159 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,2)],[0,3,4,5],875507712⟩

theorem verified8133_0159 : state8133_0159.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0159 (by kernel_check_true)

def state8133_0160 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,2),(7,0,7),(2,0,10)],[0,3,4,5],828499968⟩

theorem verified8133_0160 : state8133_0160.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0160 (by kernel_check_true)

def state8133_0161 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,7)],[0,3,4,5],828960768⟩

theorem verified8133_0161 : state8133_0161.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0161 (by kernel_check_true)

def state8133_0162 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,6)],[0,3,4,5],829298688⟩

theorem verified8133_0162 : state8133_0162.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0162 (by kernel_check_true)

def state8133_0163 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,8)],[0,3,4,5],822908928⟩

theorem verified8133_0163 : state8133_0163.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0163 (by kernel_check_true)

def state8133_0164 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,4)],[0,3,4,5],817932288⟩

theorem verified8133_0164 : state8133_0164.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0164 (by kernel_check_true)

def state8133_0165 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,1)],[0,3,4,5],821925888⟩

theorem verified8133_0165 : state8133_0165.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0165 (by kernel_check_true)

def state8133_0166 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,9)],[0,3,4,5],819621888⟩

theorem verified8133_0166 : state8133_0166.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0166 (by kernel_check_true)

def state8133_0167 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,9),(2,0,2)],[0,3,4,5],851546112⟩

theorem verified8133_0167 : state8133_0167.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0167 (by kernel_check_true)

def state8133_0168 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,9)],[0,2,3,4,5],647442432⟩

private def saved8133_0168 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0167 verified8133_0167 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0168 : state8133_0168.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0168 state8133_0168 (by kernel_check_true)

def state8133_0169 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,7)],[0,2,3,4,5],658624512⟩

private def saved8133_0169 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0159 verified8133_0159 (
    PriceSearch.Saved.insert state8133_0160 verified8133_0160 (
    PriceSearch.Saved.insert state8133_0161 verified8133_0161 (
    PriceSearch.Saved.insert state8133_0162 verified8133_0162 (
    PriceSearch.Saved.insert state8133_0163 verified8133_0163 (
    PriceSearch.Saved.insert state8133_0164 verified8133_0164 (
    PriceSearch.Saved.insert state8133_0165 verified8133_0165 (
    PriceSearch.Saved.insert state8133_0166 verified8133_0166 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))

theorem verified8133_0169 : state8133_0169.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0169 state8133_0169 (by kernel_check_true)

def state8133_0170 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,2),(7,0,10)],[0,2,3,4,5],621539328⟩

theorem verified8133_0170 : state8133_0170.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0170 (by kernel_check_true)

def state8133_0171 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,3)],[0,2,3,4,5],623960064⟩

theorem verified8133_0171 : state8133_0171.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0171 (by kernel_check_true)

def state8133_0172 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,4)],[0,2,3,4,5],621502464⟩

theorem verified8133_0172 : state8133_0172.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0172 (by kernel_check_true)

def state8133_0173 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,5)],[0,2,3,4,5],621502464⟩

theorem verified8133_0173 : state8133_0173.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0173 (by kernel_check_true)

def state8133_0174 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,2)],[0,2,3,4,5],617422848⟩

theorem verified8133_0174 : state8133_0174.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0174 (by kernel_check_true)

def state8133_0175 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,6)],[0,2,3,4,5],604372992⟩

theorem verified8133_0175 : state8133_0175.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0175 (by kernel_check_true)

def state8133_0176 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,1)],[0,2,3,4,5],597123072⟩

theorem verified8133_0176 : state8133_0176.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0176 (by kernel_check_true)

def state8133_0177 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,8)],[0,2,3,4,5],599384064⟩

theorem verified8133_0177 : state8133_0177.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0177 (by kernel_check_true)

def state8133_0178 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,2)],[0,3,4,5],880115712⟩

theorem verified8133_0178 : state8133_0178.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0178 (by kernel_check_true)

def state8133_0179 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,7)],[0,3,4,5],833599488⟩

theorem verified8133_0179 : state8133_0179.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0179 (by kernel_check_true)

def state8133_0180 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,3),(7,0,7),(2,0,10)],[0,3,4,5],829421568⟩

theorem verified8133_0180 : state8133_0180.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0180 (by kernel_check_true)

def state8133_0181 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,6)],[0,3,4,5],828899328⟩

theorem verified8133_0181 : state8133_0181.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0181 (by kernel_check_true)

def state8133_0182 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,8)],[0,3,4,5],823431168⟩

theorem verified8133_0182 : state8133_0182.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0182 (by kernel_check_true)

def state8133_0183 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,9)],[0,3,4,5],823523328⟩

theorem verified8133_0183 : state8133_0183.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0183 (by kernel_check_true)

def state8133_0184 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,1)],[0,3,4,5],824690688⟩

theorem verified8133_0184 : state8133_0184.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0184 (by kernel_check_true)

def state8133_0185 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,9),(2,0,2)],[0,3,4,5],858734592⟩

theorem verified8133_0185 : state8133_0185.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0185 (by kernel_check_true)

def state8133_0186 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,7)],[0,2,3,4,5],658624512⟩

private def saved8133_0186 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0178 verified8133_0178 (
    PriceSearch.Saved.insert state8133_0179 verified8133_0179 (
    PriceSearch.Saved.insert state8133_0180 verified8133_0180 (
    PriceSearch.Saved.insert state8133_0181 verified8133_0181 (
    PriceSearch.Saved.insert state8133_0182 verified8133_0182 (
    PriceSearch.Saved.insert state8133_0183 verified8133_0183 (
    PriceSearch.Saved.insert state8133_0184 verified8133_0184 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_0186 : state8133_0186.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0186 state8133_0186 (by kernel_check_true)

def state8133_0187 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,9)],[0,2,3,4,5],647442432⟩

private def saved8133_0187 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0185 verified8133_0185 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0187 : state8133_0187.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0187 state8133_0187 (by kernel_check_true)

def state8133_0188 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,3),(7,0,10)],[0,2,3,4,5],621539328⟩

theorem verified8133_0188 : state8133_0188.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0188 (by kernel_check_true)

def state8133_0189 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,2)],[0,2,3,4,5],623960064⟩

theorem verified8133_0189 : state8133_0189.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0189 (by kernel_check_true)

def state8133_0190 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,4)],[0,2,3,4,5],621502464⟩

theorem verified8133_0190 : state8133_0190.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0190 (by kernel_check_true)

def state8133_0191 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,3)],[0,2,3,4,5],617422848⟩

theorem verified8133_0191 : state8133_0191.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0192 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,5)],[0,2,3,4,5],621502464⟩

theorem verified8133_0192 : state8133_0192.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0192 (by kernel_check_true)

def state8133_0193 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,6)],[0,2,3,4,5],604372992⟩

theorem verified8133_0193 : state8133_0193.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0193 (by kernel_check_true)

def state8133_0194 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,1)],[0,2,3,4,5],597123072⟩

theorem verified8133_0194 : state8133_0194.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0194 (by kernel_check_true)

def state8133_0195 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,8)],[0,2,3,4,5],599384064⟩

theorem verified8133_0195 : state8133_0195.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0195 (by kernel_check_true)

def state8133_0196 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,4),(7,0,7),(2,0,2)],[0,3,4,5],872189952⟩

theorem verified8133_0196 : state8133_0196.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0196 (by kernel_check_true)

def state8133_0197 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,4),(7,0,7),(2,0,6)],[0,3,4,5],819499008⟩

theorem verified8133_0197 : state8133_0197.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0197 (by kernel_check_true)

def state8133_0198 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,4),(7,0,7),(2,0,10)],[0,3,4,5],816734208⟩

theorem verified8133_0198 : state8133_0198.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0198 (by kernel_check_true)

def state8133_0199 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,4),(7,0,7),(2,0,7)],[0,3,4,5],819468288⟩

theorem verified8133_0199 : state8133_0199.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0199 (by kernel_check_true)

def state8133_0200 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,4),(7,0,7),(2,0,9)],[0,3,4,5],809392128⟩

theorem verified8133_0200 : state8133_0200.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0200 (by kernel_check_true)

def state8133_0201 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,7)],[0,2,3,4,5],658624512⟩

private def saved8133_0201 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0196 verified8133_0196 (
    PriceSearch.Saved.insert state8133_0197 verified8133_0197 (
    PriceSearch.Saved.insert state8133_0198 verified8133_0198 (
    PriceSearch.Saved.insert state8133_0199 verified8133_0199 (
    PriceSearch.Saved.insert state8133_0200 verified8133_0200 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0201 : state8133_0201.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0201 state8133_0201 (by kernel_check_true)

def state8133_0202 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,9)],[0,2,3,4,5],647442432⟩

theorem verified8133_0202 : state8133_0202.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0202 (by kernel_check_true)

def state8133_0203 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,4),(7,0,10)],[0,2,3,4,5],621539328⟩

theorem verified8133_0203 : state8133_0203.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0203 (by kernel_check_true)

def state8133_0204 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,3)],[0,2,3,4,5],621502464⟩

theorem verified8133_0204 : state8133_0204.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0204 (by kernel_check_true)

def state8133_0205 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,2)],[0,2,3,4,5],621502464⟩

theorem verified8133_0205 : state8133_0205.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0205 (by kernel_check_true)

def state8133_0206 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,5)],[0,2,3,4,5],623960064⟩

theorem verified8133_0206 : state8133_0206.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0206 (by kernel_check_true)

def state8133_0207 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,4)],[0,2,3,4,5],617422848⟩

theorem verified8133_0207 : state8133_0207.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0207 (by kernel_check_true)

def state8133_0208 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,6)],[0,2,3,4,5],604372992⟩

theorem verified8133_0208 : state8133_0208.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0208 (by kernel_check_true)

def state8133_0209 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,8)],[0,2,3,4,5],599384064⟩

theorem verified8133_0209 : state8133_0209.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0209 (by kernel_check_true)

def state8133_0210 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,7),(2,0,2)],[0,3,4,5],880668672⟩

theorem verified8133_0210 : state8133_0210.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0210 (by kernel_check_true)

def state8133_0211 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,5),(7,0,7),(2,0,10)],[0,3,4,5],830681088⟩

theorem verified8133_0211 : state8133_0211.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0211 (by kernel_check_true)

def state8133_0212 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,7),(2,0,7)],[0,3,4,5],830373888⟩

theorem verified8133_0212 : state8133_0212.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0212 (by kernel_check_true)

def state8133_0213 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,7),(2,0,6)],[0,3,4,5],829052928⟩

theorem verified8133_0213 : state8133_0213.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0213 (by kernel_check_true)

def state8133_0214 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,7),(2,0,8)],[0,3,4,5],825427968⟩

theorem verified8133_0214 : state8133_0214.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0214 (by kernel_check_true)

def state8133_0215 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,7),(2,0,9)],[0,3,4,5],823891968⟩

theorem verified8133_0215 : state8133_0215.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0215 (by kernel_check_true)

def state8133_0216 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,9),(2,0,2)],[0,3,4,5],860393472⟩

theorem verified8133_0216 : state8133_0216.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0216 (by kernel_check_true)

def state8133_0217 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,7)],[0,2,3,4,5],658624512⟩

private def saved8133_0217 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0210 verified8133_0210 (
    PriceSearch.Saved.insert state8133_0211 verified8133_0211 (
    PriceSearch.Saved.insert state8133_0212 verified8133_0212 (
    PriceSearch.Saved.insert state8133_0213 verified8133_0213 (
    PriceSearch.Saved.insert state8133_0214 verified8133_0214 (
    PriceSearch.Saved.insert state8133_0215 verified8133_0215 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0217 : state8133_0217.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0217 state8133_0217 (by kernel_check_true)

def state8133_0218 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,9)],[0,2,3,4,5],647442432⟩

private def saved8133_0218 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0216 verified8133_0216 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0218 : state8133_0218.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0218 state8133_0218 (by kernel_check_true)

def state8133_0219 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,5),(7,0,10)],[0,2,3,4,5],621539328⟩

theorem verified8133_0219 : state8133_0219.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0219 (by kernel_check_true)

def state8133_0220 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,2)],[0,2,3,4,5],621502464⟩

theorem verified8133_0220 : state8133_0220.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0220 (by kernel_check_true)

def state8133_0221 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,3)],[0,2,3,4,5],621502464⟩

theorem verified8133_0221 : state8133_0221.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0221 (by kernel_check_true)

def state8133_0222 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,4)],[0,2,3,4,5],623960064⟩

theorem verified8133_0222 : state8133_0222.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0222 (by kernel_check_true)

def state8133_0223 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,6)],[0,2,3,4,5],604372992⟩

theorem verified8133_0223 : state8133_0223.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0223 (by kernel_check_true)

def state8133_0224 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,5)],[0,2,3,4,5],617422848⟩

theorem verified8133_0224 : state8133_0224.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0224 (by kernel_check_true)

def state8133_0225 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,1)],[0,2,3,4,5],597123072⟩

theorem verified8133_0225 : state8133_0225.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0225 (by kernel_check_true)

def state8133_0226 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,8)],[0,2,3,4,5],599384064⟩

theorem verified8133_0226 : state8133_0226.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0226 (by kernel_check_true)

def state8133_0227 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,1),(7,0,7)],[0,2,3,4,5],617213952⟩

theorem verified8133_0227 : state8133_0227.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0227 (by kernel_check_true)

def state8133_0228 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,1),(7,0,9)],[0,2,3,4,5],607506432⟩

theorem verified8133_0228 : state8133_0228.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0228 (by kernel_check_true)

def state8133_0229 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,1),(7,0,2)],[0,2,3,4,5],579268608⟩

theorem verified8133_0229 : state8133_0229.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0229 (by kernel_check_true)

def state8133_0230 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,1),(7,0,3)],[0,2,3,4,5],579268608⟩

theorem verified8133_0230 : state8133_0230.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0230 (by kernel_check_true)

def state8133_0231 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,9),(7,0,7),(2,0,2)],[0,3,4,5],875962368⟩

theorem verified8133_0231 : state8133_0231.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0231 (by kernel_check_true)

def state8133_0232 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(6,0,9),(7,0,7),(2,0,10)],[0,3,4,5],822924288⟩

theorem verified8133_0232 : state8133_0232.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0232 (by kernel_check_true)

def state8133_0233 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,9),(7,0,7),(2,0,7)],[0,3,4,5],823984128⟩

theorem verified8133_0233 : state8133_0233.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0233 (by kernel_check_true)

def state8133_0234 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(6,0,9),(7,0,7),(2,0,6)],[0,3,4,5],823615488⟩

theorem verified8133_0234 : state8133_0234.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0234 (by kernel_check_true)

def state8133_0235 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,7)],[0,2,3,4,5],650569728⟩

private def saved8133_0235 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0231 verified8133_0231 (
    PriceSearch.Saved.insert state8133_0232 verified8133_0232 (
    PriceSearch.Saved.insert state8133_0233 verified8133_0233 (
    PriceSearch.Saved.insert state8133_0234 verified8133_0234 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_0235 : state8133_0235.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0235 state8133_0235 (by kernel_check_true)

def state8133_0236 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,9)],[0,2,3,4,5],633495552⟩

theorem verified8133_0236 : state8133_0236.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0236 (by kernel_check_true)

def state8133_0237 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,0,9),(7,0,10)],[0,2,3,4,5],611708928⟩

theorem verified8133_0237 : state8133_0237.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0237 (by kernel_check_true)

def state8133_0238 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,2)],[0,2,3,4,5],612777984⟩

theorem verified8133_0238 : state8133_0238.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0238 (by kernel_check_true)

def state8133_0239 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,3)],[0,2,3,4,5],612777984⟩

theorem verified8133_0239 : state8133_0239.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0239 (by kernel_check_true)

def state8133_0240 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,4)],[0,2,3,4,5],612777984⟩

theorem verified8133_0240 : state8133_0240.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0240 (by kernel_check_true)

def state8133_0241 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,5)],[0,2,3,4,5],612777984⟩

theorem verified8133_0241 : state8133_0241.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0241 (by kernel_check_true)

def state8133_0242 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,1)],[0,2,3,4,5],593805312⟩

theorem verified8133_0242 : state8133_0242.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0242 (by kernel_check_true)

def state8133_0243 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,10,6),(7,0,7)],[0,2,3,4,5],605601792⟩

theorem verified8133_0243 : state8133_0243.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0243 (by kernel_check_true)

def state8133_0244 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(6,10,6),(7,0,9)],[0,2,3,4,5],586801152⟩

theorem verified8133_0244 : state8133_0244.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0244 (by kernel_check_true)

def state8133_0245 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,9,6),(7,0,7)],[0,2,3,4,5],605786112⟩

theorem verified8133_0245 : state8133_0245.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0245 (by kernel_check_true)

def state8133_0246 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,7,6),(7,0,7)],[0,2,3,4,5],619364352⟩

theorem verified8133_0246 : state8133_0246.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0246 (by kernel_check_true)

def state8133_0247 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,7,6),(7,0,9)],[0,2,3,4,5],598351872⟩

theorem verified8133_0247 : state8133_0247.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0247 (by kernel_check_true)

def state8133_0248 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,2,6),(2,0,2)],[0,3,4,5,7],610455552⟩

theorem verified8133_0248 : state8133_0248.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0248 (by kernel_check_true)

def state8133_0249 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,3,6),(2,0,2)],[0,3,4,5,7],609288192⟩

theorem verified8133_0249 : state8133_0249.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0249 (by kernel_check_true)

def state8133_0250 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,4,6),(2,0,2)],[0,3,4,5,7],617766912⟩

theorem verified8133_0250 : state8133_0250.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0250 (by kernel_check_true)

def state8133_0251 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,5,6),(2,0,2)],[0,3,4,5,7],609964032⟩

theorem verified8133_0251 : state8133_0251.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0251 (by kernel_check_true)

def state8133_0252 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(6,1,6),(2,0,2)],[0,3,4,5,7],614879232⟩

theorem verified8133_0252 : state8133_0252.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0252 (by kernel_check_true)

def state8133_0253 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,6)],[0,2,3,4,5,7],487391232⟩

private def saved8133_0253 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0052 verified8133_0052 (
    PriceSearch.Saved.insert state8133_0053 verified8133_0053 (
    PriceSearch.Saved.insert state8133_0054 verified8133_0054 (
    PriceSearch.Saved.insert state8133_0055 verified8133_0055 (
    PriceSearch.Saved.insert state8133_0056 verified8133_0056 (
    PriceSearch.Saved.insert state8133_0057 verified8133_0057 (
    PriceSearch.Saved.insert state8133_0058 verified8133_0058 (
    PriceSearch.Saved.insert state8133_0059 verified8133_0059 (
    PriceSearch.Saved.insert state8133_0060 verified8133_0060 (
    PriceSearch.Saved.insert state8133_0061 verified8133_0061 (
    PriceSearch.Saved.insert state8133_0062 verified8133_0062 (
    PriceSearch.Saved.insert state8133_0063 verified8133_0063 (
    PriceSearch.Saved.insert state8133_0064 verified8133_0064 (
    PriceSearch.Saved.insert state8133_0065 verified8133_0065 (
    PriceSearch.Saved.insert state8133_0066 verified8133_0066 (
    PriceSearch.Saved.insert state8133_0067 verified8133_0067 (
    PriceSearch.Saved.insert state8133_0068 verified8133_0068 (
    PriceSearch.Saved.insert state8133_0069 verified8133_0069 (
    PriceSearch.Saved.insert state8133_0070 verified8133_0070 (
    PriceSearch.Saved.insert state8133_0071 verified8133_0071 (
    PriceSearch.Saved.insert state8133_0072 verified8133_0072 (
    PriceSearch.Saved.insert state8133_0073 verified8133_0073 (
    PriceSearch.Saved.insert state8133_0074 verified8133_0074 (
    PriceSearch.Saved.insert state8133_0075 verified8133_0075 (
    PriceSearch.Saved.insert state8133_0076 verified8133_0076 (
    PriceSearch.Saved.insert state8133_0077 verified8133_0077 (
    PriceSearch.Saved.insert state8133_0078 verified8133_0078 (
    PriceSearch.Saved.insert state8133_0079 verified8133_0079 (
    PriceSearch.Saved.insert state8133_0080 verified8133_0080 (
    PriceSearch.Saved.insert state8133_0081 verified8133_0081 (
    PriceSearch.Saved.insert state8133_0082 verified8133_0082 (
    PriceSearch.Saved.insert state8133_0083 verified8133_0083 (
    PriceSearch.Saved.insert state8133_0084 verified8133_0084 (
    PriceSearch.Saved.insert state8133_0085 verified8133_0085 (
    PriceSearch.Saved.insert state8133_0086 verified8133_0086 (
    PriceSearch.Saved.insert state8133_0087 verified8133_0087 (
    PriceSearch.Saved.insert state8133_0088 verified8133_0088 (
    PriceSearch.Saved.insert state8133_0089 verified8133_0089 (
    PriceSearch.Saved.insert state8133_0090 verified8133_0090 (
    PriceSearch.Saved.insert state8133_0091 verified8133_0091 (
    PriceSearch.Saved.insert state8133_0092 verified8133_0092 (
    PriceSearch.Saved.insert state8133_0093 verified8133_0093 (
    PriceSearch.Saved.insert state8133_0094 verified8133_0094 (
    PriceSearch.Saved.insert state8133_0095 verified8133_0095 (
    PriceSearch.Saved.insert state8133_0096 verified8133_0096 (
    PriceSearch.Saved.insert state8133_0097 verified8133_0097 (
    PriceSearch.Saved.insert state8133_0098 verified8133_0098 (
    PriceSearch.Saved.insert state8133_0099 verified8133_0099 (
    PriceSearch.Saved.insert state8133_0100 verified8133_0100 (
    PriceSearch.Saved.insert state8133_0101 verified8133_0101 (
    PriceSearch.Saved.insert state8133_0102 verified8133_0102 (
    PriceSearch.Saved.insert state8133_0103 verified8133_0103 (
    PriceSearch.Saved.insert state8133_0104 verified8133_0104 (
    PriceSearch.Saved.insert state8133_0105 verified8133_0105 (
    PriceSearch.Saved.insert state8133_0106 verified8133_0106 (
    PriceSearch.Saved.insert state8133_0107 verified8133_0107 (
    PriceSearch.Saved.insert state8133_0108 verified8133_0108 (
    PriceSearch.Saved.insert state8133_0109 verified8133_0109 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8133_0253 : state8133_0253.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0253 state8133_0253 (by kernel_check_true)

def state8133_0254 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,6)],[0,2,3,4,5,7],390868992⟩

private def saved8133_0254 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0243 verified8133_0243 (
    PriceSearch.Saved.insert state8133_0244 verified8133_0244 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0254 : state8133_0254.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0254 state8133_0254 (by kernel_check_true)

def state8133_0255 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,0,10)],[0,2,3,4,5,7],443768832⟩

private def saved8133_0255 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0144 verified8133_0144 (
    PriceSearch.Saved.insert state8133_0145 verified8133_0145 (
    PriceSearch.Saved.insert state8133_0146 verified8133_0146 (
    PriceSearch.Saved.insert state8133_0147 verified8133_0147 (
    PriceSearch.Saved.insert state8133_0148 verified8133_0148 (
    PriceSearch.Saved.insert state8133_0149 verified8133_0149 (
    PriceSearch.Saved.insert state8133_0150 verified8133_0150 (
    PriceSearch.Saved.insert state8133_0151 verified8133_0151 (
    PriceSearch.Saved.insert state8133_0152 verified8133_0152 (
    PriceSearch.Saved.insert state8133_0153 verified8133_0153 (
    PriceSearch.Saved.insert state8133_0154 verified8133_0154 (
    PriceSearch.Saved.insert state8133_0155 verified8133_0155 (
    PriceSearch.Saved.insert state8133_0156 verified8133_0156 (
    PriceSearch.Saved.insert state8133_0157 verified8133_0157 (
    PriceSearch.Saved.insert state8133_0158 verified8133_0158 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))

theorem verified8133_0255 : state8133_0255.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0255 state8133_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0256 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,3)],[0,2,3,4,5,7],441987072⟩

private def saved8133_0256 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0186 verified8133_0186 (
    PriceSearch.Saved.insert state8133_0187 verified8133_0187 (
    PriceSearch.Saved.insert state8133_0188 verified8133_0188 (
    PriceSearch.Saved.insert state8133_0189 verified8133_0189 (
    PriceSearch.Saved.insert state8133_0190 verified8133_0190 (
    PriceSearch.Saved.insert state8133_0191 verified8133_0191 (
    PriceSearch.Saved.insert state8133_0192 verified8133_0192 (
    PriceSearch.Saved.insert state8133_0193 verified8133_0193 (
    PriceSearch.Saved.insert state8133_0194 verified8133_0194 (
    PriceSearch.Saved.insert state8133_0195 verified8133_0195 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0256 : state8133_0256.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0256 state8133_0256 (by kernel_check_true)

def state8133_0257 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,5)],[0,2,3,4,5,7],441987072⟩

private def saved8133_0257 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0217 verified8133_0217 (
    PriceSearch.Saved.insert state8133_0218 verified8133_0218 (
    PriceSearch.Saved.insert state8133_0219 verified8133_0219 (
    PriceSearch.Saved.insert state8133_0220 verified8133_0220 (
    PriceSearch.Saved.insert state8133_0221 verified8133_0221 (
    PriceSearch.Saved.insert state8133_0222 verified8133_0222 (
    PriceSearch.Saved.insert state8133_0223 verified8133_0223 (
    PriceSearch.Saved.insert state8133_0224 verified8133_0224 (
    PriceSearch.Saved.insert state8133_0225 verified8133_0225 (
    PriceSearch.Saved.insert state8133_0226 verified8133_0226 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0257 : state8133_0257.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0257 state8133_0257 (by kernel_check_true)

def state8133_0258 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,6)],[0,2,3,4,5,7],393142272⟩

private def saved8133_0258 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0245 verified8133_0245 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0258 : state8133_0258.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0258 state8133_0258 (by kernel_check_true)

def state8133_0259 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,8)],[0,2,3,4,5,7],442294272⟩

private def saved8133_0259 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0122 verified8133_0122 (
    PriceSearch.Saved.insert state8133_0123 verified8133_0123 (
    PriceSearch.Saved.insert state8133_0124 verified8133_0124 (
    PriceSearch.Saved.insert state8133_0125 verified8133_0125 (
    PriceSearch.Saved.insert state8133_0126 verified8133_0126 (
    PriceSearch.Saved.insert state8133_0127 verified8133_0127 (
    PriceSearch.Saved.insert state8133_0128 verified8133_0128 (
    PriceSearch.Saved.insert state8133_0129 verified8133_0129 (
    PriceSearch.Saved.insert state8133_0130 verified8133_0130 (
    PriceSearch.Saved.insert state8133_0131 verified8133_0131 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0259 : state8133_0259.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0259 state8133_0259 (by kernel_check_true)

def state8133_0260 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,9)],[0,2,3,4,5,7],432771072⟩

private def saved8133_0260 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0235 verified8133_0235 (
    PriceSearch.Saved.insert state8133_0236 verified8133_0236 (
    PriceSearch.Saved.insert state8133_0237 verified8133_0237 (
    PriceSearch.Saved.insert state8133_0238 verified8133_0238 (
    PriceSearch.Saved.insert state8133_0239 verified8133_0239 (
    PriceSearch.Saved.insert state8133_0240 verified8133_0240 (
    PriceSearch.Saved.insert state8133_0241 verified8133_0241 (
    PriceSearch.Saved.insert state8133_0242 verified8133_0242 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))

theorem verified8133_0260 : state8133_0260.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0260 state8133_0260 (by kernel_check_true)

def state8133_0261 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,1)],[0,2,3,4,5,7],415383552⟩

private def saved8133_0261 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0227 verified8133_0227 (
    PriceSearch.Saved.insert state8133_0228 verified8133_0228 (
    PriceSearch.Saved.insert state8133_0229 verified8133_0229 (
    PriceSearch.Saved.insert state8133_0230 verified8133_0230 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_0261 : state8133_0261.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0261 state8133_0261 (by kernel_check_true)

def state8133_0262 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,6)],[0,2,3,4,5,7],397320192⟩

private def saved8133_0262 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0246 verified8133_0246 (
    PriceSearch.Saved.insert state8133_0247 verified8133_0247 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0262 : state8133_0262.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0262 state8133_0262 (by kernel_check_true)

def state8133_0263 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,4)],[0,2,3,4,5,7],441987072⟩

private def saved8133_0263 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0201 verified8133_0201 (
    PriceSearch.Saved.insert state8133_0202 verified8133_0202 (
    PriceSearch.Saved.insert state8133_0203 verified8133_0203 (
    PriceSearch.Saved.insert state8133_0204 verified8133_0204 (
    PriceSearch.Saved.insert state8133_0205 verified8133_0205 (
    PriceSearch.Saved.insert state8133_0206 verified8133_0206 (
    PriceSearch.Saved.insert state8133_0207 verified8133_0207 (
    PriceSearch.Saved.insert state8133_0208 verified8133_0208 (
    PriceSearch.Saved.insert state8133_0209 verified8133_0209 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))

theorem verified8133_0263 : state8133_0263.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0263 state8133_0263 (by kernel_check_true)

def state8133_0264 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,8,6)],[0,2,3,4,5,7],375693312⟩

theorem verified8133_0264 : state8133_0264.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0264 (by kernel_check_true)

def state8133_0265 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,7)],[0,2,3,4,5,7],427548672⟩

private def saved8133_0265 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0110 verified8133_0110 (
    PriceSearch.Saved.insert state8133_0111 verified8133_0111 (
    PriceSearch.Saved.insert state8133_0112 verified8133_0112 (
    PriceSearch.Saved.insert state8133_0113 verified8133_0113 (
    PriceSearch.Saved.insert state8133_0114 verified8133_0114 (
    PriceSearch.Saved.insert state8133_0115 verified8133_0115 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0265 : state8133_0265.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0265 state8133_0265 (by kernel_check_true)

def state8133_0266 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,0,2)],[0,2,3,4,5,7],441987072⟩

private def saved8133_0266 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0168 verified8133_0168 (
    PriceSearch.Saved.insert state8133_0169 verified8133_0169 (
    PriceSearch.Saved.insert state8133_0170 verified8133_0170 (
    PriceSearch.Saved.insert state8133_0171 verified8133_0171 (
    PriceSearch.Saved.insert state8133_0172 verified8133_0172 (
    PriceSearch.Saved.insert state8133_0173 verified8133_0173 (
    PriceSearch.Saved.insert state8133_0174 verified8133_0174 (
    PriceSearch.Saved.insert state8133_0175 verified8133_0175 (
    PriceSearch.Saved.insert state8133_0176 verified8133_0176 (
    PriceSearch.Saved.insert state8133_0177 verified8133_0177 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0266 : state8133_0266.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0266 state8133_0266 (by kernel_check_true)

def state8133_0267 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_0267 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0250 verified8133_0250 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0267 : state8133_0267.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0267 state8133_0267 (by kernel_check_true)

def state8133_0268 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,6)],[0,2,3,4,5,7],387612672⟩

private def saved8133_0268 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0252 verified8133_0252 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0268 : state8133_0268.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0268 state8133_0268 (by kernel_check_true)

def state8133_0269 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_0269 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0251 verified8133_0251 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0269 : state8133_0269.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0269 state8133_0269 (by kernel_check_true)

def state8133_0270 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,2,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_0270 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0248 verified8133_0248 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0270 : state8133_0270.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0270 state8133_0270 (by kernel_check_true)

def state8133_0271 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,3,6)],[0,2,3,4,5,7],383311872⟩

private def saved8133_0271 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0249 verified8133_0249 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0271 : state8133_0271.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0271 state8133_0271 (by kernel_check_true)

def state8133_0272 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,1,10)],[0,2,3,4,5,7],340119552⟩

theorem verified8133_0272 : state8133_0272.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0272 (by kernel_check_true)

def state8133_0273 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,9)],[0,2,3,4,5,7],343375872⟩

theorem verified8133_0273 : state8133_0273.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0273 (by kernel_check_true)

def state8133_0274 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,7,10)],[0,2,3,4,5,7],348751872⟩

theorem verified8133_0274 : state8133_0274.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0274 (by kernel_check_true)

def state8133_0275 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,9)],[0,2,3,4,5,7],352038912⟩

theorem verified8133_0275 : state8133_0275.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0275 (by kernel_check_true)

def state8133_0276 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,5)],[0,2,3,4,5,7],349888512⟩

theorem verified8133_0276 : state8133_0276.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0276 (by kernel_check_true)

def state8133_0277 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,3)],[0,2,3,4,5,7],339320832⟩

theorem verified8133_0277 : state8133_0277.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0277 (by kernel_check_true)

def state8133_0278 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,5)],[0,2,3,4,5,7],339320832⟩

theorem verified8133_0278 : state8133_0278.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0278 (by kernel_check_true)

def state8133_0279 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,2)],[0,2,3,4,5,7],349888512⟩

theorem verified8133_0279 : state8133_0279.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0279 (by kernel_check_true)

def state8133_0280 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,3)],[0,2,3,4,5,7],349888512⟩

theorem verified8133_0280 : state8133_0280.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0280 (by kernel_check_true)

def state8133_0281 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,2)],[0,2,3,4,5,7],339320832⟩

theorem verified8133_0281 : state8133_0281.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0281 (by kernel_check_true)

def state8133_0282 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,8)],[0,2,3,4,5,7],343990272⟩

theorem verified8133_0282 : state8133_0282.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0282 (by kernel_check_true)

def state8133_0283 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,8)],[0,2,3,4,5,7],336986112⟩

theorem verified8133_0283 : state8133_0283.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0283 (by kernel_check_true)

def state8133_0284 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,2)],[0,2,3,4,5,7],337723392⟩

theorem verified8133_0284 : state8133_0284.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0284 (by kernel_check_true)

def state8133_0285 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,2)],[0,2,3,4,5,7],335941632⟩

theorem verified8133_0285 : state8133_0285.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0285 (by kernel_check_true)

def state8133_0286 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,3)],[0,2,3,4,5,7],335941632⟩

theorem verified8133_0286 : state8133_0286.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0286 (by kernel_check_true)

def state8133_0287 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,4)],[0,2,3,4,5,7],349888512⟩

theorem verified8133_0287 : state8133_0287.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0287 (by kernel_check_true)

def state8133_0288 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,4)],[0,2,3,4,5,7],335941632⟩

theorem verified8133_0288 : state8133_0288.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0288 (by kernel_check_true)

def state8133_0289 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,5)],[0,2,3,4,5,7],335941632⟩

theorem verified8133_0289 : state8133_0289.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0289 (by kernel_check_true)

def state8133_0290 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,4)],[0,2,3,4,5,7],339320832⟩

theorem verified8133_0290 : state8133_0290.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0290 (by kernel_check_true)

def state8133_0291 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,7,1)],[0,2,3,4,5,7],348561408⟩

theorem verified8133_0291 : state8133_0291.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0291 (by kernel_check_true)

def state8133_0292 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,3)],[0,2,3,4,5,7],337723392⟩

theorem verified8133_0292 : state8133_0292.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0292 (by kernel_check_true)

def state8133_0293 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,2,4)],[0,2,3,4,5,7],337723392⟩

theorem verified8133_0293 : state8133_0293.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0293 (by kernel_check_true)

def state8133_0294 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,3,5)],[0,2,3,4,5,7],337723392⟩

theorem verified8133_0294 : state8133_0294.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0294 (by kernel_check_true)

def state8133_0295 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,1),(6,10,11)],[0,2,3,4,5,7],333545472⟩

theorem verified8133_0295 : state8133_0295.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0295 (by kernel_check_true)

def state8133_0296 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,4,10)],[0,2,3,4,5,7],331149312⟩

theorem verified8133_0296 : state8133_0296.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0296 (by kernel_check_true)

def state8133_0297 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,5,10)],[0,2,3,4,5,7],331149312⟩

theorem verified8133_0297 : state8133_0297.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0297 (by kernel_check_true)

def state8133_0298 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,9)],[0,2,3,4,5,7],333637632⟩

theorem verified8133_0298 : state8133_0298.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0298 (by kernel_check_true)

def state8133_0299 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,3)],[0,2,3,4,5,7],331886592⟩

theorem verified8133_0299 : state8133_0299.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0299 (by kernel_check_true)

def state8133_0300 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,2)],[0,2,3,4,5,7],331886592⟩

theorem verified8133_0300 : state8133_0300.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0300 (by kernel_check_true)

def state8133_0301 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,9)],[0,2,3,4,5,7],329797632⟩

theorem verified8133_0301 : state8133_0301.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0301 (by kernel_check_true)

def state8133_0302 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,8)],[0,2,3,4,5,7],325558272⟩

theorem verified8133_0302 : state8133_0302.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0302 (by kernel_check_true)

def state8133_0303 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,8)],[0,2,3,4,5,7],334927872⟩

theorem verified8133_0303 : state8133_0303.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0303 (by kernel_check_true)

def state8133_0304 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,3,2)],[0,2,3,4,5,7],333484032⟩

theorem verified8133_0304 : state8133_0304.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0304 (by kernel_check_true)

def state8133_0305 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,9,10)],[0,2,3,4,5,7],333453312⟩

theorem verified8133_0305 : state8133_0305.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0305 (by kernel_check_true)

def state8133_0306 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,8)],[0,2,3,4,5,7],328691712⟩

theorem verified8133_0306 : state8133_0306.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0306 (by kernel_check_true)

def state8133_0307 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,3,10)],[0,2,3,4,5,7],331149312⟩

theorem verified8133_0307 : state8133_0307.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0307 (by kernel_check_true)

def state8133_0308 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,2)],[0,2,3,4,5,7],334405632⟩

theorem verified8133_0308 : state8133_0308.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0308 (by kernel_check_true)

def state8133_0309 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,3)],[0,2,3,4,5,7],334405632⟩

theorem verified8133_0309 : state8133_0309.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0309 (by kernel_check_true)

def state8133_0310 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,5)],[0,2,3,4,5,7],333484032⟩

theorem verified8133_0310 : state8133_0310.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0310 (by kernel_check_true)

def state8133_0311 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,2,3)],[0,2,3,4,5,7],333484032⟩

theorem verified8133_0311 : state8133_0311.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0311 (by kernel_check_true)

def state8133_0312 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,8,10)],[0,2,3,4,5,7],332163072⟩

theorem verified8133_0312 : state8133_0312.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0312 (by kernel_check_true)

def state8133_0313 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,3,9)],[0,2,3,4,5,7],329797632⟩

theorem verified8133_0313 : state8133_0313.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0313 (by kernel_check_true)

def state8133_0314 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,2,10)],[0,2,3,4,5,7],331149312⟩

theorem verified8133_0314 : state8133_0314.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0314 (by kernel_check_true)

def state8133_0315 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,5)],[0,2,3,4,5,7],334405632⟩

theorem verified8133_0315 : state8133_0315.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0315 (by kernel_check_true)

def state8133_0316 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,1)],[0,2,3,4,5,7],321380352⟩

theorem verified8133_0316 : state8133_0316.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0316 (by kernel_check_true)

def state8133_0317 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,3,8)],[0,2,3,4,5,7],325558272⟩

theorem verified8133_0317 : state8133_0317.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0317 (by kernel_check_true)

def state8133_0318 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,1)],[0,2,3,4,5,7],330043392⟩

theorem verified8133_0318 : state8133_0318.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0318 (by kernel_check_true)

def state8133_0319 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,2,5)],[0,2,3,4,5,7],331886592⟩

theorem verified8133_0319 : state8133_0319.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0320 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,8,3)],[0,2,3,4,5,7],327585792⟩

theorem verified8133_0320 : state8133_0320.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0320 (by kernel_check_true)

def state8133_0321 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,1,7)],[0,2,3,4,5,7],331702272⟩

theorem verified8133_0321 : state8133_0321.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0321 (by kernel_check_true)

def state8133_0322 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,4,7)],[0,2,3,4,5,7],314683392⟩

theorem verified8133_0322 : state8133_0322.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0322 (by kernel_check_true)

def state8133_0323 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,8,2)],[0,2,3,4,5,7],327585792⟩

theorem verified8133_0323 : state8133_0323.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0323 (by kernel_check_true)

def state8133_0324 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(6,10,1)],[0,2,3,4,5,7],326642688⟩

theorem verified8133_0324 : state8133_0324.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0324 (by kernel_check_true)

def state8133_0325 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,9)],[0,2,3,4,5,7],329797632⟩

theorem verified8133_0325 : state8133_0325.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0325 (by kernel_check_true)

def state8133_0326 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,8,5)],[0,2,3,4,5,7],327585792⟩

theorem verified8133_0326 : state8133_0326.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0326 (by kernel_check_true)

def state8133_0327 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,2,9)],[0,2,3,4,5,7],329797632⟩

theorem verified8133_0327 : state8133_0327.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0327 (by kernel_check_true)

def state8133_0328 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,2,8)],[0,2,3,4,5,7],325558272⟩

theorem verified8133_0328 : state8133_0328.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0328 (by kernel_check_true)

def state8133_0329 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,8)],[0,2,3,4,5,7],325558272⟩

theorem verified8133_0329 : state8133_0329.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0329 (by kernel_check_true)

def state8133_0330 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,7)],[0,2,3,4,5,7],321441792⟩

theorem verified8133_0330 : state8133_0330.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0330 (by kernel_check_true)

def state8133_0331 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,9,4)],[0,2,3,4,5,7],334405632⟩

theorem verified8133_0331 : state8133_0331.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0331 (by kernel_check_true)

def state8133_0332 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,4)],[0,2,3,4,5,7],333484032⟩

theorem verified8133_0332 : state8133_0332.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0332 (by kernel_check_true)

def state8133_0333 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(6,5,1)],[0,2,3,4,5,7],321380352⟩

theorem verified8133_0333 : state8133_0333.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0333 (by kernel_check_true)

def state8133_0334 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,7)],[0,2,3,4,5],632082432⟩

theorem verified8133_0334 : state8133_0334.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0334 (by kernel_check_true)

def state8133_0335 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,9)],[0,2,3,4,5],626245632⟩

theorem verified8133_0335 : state8133_0335.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0335 (by kernel_check_true)

def state8133_0336 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,7),(6,0,6),(7,0,10)],[0,2,3,4,5],602376192⟩

theorem verified8133_0336 : state8133_0336.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0336 (by kernel_check_true)

def state8133_0337 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,3)],[0,2,3,4,5],603205632⟩

theorem verified8133_0337 : state8133_0337.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0337 (by kernel_check_true)

def state8133_0338 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,2)],[0,2,3,4,5],603205632⟩

theorem verified8133_0338 : state8133_0338.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0338 (by kernel_check_true)

def state8133_0339 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,4)],[0,2,3,4,5],603205632⟩

theorem verified8133_0339 : state8133_0339.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0339 (by kernel_check_true)

def state8133_0340 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,6)],[0,2,3,4,5,7],427548672⟩

private def saved8133_0340 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0334 verified8133_0334 (
    PriceSearch.Saved.insert state8133_0335 verified8133_0335 (
    PriceSearch.Saved.insert state8133_0336 verified8133_0336 (
    PriceSearch.Saved.insert state8133_0337 verified8133_0337 (
    PriceSearch.Saved.insert state8133_0338 verified8133_0338 (
    PriceSearch.Saved.insert state8133_0339 verified8133_0339 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0340 : state8133_0340.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0340 state8133_0340 (by kernel_check_true)

def state8133_0341 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,0,10)],[0,2,3,4,5,7],376246272⟩

theorem verified8133_0341 : state8133_0341.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0341 (by kernel_check_true)

def state8133_0342 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,3)],[0,2,3,4,5,7],376799232⟩

theorem verified8133_0342 : state8133_0342.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0342 (by kernel_check_true)

def state8133_0343 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,5)],[0,2,3,4,5,7],376799232⟩

theorem verified8133_0343 : state8133_0343.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0343 (by kernel_check_true)

def state8133_0344 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,2)],[0,2,3,4,5,7],376799232⟩

theorem verified8133_0344 : state8133_0344.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0344 (by kernel_check_true)

def state8133_0345 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,1)],[0,2,3,4,5,7],376184832⟩

theorem verified8133_0345 : state8133_0345.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0345 (by kernel_check_true)

def state8133_0346 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,8)],[0,2,3,4,5,7],369942528⟩

theorem verified8133_0346 : state8133_0346.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0346 (by kernel_check_true)

def state8133_0347 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,9)],[0,2,3,4,5,7],368898048⟩

theorem verified8133_0347 : state8133_0347.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0347 (by kernel_check_true)

def state8133_0348 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,6)],[0,2,3,4,5,7],335695872⟩

theorem verified8133_0348 : state8133_0348.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0348 (by kernel_check_true)

def state8133_0349 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,6)],[0,2,3,4,5,7],339290112⟩

theorem verified8133_0349 : state8133_0349.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0349 (by kernel_check_true)

def state8133_0350 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,6)],[0,2,3,4,5,7],346079232⟩

theorem verified8133_0350 : state8133_0350.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0350 (by kernel_check_true)

def state8133_0351 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,4)],[0,2,3,4,5,7],376799232⟩

theorem verified8133_0351 : state8133_0351.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0351 (by kernel_check_true)

def state8133_0352 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,9,6)],[0,2,3,4,5,7],336678912⟩

theorem verified8133_0352 : state8133_0352.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0352 (by kernel_check_true)

def state8133_0353 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,4,6)],[0,2,3,4,5,7],334897152⟩

theorem verified8133_0353 : state8133_0353.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0353 (by kernel_check_true)

def state8133_0354 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,0,7)],[0,2,3,4,5,7],331702272⟩

theorem verified8133_0354 : state8133_0354.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0354 (by kernel_check_true)

def state8133_0355 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,2,6)],[0,2,3,4,5,7],334897152⟩

theorem verified8133_0355 : state8133_0355.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0355 (by kernel_check_true)

def state8133_0356 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,5,6)],[0,2,3,4,5,7],334897152⟩

theorem verified8133_0356 : state8133_0356.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0356 (by kernel_check_true)

def state8133_0357 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,3,6)],[0,2,3,4,5,7],334897152⟩

theorem verified8133_0357 : state8133_0357.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0357 (by kernel_check_true)

def state8133_0358 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,6)],[0,2,3,4,5,7],336003072⟩

theorem verified8133_0358 : state8133_0358.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0358 (by kernel_check_true)

def state8133_0359 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,8,10)],[0,2,3,4,5,7],293419008⟩

theorem verified8133_0359 : state8133_0359.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0359 (by kernel_check_true)

def state8133_0360 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,7),(6,10,11)],[0,2,3,4,5,7],286384128⟩

theorem verified8133_0360 : state8133_0360.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0360 (by kernel_check_true)

def state8133_0361 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,7,10)],[0,2,3,4,5,7],311666688⟩

theorem verified8133_0361 : state8133_0361.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0361 (by kernel_check_true)

def state8133_0362 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,9)],[0,2,3,4,5,7],312066048⟩

theorem verified8133_0362 : state8133_0362.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0362 (by kernel_check_true)

def state8133_0363 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,2,10)],[0,2,3,4,5,7],286537728⟩

theorem verified8133_0363 : state8133_0363.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0363 (by kernel_check_true)

def state8133_0364 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,3,10)],[0,2,3,4,5,7],286537728⟩

theorem verified8133_0364 : state8133_0364.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0364 (by kernel_check_true)

def state8133_0365 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,4,10)],[0,2,3,4,5,7],286537728⟩

theorem verified8133_0365 : state8133_0365.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0365 (by kernel_check_true)

def state8133_0366 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,5,10)],[0,2,3,4,5,7],286537728⟩

theorem verified8133_0366 : state8133_0366.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0366 (by kernel_check_true)

def state8133_0367 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,2)],[0,2,3,4,5,7],286230528⟩

theorem verified8133_0367 : state8133_0367.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0367 (by kernel_check_true)

def state8133_0368 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,3)],[0,2,3,4,5,7],286230528⟩

theorem verified8133_0368 : state8133_0368.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0368 (by kernel_check_true)

def state8133_0369 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,5)],[0,2,3,4,5,7],286230528⟩

theorem verified8133_0369 : state8133_0369.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0369 (by kernel_check_true)

def state8133_0370 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,9,1)],[0,2,3,4,5,7],291452928⟩

theorem verified8133_0370 : state8133_0370.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0370 (by kernel_check_true)

def state8133_0371 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,2)],[0,2,3,4,5,7],308471808⟩

theorem verified8133_0371 : state8133_0371.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0371 (by kernel_check_true)

def state8133_0372 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,3)],[0,2,3,4,5,7],308471808⟩

theorem verified8133_0372 : state8133_0372.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0372 (by kernel_check_true)

def state8133_0373 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,4)],[0,2,3,4,5,7],308471808⟩

theorem verified8133_0373 : state8133_0373.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0373 (by kernel_check_true)

def state8133_0374 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,5)],[0,2,3,4,5,7],308471808⟩

theorem verified8133_0374 : state8133_0374.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0374 (by kernel_check_true)

def state8133_0375 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,9)],[0,2,3,4,5,7],286660608⟩

theorem verified8133_0375 : state8133_0375.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0375 (by kernel_check_true)

def state8133_0376 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,1)],[0,2,3,4,5,7],309018624⟩

theorem verified8133_0376 : state8133_0376.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0376 (by kernel_check_true)

def state8133_0377 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,1)],[0,2,3,4,5,7],286675968⟩

theorem verified8133_0377 : state8133_0377.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0377 (by kernel_check_true)

def state8133_0378 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,7,8)],[0,2,3,4,5,7],299347968⟩

theorem verified8133_0378 : state8133_0378.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0378 (by kernel_check_true)

def state8133_0379 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,1,10)],[0,2,3,4,5,7],286092288⟩

theorem verified8133_0379 : state8133_0379.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0379 (by kernel_check_true)

def state8133_0380 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,9,10)],[0,2,3,4,5,7],286107648⟩

theorem verified8133_0380 : state8133_0380.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0380 (by kernel_check_true)

def state8133_0381 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,9)],[0,2,3,4,5,7],288694272⟩

theorem verified8133_0381 : state8133_0381.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0381 (by kernel_check_true)

def state8133_0382 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,2,4)],[0,2,3,4,5,7],289763328⟩

theorem verified8133_0382 : state8133_0382.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0382 (by kernel_check_true)

def state8133_0383 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,3,5)],[0,2,3,4,5,7],289763328⟩

theorem verified8133_0383 : state8133_0383.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0384 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,4,2)],[0,2,3,4,5,7],289763328⟩

theorem verified8133_0384 : state8133_0384.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0384 (by kernel_check_true)

def state8133_0385 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,5,3)],[0,2,3,4,5,7],289763328⟩

theorem verified8133_0385 : state8133_0385.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0385 (by kernel_check_true)

def state8133_0386 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,7),(6,10,4)],[0,2,3,4,5,7],286230528⟩

theorem verified8133_0386 : state8133_0386.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0386 (by kernel_check_true)

def state8133_0387 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,2)],[0,2,3,4,5,7],288595968⟩

theorem verified8133_0387 : state8133_0387.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0387 (by kernel_check_true)

def state8133_0388 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,3)],[0,2,3,4,5,7],288595968⟩

theorem verified8133_0388 : state8133_0388.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0388 (by kernel_check_true)

def state8133_0389 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,5)],[0,2,3,4,5,7],288595968⟩

theorem verified8133_0389 : state8133_0389.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0389 (by kernel_check_true)

def state8133_0390 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,8,1)],[0,2,3,4,5,7],288473088⟩

theorem verified8133_0390 : state8133_0390.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0390 (by kernel_check_true)

def state8133_0391 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,9,2)],[0,2,3,4,5,7],284663808⟩

theorem verified8133_0391 : state8133_0391.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0391 (by kernel_check_true)

def state8133_0392 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,9,3)],[0,2,3,4,5,7],284663808⟩

theorem verified8133_0392 : state8133_0392.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0392 (by kernel_check_true)

def state8133_0393 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,9,5)],[0,2,3,4,5,7],284663808⟩

theorem verified8133_0393 : state8133_0393.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0393 (by kernel_check_true)

def state8133_0394 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,2)],[0,2,3,4,5,7],284448768⟩

theorem verified8133_0394 : state8133_0394.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0394 (by kernel_check_true)

def state8133_0395 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,3)],[0,2,3,4,5,7],284448768⟩

theorem verified8133_0395 : state8133_0395.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0395 (by kernel_check_true)

def state8133_0396 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,1,5)],[0,2,3,4,5,7],284448768⟩

theorem verified8133_0396 : state8133_0396.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0396 (by kernel_check_true)

def state8133_0397 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,3,2)],[0,2,3,4,5,7],282421248⟩

theorem verified8133_0397 : state8133_0397.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0397 (by kernel_check_true)

def state8133_0398 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(6,4,5)],[0,2,3,4,5,7],282421248⟩

theorem verified8133_0398 : state8133_0398.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0398 (by kernel_check_true)

def state8133_0399 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,2)],[0,3,4,5],880238592⟩

theorem verified8133_0399 : state8133_0399.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0399 (by kernel_check_true)

def state8133_0400 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,7)],[0,3,4,5],829575168⟩

theorem verified8133_0400 : state8133_0400.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0400 (by kernel_check_true)

def state8133_0401 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,8),(6,0,6),(7,0,7),(2,0,10)],[0,3,4,5],829283328⟩

theorem verified8133_0401 : state8133_0401.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0401 (by kernel_check_true)

def state8133_0402 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,6)],[0,3,4,5],822601728⟩

theorem verified8133_0402 : state8133_0402.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0402 (by kernel_check_true)

def state8133_0403 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,9)],[0,3,4,5],823707648⟩

theorem verified8133_0403 : state8133_0403.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0403 (by kernel_check_true)

def state8133_0404 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,1)],[0,3,4,5],825151488⟩

theorem verified8133_0404 : state8133_0404.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0404 (by kernel_check_true)

def state8133_0405 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,8)],[0,3,4,5],820697088⟩

theorem verified8133_0405 : state8133_0405.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0405 (by kernel_check_true)

def state8133_0406 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,7)],[0,2,3,4,5],658132992⟩

private def saved8133_0406 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0399 verified8133_0399 (
    PriceSearch.Saved.insert state8133_0400 verified8133_0400 (
    PriceSearch.Saved.insert state8133_0401 verified8133_0401 (
    PriceSearch.Saved.insert state8133_0402 verified8133_0402 (
    PriceSearch.Saved.insert state8133_0403 verified8133_0403 (
    PriceSearch.Saved.insert state8133_0404 verified8133_0404 (
    PriceSearch.Saved.insert state8133_0405 verified8133_0405 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_0406 : state8133_0406.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0406 state8133_0406 (by kernel_check_true)

def state8133_0407 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,9)],[0,2,3,4,5],642465792⟩

theorem verified8133_0407 : state8133_0407.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0407 (by kernel_check_true)

def state8133_0408 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,0,6),(7,0,10)],[0,2,3,4,5],622138368⟩

theorem verified8133_0408 : state8133_0408.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0408 (by kernel_check_true)

def state8133_0409 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,2)],[0,2,3,4,5],622854144⟩

theorem verified8133_0409 : state8133_0409.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0409 (by kernel_check_true)

def state8133_0410 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,3)],[0,2,3,4,5],622854144⟩

theorem verified8133_0410 : state8133_0410.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0410 (by kernel_check_true)

def state8133_0411 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,4)],[0,2,3,4,5],622854144⟩

theorem verified8133_0411 : state8133_0411.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0411 (by kernel_check_true)

def state8133_0412 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,1)],[0,2,3,4,5],604864512⟩

theorem verified8133_0412 : state8133_0412.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0412 (by kernel_check_true)

def state8133_0413 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,5)],[0,2,3,4,5],622854144⟩

theorem verified8133_0413 : state8133_0413.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0413 (by kernel_check_true)

def state8133_0414 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,6)],[0,2,3,4,5],597368832⟩

theorem verified8133_0414 : state8133_0414.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0414 (by kernel_check_true)

def state8133_0415 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,8)],[0,2,3,4,5],596557824⟩

theorem verified8133_0415 : state8133_0415.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0415 (by kernel_check_true)

def state8133_0416 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,0,10),(7,0,7)],[0,2,3,4,5],608845824⟩

theorem verified8133_0416 : state8133_0416.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0416 (by kernel_check_true)

def state8133_0417 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,0,10),(7,0,9)],[0,2,3,4,5],602723328⟩

theorem verified8133_0417 : state8133_0417.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0417 (by kernel_check_true)

def state8133_0418 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,8),(6,0,10),(7,0,11)],[0,2,3,4,5],571244544⟩

theorem verified8133_0418 : state8133_0418.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0418 (by kernel_check_true)

def state8133_0419 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,2),(7,0,7)],[0,2,3,4,5],608722944⟩

theorem verified8133_0419 : state8133_0419.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0419 (by kernel_check_true)

def state8133_0420 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,2),(7,0,9)],[0,2,3,4,5],604545024⟩

theorem verified8133_0420 : state8133_0420.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0420 (by kernel_check_true)

def state8133_0421 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,3),(7,0,7)],[0,2,3,4,5],608722944⟩

theorem verified8133_0421 : state8133_0421.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0421 (by kernel_check_true)

def state8133_0422 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,3),(7,0,9)],[0,2,3,4,5],604545024⟩

theorem verified8133_0422 : state8133_0422.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0422 (by kernel_check_true)

def state8133_0423 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,4),(7,0,7)],[0,2,3,4,5],608722944⟩

theorem verified8133_0423 : state8133_0423.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0423 (by kernel_check_true)

def state8133_0424 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,5),(7,0,7)],[0,2,3,4,5],608722944⟩

theorem verified8133_0424 : state8133_0424.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0424 (by kernel_check_true)

def state8133_0425 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,5),(7,0,9)],[0,2,3,4,5],604545024⟩

theorem verified8133_0425 : state8133_0425.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0425 (by kernel_check_true)

def state8133_0426 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,0,9),(7,0,7)],[0,2,3,4,5],596189184⟩

theorem verified8133_0426 : state8133_0426.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0426 (by kernel_check_true)

def state8133_0427 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,0,10)],[0,2,3,4,5,7],397744128⟩

private def saved8133_0427 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0416 verified8133_0416 (
    PriceSearch.Saved.insert state8133_0417 verified8133_0417 (
    PriceSearch.Saved.insert state8133_0418 verified8133_0418 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0427 : state8133_0427.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0427 state8133_0427 (by kernel_check_true)

def state8133_0428 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,6)],[0,2,3,4,5,7],442294272⟩

private def saved8133_0428 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0406 verified8133_0406 (
    PriceSearch.Saved.insert state8133_0407 verified8133_0407 (
    PriceSearch.Saved.insert state8133_0408 verified8133_0408 (
    PriceSearch.Saved.insert state8133_0409 verified8133_0409 (
    PriceSearch.Saved.insert state8133_0410 verified8133_0410 (
    PriceSearch.Saved.insert state8133_0411 verified8133_0411 (
    PriceSearch.Saved.insert state8133_0412 verified8133_0412 (
    PriceSearch.Saved.insert state8133_0413 verified8133_0413 (
    PriceSearch.Saved.insert state8133_0414 verified8133_0414 (
    PriceSearch.Saved.insert state8133_0415 verified8133_0415 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0428 : state8133_0428.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0428 state8133_0428 (by kernel_check_true)

def state8133_0429 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,1)],[0,2,3,4,5,7],387729408⟩

theorem verified8133_0429 : state8133_0429.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0429 (by kernel_check_true)

def state8133_0430 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,4)],[0,2,3,4,5,7],396632064⟩

private def saved8133_0430 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0423 verified8133_0423 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0430 : state8133_0430.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0430 state8133_0430 (by kernel_check_true)

def state8133_0431 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,9)],[0,2,3,4,5,7],392982528⟩

private def saved8133_0431 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0426 verified8133_0426 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0431 : state8133_0431.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0431 state8133_0431 (by kernel_check_true)

def state8133_0432 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,3)],[0,2,3,4,5,7],396632064⟩

private def saved8133_0432 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0421 verified8133_0421 (
    PriceSearch.Saved.insert state8133_0422 verified8133_0422 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0432 : state8133_0432.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0432 state8133_0432 (by kernel_check_true)

def state8133_0433 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,2)],[0,2,3,4,5,7],396632064⟩

private def saved8133_0433 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0419 verified8133_0419 (
    PriceSearch.Saved.insert state8133_0420 verified8133_0420 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0433 : state8133_0433.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0433 state8133_0433 (by kernel_check_true)

def state8133_0434 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,5)],[0,2,3,4,5,7],396632064⟩

private def saved8133_0434 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0424 verified8133_0424 (
    PriceSearch.Saved.insert state8133_0425 verified8133_0425 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0434 : state8133_0434.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0434 state8133_0434 (by kernel_check_true)

def state8133_0435 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,8)],[0,2,3,4,5,7],371441664⟩

theorem verified8133_0435 : state8133_0435.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0435 (by kernel_check_true)

def state8133_0436 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,7)],[0,2,3,4,5,7],369942528⟩

theorem verified8133_0436 : state8133_0436.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0436 (by kernel_check_true)

def state8133_0437 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,6)],[0,2,3,4,5,7],346202112⟩

theorem verified8133_0437 : state8133_0437.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0437 (by kernel_check_true)

def state8133_0438 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,6)],[0,2,3,4,5,7],358428672⟩

theorem verified8133_0438 : state8133_0438.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0438 (by kernel_check_true)

def state8133_0439 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,6)],[0,2,3,4,5,7],336494592⟩

theorem verified8133_0439 : state8133_0439.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0439 (by kernel_check_true)

def state8133_0440 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,9,6)],[0,2,3,4,5,7],338890752⟩

theorem verified8133_0440 : state8133_0440.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0440 (by kernel_check_true)

def state8133_0441 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,2,6)],[0,2,3,4,5,7],336863232⟩

theorem verified8133_0441 : state8133_0441.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0441 (by kernel_check_true)

def state8133_0442 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,3,6)],[0,2,3,4,5,7],336863232⟩

theorem verified8133_0442 : state8133_0442.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0442 (by kernel_check_true)

def state8133_0443 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,6)],[0,2,3,4,5,7],336863232⟩

theorem verified8133_0443 : state8133_0443.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0443 (by kernel_check_true)

def state8133_0444 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,5,6)],[0,2,3,4,5,7],336863232⟩

theorem verified8133_0444 : state8133_0444.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0444 (by kernel_check_true)

def state8133_0445 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,6)],[0,2,3,4,5,7],337477632⟩

theorem verified8133_0445 : state8133_0445.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0445 (by kernel_check_true)

def state8133_0446 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,1,10)],[0,2,3,4,5,7],289655808⟩

theorem verified8133_0446 : state8133_0446.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0446 (by kernel_check_true)

def state8133_0447 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,9,10)],[0,2,3,4,5,7],290224128⟩

theorem verified8133_0447 : state8133_0447.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
