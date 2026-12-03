import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8226_01

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack8226 : PriceSearch.ProgramReplay.Rack := ⟨111,#[
  0x2437a0612437a0412437a02124a6409125298081255e0001258920712589205125892031259460a1270f2007270f2005270f20032793200827c8900a27ec300627ec300427ec300227f2c009289f4068289f4048289f402828b4d09728b4d09528b4d09328cd309a28cf109628cf109428cf109228f9407828f9405828f940382900c0a8293ae063293ae045293ae027298c7067298c7065298c7047298c7043298c7025298c7023299e4075299e4073299e4064299e4062299e4057299e4053299e4046299e4042299e4037299e4035299e4026299e4024299f009829c6186a29c6184a29c6182a29cc009029e3a07229e3a05429e3a03629ef58a729ef58a529ef58a32a04e8ab2a1a787a2a1a785a2a1a783a2a3530762a3530742a3530562a3530522a3530342a3530322a43b8a62a43b8a42a43b8a22a7ac0692a7ac0492a7ac0292a9680182ad670872ad670852ad670832b09108a2b2530862b2530842b2530822b3ca0a92b4f60792b4f60592b4f60392bbe00702bbe00502bbe00302be740602be740402be740202c4140a02d0500162d0500142d0500122d1400172d1400152d1400132d41001a2de840802e8680892fa8001931178010,
  0x173480401e9c20901e9d40701e9d40301f4060501fa480601fa480201fea58a02007e01020a0e08024a9d0452512d04125a7e04625a7e04225e4d04825ef2049263ed047263ed04326a9b04a2c1560752c1560352c5ca0812c5ca0722c5ca0362c6060612c6060212c6f60162c6f60122c9a80182cab60712cab60312caef0152cc3c0792cc3c0392ce1c0692ce1c0652ce1c0292ce1c0252ce760852ceee0782ceee0762ceee0382ceee0322cf480192d14607a2d14603a2d1640a52d1be0732d1be0622d1be0372d1be0262d2090a92d3bc0862d3bc0822d5d80512d5f60632d5f60272d69b0a12d6aa0682d6aa0282d7130a62d7130a22d7e508a2d8300962d8300922d8378ab2d86c0912d88a0a82d95c06a2d95c02a2d97a0562d97a0522d9d401a2daa30172daa30132db3c0952dc2c0872dc2c0832dc860592dcc20582dce00572dce00532de6609a2dea20892df0b05a2df1a0672df1a0232df290a72df290a32e44e0982e57a0972e57a0933265a01432fba07432fba034330c8054332e4064332e40243350008433cbc09433f7d0a4391d0005397e80093a3280073a3280033a7d80063a7d80023adf000a3b3900013b6240083ff44004,
  0x173480311e9d40411e9d40211f2410811f4060611f67c0911fa480711fa480511fea58a12007e00124a9d0362512d03025a7e03725a7e03525ed4038263ed034263ed032267ad03926a9b03a2bf1c0902c1560462c1560262c5ca0452c5ca0272c6060702c6060502c6f60072c6f60052c95a0092ca7a0962cab60402cab60202caef0062cbc40482cbc40282ce1c0762ce1c0562cf480472cf480252d09209a2d0920972d0920952d14604a2d14602a2d1640a62d2720942d2720922d3da0492d3da0292d4340782d4340582d5ba0a82d5d80602d5f60722d5f60542d69b0a02d6e60872d6e60852d7040862d7130a72d7130a52d8378ab2d95c07a2d95c05a2d97a0672d97a0652d9980752d9980572d9980422d9980242d9d400a2daa30042daa30022dab20982dab508a2dce00642dce00622dea20842dea20822df0b06a2df290a42df290a22df380082df740742df740522dfb00682dfdd0a92e0fa0802e2260792e2260592e76c0692ea750893265a00332fba04332fba023330c80633324e093332e4073332e405333afa08333f7d0a3391d001639af40183a3280143a3280123a7d80173a7d80153adf001a3b1380193b3900103ff44013,
  0x173480201e9c20901e9d40501e9d40301f4060701fa480601fa480401fea58a02007e01020a0e08024a9d0272512d02125a7e02625a7e02425e4d02825ef2029263ed025263ed02326a9b02a2c1560572c1560372c5ca0812c5ca0542c5ca0362c6060612c6060412c6f60162c6f60142c9a80182cab60512cab60312caef0172cc3c0592cc3c0392ce1c0692ce1c0672ce1c0492ce1c0472ce760872ceee0582ceee0562ceee0382ceee0342cf480192d14605a2d14603a2d1640a72d1be0642d1be0532d1be0462d1be0352d2090a92d3bc0862d3bc0842d5d80712d5f60632d5f60452d69b0a12d6aa0682d6aa0482d7130a62d7130a42d7e508a2d8300962d8300942d8378ab2d86c0912d88a0a82d95c06a2d95c04a2d97a0762d97a0742d9d401a2daa30152daa30132db3c0972dc2c0852dc2c0832dc860792dcc20782dce00752dce00732de6609a2dea20892df0b07a2df1a0652df1a0432df290a52df290a32e44e0982e57a0952e57a0933265a01232fba05232fba032330c8072332e4062332e40423350008233cbc09233f7d0a2391d0007397e80093a3280053a3280033a7d80063a7d80043adf000a3b3900013b6240083ff44002,
  0x173480511e9d40611e9d40211f2410811f4060411f67c0911fa480711fa480311fea58a12007e00124a9d0542512d05025a7e05725a7e05325ed4058263ed056263ed052267ad05926a9b05a2bf1c0902c1560642c1560242c5ca0632c5ca0272c6060702c6060302c6f60072c6f60032c95a0092ca7a0942cab60602cab60202caef0042cbc40682cbc40282ce1c0742ce1c0342cf480672cf480232d09209a2d0920972d0920932d14606a2d14602a2d1640a42d2720962d2720922d3da0692d3da0292d4340782d4340382d5ba0a82d5d80402d5f60722d5f60362d69b0a02d6e60872d6e60832d7040842d7130a72d7130a32d8378ab2d95c07a2d95c03a2d97a0472d97a0432d9980732d9980622d9980372d9980262d9d400a2daa30062daa30022dab20982dab508a2dce00462dce00422dea20862dea20822df0b04a2df290a62df290a22df380082df740762df740322dfb00482dfdd0a92e0fa0802e2260792e2260392e76c0492ea750893265a00532fba06532fba025330c80453324e095332e4075332e403533afa08533f7d0a5391d001439af40183a3280163a3280123a7d80173a7d80133adf001a3b1380193b3900103ff44015,
  0x13790090159da0801b3080701b3080501b3080301c0280601c0280401c0280201c0640a01eb900102120009121abe081252380962523809425238092256340862563408425634082257d8097257d8095257d8093259f4087259f4085259f408325e6809a2624908a282650612826504128265021284f9071284f9051284f903128a7b0a12abff0722abff0542abff0362b1360762b1360742b1360562b1360522b1360342b1360322b2530752b2530732b2530642b2530622b2530572b2530532b2530462b2530422b2530372b2530352b2530262b2530242b4f60a62b4f60a42b4f60a22b68b0632b68b0452b68b0272b82007a2b82005a2b82003a2b92e0ab2ba3c0a72ba3c0a52ba3c0a32bbc20672bbc20652bbc20472bbc20432bbc20252bbc20232bd6606a2bd6604a2bd6602a2be080982c5f40892d5ba0162d5ba0142d5ba0122e47b0172e47b0152e47b0132e7e101a301ca078301ca058301ca0383038c0793038c0593038c0393056c0693056c0493056c0293094a0683094a0483094a02830bc00a930dbe0a831cdc01932024018381f800139ef000739ef000539ef00033a3a00063a3a00043a3a00023aa3000a3d9100093e978008,
  0x173480711e9d40611e9d40411f2410811f4060211f67c0911fa480511fa480311fea58a12007e00124a9d0722512d07025a7e07525a7e07325ed4078263ed076263ed074267ad07926a9b07a2bf1c0902c1560622c1560422c5ca0632c5ca0452c6060502c6060302c6f60052c6f60032c95a0092ca7a0922cab60602cab60402caef0022cbc40682cbc40482ce1c0522ce1c0322cf480652cf480432d09209a2d0920952d0920932d14606a2d14604a2d1640a22d2720962d2720942d3da0692d3da0492d4340582d4340382d5ba0a82d5d80202d5f60542d5f60362d69b0a02d6e60852d6e60832d7040822d7130a52d7130a32d8378ab2d95c05a2d95c03a2d97a0252d97a0232d9980642d9980532d9980462d9980352d9d400a2daa30062daa30042dab20982dab508a2dce00262dce00242dea20862dea20842df0b02a2df290a62df290a42df380082df740562df740342dfb00282dfdd0a92e0fa0802e2260592e2260392e76c0292ea750893265a00732fba06732fba047330c80273324e097332e4057332e403733afa08733f7d0a7391d001239af40183a3280163a3280143a7d80153a7d80133adf001a3b1380193b3900103ff44017,
  0x173480601e9c20901e9d40701e9d40501f4060301fa480401fa480201fea58a02007e01020a0e08024a9d0632512d06125a7e06425a7e06225e4d06825ef2069263ed067263ed06526a9b06a2c1560732c1560532c5ca0812c5ca0722c5ca0542c6060412c6060212c6f60142c6f60122c9a80182cab60712cab60512caef0132cc3c0792cc3c0592ce1c0492ce1c0432ce1c0292ce1c0232ce760832ceee0782ceee0742ceee0582ceee0522cf480192d14607a2d14605a2d1640a32d1be0752d1be0572d1be0422d1be0242d2090a92d3bc0842d3bc0822d5d80312d5f60452d5f60272d69b0a12d6aa0482d6aa0282d7130a42d7130a22d7e508a2d8300942d8300922d8378ab2d86c0912d88a0a82d95c04a2d95c02a2d97a0342d97a0322d9d401a2daa30172daa30152db3c0932dc2c0872dc2c0852dc860392dcc20382dce00372dce00352de6609a2dea20892df0b03a2df1a0472df1a0252df290a72df290a52e44e0982e57a0972e57a0953265a01632fba07632fba056330c8036332e4046332e40263350008633cbc09633f7d0a6391d0003397e80093a3280073a3280053a7d80043a7d80023adf000a3b3900013b6240083ff44006]⟩

theorem rack8226_ok : rack8226.valid ledger8226 ranks8226=true := by kernel_check_true

def state8226_0896 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,7,8)],[0,1,3,4,6,7],315475968⟩

theorem verified8226_0896 : state8226_0896.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0896 (by kernel_check_true)

def state8226_0897 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,7),(5,10,9)],[0,1,3,4,6,7],323908608⟩

theorem verified8226_0897 : state8226_0897.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0897 (by kernel_check_true)

def state8226_0898 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,3,9)],[0,1,3,4,6,7],324329472⟩

theorem verified8226_0898 : state8226_0898.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0898 (by kernel_check_true)

def state8226_0899 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,7),(5,1,10)],[0,1,3,4,6,7],299655168⟩

theorem verified8226_0899 : state8226_0899.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0899 (by kernel_check_true)

def state8226_0900 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,7),(5,6,10)],[0,1,3,4,6,7],288313344⟩

theorem verified8226_0900 : state8226_0900.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0900 (by kernel_check_true)

def state8226_0901 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,2,9)],[0,1,3,4,6,7],320151552⟩

theorem verified8226_0901 : state8226_0901.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0901 (by kernel_check_true)

def state8226_0902 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,4,9)],[0,1,3,4,6,7],308785152⟩

theorem verified8226_0902 : state8226_0902.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0902 (by kernel_check_true)

def state8226_0903 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,5,9)],[0,1,3,4,6,7],321835008⟩

theorem verified8226_0903 : state8226_0903.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0903 (by kernel_check_true)

def state8226_0904 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,7,9)],[0,1,3,4,6,7],324108288⟩

theorem verified8226_0904 : state8226_0904.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0904 (by kernel_check_true)

def state8226_0905 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,1,3)],[0,1,3,4,6,7],289701888⟩

theorem verified8226_0905 : state8226_0905.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0905 (by kernel_check_true)

def state8226_0906 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,1,5)],[0,1,3,4,6,7],300730368⟩

theorem verified8226_0906 : state8226_0906.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0906 (by kernel_check_true)

def state8226_0907 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,1,7)],[0,1,3,4,6,7],291883008⟩

theorem verified8226_0907 : state8226_0907.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0907 (by kernel_check_true)

def state8226_0908 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,1,2)],[0,1,3,4,6,7],294893568⟩

theorem verified8226_0908 : state8226_0908.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0908 (by kernel_check_true)

def state8226_0909 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,1,4)],[0,1,3,4,6,7],302481408⟩

theorem verified8226_0909 : state8226_0909.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0909 (by kernel_check_true)

def state8226_0910 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,6,5)],[0,1,3,4,6,7],286040064⟩

theorem verified8226_0910 : state8226_0910.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0910 (by kernel_check_true)

def state8226_0911 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,6,7)],[0,1,3,4,6,7],285769728⟩

theorem verified8226_0911 : state8226_0911.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0911 (by kernel_check_true)

def state8226_0912 : PriceSearch.SearchPosition := ⟨6,12,[(2,1,7),(5,10,11)],[0,1,3,4,6,7],276639744⟩

theorem verified8226_0912 : state8226_0912.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0912 (by kernel_check_true)

def state8226_0913 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,7),(5,10,4)],[0,1,3,4,6,7],281124864⟩

theorem verified8226_0913 : state8226_0913.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0913 (by kernel_check_true)

def state8226_0914 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,6,2)],[0,1,3,4,6,7],284811264⟩

theorem verified8226_0914 : state8226_0914.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0914 (by kernel_check_true)

def state8226_0915 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,6,4)],[0,1,3,4,6,7],290955264⟩

theorem verified8226_0915 : state8226_0915.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0915 (by kernel_check_true)

def state8226_0916 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(5,8,9)],[0,1,3,4,6,7],283213824⟩

theorem verified8226_0916 : state8226_0916.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0916 (by kernel_check_true)

def state8226_0917 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,7),(5,2,10)],[0,1,3,4,6,7],276354048⟩

theorem verified8226_0917 : state8226_0917.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0917 (by kernel_check_true)

def state8226_0918 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,7),(5,10,5)],[0,1,3,4,6,7],276209664⟩

theorem verified8226_0918 : state8226_0918.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0918 (by kernel_check_true)

def state8226_0919 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(5,0,8),(1,0,4),(4,1,5)],[0,3,6,7],868749312⟩

theorem verified8226_0919 : state8226_0919.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0919 (by kernel_check_true)

def state8226_0920 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,2),(5,0,8),(1,0,4),(4,1,10)],[0,3,6,7],827685888⟩

theorem verified8226_0920 : state8226_0920.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0920 (by kernel_check_true)

def state8226_0921 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(5,0,8),(1,0,4),(4,1,9)],[0,3,6,7],827916288⟩

theorem verified8226_0921 : state8226_0921.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0921 (by kernel_check_true)

def state8226_0922 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(5,0,8),(1,0,4),(4,1,6)],[0,3,6,7],823369728⟩

theorem verified8226_0922 : state8226_0922.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0922 (by kernel_check_true)

def state8226_0923 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(5,0,8),(1,0,4),(4,1,0)],[0,3,6,7],826226688⟩

theorem verified8226_0923 : state8226_0923.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0923 (by kernel_check_true)

def state8226_0924 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(5,0,8),(1,0,4),(4,1,3)],[0,3,6,7],826073088⟩

theorem verified8226_0924 : state8226_0924.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0924 (by kernel_check_true)

def state8226_0925 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,2),(5,0,8),(1,0,4),(4,1,8)],[0,3,6,7],824629248⟩

theorem verified8226_0925 : state8226_0925.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0925 (by kernel_check_true)

def state8226_0926 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,4)],[0,3,4,6,7],667471872⟩

private def saved8226_0926 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0919 verified8226_0919 (
    PriceSearch.Saved.insert state8226_0920 verified8226_0920 (
    PriceSearch.Saved.insert state8226_0921 verified8226_0921 (
    PriceSearch.Saved.insert state8226_0922 verified8226_0922 (
    PriceSearch.Saved.insert state8226_0923 verified8226_0923 (
    PriceSearch.Saved.insert state8226_0924 verified8226_0924 (
    PriceSearch.Saved.insert state8226_0925 verified8226_0925 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))

theorem verified8226_0926 : state8226_0926.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0926 state8226_0926 (by kernel_check_true)

def state8226_0927 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,8),(1,0,10)],[0,3,4,6,7],615779328⟩

theorem verified8226_0927 : state8226_0927.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0927 (by kernel_check_true)

def state8226_0928 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,1)],[0,3,4,6,7],627523584⟩

theorem verified8226_0928 : state8226_0928.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0928 (by kernel_check_true)

def state8226_0929 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,6)],[0,3,4,6,7],615241728⟩

theorem verified8226_0929 : state8226_0929.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0929 (by kernel_check_true)

def state8226_0930 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,3)],[0,3,4,6,7],618467328⟩

theorem verified8226_0930 : state8226_0930.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0930 (by kernel_check_true)

def state8226_0931 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,7)],[0,3,4,6,7],611923968⟩

theorem verified8226_0931 : state8226_0931.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0931 (by kernel_check_true)

def state8226_0932 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,9)],[0,3,4,6,7],607193088⟩

theorem verified8226_0932 : state8226_0932.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0932 (by kernel_check_true)

def state8226_0933 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,5)],[0,3,4,6,7],603998208⟩

theorem verified8226_0933 : state8226_0933.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0933 (by kernel_check_true)

def state8226_0934 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,2)],[0,3,4,6,7],595980288⟩

theorem verified8226_0934 : state8226_0934.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0934 (by kernel_check_true)

def state8226_0935 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,0,8)],[0,3,4,6,7],617607168⟩

theorem verified8226_0935 : state8226_0935.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0935 (by kernel_check_true)

def state8226_0936 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,8),(1,10,4)],[0,3,4,6,7],561097728⟩

theorem verified8226_0936 : state8226_0936.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0936 (by kernel_check_true)

def state8226_0937 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,9,4)],[0,3,4,6,7],561235968⟩

theorem verified8226_0937 : state8226_0937.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0937 (by kernel_check_true)

def state8226_0938 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,8),(1,8,4)],[0,3,4,6,7],555958272⟩

theorem verified8226_0938 : state8226_0938.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0938 (by kernel_check_true)

def state8226_0939 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,5)],[0,1,3,6,7],646705152⟩

theorem verified8226_0939 : state8226_0939.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0939 (by kernel_check_true)

def state8226_0940 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,9),(4,1,10)],[0,1,3,6,7],606732288⟩

theorem verified8226_0940 : state8226_0940.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0940 (by kernel_check_true)

def state8226_0941 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,8)],[0,1,3,6,7],611401728⟩

theorem verified8226_0941 : state8226_0941.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0941 (by kernel_check_true)

def state8226_0942 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,6)],[0,1,3,6,7],602492928⟩

theorem verified8226_0942 : state8226_0942.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0942 (by kernel_check_true)

def state8226_0943 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,9)],[0,1,3,6,7],601817088⟩

theorem verified8226_0943 : state8226_0943.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0943 (by kernel_check_true)

def state8226_0944 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,3)],[0,1,3,6,7],609681408⟩

theorem verified8226_0944 : state8226_0944.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0944 (by kernel_check_true)

def state8226_0945 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,0)],[0,1,3,6,7],602707968⟩

theorem verified8226_0945 : state8226_0945.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0945 (by kernel_check_true)

def state8226_0946 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,9),(4,1,7)],[0,1,3,6,7],588638208⟩

theorem verified8226_0946 : state8226_0946.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0946 (by kernel_check_true)

def state8226_0947 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,10),(4,1,5)],[0,1,3,6,7],625287168⟩

theorem verified8226_0947 : state8226_0947.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0947 (by kernel_check_true)

def state8226_0948 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,2),(5,0,10),(4,1,11)],[0,1,3,6,7],575238144⟩

theorem verified8226_0948 : state8226_0948.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0948 (by kernel_check_true)

def state8226_0949 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,10),(4,1,0)],[0,1,3,6,7],571920384⟩

theorem verified8226_0949 : state8226_0949.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0949 (by kernel_check_true)

def state8226_0950 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,10),(4,1,9)],[0,1,3,6,7],576466944⟩

theorem verified8226_0950 : state8226_0950.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0950 (by kernel_check_true)

def state8226_0951 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,10),(4,1,10)],[0,1,3,6,7],570544128⟩

theorem verified8226_0951 : state8226_0951.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0951 (by kernel_check_true)

def state8226_0952 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,2),(4,1,5)],[0,1,3,6,7],621692928⟩

theorem verified8226_0952 : state8226_0952.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0952 (by kernel_check_true)

def state8226_0953 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,2),(4,1,10)],[0,1,3,6,7],571305984⟩

theorem verified8226_0953 : state8226_0953.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0953 (by kernel_check_true)

def state8226_0954 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,4),(4,1,5)],[0,1,3,6,7],613834752⟩

theorem verified8226_0954 : state8226_0954.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0954 (by kernel_check_true)

def state8226_0955 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,3),(4,1,5)],[0,1,3,6,7],617822208⟩

theorem verified8226_0955 : state8226_0955.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0955 (by kernel_check_true)

def state8226_0956 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,3),(4,1,10)],[0,1,3,6,7],567435264⟩

theorem verified8226_0956 : state8226_0956.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0956 (by kernel_check_true)

def state8226_0957 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,5),(4,1,5)],[0,1,3,6,7],618498048⟩

theorem verified8226_0957 : state8226_0957.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0957 (by kernel_check_true)

def state8226_0958 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,5),(4,1,10)],[0,1,3,6,7],571613184⟩

theorem verified8226_0958 : state8226_0958.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0958 (by kernel_check_true)

def state8226_0959 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(5,0,7),(4,1,5)],[0,1,3,6,7],618037248⟩

theorem verified8226_0959 : state8226_0959.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0959 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0960 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(5,0,7),(4,1,10)],[0,1,3,6,7],568971264⟩

theorem verified8226_0960 : state8226_0960.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0960 (by kernel_check_true)

def state8226_0961 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,5)],[0,1,3,4,6,7],401061888⟩

private def saved8226_0961 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0957 verified8226_0957 (
    PriceSearch.Saved.insert state8226_0958 verified8226_0958 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_0961 : state8226_0961.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0961 state8226_0961 (by kernel_check_true)

def state8226_0962 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,8)],[0,1,3,4,6,7],438300672⟩

private def saved8226_0962 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0926 verified8226_0926 (
    PriceSearch.Saved.insert state8226_0927 verified8226_0927 (
    PriceSearch.Saved.insert state8226_0928 verified8226_0928 (
    PriceSearch.Saved.insert state8226_0929 verified8226_0929 (
    PriceSearch.Saved.insert state8226_0930 verified8226_0930 (
    PriceSearch.Saved.insert state8226_0931 verified8226_0931 (
    PriceSearch.Saved.insert state8226_0932 verified8226_0932 (
    PriceSearch.Saved.insert state8226_0933 verified8226_0933 (
    PriceSearch.Saved.insert state8226_0934 verified8226_0934 (
    PriceSearch.Saved.insert state8226_0935 verified8226_0935 (
    PriceSearch.Saved.insert state8226_0936 verified8226_0936 (
    PriceSearch.Saved.insert state8226_0937 verified8226_0937 (
    PriceSearch.Saved.insert state8226_0938 verified8226_0938 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))

theorem verified8226_0962 : state8226_0962.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0962 state8226_0962 (by kernel_check_true)

def state8226_0963 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,0,10)],[0,1,3,4,6,7],403227648⟩

private def saved8226_0963 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0947 verified8226_0947 (
    PriceSearch.Saved.insert state8226_0948 verified8226_0948 (
    PriceSearch.Saved.insert state8226_0949 verified8226_0949 (
    PriceSearch.Saved.insert state8226_0950 verified8226_0950 (
    PriceSearch.Saved.insert state8226_0951 verified8226_0951 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_0963 : state8226_0963.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0963 state8226_0963 (by kernel_check_true)

def state8226_0964 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,3)],[0,1,3,4,6,7],395778048⟩

private def saved8226_0964 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0955 verified8226_0955 (
    PriceSearch.Saved.insert state8226_0956 verified8226_0956 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_0964 : state8226_0964.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0964 state8226_0964 (by kernel_check_true)

def state8226_0965 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,7)],[0,1,3,4,6,7],397651968⟩

private def saved8226_0965 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0959 verified8226_0959 (
    PriceSearch.Saved.insert state8226_0960 verified8226_0960 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_0965 : state8226_0965.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0965 state8226_0965 (by kernel_check_true)

def state8226_0966 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,9)],[0,1,3,4,6,7],432586752⟩

private def saved8226_0966 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0939 verified8226_0939 (
    PriceSearch.Saved.insert state8226_0940 verified8226_0940 (
    PriceSearch.Saved.insert state8226_0941 verified8226_0941 (
    PriceSearch.Saved.insert state8226_0942 verified8226_0942 (
    PriceSearch.Saved.insert state8226_0943 verified8226_0943 (
    PriceSearch.Saved.insert state8226_0944 verified8226_0944 (
    PriceSearch.Saved.insert state8226_0945 verified8226_0945 (
    PriceSearch.Saved.insert state8226_0946 verified8226_0946 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))

theorem verified8226_0966 : state8226_0966.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0966 state8226_0966 (by kernel_check_true)

def state8226_0967 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,4)],[0,1,3,4,6,7],403058688⟩

private def saved8226_0967 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0954 verified8226_0954 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0967 : state8226_0967.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0967 state8226_0967 (by kernel_check_true)

def state8226_0968 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,2)],[0,1,3,4,6,7],402167808⟩

private def saved8226_0968 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0952 verified8226_0952 (
    PriceSearch.Saved.insert state8226_0953 verified8226_0953 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_0968 : state8226_0968.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_0968 state8226_0968 (by kernel_check_true)

def state8226_0969 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,6)],[0,1,3,4,6,7],384663552⟩

theorem verified8226_0969 : state8226_0969.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0969 (by kernel_check_true)

def state8226_0970 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,0,1)],[0,1,3,4,6,7],374636544⟩

theorem verified8226_0970 : state8226_0970.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0970 (by kernel_check_true)

def state8226_0971 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,8)],[0,1,3,4,6,7],337440768⟩

theorem verified8226_0971 : state8226_0971.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0971 (by kernel_check_true)

def state8226_0972 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,6,8)],[0,1,3,4,6,7],327211008⟩

theorem verified8226_0972 : state8226_0972.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0972 (by kernel_check_true)

def state8226_0973 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,4,8)],[0,1,3,4,6,7],317503488⟩

theorem verified8226_0973 : state8226_0973.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0973 (by kernel_check_true)

def state8226_0974 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,6,9)],[0,1,3,4,6,7],329607168⟩

theorem verified8226_0974 : state8226_0974.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0974 (by kernel_check_true)

def state8226_0975 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,10,8)],[0,1,3,4,6,7],321589248⟩

theorem verified8226_0975 : state8226_0975.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0975 (by kernel_check_true)

def state8226_0976 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,3,8)],[0,1,3,4,6,7],321773568⟩

theorem verified8226_0976 : state8226_0976.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0976 (by kernel_check_true)

def state8226_0977 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,9)],[0,1,3,4,6,7],329920512⟩

theorem verified8226_0977 : state8226_0977.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0977 (by kernel_check_true)

def state8226_0978 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,4,9)],[0,1,3,4,6,7],315752448⟩

theorem verified8226_0978 : state8226_0978.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0978 (by kernel_check_true)

def state8226_0979 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,7,8)],[0,1,3,4,6,7],318148608⟩

theorem verified8226_0979 : state8226_0979.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0979 (by kernel_check_true)

def state8226_0980 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,2,8)],[0,1,3,4,6,7],315537408⟩

theorem verified8226_0980 : state8226_0980.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0980 (by kernel_check_true)

def state8226_0981 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,5,8)],[0,1,3,4,6,7],310321152⟩

theorem verified8226_0981 : state8226_0981.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0981 (by kernel_check_true)

def state8226_0982 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,3,9)],[0,1,3,4,6,7],321564672⟩

theorem verified8226_0982 : state8226_0982.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0982 (by kernel_check_true)

def state8226_0983 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,10,9)],[0,1,3,4,6,7],320867328⟩

theorem verified8226_0983 : state8226_0983.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0983 (by kernel_check_true)

def state8226_0984 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,7,9)],[0,1,3,4,6,7],320151552⟩

theorem verified8226_0984 : state8226_0984.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0984 (by kernel_check_true)

def state8226_0985 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,1,10)],[0,1,3,4,6,7],302419968⟩

theorem verified8226_0985 : state8226_0985.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0985 (by kernel_check_true)

def state8226_0986 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,6,10)],[0,1,3,4,6,7],288190464⟩

theorem verified8226_0986 : state8226_0986.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0986 (by kernel_check_true)

def state8226_0987 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,2,9)],[0,1,3,4,6,7],318025728⟩

theorem verified8226_0987 : state8226_0987.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0987 (by kernel_check_true)

def state8226_0988 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,5,9)],[0,1,3,4,6,7],308785152⟩

theorem verified8226_0988 : state8226_0988.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0988 (by kernel_check_true)

def state8226_0989 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,3)],[0,1,3,4,6,7],294647808⟩

theorem verified8226_0989 : state8226_0989.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0989 (by kernel_check_true)

def state8226_0990 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,5)],[0,1,3,4,6,7],306929664⟩

theorem verified8226_0990 : state8226_0990.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0990 (by kernel_check_true)

def state8226_0991 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,7)],[0,1,3,4,6,7],300417024⟩

theorem verified8226_0991 : state8226_0991.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0991 (by kernel_check_true)

def state8226_0992 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,2)],[0,1,3,4,6,7],291883008⟩

theorem verified8226_0992 : state8226_0992.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0992 (by kernel_check_true)

def state8226_0993 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,4)],[0,1,3,4,6,7],300730368⟩

theorem verified8226_0993 : state8226_0993.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0993 (by kernel_check_true)

def state8226_0994 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,1,6)],[0,1,3,4,6,7],282329088⟩

theorem verified8226_0994 : state8226_0994.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0994 (by kernel_check_true)

def state8226_0995 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,6,5)],[0,1,3,4,6,7],290709504⟩

theorem verified8226_0995 : state8226_0995.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0995 (by kernel_check_true)

def state8226_0996 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,6,7)],[0,1,3,4,6,7],284565504⟩

theorem verified8226_0996 : state8226_0996.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0996 (by kernel_check_true)

def state8226_0997 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,10,5)],[0,1,3,4,6,7],279773184⟩

theorem verified8226_0997 : state8226_0997.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0997 (by kernel_check_true)

def state8226_0998 : PriceSearch.SearchPosition := ⟨6,12,[(2,1,2),(5,10,11)],[0,1,3,4,6,7],275963904⟩

theorem verified8226_0998 : state8226_0998.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0998 (by kernel_check_true)

def state8226_0999 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,2),(5,3,10)],[0,1,3,4,6,7],279364608⟩

theorem verified8226_0999 : state8226_0999.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_0999 (by kernel_check_true)

def state8226_1000 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,3,5)],[0,1,3,4,6,7],282968064⟩

theorem verified8226_1000 : state8226_1000.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1000 (by kernel_check_true)

def state8226_1001 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(5,6,2)],[0,1,3,4,6,7],285769728⟩

theorem verified8226_1001 : state8226_1001.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1001 (by kernel_check_true)

def state8226_1002 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,4),(5,0,8),(1,0,4),(4,1,5)],[0,3,6,7],868749312⟩

theorem verified8226_1002 : state8226_1002.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1002 (by kernel_check_true)

def state8226_1003 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,4),(5,0,8),(1,0,4),(4,1,10)],[0,3,6,7],826672128⟩

theorem verified8226_1003 : state8226_1003.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1003 (by kernel_check_true)

def state8226_1004 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,4),(5,0,8),(1,0,4),(4,1,9)],[0,3,6,7],829237248⟩

theorem verified8226_1004 : state8226_1004.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1004 (by kernel_check_true)

def state8226_1005 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,4),(5,0,8),(1,0,4),(4,1,2)],[0,3,6,7],822140928⟩

theorem verified8226_1005 : state8226_1005.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1005 (by kernel_check_true)

def state8226_1006 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,4),(5,0,8),(1,0,4),(4,1,6)],[0,3,6,7],822693888⟩

theorem verified8226_1006 : state8226_1006.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1006 (by kernel_check_true)

def state8226_1007 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,4),(5,0,8),(1,0,4),(4,1,8)],[0,3,6,7],819038208⟩

theorem verified8226_1007 : state8226_1007.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1007 (by kernel_check_true)

def state8226_1008 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,4),(5,0,8),(1,0,4),(4,1,3)],[0,3,6,7],823492608⟩

theorem verified8226_1008 : state8226_1008.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1008 (by kernel_check_true)

def state8226_1009 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,4)],[0,3,4,6,7],666365952⟩

private def saved8226_1009 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1002 verified8226_1002 (
    PriceSearch.Saved.insert state8226_1003 verified8226_1003 (
    PriceSearch.Saved.insert state8226_1004 verified8226_1004 (
    PriceSearch.Saved.insert state8226_1005 verified8226_1005 (
    PriceSearch.Saved.insert state8226_1006 verified8226_1006 (
    PriceSearch.Saved.insert state8226_1007 verified8226_1007 (
    PriceSearch.Saved.insert state8226_1008 verified8226_1008 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))

theorem verified8226_1009 : state8226_1009.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1009 state8226_1009 (by kernel_check_true)

def state8226_1010 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,8),(1,0,10)],[0,3,4,6,7],617945088⟩

theorem verified8226_1010 : state8226_1010.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1010 (by kernel_check_true)

def state8226_1011 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,6)],[0,3,4,6,7],617515008⟩

theorem verified8226_1011 : state8226_1011.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1011 (by kernel_check_true)

def state8226_1012 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,1)],[0,3,4,6,7],617023488⟩

theorem verified8226_1012 : state8226_1012.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1012 (by kernel_check_true)

def state8226_1013 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,3)],[0,3,4,6,7],616316928⟩

theorem verified8226_1013 : state8226_1013.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1013 (by kernel_check_true)

def state8226_1014 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,7)],[0,3,4,6,7],611309568⟩

theorem verified8226_1014 : state8226_1014.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1014 (by kernel_check_true)

def state8226_1015 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,9)],[0,3,4,6,7],607408128⟩

theorem verified8226_1015 : state8226_1015.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1015 (by kernel_check_true)

def state8226_1016 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,5)],[0,3,4,6,7],602769408⟩

theorem verified8226_1016 : state8226_1016.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1016 (by kernel_check_true)

def state8226_1017 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,2)],[0,3,4,6,7],601264128⟩

theorem verified8226_1017 : state8226_1017.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1017 (by kernel_check_true)

def state8226_1018 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,0,8)],[0,3,4,6,7],619296768⟩

theorem verified8226_1018 : state8226_1018.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1018 (by kernel_check_true)

def state8226_1019 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,8),(1,10,4)],[0,3,4,6,7],564621312⟩

theorem verified8226_1019 : state8226_1019.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1019 (by kernel_check_true)

def state8226_1020 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,9,4)],[0,3,4,6,7],561604608⟩

theorem verified8226_1020 : state8226_1020.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1020 (by kernel_check_true)

def state8226_1021 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,8,4)],[0,3,4,6,7],559153152⟩

theorem verified8226_1021 : state8226_1021.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1021 (by kernel_check_true)

def state8226_1022 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,8),(1,2,4)],[0,3,4,6,7],563761152⟩

theorem verified8226_1022 : state8226_1022.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1022 (by kernel_check_true)

def state8226_1023 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,5)],[0,1,3,6,7],645292032⟩

theorem verified8226_1023 : state8226_1023.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1023 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_1024 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,9),(4,1,10)],[0,1,3,6,7],607223808⟩

theorem verified8226_1024 : state8226_1024.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1024 (by kernel_check_true)

def state8226_1025 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,8)],[0,1,3,6,7],601417728⟩

theorem verified8226_1025 : state8226_1025.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1025 (by kernel_check_true)

def state8226_1026 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,6)],[0,1,3,6,7],605472768⟩

theorem verified8226_1026 : state8226_1026.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1026 (by kernel_check_true)

def state8226_1027 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,3)],[0,1,3,6,7],611401728⟩

theorem verified8226_1027 : state8226_1027.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1027 (by kernel_check_true)

def state8226_1028 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,0)],[0,1,3,6,7],602462208⟩

theorem verified8226_1028 : state8226_1028.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1028 (by kernel_check_true)

def state8226_1029 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,9)],[0,1,3,6,7],604827648⟩

theorem verified8226_1029 : state8226_1029.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1029 (by kernel_check_true)

def state8226_1030 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,2)],[0,1,3,6,7],602492928⟩

theorem verified8226_1030 : state8226_1030.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1030 (by kernel_check_true)

def state8226_1031 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,9),(4,1,7)],[0,1,3,6,7],588484608⟩

theorem verified8226_1031 : state8226_1031.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1031 (by kernel_check_true)

def state8226_1032 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,10),(4,1,5)],[0,1,3,6,7],623198208⟩

theorem verified8226_1032 : state8226_1032.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1032 (by kernel_check_true)

def state8226_1033 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,4),(5,0,10),(4,1,11)],[0,1,3,6,7],574316544⟩

theorem verified8226_1033 : state8226_1033.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1033 (by kernel_check_true)

def state8226_1034 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,10),(4,1,0)],[0,1,3,6,7],571428864⟩

theorem verified8226_1034 : state8226_1034.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1034 (by kernel_check_true)

def state8226_1035 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,10),(4,1,9)],[0,1,3,6,7],575791104⟩

theorem verified8226_1035 : state8226_1035.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1035 (by kernel_check_true)

def state8226_1036 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,10),(4,1,10)],[0,1,3,6,7],571173888⟩

theorem verified8226_1036 : state8226_1036.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1036 (by kernel_check_true)

def state8226_1037 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,2),(4,1,5)],[0,1,3,6,7],621754368⟩

theorem verified8226_1037 : state8226_1037.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1037 (by kernel_check_true)

def state8226_1038 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,2),(4,1,10)],[0,1,3,6,7],573149184⟩

theorem verified8226_1038 : state8226_1038.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1038 (by kernel_check_true)

def state8226_1039 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,4),(4,1,5)],[0,1,3,6,7],609779712⟩

theorem verified8226_1039 : state8226_1039.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1039 (by kernel_check_true)

def state8226_1040 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,3),(4,1,5)],[0,1,3,6,7],617054208⟩

theorem verified8226_1040 : state8226_1040.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1040 (by kernel_check_true)

def state8226_1041 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,3),(4,1,10)],[0,1,3,6,7],568049664⟩

theorem verified8226_1041 : state8226_1041.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1041 (by kernel_check_true)

def state8226_1042 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,5),(4,1,5)],[0,1,3,6,7],612937728⟩

theorem verified8226_1042 : state8226_1042.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1042 (by kernel_check_true)

def state8226_1043 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,5),(4,1,10)],[0,1,3,6,7],566452224⟩

theorem verified8226_1043 : state8226_1043.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1043 (by kernel_check_true)

def state8226_1044 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(5,0,7),(4,1,5)],[0,1,3,6,7],617945088⟩

theorem verified8226_1044 : state8226_1044.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1044 (by kernel_check_true)

def state8226_1045 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,4),(5,0,7),(4,1,10)],[0,1,3,6,7],569892864⟩

theorem verified8226_1045 : state8226_1045.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1045 (by kernel_check_true)

def state8226_1046 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,0,10)],[0,1,3,4,6,7],403227648⟩

private def saved8226_1046 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1032 verified8226_1032 (
    PriceSearch.Saved.insert state8226_1033 verified8226_1033 (
    PriceSearch.Saved.insert state8226_1034 verified8226_1034 (
    PriceSearch.Saved.insert state8226_1035 verified8226_1035 (
    PriceSearch.Saved.insert state8226_1036 verified8226_1036 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1046 : state8226_1046.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1046 state8226_1046 (by kernel_check_true)

def state8226_1047 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,7)],[0,1,3,4,6,7],401061888⟩

private def saved8226_1047 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1044 verified8226_1044 (
    PriceSearch.Saved.insert state8226_1045 verified8226_1045 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1047 : state8226_1047.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1047 state8226_1047 (by kernel_check_true)

def state8226_1048 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,5)],[0,1,3,4,6,7],397651968⟩

private def saved8226_1048 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1042 verified8226_1042 (
    PriceSearch.Saved.insert state8226_1043 verified8226_1043 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1048 : state8226_1048.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1048 state8226_1048 (by kernel_check_true)

def state8226_1049 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,3)],[0,1,3,4,6,7],395778048⟩

private def saved8226_1049 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1040 verified8226_1040 (
    PriceSearch.Saved.insert state8226_1041 verified8226_1041 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1049 : state8226_1049.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1049 state8226_1049 (by kernel_check_true)

def state8226_1050 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,2)],[0,1,3,4,6,7],403058688⟩

private def saved8226_1050 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1037 verified8226_1037 (
    PriceSearch.Saved.insert state8226_1038 verified8226_1038 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1050 : state8226_1050.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1050 state8226_1050 (by kernel_check_true)

def state8226_1051 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,4)],[0,1,3,4,6,7],402167808⟩

private def saved8226_1051 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1039 verified8226_1039 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1051 : state8226_1051.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1051 state8226_1051 (by kernel_check_true)

def state8226_1052 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,9)],[0,1,3,4,6,7],432586752⟩

private def saved8226_1052 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1023 verified8226_1023 (
    PriceSearch.Saved.insert state8226_1024 verified8226_1024 (
    PriceSearch.Saved.insert state8226_1025 verified8226_1025 (
    PriceSearch.Saved.insert state8226_1026 verified8226_1026 (
    PriceSearch.Saved.insert state8226_1027 verified8226_1027 (
    PriceSearch.Saved.insert state8226_1028 verified8226_1028 (
    PriceSearch.Saved.insert state8226_1029 verified8226_1029 (
    PriceSearch.Saved.insert state8226_1030 verified8226_1030 (
    PriceSearch.Saved.insert state8226_1031 verified8226_1031 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))

theorem verified8226_1052 : state8226_1052.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1052 state8226_1052 (by kernel_check_true)

def state8226_1053 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,6)],[0,1,3,4,6,7],384663552⟩

theorem verified8226_1053 : state8226_1053.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1053 (by kernel_check_true)

def state8226_1054 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,8)],[0,1,3,4,6,7],438300672⟩

private def saved8226_1054 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1009 verified8226_1009 (
    PriceSearch.Saved.insert state8226_1010 verified8226_1010 (
    PriceSearch.Saved.insert state8226_1011 verified8226_1011 (
    PriceSearch.Saved.insert state8226_1012 verified8226_1012 (
    PriceSearch.Saved.insert state8226_1013 verified8226_1013 (
    PriceSearch.Saved.insert state8226_1014 verified8226_1014 (
    PriceSearch.Saved.insert state8226_1015 verified8226_1015 (
    PriceSearch.Saved.insert state8226_1016 verified8226_1016 (
    PriceSearch.Saved.insert state8226_1017 verified8226_1017 (
    PriceSearch.Saved.insert state8226_1018 verified8226_1018 (
    PriceSearch.Saved.insert state8226_1019 verified8226_1019 (
    PriceSearch.Saved.insert state8226_1020 verified8226_1020 (
    PriceSearch.Saved.insert state8226_1021 verified8226_1021 (
    PriceSearch.Saved.insert state8226_1022 verified8226_1022 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))

theorem verified8226_1054 : state8226_1054.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1054 state8226_1054 (by kernel_check_true)

def state8226_1055 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,0,1)],[0,1,3,4,6,7],374636544⟩

theorem verified8226_1055 : state8226_1055.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1055 (by kernel_check_true)

def state8226_1056 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,8)],[0,1,3,4,6,7],337440768⟩

theorem verified8226_1056 : state8226_1056.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1056 (by kernel_check_true)

def state8226_1057 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,6,8)],[0,1,3,4,6,7],327211008⟩

theorem verified8226_1057 : state8226_1057.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1057 (by kernel_check_true)

def state8226_1058 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,6,9)],[0,1,3,4,6,7],329607168⟩

theorem verified8226_1058 : state8226_1058.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1058 (by kernel_check_true)

def state8226_1059 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,9)],[0,1,3,4,6,7],329920512⟩

theorem verified8226_1059 : state8226_1059.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1059 (by kernel_check_true)

def state8226_1060 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,10,8)],[0,1,3,4,6,7],321589248⟩

theorem verified8226_1060 : state8226_1060.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1060 (by kernel_check_true)

def state8226_1061 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,4,8)],[0,1,3,4,6,7],315537408⟩

theorem verified8226_1061 : state8226_1061.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1061 (by kernel_check_true)

def state8226_1062 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,5,8)],[0,1,3,4,6,7],318148608⟩

theorem verified8226_1062 : state8226_1062.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1062 (by kernel_check_true)

def state8226_1063 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,4,9)],[0,1,3,4,6,7],318025728⟩

theorem verified8226_1063 : state8226_1063.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1063 (by kernel_check_true)

def state8226_1064 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,3,8)],[0,1,3,4,6,7],321773568⟩

theorem verified8226_1064 : state8226_1064.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1064 (by kernel_check_true)

def state8226_1065 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,2,8)],[0,1,3,4,6,7],317503488⟩

theorem verified8226_1065 : state8226_1065.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1065 (by kernel_check_true)

def state8226_1066 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,10,9)],[0,1,3,4,6,7],320867328⟩

theorem verified8226_1066 : state8226_1066.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1066 (by kernel_check_true)

def state8226_1067 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,5,9)],[0,1,3,4,6,7],320151552⟩

theorem verified8226_1067 : state8226_1067.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1067 (by kernel_check_true)

def state8226_1068 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,3,9)],[0,1,3,4,6,7],321564672⟩

theorem verified8226_1068 : state8226_1068.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1068 (by kernel_check_true)

def state8226_1069 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,7,8)],[0,1,3,4,6,7],310321152⟩

theorem verified8226_1069 : state8226_1069.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1069 (by kernel_check_true)

def state8226_1070 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,1,10)],[0,1,3,4,6,7],302419968⟩

theorem verified8226_1070 : state8226_1070.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1070 (by kernel_check_true)

def state8226_1071 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,6,10)],[0,1,3,4,6,7],288190464⟩

theorem verified8226_1071 : state8226_1071.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1071 (by kernel_check_true)

def state8226_1072 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,2,9)],[0,1,3,4,6,7],315752448⟩

theorem verified8226_1072 : state8226_1072.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1072 (by kernel_check_true)

def state8226_1073 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,7,9)],[0,1,3,4,6,7],308785152⟩

theorem verified8226_1073 : state8226_1073.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1073 (by kernel_check_true)

def state8226_1074 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,3)],[0,1,3,4,6,7],294647808⟩

theorem verified8226_1074 : state8226_1074.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1074 (by kernel_check_true)

def state8226_1075 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,5)],[0,1,3,4,6,7],300417024⟩

theorem verified8226_1075 : state8226_1075.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1075 (by kernel_check_true)

def state8226_1076 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,7)],[0,1,3,4,6,7],306929664⟩

theorem verified8226_1076 : state8226_1076.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1076 (by kernel_check_true)

def state8226_1077 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,2)],[0,1,3,4,6,7],300730368⟩

theorem verified8226_1077 : state8226_1077.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1077 (by kernel_check_true)

def state8226_1078 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,4)],[0,1,3,4,6,7],291883008⟩

theorem verified8226_1078 : state8226_1078.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1078 (by kernel_check_true)

def state8226_1079 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,1,6)],[0,1,3,4,6,7],282329088⟩

theorem verified8226_1079 : state8226_1079.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1079 (by kernel_check_true)

def state8226_1080 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,6,5)],[0,1,3,4,6,7],284565504⟩

theorem verified8226_1080 : state8226_1080.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1080 (by kernel_check_true)

def state8226_1081 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,6,7)],[0,1,3,4,6,7],290709504⟩

theorem verified8226_1081 : state8226_1081.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1081 (by kernel_check_true)

def state8226_1082 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,10,7)],[0,1,3,4,6,7],279773184⟩

theorem verified8226_1082 : state8226_1082.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1082 (by kernel_check_true)

def state8226_1083 : PriceSearch.SearchPosition := ⟨6,12,[(2,1,4),(5,10,11)],[0,1,3,4,6,7],275963904⟩

theorem verified8226_1083 : state8226_1083.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1083 (by kernel_check_true)

def state8226_1084 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,4),(5,3,10)],[0,1,3,4,6,7],279364608⟩

theorem verified8226_1084 : state8226_1084.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1084 (by kernel_check_true)

def state8226_1085 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,3,7)],[0,1,3,4,6,7],282968064⟩

theorem verified8226_1085 : state8226_1085.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1085 (by kernel_check_true)

def state8226_1086 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(5,6,2)],[0,1,3,4,6,7],286040064⟩

theorem verified8226_1086 : state8226_1086.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1086 (by kernel_check_true)

def state8226_1087 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,8),(5,0,8),(1,0,4),(4,1,5)],[0,3,6,7],866598912⟩

theorem verified8226_1087 : state8226_1087.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1087 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_1088 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,8),(5,0,8),(1,0,4),(4,1,10)],[0,3,6,7],824491008⟩

theorem verified8226_1088 : state8226_1088.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1088 (by kernel_check_true)

def state8226_1089 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,8),(5,0,8),(1,0,4),(4,1,2)],[0,3,6,7],822325248⟩

theorem verified8226_1089 : state8226_1089.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1089 (by kernel_check_true)

def state8226_1090 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,8),(5,0,8),(1,0,4),(4,1,9)],[0,3,6,7],822847488⟩

theorem verified8226_1090 : state8226_1090.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1090 (by kernel_check_true)

def state8226_1091 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,8),(5,0,8),(1,0,4),(4,1,0)],[0,3,6,7],820697088⟩

theorem verified8226_1091 : state8226_1091.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1091 (by kernel_check_true)

def state8226_1092 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,8),(5,0,8),(1,0,4),(4,1,3)],[0,3,6,7],821987328⟩

theorem verified8226_1092 : state8226_1092.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1092 (by kernel_check_true)

def state8226_1093 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,4)],[0,3,4,6,7],664645632⟩

private def saved8226_1093 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1087 verified8226_1087 (
    PriceSearch.Saved.insert state8226_1088 verified8226_1088 (
    PriceSearch.Saved.insert state8226_1089 verified8226_1089 (
    PriceSearch.Saved.insert state8226_1090 verified8226_1090 (
    PriceSearch.Saved.insert state8226_1091 verified8226_1091 (
    PriceSearch.Saved.insert state8226_1092 verified8226_1092 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))

theorem verified8226_1093 : state8226_1093.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1093 state8226_1093 (by kernel_check_true)

def state8226_1094 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,8),(1,0,10)],[0,3,4,6,7],612907008⟩

theorem verified8226_1094 : state8226_1094.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1094 (by kernel_check_true)

def state8226_1095 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,6)],[0,3,4,6,7],612016128⟩

theorem verified8226_1095 : state8226_1095.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1095 (by kernel_check_true)

def state8226_1096 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,7)],[0,3,4,6,7],612630528⟩

theorem verified8226_1096 : state8226_1096.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1096 (by kernel_check_true)

def state8226_1097 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,1)],[0,3,4,6,7],610418688⟩

theorem verified8226_1097 : state8226_1097.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1097 (by kernel_check_true)

def state8226_1098 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,3)],[0,3,4,6,7],608299008⟩

theorem verified8226_1098 : state8226_1098.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1098 (by kernel_check_true)

def state8226_1099 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,9)],[0,3,4,6,7],606640128⟩

theorem verified8226_1099 : state8226_1099.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1099 (by kernel_check_true)

def state8226_1100 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,8)],[0,3,4,6,7],610971648⟩

theorem verified8226_1100 : state8226_1100.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1100 (by kernel_check_true)

def state8226_1101 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,5)],[0,3,4,6,7],598775808⟩

theorem verified8226_1101 : state8226_1101.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1101 (by kernel_check_true)

def state8226_1102 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,0,2)],[0,3,4,6,7],596871168⟩

theorem verified8226_1102 : state8226_1102.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1102 (by kernel_check_true)

def state8226_1103 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,8),(1,10,4)],[0,3,4,6,7],560136192⟩

theorem verified8226_1103 : state8226_1103.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1103 (by kernel_check_true)

def state8226_1104 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,9,4)],[0,3,4,6,7],558594048⟩

theorem verified8226_1104 : state8226_1104.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1104 (by kernel_check_true)

def state8226_1105 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,8),(1,8,4)],[0,3,4,6,7],550121472⟩

theorem verified8226_1105 : state8226_1105.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1105 (by kernel_check_true)

def state8226_1106 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,5)],[0,1,3,6,7],645414912⟩

theorem verified8226_1106 : state8226_1106.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1106 (by kernel_check_true)

def state8226_1107 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,9),(4,1,10)],[0,1,3,6,7],606286848⟩

theorem verified8226_1107 : state8226_1107.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1107 (by kernel_check_true)

def state8226_1108 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,2)],[0,1,3,6,7],611401728⟩

theorem verified8226_1108 : state8226_1108.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1108 (by kernel_check_true)

def state8226_1109 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,9)],[0,1,3,6,7],610326528⟩

theorem verified8226_1109 : state8226_1109.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1109 (by kernel_check_true)

def state8226_1110 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,6)],[0,1,3,6,7],601417728⟩

theorem verified8226_1110 : state8226_1110.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1110 (by kernel_check_true)

def state8226_1111 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,3)],[0,1,3,6,7],608882688⟩

theorem verified8226_1111 : state8226_1111.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1111 (by kernel_check_true)

def state8226_1112 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,0)],[0,1,3,6,7],602093568⟩

theorem verified8226_1112 : state8226_1112.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1112 (by kernel_check_true)

def state8226_1113 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,9),(4,1,8)],[0,1,3,6,7],583286784⟩

theorem verified8226_1113 : state8226_1113.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1113 (by kernel_check_true)

def state8226_1114 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,10),(4,1,5)],[0,1,3,6,7],624964608⟩

theorem verified8226_1114 : state8226_1114.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1114 (by kernel_check_true)

def state8226_1115 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,8),(5,0,10),(4,1,11)],[0,1,3,6,7],574623744⟩

theorem verified8226_1115 : state8226_1115.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1115 (by kernel_check_true)

def state8226_1116 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,10),(4,1,0)],[0,1,3,6,7],573149184⟩

theorem verified8226_1116 : state8226_1116.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1116 (by kernel_check_true)

def state8226_1117 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,10),(4,1,9)],[0,1,3,6,7],578224128⟩

theorem verified8226_1117 : state8226_1117.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1117 (by kernel_check_true)

def state8226_1118 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,10),(4,1,10)],[0,1,3,6,7],576473088⟩

theorem verified8226_1118 : state8226_1118.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1118 (by kernel_check_true)

def state8226_1119 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,2),(4,1,5)],[0,1,3,6,7],623566848⟩

theorem verified8226_1119 : state8226_1119.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1119 (by kernel_check_true)

def state8226_1120 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,2),(4,1,10)],[0,1,3,6,7],572780544⟩

theorem verified8226_1120 : state8226_1120.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1120 (by kernel_check_true)

def state8226_1121 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,4),(4,1,5)],[0,1,3,6,7],612237312⟩

theorem verified8226_1121 : state8226_1121.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1121 (by kernel_check_true)

def state8226_1122 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,6),(7,0,6)],[0,1,3,4,6],592269312⟩

theorem verified8226_1122 : state8226_1122.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1122 (by kernel_check_true)

def state8226_1123 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,3),(4,1,5)],[0,1,3,6,7],622983168⟩

theorem verified8226_1123 : state8226_1123.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1123 (by kernel_check_true)

def state8226_1124 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,3),(4,1,10)],[0,1,3,6,7],571490304⟩

theorem verified8226_1124 : state8226_1124.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1124 (by kernel_check_true)

def state8226_1125 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,5),(4,1,5)],[0,1,3,6,7],616654848⟩

theorem verified8226_1125 : state8226_1125.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1125 (by kernel_check_true)

def state8226_1126 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,5),(4,1,10)],[0,1,3,6,7],564240384⟩

theorem verified8226_1126 : state8226_1126.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1126 (by kernel_check_true)

def state8226_1127 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(5,0,7),(4,1,5)],[0,1,3,6,7],618067968⟩

theorem verified8226_1127 : state8226_1127.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1127 (by kernel_check_true)

def state8226_1128 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,8),(5,0,7),(4,1,10)],[0,1,3,6,7],568233984⟩

theorem verified8226_1128 : state8226_1128.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1128 (by kernel_check_true)

def state8226_1129 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,5)],[0,1,3,4,6,7],394795008⟩

private def saved8226_1129 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1125 verified8226_1125 (
    PriceSearch.Saved.insert state8226_1126 verified8226_1126 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1129 : state8226_1129.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1129 state8226_1129 (by kernel_check_true)

def state8226_1130 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,3)],[0,1,3,4,6,7],403826688⟩

private def saved8226_1130 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1123 verified8226_1123 (
    PriceSearch.Saved.insert state8226_1124 verified8226_1124 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1130 : state8226_1130.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1130 state8226_1130 (by kernel_check_true)

def state8226_1131 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,0,10)],[0,1,3,4,6,7],404164608⟩

private def saved8226_1131 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1114 verified8226_1114 (
    PriceSearch.Saved.insert state8226_1115 verified8226_1115 (
    PriceSearch.Saved.insert state8226_1116 verified8226_1116 (
    PriceSearch.Saved.insert state8226_1117 verified8226_1117 (
    PriceSearch.Saved.insert state8226_1118 verified8226_1118 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1131 : state8226_1131.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1131 state8226_1131 (by kernel_check_true)

def state8226_1132 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,7)],[0,1,3,4,6,7],394795008⟩

private def saved8226_1132 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1127 verified8226_1127 (
    PriceSearch.Saved.insert state8226_1128 verified8226_1128 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1132 : state8226_1132.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1132 state8226_1132 (by kernel_check_true)

def state8226_1133 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,8)],[0,1,3,4,6,7],438362112⟩

private def saved8226_1133 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1093 verified8226_1093 (
    PriceSearch.Saved.insert state8226_1094 verified8226_1094 (
    PriceSearch.Saved.insert state8226_1095 verified8226_1095 (
    PriceSearch.Saved.insert state8226_1096 verified8226_1096 (
    PriceSearch.Saved.insert state8226_1097 verified8226_1097 (
    PriceSearch.Saved.insert state8226_1098 verified8226_1098 (
    PriceSearch.Saved.insert state8226_1099 verified8226_1099 (
    PriceSearch.Saved.insert state8226_1100 verified8226_1100 (
    PriceSearch.Saved.insert state8226_1101 verified8226_1101 (
    PriceSearch.Saved.insert state8226_1102 verified8226_1102 (
    PriceSearch.Saved.insert state8226_1103 verified8226_1103 (
    PriceSearch.Saved.insert state8226_1104 verified8226_1104 (
    PriceSearch.Saved.insert state8226_1105 verified8226_1105 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))

theorem verified8226_1133 : state8226_1133.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1133 state8226_1133 (by kernel_check_true)

def state8226_1134 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,4)],[0,1,3,4,6,7],403021824⟩

private def saved8226_1134 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1121 verified8226_1121 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1134 : state8226_1134.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1134 state8226_1134 (by kernel_check_true)

def state8226_1135 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,2)],[0,1,3,4,6,7],403021824⟩

private def saved8226_1135 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1119 verified8226_1119 (
    PriceSearch.Saved.insert state8226_1120 verified8226_1120 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1135 : state8226_1135.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1135 state8226_1135 (by kernel_check_true)

def state8226_1136 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,9)],[0,1,3,4,6,7],429023232⟩

private def saved8226_1136 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1106 verified8226_1106 (
    PriceSearch.Saved.insert state8226_1107 verified8226_1107 (
    PriceSearch.Saved.insert state8226_1108 verified8226_1108 (
    PriceSearch.Saved.insert state8226_1109 verified8226_1109 (
    PriceSearch.Saved.insert state8226_1110 verified8226_1110 (
    PriceSearch.Saved.insert state8226_1111 verified8226_1111 (
    PriceSearch.Saved.insert state8226_1112 verified8226_1112 (
    PriceSearch.Saved.insert state8226_1113 verified8226_1113 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))

theorem verified8226_1136 : state8226_1136.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1136 state8226_1136 (by kernel_check_true)

def state8226_1137 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,6)],[0,1,3,4,6,7],387551232⟩

private def saved8226_1137 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1122 verified8226_1122 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1137 : state8226_1137.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1137 state8226_1137 (by kernel_check_true)

def state8226_1138 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,0,1)],[0,1,3,4,6,7],378568704⟩

theorem verified8226_1138 : state8226_1138.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1138 (by kernel_check_true)

def state8226_1139 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,8)],[0,1,3,4,6,7],322732032⟩

theorem verified8226_1139 : state8226_1139.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1139 (by kernel_check_true)

def state8226_1140 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,6,8)],[0,1,3,4,6,7],321067008⟩

theorem verified8226_1140 : state8226_1140.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1140 (by kernel_check_true)

def state8226_1141 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,6,9)],[0,1,3,4,6,7],330405888⟩

theorem verified8226_1141 : state8226_1141.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1141 (by kernel_check_true)

def state8226_1142 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,10,8)],[0,1,3,4,6,7],318824448⟩

theorem verified8226_1142 : state8226_1142.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1142 (by kernel_check_true)

def state8226_1143 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,4,8)],[0,1,3,4,6,7],313761792⟩

theorem verified8226_1143 : state8226_1143.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1143 (by kernel_check_true)

def state8226_1144 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,4,9)],[0,1,3,4,6,7],316489728⟩

theorem verified8226_1144 : state8226_1144.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1144 (by kernel_check_true)

def state8226_1145 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,5,8)],[0,1,3,4,6,7],316213248⟩

theorem verified8226_1145 : state8226_1145.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1145 (by kernel_check_true)

def state8226_1146 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,10,9)],[0,1,3,4,6,7],321957888⟩

theorem verified8226_1146 : state8226_1146.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1146 (by kernel_check_true)

def state8226_1147 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,3,8)],[0,1,3,4,6,7],313331712⟩

theorem verified8226_1147 : state8226_1147.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1147 (by kernel_check_true)

def state8226_1148 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,5,9)],[0,1,3,4,6,7],320581632⟩

theorem verified8226_1148 : state8226_1148.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1148 (by kernel_check_true)

def state8226_1149 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,7,8)],[0,1,3,4,6,7],316213248⟩

theorem verified8226_1149 : state8226_1149.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1149 (by kernel_check_true)

def state8226_1150 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,9)],[0,1,3,4,6,7],330596352⟩

theorem verified8226_1150 : state8226_1150.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1150 (by kernel_check_true)

def state8226_1151 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,2,8)],[0,1,3,4,6,7],313761792⟩

theorem verified8226_1151 : state8226_1151.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1151 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_1152 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,7,9)],[0,1,3,4,6,7],320581632⟩

theorem verified8226_1152 : state8226_1152.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1152 (by kernel_check_true)

def state8226_1153 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,1,10)],[0,1,3,4,6,7],297750528⟩

theorem verified8226_1153 : state8226_1153.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1153 (by kernel_check_true)

def state8226_1154 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,6,10)],[0,1,3,4,6,7],283889664⟩

theorem verified8226_1154 : state8226_1154.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1154 (by kernel_check_true)

def state8226_1155 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,2,9)],[0,1,3,4,6,7],316489728⟩

theorem verified8226_1155 : state8226_1155.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1155 (by kernel_check_true)

def state8226_1156 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,3,9)],[0,1,3,4,6,7],310259712⟩

theorem verified8226_1156 : state8226_1156.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1156 (by kernel_check_true)

def state8226_1157 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,3)],[0,1,3,4,6,7],294395904⟩

theorem verified8226_1157 : state8226_1157.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1157 (by kernel_check_true)

def state8226_1158 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,5)],[0,1,3,4,6,7],294340608⟩

theorem verified8226_1158 : state8226_1158.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1158 (by kernel_check_true)

def state8226_1159 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,7)],[0,1,3,4,6,7],294340608⟩

theorem verified8226_1159 : state8226_1159.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1159 (by kernel_check_true)

def state8226_1160 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,2)],[0,1,3,4,6,7],291391488⟩

theorem verified8226_1160 : state8226_1160.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1160 (by kernel_check_true)

def state8226_1161 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,4)],[0,1,3,4,6,7],291391488⟩

theorem verified8226_1161 : state8226_1161.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1161 (by kernel_check_true)

def state8226_1162 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,1,6)],[0,1,3,4,6,7],285186048⟩

theorem verified8226_1162 : state8226_1162.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1162 (by kernel_check_true)

def state8226_1163 : PriceSearch.SearchPosition := ⟨6,12,[(2,1,8),(5,10,11)],[0,1,3,4,6,7],274427904⟩

theorem verified8226_1163 : state8226_1163.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1163 (by kernel_check_true)

def state8226_1164 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,2,10)],[0,1,3,4,6,7],274311168⟩

theorem verified8226_1164 : state8226_1164.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1164 (by kernel_check_true)

def state8226_1165 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,4,10)],[0,1,3,4,6,7],274311168⟩

theorem verified8226_1165 : state8226_1165.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1165 (by kernel_check_true)

def state8226_1166 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,6,5)],[0,1,3,4,6,7],279773184⟩

theorem verified8226_1166 : state8226_1166.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1166 (by kernel_check_true)

def state8226_1167 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(5,6,7)],[0,1,3,4,6,7],279773184⟩

theorem verified8226_1167 : state8226_1167.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1167 (by kernel_check_true)

def state8226_1168 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,8),(5,10,3)],[0,1,3,4,6,7],274550784⟩

theorem verified8226_1168 : state8226_1168.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1168 (by kernel_check_true)

def state8226_1169 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,6),(5,0,8),(4,1,5),(6,1,7)],[0,1,3,7],874770432⟩

theorem verified8226_1169 : state8226_1169.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1169 (by kernel_check_true)

def state8226_1170 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,6),(5,0,8),(4,1,5),(6,1,10)],[0,1,3,7],824690688⟩

theorem verified8226_1170 : state8226_1170.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1170 (by kernel_check_true)

def state8226_1171 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,6),(5,0,8),(4,1,5),(6,1,9)],[0,1,3,7],826349568⟩

theorem verified8226_1171 : state8226_1171.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1171 (by kernel_check_true)

def state8226_1172 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,6),(5,0,8),(4,1,5),(6,1,4)],[0,1,3,7],819499008⟩

theorem verified8226_1172 : state8226_1172.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1172 (by kernel_check_true)

def state8226_1173 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,6),(5,0,8),(4,1,5),(6,1,0)],[0,1,3,7],819376128⟩

theorem verified8226_1173 : state8226_1173.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1173 (by kernel_check_true)

def state8226_1174 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,5)],[0,1,3,6,7],662126592⟩

private def saved8226_1174 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1169 verified8226_1169 (
    PriceSearch.Saved.insert state8226_1170 verified8226_1170 (
    PriceSearch.Saved.insert state8226_1171 verified8226_1171 (
    PriceSearch.Saved.insert state8226_1172 verified8226_1172 (
    PriceSearch.Saved.insert state8226_1173 verified8226_1173 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1174 : state8226_1174.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1174 state8226_1174 (by kernel_check_true)

def state8226_1175 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,8),(4,1,10)],[0,1,3,6,7],609404928⟩

theorem verified8226_1175 : state8226_1175.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1175 (by kernel_check_true)

def state8226_1176 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,9)],[0,1,3,6,7],611831808⟩

theorem verified8226_1176 : state8226_1176.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1176 (by kernel_check_true)

def state8226_1177 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,0)],[0,1,3,6,7],606271488⟩

theorem verified8226_1177 : state8226_1177.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1177 (by kernel_check_true)

def state8226_1178 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,2)],[0,1,3,6,7],607438848⟩

theorem verified8226_1178 : state8226_1178.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1178 (by kernel_check_true)

def state8226_1179 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,3)],[0,1,3,6,7],606179328⟩

theorem verified8226_1179 : state8226_1179.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1179 (by kernel_check_true)

def state8226_1180 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,8)],[0,1,3,6,7],598775808⟩

theorem verified8226_1180 : state8226_1180.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1180 (by kernel_check_true)

def state8226_1181 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,4)],[0,1,3,6,7],599752704⟩

theorem verified8226_1181 : state8226_1181.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1181 (by kernel_check_true)

def state8226_1182 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,6)],[0,1,3,6,7],595150848⟩

theorem verified8226_1182 : state8226_1182.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1182 (by kernel_check_true)

def state8226_1183 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,8),(4,10,5)],[0,1,3,6,7],559331328⟩

theorem verified8226_1183 : state8226_1183.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1183 (by kernel_check_true)

def state8226_1184 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,1,7)],[0,1,3,6,7],592601088⟩

theorem verified8226_1184 : state8226_1184.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1184 (by kernel_check_true)

def state8226_1185 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,8),(4,8,5)],[0,1,3,6,7],559792128⟩

theorem verified8226_1185 : state8226_1185.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1185 (by kernel_check_true)

def state8226_1186 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,9),(4,1,5)],[0,1,3,6,7],642035712⟩

theorem verified8226_1186 : state8226_1186.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1186 (by kernel_check_true)

def state8226_1187 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,9),(4,1,3)],[0,1,3,6,7],601632768⟩

theorem verified8226_1187 : state8226_1187.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1187 (by kernel_check_true)

def state8226_1188 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,9),(4,1,8)],[0,1,3,6,7],594229248⟩

theorem verified8226_1188 : state8226_1188.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1188 (by kernel_check_true)

def state8226_1189 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,9),(4,1,10)],[0,1,3,6,7],600035328⟩

theorem verified8226_1189 : state8226_1189.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1189 (by kernel_check_true)

def state8226_1190 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,9),(4,1,9)],[0,1,3,6,7],597639168⟩

theorem verified8226_1190 : state8226_1190.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1190 (by kernel_check_true)

def state8226_1191 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,9),(4,1,0)],[0,1,3,6,7],595273728⟩

theorem verified8226_1191 : state8226_1191.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1191 (by kernel_check_true)

def state8226_1192 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,10),(4,1,5)],[0,1,3,6,7],618359808⟩

theorem verified8226_1192 : state8226_1192.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1192 (by kernel_check_true)

def state8226_1193 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,6),(5,0,10),(4,1,11)],[0,1,3,6,7],566575104⟩

theorem verified8226_1193 : state8226_1193.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1193 (by kernel_check_true)

def state8226_1194 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,10),(4,1,9)],[0,1,3,6,7],568049664⟩

theorem verified8226_1194 : state8226_1194.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1194 (by kernel_check_true)

def state8226_1195 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,10),(4,1,10)],[0,1,3,6,7],564117504⟩

theorem verified8226_1195 : state8226_1195.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1195 (by kernel_check_true)

def state8226_1196 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,6),(5,0,10),(4,1,8)],[0,1,3,6,7],559140864⟩

theorem verified8226_1196 : state8226_1196.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1196 (by kernel_check_true)

def state8226_1197 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,2),(4,1,5)],[0,1,3,6,7],616378368⟩

theorem verified8226_1197 : state8226_1197.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1197 (by kernel_check_true)

def state8226_1198 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,4),(4,1,5)],[0,1,3,6,7],606523392⟩

theorem verified8226_1198 : state8226_1198.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1198 (by kernel_check_true)

def state8226_1199 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,3),(4,1,5)],[0,1,3,6,7],615272448⟩

theorem verified8226_1199 : state8226_1199.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1199 (by kernel_check_true)

def state8226_1200 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,5),(4,1,5)],[0,1,3,6,7],610664448⟩

theorem verified8226_1200 : state8226_1200.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1200 (by kernel_check_true)

def state8226_1201 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(5,0,7),(4,1,5)],[0,1,3,6,7],610295808⟩

theorem verified8226_1201 : state8226_1201.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1201 (by kernel_check_true)

def state8226_1202 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,3)],[0,1,3,4,6,7],396546048⟩

private def saved8226_1202 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1199 verified8226_1199 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1202 : state8226_1202.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1202 state8226_1202 (by kernel_check_true)

def state8226_1203 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,8)],[0,1,3,4,6,7],434061312⟩

private def saved8226_1203 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1174 verified8226_1174 (
    PriceSearch.Saved.insert state8226_1175 verified8226_1175 (
    PriceSearch.Saved.insert state8226_1176 verified8226_1176 (
    PriceSearch.Saved.insert state8226_1177 verified8226_1177 (
    PriceSearch.Saved.insert state8226_1178 verified8226_1178 (
    PriceSearch.Saved.insert state8226_1179 verified8226_1179 (
    PriceSearch.Saved.insert state8226_1180 verified8226_1180 (
    PriceSearch.Saved.insert state8226_1181 verified8226_1181 (
    PriceSearch.Saved.insert state8226_1182 verified8226_1182 (
    PriceSearch.Saved.insert state8226_1183 verified8226_1183 (
    PriceSearch.Saved.insert state8226_1184 verified8226_1184 (
    PriceSearch.Saved.insert state8226_1185 verified8226_1185 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))

theorem verified8226_1203 : state8226_1203.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1203 state8226_1203 (by kernel_check_true)

def state8226_1204 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,5)],[0,1,3,4,6,7],389787648⟩

private def saved8226_1204 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1200 verified8226_1200 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1204 : state8226_1204.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1204 state8226_1204 (by kernel_check_true)

def state8226_1205 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,2)],[0,1,3,4,6,7],396392448⟩

private def saved8226_1205 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1197 verified8226_1197 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1205 : state8226_1205.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1205 state8226_1205 (by kernel_check_true)

def state8226_1206 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,9)],[0,1,3,4,6,7],426442752⟩

private def saved8226_1206 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1186 verified8226_1186 (
    PriceSearch.Saved.insert state8226_1187 verified8226_1187 (
    PriceSearch.Saved.insert state8226_1188 verified8226_1188 (
    PriceSearch.Saved.insert state8226_1189 verified8226_1189 (
    PriceSearch.Saved.insert state8226_1190 verified8226_1190 (
    PriceSearch.Saved.insert state8226_1191 verified8226_1191 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))

theorem verified8226_1206 : state8226_1206.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1206 state8226_1206 (by kernel_check_true)

def state8226_1207 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,6),(5,0,10)],[0,1,3,4,6,7],396868608⟩

private def saved8226_1207 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1192 verified8226_1192 (
    PriceSearch.Saved.insert state8226_1193 verified8226_1193 (
    PriceSearch.Saved.insert state8226_1194 verified8226_1194 (
    PriceSearch.Saved.insert state8226_1195 verified8226_1195 (
    PriceSearch.Saved.insert state8226_1196 verified8226_1196 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1207 : state8226_1207.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1207 state8226_1207 (by kernel_check_true)

def state8226_1208 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,7)],[0,1,3,4,6,7],389787648⟩

private def saved8226_1208 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1201 verified8226_1201 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1208 : state8226_1208.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1208 state8226_1208 (by kernel_check_true)

def state8226_1209 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,4)],[0,1,3,4,6,7],396392448⟩

private def saved8226_1209 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1198 verified8226_1198 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1209 : state8226_1209.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1209 state8226_1209 (by kernel_check_true)

def state8226_1210 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,1)],[0,1,3,4,6,7],379920384⟩

theorem verified8226_1210 : state8226_1210.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1210 (by kernel_check_true)

def state8226_1211 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,0,6)],[0,1,3,4,6,7],378580992⟩

theorem verified8226_1211 : state8226_1211.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1211 (by kernel_check_true)

def state8226_1212 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,1,8)],[0,1,3,4,6,7],320397312⟩

theorem verified8226_1212 : state8226_1212.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1212 (by kernel_check_true)

def state8226_1213 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,6),(5,10,8)],[0,1,3,4,6,7],313893888⟩

theorem verified8226_1213 : state8226_1213.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1213 (by kernel_check_true)

def state8226_1214 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,4,8)],[0,1,3,4,6,7],312035328⟩

theorem verified8226_1214 : state8226_1214.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1214 (by kernel_check_true)

def state8226_1215 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,6,8)],[0,1,3,4,6,7],314179584⟩

theorem verified8226_1215 : state8226_1215.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1215 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_1216 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,5,8)],[0,1,3,4,6,7],311973888⟩

theorem verified8226_1216 : state8226_1216.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1216 (by kernel_check_true)

def state8226_1217 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,7,8)],[0,1,3,4,6,7],311973888⟩

theorem verified8226_1217 : state8226_1217.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1217 (by kernel_check_true)

def state8226_1218 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,2,8)],[0,1,3,4,6,7],312035328⟩

theorem verified8226_1218 : state8226_1218.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1218 (by kernel_check_true)

def state8226_1219 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,3,8)],[0,1,3,4,6,7],309891072⟩

theorem verified8226_1219 : state8226_1219.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1219 (by kernel_check_true)

def state8226_1220 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(5,4,9)],[0,1,3,4,6,7],308533248⟩

theorem verified8226_1220 : state8226_1220.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1220 (by kernel_check_true)

def state8226_1221 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,6),(5,10,9)],[0,1,3,4,6,7],311513088⟩

theorem verified8226_1221 : state8226_1221.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1221 (by kernel_check_true)

def state8226_1222 : PriceSearch.SearchPosition := ⟨5,11,[(2,10,3),(5,0,8),(7,0,6)],[0,1,3,4,6],605601792⟩

theorem verified8226_1222 : state8226_1222.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1222 (by kernel_check_true)

def state8226_1223 : PriceSearch.SearchPosition := ⟨5,12,[(2,10,3),(5,0,8),(7,0,11)],[0,1,3,4,6],556482048⟩

theorem verified8226_1223 : state8226_1223.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1223 (by kernel_check_true)

def state8226_1224 : PriceSearch.SearchPosition := ⟨5,11,[(2,10,3),(5,0,8),(7,0,1)],[0,1,3,4,6],557872128⟩

theorem verified8226_1224 : state8226_1224.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1224 (by kernel_check_true)

def state8226_1225 : PriceSearch.SearchPosition := ⟨5,11,[(2,10,3),(5,0,8),(7,0,10)],[0,1,3,4,6],554446848⟩

theorem verified8226_1225 : state8226_1225.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1225 (by kernel_check_true)

def state8226_1226 : PriceSearch.SearchPosition := ⟨5,11,[(2,10,3),(5,0,8),(7,0,2)],[0,1,3,4,6],555122688⟩

theorem verified8226_1226 : state8226_1226.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1226 (by kernel_check_true)

def state8226_1227 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,8)],[0,1,3,4,6,7],390531072⟩

private def saved8226_1227 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1222 verified8226_1222 (
    PriceSearch.Saved.insert state8226_1223 verified8226_1223 (
    PriceSearch.Saved.insert state8226_1224 verified8226_1224 (
    PriceSearch.Saved.insert state8226_1225 verified8226_1225 (
    PriceSearch.Saved.insert state8226_1226 verified8226_1226 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1227 : state8226_1227.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1227 state8226_1227 (by kernel_check_true)

def state8226_1228 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,9)],[0,1,3,4,6,7],372406272⟩

theorem verified8226_1228 : state8226_1228.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1228 (by kernel_check_true)

def state8226_1229 : PriceSearch.SearchPosition := ⟨6,12,[(2,10,3),(5,0,11)],[0,1,3,4,6,7],350011392⟩

theorem verified8226_1229 : state8226_1229.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1229 (by kernel_check_true)

def state8226_1230 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,10)],[0,1,3,4,6,7],349028352⟩

theorem verified8226_1230 : state8226_1230.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1230 (by kernel_check_true)

def state8226_1231 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,2)],[0,1,3,4,6,7],347246592⟩

theorem verified8226_1231 : state8226_1231.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1231 (by kernel_check_true)

def state8226_1232 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,6)],[0,1,3,4,6,7],342177792⟩

theorem verified8226_1232 : state8226_1232.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1232 (by kernel_check_true)

def state8226_1233 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,3)],[0,1,3,4,6,7],345096192⟩

theorem verified8226_1233 : state8226_1233.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1233 (by kernel_check_true)

def state8226_1234 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,5)],[0,1,3,4,6,7],345802752⟩

theorem verified8226_1234 : state8226_1234.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1234 (by kernel_check_true)

def state8226_1235 : PriceSearch.SearchPosition := ⟨6,11,[(2,10,3),(5,0,7)],[0,1,3,4,6,7],345802752⟩

theorem verified8226_1235 : state8226_1235.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1235 (by kernel_check_true)

def state8226_1236 : PriceSearch.SearchPosition := ⟨5,10,[(2,8,3),(7,0,6),(1,0,4)],[0,3,4,5,6],614633472⟩

theorem verified8226_1236 : state8226_1236.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1236 (by kernel_check_true)

def state8226_1237 : PriceSearch.SearchPosition := ⟨6,10,[(2,8,3),(7,0,6)],[0,1,3,4,5,6],386629632⟩

private def saved8226_1237 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1236 verified8226_1236 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1237 : state8226_1237.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1237 state8226_1237 (by kernel_check_true)

def state8226_1238 : PriceSearch.SearchPosition := ⟨6,11,[(2,8,3),(7,0,10)],[0,1,3,4,5,6],335419392⟩

theorem verified8226_1238 : state8226_1238.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1238 (by kernel_check_true)

def state8226_1239 : PriceSearch.SearchPosition := ⟨6,10,[(2,8,3),(7,0,7)],[0,1,3,4,5,6],334774272⟩

theorem verified8226_1239 : state8226_1239.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1239 (by kernel_check_true)

def state8226_1240 : PriceSearch.SearchPosition := ⟨6,10,[(2,8,3),(7,0,5)],[0,1,3,4,5,6],334774272⟩

theorem verified8226_1240 : state8226_1240.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1240 (by kernel_check_true)

def state8226_1241 : PriceSearch.SearchPosition := ⟨5,10,[(2,5,3),(7,0,6),(4,1,5)],[0,1,3,5,6],610455552⟩

theorem verified8226_1241 : state8226_1241.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1241 (by kernel_check_true)

def state8226_1242 : PriceSearch.SearchPosition := ⟨6,10,[(2,5,3),(7,0,6)],[0,1,3,4,5,6],383311872⟩

private def saved8226_1242 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1241 verified8226_1241 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1242 : state8226_1242.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1242 state8226_1242 (by kernel_check_true)

def state8226_1243 : PriceSearch.SearchPosition := ⟨6,11,[(2,5,3),(7,0,10)],[0,1,3,4,5,6],336125952⟩

theorem verified8226_1243 : state8226_1243.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1243 (by kernel_check_true)

def state8226_1244 : PriceSearch.SearchPosition := ⟨6,10,[(2,5,3),(7,0,2)],[0,1,3,4,5,6],338644992⟩

theorem verified8226_1244 : state8226_1244.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1244 (by kernel_check_true)

def state8226_1245 : PriceSearch.SearchPosition := ⟨5,10,[(2,7,3),(7,0,6),(4,1,5)],[0,1,3,5,6],617766912⟩

theorem verified8226_1245 : state8226_1245.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1245 (by kernel_check_true)

def state8226_1246 : PriceSearch.SearchPosition := ⟨6,10,[(2,7,3),(7,0,6)],[0,1,3,4,5,6],383311872⟩

private def saved8226_1246 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1245 verified8226_1245 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1246 : state8226_1246.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1246 state8226_1246 (by kernel_check_true)

def state8226_1247 : PriceSearch.SearchPosition := ⟨6,10,[(2,7,3),(7,0,4)],[0,1,3,4,5,6],338644992⟩

theorem verified8226_1247 : state8226_1247.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1247 (by kernel_check_true)

def state8226_1248 : PriceSearch.SearchPosition := ⟨6,11,[(2,7,3),(7,0,10)],[0,1,3,4,5,6],336125952⟩

theorem verified8226_1248 : state8226_1248.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1248 (by kernel_check_true)

def state8226_1249 : PriceSearch.SearchPosition := ⟨6,10,[(2,7,3),(7,0,1)],[0,1,3,4,5,6],336863232⟩

theorem verified8226_1249 : state8226_1249.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1249 (by kernel_check_true)

def state8226_1250 : PriceSearch.SearchPosition := ⟨6,10,[(2,7,3),(7,0,8)],[0,1,3,4,5,6],334897152⟩

theorem verified8226_1250 : state8226_1250.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1250 (by kernel_check_true)

def state8226_1251 : PriceSearch.SearchPosition := ⟨5,10,[(2,9,3),(7,0,6),(1,0,4)],[0,3,4,5,6],615247872⟩

theorem verified8226_1251 : state8226_1251.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1251 (by kernel_check_true)

def state8226_1252 : PriceSearch.SearchPosition := ⟨6,10,[(2,9,3),(7,0,6)],[0,1,3,4,5,6],387366912⟩

private def saved8226_1252 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1251 verified8226_1251 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1252 : state8226_1252.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1252 state8226_1252 (by kernel_check_true)

def state8226_1253 : PriceSearch.SearchPosition := ⟨6,11,[(2,9,3),(7,0,10)],[0,1,3,4,5,6],339873792⟩

theorem verified8226_1253 : state8226_1253.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1253 (by kernel_check_true)

def state8226_1254 : PriceSearch.SearchPosition := ⟨6,10,[(2,9,3),(7,0,1)],[0,1,3,4,5,6],344690688⟩

theorem verified8226_1254 : state8226_1254.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1254 (by kernel_check_true)

def state8226_1255 : PriceSearch.SearchPosition := ⟨6,10,[(2,9,3),(7,0,4)],[0,1,3,4,5,6],337907712⟩

theorem verified8226_1255 : state8226_1255.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1255 (by kernel_check_true)

def state8226_1256 : PriceSearch.SearchPosition := ⟨6,10,[(2,9,3),(7,0,2)],[0,1,3,4,5,6],337907712⟩

theorem verified8226_1256 : state8226_1256.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1256 (by kernel_check_true)

def state8226_1257 : PriceSearch.SearchPosition := ⟨5,10,[(2,6,3),(7,0,6),(1,0,4)],[0,3,4,5,6],613711872⟩

theorem verified8226_1257 : state8226_1257.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1257 (by kernel_check_true)

def state8226_1258 : PriceSearch.SearchPosition := ⟨6,10,[(2,6,3),(7,0,6)],[0,1,3,4,5,6],385155072⟩

private def saved8226_1258 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1257 verified8226_1257 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1258 : state8226_1258.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1258 state8226_1258 (by kernel_check_true)

def state8226_1259 : PriceSearch.SearchPosition := ⟨6,11,[(2,6,3),(7,0,10)],[0,1,3,4,5,6],341962752⟩

theorem verified8226_1259 : state8226_1259.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1259 (by kernel_check_true)

def state8226_1260 : PriceSearch.SearchPosition := ⟨6,10,[(2,6,3),(7,0,4)],[0,1,3,4,5,6],339013632⟩

theorem verified8226_1260 : state8226_1260.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1260 (by kernel_check_true)

def state8226_1261 : PriceSearch.SearchPosition := ⟨6,10,[(2,6,3),(7,0,2)],[0,1,3,4,5,6],339013632⟩

theorem verified8226_1261 : state8226_1261.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1261 (by kernel_check_true)

def state8226_1262 : PriceSearch.SearchPosition := ⟨6,10,[(2,6,3),(7,0,8)],[0,1,3,4,5,6],341594112⟩

theorem verified8226_1262 : state8226_1262.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1262 (by kernel_check_true)

def state8226_1263 : PriceSearch.SearchPosition := ⟨6,10,[(2,6,3),(7,0,5)],[0,1,3,4,5,6],338153472⟩

theorem verified8226_1263 : state8226_1263.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1263 (by kernel_check_true)

def state8226_1264 : PriceSearch.SearchPosition := ⟨5,10,[(2,2,3),(7,0,6),(4,1,5)],[0,1,3,5,6],612913152⟩

theorem verified8226_1264 : state8226_1264.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1264 (by kernel_check_true)

def state8226_1265 : PriceSearch.SearchPosition := ⟨6,10,[(2,2,3),(7,0,6)],[0,1,3,4,5,6],384172032⟩

private def saved8226_1265 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1264 verified8226_1264 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1265 : state8226_1265.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1265 state8226_1265 (by kernel_check_true)

def state8226_1266 : PriceSearch.SearchPosition := ⟨6,11,[(2,2,3),(7,0,10)],[0,1,3,4,5,6],337201152⟩

theorem verified8226_1266 : state8226_1266.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1266 (by kernel_check_true)

def state8226_1267 : PriceSearch.SearchPosition := ⟨6,10,[(2,2,3),(7,0,1)],[0,1,3,4,5,6],340672512⟩

theorem verified8226_1267 : state8226_1267.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1267 (by kernel_check_true)

def state8226_1268 : PriceSearch.SearchPosition := ⟨6,10,[(2,2,3),(7,0,4)],[0,1,3,4,5,6],336678912⟩

theorem verified8226_1268 : state8226_1268.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1268 (by kernel_check_true)

def state8226_1269 : PriceSearch.SearchPosition := ⟨5,10,[(2,4,3),(7,0,6),(4,1,5)],[0,1,3,5,6],611008512⟩

theorem verified8226_1269 : state8226_1269.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1269 (by kernel_check_true)

def state8226_1270 : PriceSearch.SearchPosition := ⟨6,10,[(2,4,3),(7,0,6)],[0,1,3,4,5,6],384172032⟩

private def saved8226_1270 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1269 verified8226_1269 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_1270 : state8226_1270.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1270 state8226_1270 (by kernel_check_true)

def state8226_1271 : PriceSearch.SearchPosition := ⟨6,11,[(2,4,3),(7,0,10)],[0,1,3,4,5,6],337201152⟩

theorem verified8226_1271 : state8226_1271.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1271 (by kernel_check_true)

def state8226_1272 : PriceSearch.SearchPosition := ⟨6,10,[(2,4,3),(7,0,1)],[0,1,3,4,5,6],340672512⟩

theorem verified8226_1272 : state8226_1272.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1272 (by kernel_check_true)

def state8226_1273 : PriceSearch.SearchPosition := ⟨6,10,[(2,4,3),(7,0,7)],[0,1,3,4,5,6],338644992⟩

theorem verified8226_1273 : state8226_1273.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1273 (by kernel_check_true)

def state8226_1274 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,3),(7,0,6)],[0,1,3,4,5,6],375693312⟩

theorem verified8226_1274 : state8226_1274.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1274 (by kernel_check_true)

def state8226_1275 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,3),(7,0,1)],[0,1,3,4,5,6],337477632⟩

theorem verified8226_1275 : state8226_1275.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1275 (by kernel_check_true)

def state8226_1276 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,5)],[0,1,3,4,5,6,7],222216192⟩

private def saved8226_1276 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0801 verified8226_0801 (
    PriceSearch.Saved.insert state8226_0802 verified8226_0802 (
    PriceSearch.Saved.insert state8226_0803 verified8226_0803 (
    PriceSearch.Saved.insert state8226_0804 verified8226_0804 (
    PriceSearch.Saved.insert state8226_0805 verified8226_0805 (
    PriceSearch.Saved.insert state8226_0806 verified8226_0806 (
    PriceSearch.Saved.insert state8226_0807 verified8226_0807 (
    PriceSearch.Saved.insert state8226_0808 verified8226_0808 (
    PriceSearch.Saved.insert state8226_0809 verified8226_0809 (
    PriceSearch.Saved.insert state8226_0810 verified8226_0810 (
    PriceSearch.Saved.insert state8226_0811 verified8226_0811 (
    PriceSearch.Saved.insert state8226_0812 verified8226_0812 (
    PriceSearch.Saved.insert state8226_0813 verified8226_0813 (
    PriceSearch.Saved.insert state8226_0814 verified8226_0814 (
    PriceSearch.Saved.insert state8226_0815 verified8226_0815 (
    PriceSearch.Saved.insert state8226_0816 verified8226_0816 (
    PriceSearch.Saved.insert state8226_0817 verified8226_0817 (
    PriceSearch.Saved.insert state8226_0818 verified8226_0818 (
    PriceSearch.Saved.insert state8226_0819 verified8226_0819 (
    PriceSearch.Saved.insert state8226_0820 verified8226_0820 (
    PriceSearch.Saved.insert state8226_0821 verified8226_0821 (
    PriceSearch.Saved.insert state8226_0822 verified8226_0822 (
    PriceSearch.Saved.insert state8226_0823 verified8226_0823 (
    PriceSearch.Saved.insert state8226_0824 verified8226_0824 (
    PriceSearch.Saved.insert state8226_0825 verified8226_0825 (
    PriceSearch.Saved.insert state8226_0826 verified8226_0826 (
    PriceSearch.Saved.insert state8226_0827 verified8226_0827 (
    PriceSearch.Saved.insert state8226_0828 verified8226_0828 (
    PriceSearch.Saved.insert state8226_0829 verified8226_0829 (
    PriceSearch.Saved.insert state8226_0830 verified8226_0830 (
    PriceSearch.Saved.insert state8226_0831 verified8226_0831 (
    PriceSearch.Saved.insert state8226_0832 verified8226_0832 (
    PriceSearch.Saved.insert state8226_0833 verified8226_0833 (
    PriceSearch.Saved.insert state8226_0834 verified8226_0834 (
    PriceSearch.Saved.insert state8226_0835 verified8226_0835 (
    PriceSearch.Saved.insert state8226_0836 verified8226_0836 (
    PriceSearch.Saved.insert state8226_0837 verified8226_0837 (
    PriceSearch.Saved.insert state8226_0838 verified8226_0838 (
    PriceSearch.Saved.insert state8226_0839 verified8226_0839 (
    PriceSearch.Saved.insert state8226_0840 verified8226_0840 (
    PriceSearch.Saved.insert state8226_0841 verified8226_0841 (
    PriceSearch.Saved.insert state8226_0842 verified8226_0842 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1276 : state8226_1276.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1276 state8226_1276 (by kernel_check_true)

def state8226_1277 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,7)],[0,1,3,4,5,6,7],222216192⟩

private def saved8226_1277 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0877 verified8226_0877 (
    PriceSearch.Saved.insert state8226_0878 verified8226_0878 (
    PriceSearch.Saved.insert state8226_0879 verified8226_0879 (
    PriceSearch.Saved.insert state8226_0880 verified8226_0880 (
    PriceSearch.Saved.insert state8226_0881 verified8226_0881 (
    PriceSearch.Saved.insert state8226_0882 verified8226_0882 (
    PriceSearch.Saved.insert state8226_0883 verified8226_0883 (
    PriceSearch.Saved.insert state8226_0884 verified8226_0884 (
    PriceSearch.Saved.insert state8226_0885 verified8226_0885 (
    PriceSearch.Saved.insert state8226_0886 verified8226_0886 (
    PriceSearch.Saved.insert state8226_0887 verified8226_0887 (
    PriceSearch.Saved.insert state8226_0888 verified8226_0888 (
    PriceSearch.Saved.insert state8226_0889 verified8226_0889 (
    PriceSearch.Saved.insert state8226_0890 verified8226_0890 (
    PriceSearch.Saved.insert state8226_0891 verified8226_0891 (
    PriceSearch.Saved.insert state8226_0892 verified8226_0892 (
    PriceSearch.Saved.insert state8226_0893 verified8226_0893 (
    PriceSearch.Saved.insert state8226_0894 verified8226_0894 (
    PriceSearch.Saved.insert state8226_0895 verified8226_0895 (
    PriceSearch.Saved.insert state8226_0896 verified8226_0896 (
    PriceSearch.Saved.insert state8226_0897 verified8226_0897 (
    PriceSearch.Saved.insert state8226_0898 verified8226_0898 (
    PriceSearch.Saved.insert state8226_0899 verified8226_0899 (
    PriceSearch.Saved.insert state8226_0900 verified8226_0900 (
    PriceSearch.Saved.insert state8226_0901 verified8226_0901 (
    PriceSearch.Saved.insert state8226_0902 verified8226_0902 (
    PriceSearch.Saved.insert state8226_0903 verified8226_0903 (
    PriceSearch.Saved.insert state8226_0904 verified8226_0904 (
    PriceSearch.Saved.insert state8226_0905 verified8226_0905 (
    PriceSearch.Saved.insert state8226_0906 verified8226_0906 (
    PriceSearch.Saved.insert state8226_0907 verified8226_0907 (
    PriceSearch.Saved.insert state8226_0908 verified8226_0908 (
    PriceSearch.Saved.insert state8226_0909 verified8226_0909 (
    PriceSearch.Saved.insert state8226_0910 verified8226_0910 (
    PriceSearch.Saved.insert state8226_0911 verified8226_0911 (
    PriceSearch.Saved.insert state8226_0912 verified8226_0912 (
    PriceSearch.Saved.insert state8226_0913 verified8226_0913 (
    PriceSearch.Saved.insert state8226_0914 verified8226_0914 (
    PriceSearch.Saved.insert state8226_0915 verified8226_0915 (
    PriceSearch.Saved.insert state8226_0916 verified8226_0916 (
    PriceSearch.Saved.insert state8226_0917 verified8226_0917 (
    PriceSearch.Saved.insert state8226_0918 verified8226_0918 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1277 : state8226_1277.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1277 state8226_1277 (by kernel_check_true)

def state8226_1278 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,3)],[0,1,3,4,5,6,7],160899072⟩

private def saved8226_1278 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1242 verified8226_1242 (
    PriceSearch.Saved.insert state8226_1243 verified8226_1243 (
    PriceSearch.Saved.insert state8226_1244 verified8226_1244 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))

theorem verified8226_1278 : state8226_1278.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1278 state8226_1278 (by kernel_check_true)

def state8226_1279 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,3)],[0,1,3,4,5,6,7],268050432⟩

private def saved8226_1279 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0363 verified8226_0363 (
    PriceSearch.Saved.insert state8226_0364 verified8226_0364 (
    PriceSearch.Saved.insert state8226_0365 verified8226_0365 (
    PriceSearch.Saved.insert state8226_0366 verified8226_0366 (
    PriceSearch.Saved.insert state8226_0367 verified8226_0367 (
    PriceSearch.Saved.insert state8226_0368 verified8226_0368 (
    PriceSearch.Saved.insert state8226_0369 verified8226_0369 (
    PriceSearch.Saved.insert state8226_0370 verified8226_0370 (
    PriceSearch.Saved.insert state8226_0371 verified8226_0371 (
    PriceSearch.Saved.insert state8226_0372 verified8226_0372 (
    PriceSearch.Saved.insert state8226_0373 verified8226_0373 (
    PriceSearch.Saved.insert state8226_0374 verified8226_0374 (
    PriceSearch.Saved.insert state8226_0375 verified8226_0375 (
    PriceSearch.Saved.insert state8226_0376 verified8226_0376 (
    PriceSearch.Saved.insert state8226_0377 verified8226_0377 (
    PriceSearch.Saved.insert state8226_0378 verified8226_0378 (
    PriceSearch.Saved.insert state8226_0379 verified8226_0379 (
    PriceSearch.Saved.insert state8226_0380 verified8226_0380 (
    PriceSearch.Saved.insert state8226_0381 verified8226_0381 (
    PriceSearch.Saved.insert state8226_0382 verified8226_0382 (
    PriceSearch.Saved.insert state8226_0383 verified8226_0383 (
    PriceSearch.Saved.insert state8226_0384 verified8226_0384 (
    PriceSearch.Saved.insert state8226_0385 verified8226_0385 (
    PriceSearch.Saved.insert state8226_0386 verified8226_0386 (
    PriceSearch.Saved.insert state8226_0387 verified8226_0387 (
    PriceSearch.Saved.insert state8226_0388 verified8226_0388 (
    PriceSearch.Saved.insert state8226_0389 verified8226_0389 (
    PriceSearch.Saved.insert state8226_0390 verified8226_0390 (
    PriceSearch.Saved.insert state8226_0391 verified8226_0391 (
    PriceSearch.Saved.insert state8226_0392 verified8226_0392 (
    PriceSearch.Saved.insert state8226_0393 verified8226_0393 (
    PriceSearch.Saved.insert state8226_0394 verified8226_0394 (
    PriceSearch.Saved.insert state8226_0395 verified8226_0395 (
    PriceSearch.Saved.insert state8226_0396 verified8226_0396 (
    PriceSearch.Saved.insert state8226_0397 verified8226_0397 (
    PriceSearch.Saved.insert state8226_0398 verified8226_0398 (
    PriceSearch.Saved.insert state8226_0399 verified8226_0399 (
    PriceSearch.Saved.insert state8226_0400 verified8226_0400 (
    PriceSearch.Saved.insert state8226_0401 verified8226_0401 (
    PriceSearch.Saved.insert state8226_0402 verified8226_0402 (
    PriceSearch.Saved.insert state8226_0403 verified8226_0403 (
    PriceSearch.Saved.insert state8226_0404 verified8226_0404 (
    PriceSearch.Saved.insert state8226_0405 verified8226_0405 (
    PriceSearch.Saved.insert state8226_0406 verified8226_0406 (
    PriceSearch.Saved.insert state8226_0407 verified8226_0407 (
    PriceSearch.Saved.insert state8226_0408 verified8226_0408 (
    PriceSearch.Saved.insert state8226_0409 verified8226_0409 (
    PriceSearch.Saved.insert state8226_0410 verified8226_0410 (
    PriceSearch.Saved.insert state8226_0411 verified8226_0411 (
    PriceSearch.Saved.insert state8226_0412 verified8226_0412 (
    PriceSearch.Saved.insert state8226_0413 verified8226_0413 (
    PriceSearch.Saved.insert state8226_0414 verified8226_0414 (
    PriceSearch.Saved.insert state8226_0415 verified8226_0415 (
    PriceSearch.Saved.insert state8226_0416 verified8226_0416 (
    PriceSearch.Saved.insert state8226_0417 verified8226_0417 (
    PriceSearch.Saved.insert state8226_0418 verified8226_0418 (
    PriceSearch.Saved.insert state8226_0419 verified8226_0419 (
    PriceSearch.Saved.insert state8226_0420 verified8226_0420 (
    PriceSearch.Saved.insert state8226_0421 verified8226_0421 (
    PriceSearch.Saved.insert state8226_0422 verified8226_0422 (
    PriceSearch.Saved.insert state8226_0423 verified8226_0423 (
    PriceSearch.Saved.insert state8226_0424 verified8226_0424 (
    PriceSearch.Saved.insert state8226_0425 verified8226_0425 (
    PriceSearch.Saved.insert state8226_0426 verified8226_0426 (
    PriceSearch.Saved.insert state8226_0427 verified8226_0427 (
    PriceSearch.Saved.insert state8226_0428 verified8226_0428 (
    PriceSearch.Saved.insert state8226_0429 verified8226_0429 (
    PriceSearch.Saved.insert state8226_0430 verified8226_0430 (
    PriceSearch.Saved.insert state8226_0431 verified8226_0431 (
    PriceSearch.Saved.insert state8226_0432 verified8226_0432 (
    PriceSearch.Saved.insert state8226_0433 verified8226_0433 (
    PriceSearch.Saved.insert state8226_0434 verified8226_0434 (
    PriceSearch.Saved.insert state8226_0435 verified8226_0435 (
    PriceSearch.Saved.insert state8226_0436 verified8226_0436 (
    PriceSearch.Saved.insert state8226_0437 verified8226_0437 (
    PriceSearch.Saved.insert state8226_0438 verified8226_0438 (
    PriceSearch.Saved.insert state8226_0439 verified8226_0439 (
    PriceSearch.Saved.insert state8226_0440 verified8226_0440 (
    PriceSearch.Saved.insert state8226_0441 verified8226_0441 (
    PriceSearch.Saved.insert state8226_0442 verified8226_0442 (
    PriceSearch.Saved.insert state8226_0443 verified8226_0443 (
    PriceSearch.Saved.insert state8226_0444 verified8226_0444 (
    PriceSearch.Saved.insert state8226_0445 verified8226_0445 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1279 : state8226_1279.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1279 state8226_1279 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_1280 : PriceSearch.SearchPosition := ⟨7,11,[(2,1,10)],[0,1,3,4,5,6,7],225411072⟩

private def saved8226_1280 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0682 verified8226_0682 (
    PriceSearch.Saved.insert state8226_0683 verified8226_0683 (
    PriceSearch.Saved.insert state8226_0684 verified8226_0684 (
    PriceSearch.Saved.insert state8226_0685 verified8226_0685 (
    PriceSearch.Saved.insert state8226_0686 verified8226_0686 (
    PriceSearch.Saved.insert state8226_0687 verified8226_0687 (
    PriceSearch.Saved.insert state8226_0688 verified8226_0688 (
    PriceSearch.Saved.insert state8226_0689 verified8226_0689 (
    PriceSearch.Saved.insert state8226_0690 verified8226_0690 (
    PriceSearch.Saved.insert state8226_0691 verified8226_0691 (
    PriceSearch.Saved.insert state8226_0692 verified8226_0692 (
    PriceSearch.Saved.insert state8226_0693 verified8226_0693 (
    PriceSearch.Saved.insert state8226_0694 verified8226_0694 (
    PriceSearch.Saved.insert state8226_0695 verified8226_0695 (
    PriceSearch.Saved.insert state8226_0696 verified8226_0696 (
    PriceSearch.Saved.insert state8226_0697 verified8226_0697 (
    PriceSearch.Saved.insert state8226_0698 verified8226_0698 (
    PriceSearch.Saved.insert state8226_0699 verified8226_0699 (
    PriceSearch.Saved.insert state8226_0700 verified8226_0700 (
    PriceSearch.Saved.insert state8226_0701 verified8226_0701 (
    PriceSearch.Saved.insert state8226_0702 verified8226_0702 (
    PriceSearch.Saved.insert state8226_0703 verified8226_0703 (
    PriceSearch.Saved.insert state8226_0704 verified8226_0704 (
    PriceSearch.Saved.insert state8226_0705 verified8226_0705 (
    PriceSearch.Saved.insert state8226_0706 verified8226_0706 (
    PriceSearch.Saved.insert state8226_0707 verified8226_0707 (
    PriceSearch.Saved.insert state8226_0708 verified8226_0708 (
    PriceSearch.Saved.insert state8226_0709 verified8226_0709 (
    PriceSearch.Saved.insert state8226_0710 verified8226_0710 (
    PriceSearch.Saved.insert state8226_0711 verified8226_0711 (
    PriceSearch.Saved.insert state8226_0712 verified8226_0712 (
    PriceSearch.Saved.insert state8226_0713 verified8226_0713 (
    PriceSearch.Saved.insert state8226_0714 verified8226_0714 (
    PriceSearch.Saved.insert state8226_0715 verified8226_0715 (
    PriceSearch.Saved.insert state8226_0716 verified8226_0716 (
    PriceSearch.Saved.insert state8226_0717 verified8226_0717 (
    PriceSearch.Saved.insert state8226_0718 verified8226_0718 (
    PriceSearch.Saved.insert state8226_0719 verified8226_0719 (
    PriceSearch.Saved.insert state8226_0720 verified8226_0720 (
    PriceSearch.Saved.insert state8226_0721 verified8226_0721 (
    PriceSearch.Saved.insert state8226_0722 verified8226_0722 (
    PriceSearch.Saved.insert state8226_0723 verified8226_0723 (
    PriceSearch.Saved.insert state8226_0724 verified8226_0724 (
    PriceSearch.Saved.insert state8226_0725 verified8226_0725 (
    PriceSearch.Saved.insert state8226_0726 verified8226_0726 (
    PriceSearch.Saved.insert state8226_0727 verified8226_0727 (
    PriceSearch.Saved.insert state8226_0728 verified8226_0728 (
    PriceSearch.Saved.insert state8226_0729 verified8226_0729 (
    PriceSearch.Saved.insert state8226_0730 verified8226_0730 (
    PriceSearch.Saved.insert state8226_0731 verified8226_0731 (
    PriceSearch.Saved.insert state8226_0732 verified8226_0732 (
    PriceSearch.Saved.insert state8226_0733 verified8226_0733 (
    PriceSearch.Saved.insert state8226_0734 verified8226_0734 (
    PriceSearch.Saved.insert state8226_0735 verified8226_0735 (
    PriceSearch.Saved.insert state8226_0736 verified8226_0736 (
    PriceSearch.Saved.insert state8226_0737 verified8226_0737 (
    PriceSearch.Saved.insert state8226_0738 verified8226_0738 (
    PriceSearch.Saved.insert state8226_0739 verified8226_0739 (
    PriceSearch.Saved.insert state8226_0740 verified8226_0740 (
    PriceSearch.Saved.insert state8226_0741 verified8226_0741 (
    PriceSearch.Saved.insert state8226_0742 verified8226_0742 (
    PriceSearch.Saved.insert state8226_0743 verified8226_0743 (
    PriceSearch.Saved.insert state8226_0744 verified8226_0744 (
    PriceSearch.Saved.insert state8226_0745 verified8226_0745 (
    PriceSearch.Saved.insert state8226_0746 verified8226_0746 (
    PriceSearch.Saved.insert state8226_0747 verified8226_0747 (
    PriceSearch.Saved.insert state8226_0748 verified8226_0748 (
    PriceSearch.Saved.insert state8226_0749 verified8226_0749 (
    PriceSearch.Saved.insert state8226_0750 verified8226_0750 (
    PriceSearch.Saved.insert state8226_0751 verified8226_0751 (
    PriceSearch.Saved.insert state8226_0752 verified8226_0752 (
    PriceSearch.Saved.insert state8226_0753 verified8226_0753 (
    PriceSearch.Saved.insert state8226_0754 verified8226_0754 (
    PriceSearch.Saved.insert state8226_0755 verified8226_0755 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1280 : state8226_1280.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1280 state8226_1280 (by kernel_check_true)

def state8226_1281 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,0)],[0,1,3,4,5,6,7],228360192⟩

private def saved8226_1281 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0472 verified8226_0472 (
    PriceSearch.Saved.insert state8226_0473 verified8226_0473 (
    PriceSearch.Saved.insert state8226_0474 verified8226_0474 (
    PriceSearch.Saved.insert state8226_0475 verified8226_0475 (
    PriceSearch.Saved.insert state8226_0476 verified8226_0476 (
    PriceSearch.Saved.insert state8226_0477 verified8226_0477 (
    PriceSearch.Saved.insert state8226_0478 verified8226_0478 (
    PriceSearch.Saved.insert state8226_0479 verified8226_0479 (
    PriceSearch.Saved.insert state8226_0480 verified8226_0480 (
    PriceSearch.Saved.insert state8226_0481 verified8226_0481 (
    PriceSearch.Saved.insert state8226_0482 verified8226_0482 (
    PriceSearch.Saved.insert state8226_0483 verified8226_0483 (
    PriceSearch.Saved.insert state8226_0484 verified8226_0484 (
    PriceSearch.Saved.insert state8226_0485 verified8226_0485 (
    PriceSearch.Saved.insert state8226_0486 verified8226_0486 (
    PriceSearch.Saved.insert state8226_0487 verified8226_0487 (
    PriceSearch.Saved.insert state8226_0488 verified8226_0488 (
    PriceSearch.Saved.insert state8226_0489 verified8226_0489 (
    PriceSearch.Saved.insert state8226_0490 verified8226_0490 (
    PriceSearch.Saved.insert state8226_0491 verified8226_0491 (
    PriceSearch.Saved.insert state8226_0492 verified8226_0492 (
    PriceSearch.Saved.insert state8226_0493 verified8226_0493 (
    PriceSearch.Saved.insert state8226_0494 verified8226_0494 (
    PriceSearch.Saved.insert state8226_0495 verified8226_0495 (
    PriceSearch.Saved.insert state8226_0496 verified8226_0496 (
    PriceSearch.Saved.insert state8226_0497 verified8226_0497 (
    PriceSearch.Saved.insert state8226_0498 verified8226_0498 (
    PriceSearch.Saved.insert state8226_0499 verified8226_0499 (
    PriceSearch.Saved.insert state8226_0500 verified8226_0500 (
    PriceSearch.Saved.insert state8226_0501 verified8226_0501 (
    PriceSearch.Saved.insert state8226_0502 verified8226_0502 (
    PriceSearch.Saved.insert state8226_0503 verified8226_0503 (
    PriceSearch.Saved.insert state8226_0504 verified8226_0504 (
    PriceSearch.Saved.insert state8226_0505 verified8226_0505 (
    PriceSearch.Saved.insert state8226_0506 verified8226_0506 (
    PriceSearch.Saved.insert state8226_0507 verified8226_0507 (
    PriceSearch.Saved.insert state8226_0508 verified8226_0508 (
    PriceSearch.Saved.insert state8226_0509 verified8226_0509 (
    PriceSearch.Saved.insert state8226_0510 verified8226_0510 (
    PriceSearch.Saved.insert state8226_0511 verified8226_0511 (
    PriceSearch.Saved.insert state8226_0512 verified8226_0512 (
    PriceSearch.Saved.insert state8226_0513 verified8226_0513 (
    PriceSearch.Saved.insert state8226_0514 verified8226_0514 (
    PriceSearch.Saved.insert state8226_0515 verified8226_0515 (
    PriceSearch.Saved.insert state8226_0516 verified8226_0516 (
    PriceSearch.Saved.insert state8226_0517 verified8226_0517 (
    PriceSearch.Saved.insert state8226_0518 verified8226_0518 (
    PriceSearch.Saved.insert state8226_0519 verified8226_0519 (
    PriceSearch.Saved.insert state8226_0520 verified8226_0520 (
    PriceSearch.Saved.insert state8226_0521 verified8226_0521 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1281 : state8226_1281.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1281 state8226_1281 (by kernel_check_true)

def state8226_1282 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,8)],[0,1,3,4,5,6,7],215457792⟩

private def saved8226_1282 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1129 verified8226_1129 (
    PriceSearch.Saved.insert state8226_1130 verified8226_1130 (
    PriceSearch.Saved.insert state8226_1131 verified8226_1131 (
    PriceSearch.Saved.insert state8226_1132 verified8226_1132 (
    PriceSearch.Saved.insert state8226_1133 verified8226_1133 (
    PriceSearch.Saved.insert state8226_1134 verified8226_1134 (
    PriceSearch.Saved.insert state8226_1135 verified8226_1135 (
    PriceSearch.Saved.insert state8226_1136 verified8226_1136 (
    PriceSearch.Saved.insert state8226_1137 verified8226_1137 (
    PriceSearch.Saved.insert state8226_1138 verified8226_1138 (
    PriceSearch.Saved.insert state8226_1139 verified8226_1139 (
    PriceSearch.Saved.insert state8226_1140 verified8226_1140 (
    PriceSearch.Saved.insert state8226_1141 verified8226_1141 (
    PriceSearch.Saved.insert state8226_1142 verified8226_1142 (
    PriceSearch.Saved.insert state8226_1143 verified8226_1143 (
    PriceSearch.Saved.insert state8226_1144 verified8226_1144 (
    PriceSearch.Saved.insert state8226_1145 verified8226_1145 (
    PriceSearch.Saved.insert state8226_1146 verified8226_1146 (
    PriceSearch.Saved.insert state8226_1147 verified8226_1147 (
    PriceSearch.Saved.insert state8226_1148 verified8226_1148 (
    PriceSearch.Saved.insert state8226_1149 verified8226_1149 (
    PriceSearch.Saved.insert state8226_1150 verified8226_1150 (
    PriceSearch.Saved.insert state8226_1151 verified8226_1151 (
    PriceSearch.Saved.insert state8226_1152 verified8226_1152 (
    PriceSearch.Saved.insert state8226_1153 verified8226_1153 (
    PriceSearch.Saved.insert state8226_1154 verified8226_1154 (
    PriceSearch.Saved.insert state8226_1155 verified8226_1155 (
    PriceSearch.Saved.insert state8226_1156 verified8226_1156 (
    PriceSearch.Saved.insert state8226_1157 verified8226_1157 (
    PriceSearch.Saved.insert state8226_1158 verified8226_1158 (
    PriceSearch.Saved.insert state8226_1159 verified8226_1159 (
    PriceSearch.Saved.insert state8226_1160 verified8226_1160 (
    PriceSearch.Saved.insert state8226_1161 verified8226_1161 (
    PriceSearch.Saved.insert state8226_1162 verified8226_1162 (
    PriceSearch.Saved.insert state8226_1163 verified8226_1163 (
    PriceSearch.Saved.insert state8226_1164 verified8226_1164 (
    PriceSearch.Saved.insert state8226_1165 verified8226_1165 (
    PriceSearch.Saved.insert state8226_1166 verified8226_1166 (
    PriceSearch.Saved.insert state8226_1167 verified8226_1167 (
    PriceSearch.Saved.insert state8226_1168 verified8226_1168 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1282 : state8226_1282.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1282 state8226_1282 (by kernel_check_true)

def state8226_1283 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,6)],[0,1,3,4,5,6,7],210665472⟩

private def saved8226_1283 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1202 verified8226_1202 (
    PriceSearch.Saved.insert state8226_1203 verified8226_1203 (
    PriceSearch.Saved.insert state8226_1204 verified8226_1204 (
    PriceSearch.Saved.insert state8226_1205 verified8226_1205 (
    PriceSearch.Saved.insert state8226_1206 verified8226_1206 (
    PriceSearch.Saved.insert state8226_1207 verified8226_1207 (
    PriceSearch.Saved.insert state8226_1208 verified8226_1208 (
    PriceSearch.Saved.insert state8226_1209 verified8226_1209 (
    PriceSearch.Saved.insert state8226_1210 verified8226_1210 (
    PriceSearch.Saved.insert state8226_1211 verified8226_1211 (
    PriceSearch.Saved.insert state8226_1212 verified8226_1212 (
    PriceSearch.Saved.insert state8226_1213 verified8226_1213 (
    PriceSearch.Saved.insert state8226_1214 verified8226_1214 (
    PriceSearch.Saved.insert state8226_1215 verified8226_1215 (
    PriceSearch.Saved.insert state8226_1216 verified8226_1216 (
    PriceSearch.Saved.insert state8226_1217 verified8226_1217 (
    PriceSearch.Saved.insert state8226_1218 verified8226_1218 (
    PriceSearch.Saved.insert state8226_1219 verified8226_1219 (
    PriceSearch.Saved.insert state8226_1220 verified8226_1220 (
    PriceSearch.Saved.insert state8226_1221 verified8226_1221 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))

theorem verified8226_1283 : state8226_1283.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1283 state8226_1283 (by kernel_check_true)

def state8226_1284 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,9)],[0,1,3,4,5,6,7],227131392⟩

private def saved8226_1284 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0547 verified8226_0547 (
    PriceSearch.Saved.insert state8226_0548 verified8226_0548 (
    PriceSearch.Saved.insert state8226_0549 verified8226_0549 (
    PriceSearch.Saved.insert state8226_0550 verified8226_0550 (
    PriceSearch.Saved.insert state8226_0551 verified8226_0551 (
    PriceSearch.Saved.insert state8226_0552 verified8226_0552 (
    PriceSearch.Saved.insert state8226_0553 verified8226_0553 (
    PriceSearch.Saved.insert state8226_0554 verified8226_0554 (
    PriceSearch.Saved.insert state8226_0555 verified8226_0555 (
    PriceSearch.Saved.insert state8226_0556 verified8226_0556 (
    PriceSearch.Saved.insert state8226_0557 verified8226_0557 (
    PriceSearch.Saved.insert state8226_0558 verified8226_0558 (
    PriceSearch.Saved.insert state8226_0559 verified8226_0559 (
    PriceSearch.Saved.insert state8226_0560 verified8226_0560 (
    PriceSearch.Saved.insert state8226_0561 verified8226_0561 (
    PriceSearch.Saved.insert state8226_0562 verified8226_0562 (
    PriceSearch.Saved.insert state8226_0563 verified8226_0563 (
    PriceSearch.Saved.insert state8226_0564 verified8226_0564 (
    PriceSearch.Saved.insert state8226_0565 verified8226_0565 (
    PriceSearch.Saved.insert state8226_0566 verified8226_0566 (
    PriceSearch.Saved.insert state8226_0567 verified8226_0567 (
    PriceSearch.Saved.insert state8226_0568 verified8226_0568 (
    PriceSearch.Saved.insert state8226_0569 verified8226_0569 (
    PriceSearch.Saved.insert state8226_0570 verified8226_0570 (
    PriceSearch.Saved.insert state8226_0571 verified8226_0571 (
    PriceSearch.Saved.insert state8226_0572 verified8226_0572 (
    PriceSearch.Saved.insert state8226_0573 verified8226_0573 (
    PriceSearch.Saved.insert state8226_0574 verified8226_0574 (
    PriceSearch.Saved.insert state8226_0575 verified8226_0575 (
    PriceSearch.Saved.insert state8226_0576 verified8226_0576 (
    PriceSearch.Saved.insert state8226_0577 verified8226_0577 (
    PriceSearch.Saved.insert state8226_0578 verified8226_0578 (
    PriceSearch.Saved.insert state8226_0579 verified8226_0579 (
    PriceSearch.Saved.insert state8226_0580 verified8226_0580 (
    PriceSearch.Saved.insert state8226_0581 verified8226_0581 (
    PriceSearch.Saved.insert state8226_0582 verified8226_0582 (
    PriceSearch.Saved.insert state8226_0583 verified8226_0583 (
    PriceSearch.Saved.insert state8226_0584 verified8226_0584 (
    PriceSearch.Saved.insert state8226_0585 verified8226_0585 (
    PriceSearch.Saved.insert state8226_0586 verified8226_0586 (
    PriceSearch.Saved.insert state8226_0587 verified8226_0587 (
    PriceSearch.Saved.insert state8226_0588 verified8226_0588 (
    PriceSearch.Saved.insert state8226_0589 verified8226_0589 (
    PriceSearch.Saved.insert state8226_0590 verified8226_0590 (
    PriceSearch.Saved.insert state8226_0591 verified8226_0591 (
    PriceSearch.Saved.insert state8226_0592 verified8226_0592 (
    PriceSearch.Saved.insert state8226_0593 verified8226_0593 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1284 : state8226_1284.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1284 state8226_1284 (by kernel_check_true)

def state8226_1285 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,2)],[0,1,3,4,5,6,7],219758592⟩

private def saved8226_1285 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0961 verified8226_0961 (
    PriceSearch.Saved.insert state8226_0962 verified8226_0962 (
    PriceSearch.Saved.insert state8226_0963 verified8226_0963 (
    PriceSearch.Saved.insert state8226_0964 verified8226_0964 (
    PriceSearch.Saved.insert state8226_0965 verified8226_0965 (
    PriceSearch.Saved.insert state8226_0966 verified8226_0966 (
    PriceSearch.Saved.insert state8226_0967 verified8226_0967 (
    PriceSearch.Saved.insert state8226_0968 verified8226_0968 (
    PriceSearch.Saved.insert state8226_0969 verified8226_0969 (
    PriceSearch.Saved.insert state8226_0970 verified8226_0970 (
    PriceSearch.Saved.insert state8226_0971 verified8226_0971 (
    PriceSearch.Saved.insert state8226_0972 verified8226_0972 (
    PriceSearch.Saved.insert state8226_0973 verified8226_0973 (
    PriceSearch.Saved.insert state8226_0974 verified8226_0974 (
    PriceSearch.Saved.insert state8226_0975 verified8226_0975 (
    PriceSearch.Saved.insert state8226_0976 verified8226_0976 (
    PriceSearch.Saved.insert state8226_0977 verified8226_0977 (
    PriceSearch.Saved.insert state8226_0978 verified8226_0978 (
    PriceSearch.Saved.insert state8226_0979 verified8226_0979 (
    PriceSearch.Saved.insert state8226_0980 verified8226_0980 (
    PriceSearch.Saved.insert state8226_0981 verified8226_0981 (
    PriceSearch.Saved.insert state8226_0982 verified8226_0982 (
    PriceSearch.Saved.insert state8226_0983 verified8226_0983 (
    PriceSearch.Saved.insert state8226_0984 verified8226_0984 (
    PriceSearch.Saved.insert state8226_0985 verified8226_0985 (
    PriceSearch.Saved.insert state8226_0986 verified8226_0986 (
    PriceSearch.Saved.insert state8226_0987 verified8226_0987 (
    PriceSearch.Saved.insert state8226_0988 verified8226_0988 (
    PriceSearch.Saved.insert state8226_0989 verified8226_0989 (
    PriceSearch.Saved.insert state8226_0990 verified8226_0990 (
    PriceSearch.Saved.insert state8226_0991 verified8226_0991 (
    PriceSearch.Saved.insert state8226_0992 verified8226_0992 (
    PriceSearch.Saved.insert state8226_0993 verified8226_0993 (
    PriceSearch.Saved.insert state8226_0994 verified8226_0994 (
    PriceSearch.Saved.insert state8226_0995 verified8226_0995 (
    PriceSearch.Saved.insert state8226_0996 verified8226_0996 (
    PriceSearch.Saved.insert state8226_0997 verified8226_0997 (
    PriceSearch.Saved.insert state8226_0998 verified8226_0998 (
    PriceSearch.Saved.insert state8226_0999 verified8226_0999 (
    PriceSearch.Saved.insert state8226_1000 verified8226_1000 (
    PriceSearch.Saved.insert state8226_1001 verified8226_1001 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1285 : state8226_1285.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1285 state8226_1285 (by kernel_check_true)

def state8226_1286 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,4)],[0,1,3,4,5,6,7],219758592⟩

private def saved8226_1286 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1046 verified8226_1046 (
    PriceSearch.Saved.insert state8226_1047 verified8226_1047 (
    PriceSearch.Saved.insert state8226_1048 verified8226_1048 (
    PriceSearch.Saved.insert state8226_1049 verified8226_1049 (
    PriceSearch.Saved.insert state8226_1050 verified8226_1050 (
    PriceSearch.Saved.insert state8226_1051 verified8226_1051 (
    PriceSearch.Saved.insert state8226_1052 verified8226_1052 (
    PriceSearch.Saved.insert state8226_1053 verified8226_1053 (
    PriceSearch.Saved.insert state8226_1054 verified8226_1054 (
    PriceSearch.Saved.insert state8226_1055 verified8226_1055 (
    PriceSearch.Saved.insert state8226_1056 verified8226_1056 (
    PriceSearch.Saved.insert state8226_1057 verified8226_1057 (
    PriceSearch.Saved.insert state8226_1058 verified8226_1058 (
    PriceSearch.Saved.insert state8226_1059 verified8226_1059 (
    PriceSearch.Saved.insert state8226_1060 verified8226_1060 (
    PriceSearch.Saved.insert state8226_1061 verified8226_1061 (
    PriceSearch.Saved.insert state8226_1062 verified8226_1062 (
    PriceSearch.Saved.insert state8226_1063 verified8226_1063 (
    PriceSearch.Saved.insert state8226_1064 verified8226_1064 (
    PriceSearch.Saved.insert state8226_1065 verified8226_1065 (
    PriceSearch.Saved.insert state8226_1066 verified8226_1066 (
    PriceSearch.Saved.insert state8226_1067 verified8226_1067 (
    PriceSearch.Saved.insert state8226_1068 verified8226_1068 (
    PriceSearch.Saved.insert state8226_1069 verified8226_1069 (
    PriceSearch.Saved.insert state8226_1070 verified8226_1070 (
    PriceSearch.Saved.insert state8226_1071 verified8226_1071 (
    PriceSearch.Saved.insert state8226_1072 verified8226_1072 (
    PriceSearch.Saved.insert state8226_1073 verified8226_1073 (
    PriceSearch.Saved.insert state8226_1074 verified8226_1074 (
    PriceSearch.Saved.insert state8226_1075 verified8226_1075 (
    PriceSearch.Saved.insert state8226_1076 verified8226_1076 (
    PriceSearch.Saved.insert state8226_1077 verified8226_1077 (
    PriceSearch.Saved.insert state8226_1078 verified8226_1078 (
    PriceSearch.Saved.insert state8226_1079 verified8226_1079 (
    PriceSearch.Saved.insert state8226_1080 verified8226_1080 (
    PriceSearch.Saved.insert state8226_1081 verified8226_1081 (
    PriceSearch.Saved.insert state8226_1082 verified8226_1082 (
    PriceSearch.Saved.insert state8226_1083 verified8226_1083 (
    PriceSearch.Saved.insert state8226_1084 verified8226_1084 (
    PriceSearch.Saved.insert state8226_1085 verified8226_1085 (
    PriceSearch.Saved.insert state8226_1086 verified8226_1086 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1286 : state8226_1286.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1286 state8226_1286 (by kernel_check_true)

def state8226_1287 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,3)],[0,1,3,4,5,6,7],167503872⟩

private def saved8226_1287 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1227 verified8226_1227 (
    PriceSearch.Saved.insert state8226_1228 verified8226_1228 (
    PriceSearch.Saved.insert state8226_1229 verified8226_1229 (
    PriceSearch.Saved.insert state8226_1230 verified8226_1230 (
    PriceSearch.Saved.insert state8226_1231 verified8226_1231 (
    PriceSearch.Saved.insert state8226_1232 verified8226_1232 (
    PriceSearch.Saved.insert state8226_1233 verified8226_1233 (
    PriceSearch.Saved.insert state8226_1234 verified8226_1234 (
    PriceSearch.Saved.insert state8226_1235 verified8226_1235 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))

theorem verified8226_1287 : state8226_1287.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1287 state8226_1287 (by kernel_check_true)

def state8226_1288 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,3)],[0,1,3,4,5,6,7],159240192⟩

private def saved8226_1288 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1270 verified8226_1270 (
    PriceSearch.Saved.insert state8226_1271 verified8226_1271 (
    PriceSearch.Saved.insert state8226_1272 verified8226_1272 (
    PriceSearch.Saved.insert state8226_1273 verified8226_1273 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_1288 : state8226_1288.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1288 state8226_1288 (by kernel_check_true)

def state8226_1289 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,3)],[0,1,3,4,5,6,7],160591872⟩

private def saved8226_1289 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1252 verified8226_1252 (
    PriceSearch.Saved.insert state8226_1253 verified8226_1253 (
    PriceSearch.Saved.insert state8226_1254 verified8226_1254 (
    PriceSearch.Saved.insert state8226_1255 verified8226_1255 (
    PriceSearch.Saved.insert state8226_1256 verified8226_1256 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1289 : state8226_1289.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1289 state8226_1289 (by kernel_check_true)

def state8226_1290 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,3)],[0,1,3,4,5,6,7],165138432⟩

private def saved8226_1290 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1237 verified8226_1237 (
    PriceSearch.Saved.insert state8226_1238 verified8226_1238 (
    PriceSearch.Saved.insert state8226_1239 verified8226_1239 (
    PriceSearch.Saved.insert state8226_1240 verified8226_1240 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_1290 : state8226_1290.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1290 state8226_1290 (by kernel_check_true)

def state8226_1291 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,3)],[0,1,3,4,5,6,7],159793152⟩

private def saved8226_1291 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1258 verified8226_1258 (
    PriceSearch.Saved.insert state8226_1259 verified8226_1259 (
    PriceSearch.Saved.insert state8226_1260 verified8226_1260 (
    PriceSearch.Saved.insert state8226_1261 verified8226_1261 (
    PriceSearch.Saved.insert state8226_1262 verified8226_1262 (
    PriceSearch.Saved.insert state8226_1263 verified8226_1263 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))

theorem verified8226_1291 : state8226_1291.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1291 state8226_1291 (by kernel_check_true)

def state8226_1292 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,3)],[0,1,3,4,5,6,7],159240192⟩

private def saved8226_1292 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1265 verified8226_1265 (
    PriceSearch.Saved.insert state8226_1266 verified8226_1266 (
    PriceSearch.Saved.insert state8226_1267 verified8226_1267 (
    PriceSearch.Saved.insert state8226_1268 verified8226_1268 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_1292 : state8226_1292.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1292 state8226_1292 (by kernel_check_true)

def state8226_1293 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,3)],[0,1,3,4,5,6,7],154324992⟩

private def saved8226_1293 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1274 verified8226_1274 (
    PriceSearch.Saved.insert state8226_1275 verified8226_1275 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_1293 : state8226_1293.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1293 state8226_1293 (by kernel_check_true)

def state8226_1294 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,3)],[0,1,3,4,5,6,7],160899072⟩

private def saved8226_1294 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1246 verified8226_1246 (
    PriceSearch.Saved.insert state8226_1247 verified8226_1247 (
    PriceSearch.Saved.insert state8226_1248 verified8226_1248 (
    PriceSearch.Saved.insert state8226_1249 verified8226_1249 (
    PriceSearch.Saved.insert state8226_1250 verified8226_1250 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_1294 : state8226_1294.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1294 state8226_1294 (by kernel_check_true)

def state8226_1295 : PriceSearch.SearchPosition := ⟨7,11,[(2,6,10)],[0,1,3,4,5,6,7],116938752⟩

theorem verified8226_1295 : state8226_1295.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1295 (by kernel_check_true)

def state8226_1296 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,9)],[0,1,3,4,5,6,7],117368832⟩

theorem verified8226_1296 : state8226_1296.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1296 (by kernel_check_true)

def state8226_1297 : PriceSearch.SearchPosition := ⟨7,11,[(2,7,10)],[0,1,3,4,5,6,7],113958912⟩

theorem verified8226_1297 : state8226_1297.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1297 (by kernel_check_true)

def state8226_1298 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,2)],[0,1,3,4,5,6,7],117000192⟩

theorem verified8226_1298 : state8226_1298.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1298 (by kernel_check_true)

def state8226_1299 : PriceSearch.SearchPosition := ⟨7,11,[(2,0,10)],[0,1,3,4,5,6,7],114204672⟩

theorem verified8226_1299 : state8226_1299.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1299 (by kernel_check_true)

def state8226_1300 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,4)],[0,1,3,4,5,6,7],117000192⟩

theorem verified8226_1300 : state8226_1300.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1300 (by kernel_check_true)

def state8226_1301 : PriceSearch.SearchPosition := ⟨7,11,[(2,5,10)],[0,1,3,4,5,6,7],113958912⟩

theorem verified8226_1301 : state8226_1301.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1301 (by kernel_check_true)

def state8226_1302 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,5)],[0,1,3,4,5,6,7],114081792⟩

theorem verified8226_1302 : state8226_1302.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1302 (by kernel_check_true)

def state8226_1303 : PriceSearch.SearchPosition := ⟨7,11,[(2,8,10)],[0,1,3,4,5,6,7],114665472⟩

theorem verified8226_1303 : state8226_1303.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1303 (by kernel_check_true)

def state8226_1304 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,9)],[0,1,3,4,5,6,7],121331712⟩

theorem verified8226_1304 : state8226_1304.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1304 (by kernel_check_true)

def state8226_1305 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,0)],[0,1,3,4,5,6,7],117952512⟩

theorem verified8226_1305 : state8226_1305.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1305 (by kernel_check_true)

def state8226_1306 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,9)],[0,1,3,4,5,6,7],122923008⟩

theorem verified8226_1306 : state8226_1306.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1306 (by kernel_check_true)

def state8226_1307 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,9)],[0,1,3,4,5,6,7],118566912⟩

theorem verified8226_1307 : state8226_1307.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1307 (by kernel_check_true)

def state8226_1308 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,4)],[0,1,3,4,5,6,7],117153792⟩

theorem verified8226_1308 : state8226_1308.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1308 (by kernel_check_true)

def state8226_1309 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,8)],[0,1,3,4,5,6,7],117276672⟩

theorem verified8226_1309 : state8226_1309.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1309 (by kernel_check_true)

def state8226_1310 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,2)],[0,1,3,4,5,6,7],114081792⟩

theorem verified8226_1310 : state8226_1310.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1310 (by kernel_check_true)

def state8226_1311 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,4)],[0,1,3,4,5,6,7],115802112⟩

theorem verified8226_1311 : state8226_1311.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1311 (by kernel_check_true)

def state8226_1312 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,2)],[0,1,3,4,5,6,7],115802112⟩

theorem verified8226_1312 : state8226_1312.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1312 (by kernel_check_true)

def state8226_1313 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,4)],[0,1,3,4,5,6,7],114081792⟩

theorem verified8226_1313 : state8226_1313.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1313 (by kernel_check_true)

def state8226_1314 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,5)],[0,1,3,4,5,6,7],114020352⟩

theorem verified8226_1314 : state8226_1314.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1314 (by kernel_check_true)

def state8226_1315 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,4)],[0,1,3,4,5,6,7],116723712⟩

theorem verified8226_1315 : state8226_1315.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1315 (by kernel_check_true)

def state8226_1316 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,2)],[0,1,3,4,5,6,7],116723712⟩

theorem verified8226_1316 : state8226_1316.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1316 (by kernel_check_true)

def state8226_1317 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,9)],[0,1,3,4,5,6,7],118566912⟩

theorem verified8226_1317 : state8226_1317.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1317 (by kernel_check_true)

def state8226_1318 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,8)],[0,1,3,4,5,6,7],114659328⟩

theorem verified8226_1318 : state8226_1318.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1318 (by kernel_check_true)

def state8226_1319 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,5)],[0,1,3,4,5,6,7],112760832⟩

theorem verified8226_1319 : state8226_1319.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1319 (by kernel_check_true)

def state8226_1320 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,2)],[0,1,3,4,5,6,7],117153792⟩

theorem verified8226_1320 : state8226_1320.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1320 (by kernel_check_true)

def state8226_1321 : PriceSearch.SearchPosition := ⟨7,12,[(2,10,11)],[0,1,3,4,5,6,7],113359872⟩

theorem verified8226_1321 : state8226_1321.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1321 (by kernel_check_true)

def state8226_1322 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,8)],[0,1,3,4,5,6,7],112054272⟩

theorem verified8226_1322 : state8226_1322.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1322 (by kernel_check_true)

def state8226_1323 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,2)],[0,1,3,4,5,6,7],114628608⟩

theorem verified8226_1323 : state8226_1323.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1323 (by kernel_check_true)

def state8226_1324 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,7)],[0,1,3,4,5,6,7],112760832⟩

theorem verified8226_1324 : state8226_1324.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1324 (by kernel_check_true)

def state8226_1325 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,8)],[0,1,3,4,5,6,7],117030912⟩

theorem verified8226_1325 : state8226_1325.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1325 (by kernel_check_true)

def state8226_1326 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,7)],[0,1,3,4,5,6,7],114081792⟩

theorem verified8226_1326 : state8226_1326.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1326 (by kernel_check_true)

def state8226_1327 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,4)],[0,1,3,4,5,6,7],114628608⟩

theorem verified8226_1327 : state8226_1327.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1327 (by kernel_check_true)

def state8226_1328 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,7)],[0,1,3,4,5,6,7],114020352⟩

theorem verified8226_1328 : state8226_1328.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1328 (by kernel_check_true)

def state8226_1329 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,5)],[0,1,3,4,5,6,7],109350912⟩

theorem verified8226_1329 : state8226_1329.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1329 (by kernel_check_true)

def state8226_1330 : PriceSearch.SearchPosition := ⟨7,11,[(2,9,10)],[0,1,3,4,5,6,7],109350912⟩

theorem verified8226_1330 : state8226_1330.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1330 (by kernel_check_true)

def state8226_1331 : PriceSearch.SearchPosition := ⟨7,11,[(2,4,10)],[0,1,3,4,5,6,7],109719552⟩

theorem verified8226_1331 : state8226_1331.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1331 (by kernel_check_true)

def state8226_1332 : PriceSearch.SearchPosition := ⟨7,11,[(2,2,10)],[0,1,3,4,5,6,7],109719552⟩

theorem verified8226_1332 : state8226_1332.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1332 (by kernel_check_true)

def state8226_1333 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,7)],[0,1,3,4,5,6,7],109350912⟩

theorem verified8226_1333 : state8226_1333.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1333 (by kernel_check_true)

def state8226_1334 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,8)],[0,1,3,4,5,6,7],111255552⟩

theorem verified8226_1334 : state8226_1334.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1334 (by kernel_check_true)

def state8226_1335 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,8)],[0,1,3,4,5,6,7],106831872⟩

theorem verified8226_1335 : state8226_1335.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1335 (by kernel_check_true)

def state8226_1336 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,8)],[0,1,3,4,5,6,7],106831872⟩

theorem verified8226_1336 : state8226_1336.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1336 (by kernel_check_true)

def state8226_1337 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,4)],[0,1,3,4,5,6,7],110333952⟩

theorem verified8226_1337 : state8226_1337.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1337 (by kernel_check_true)

def state8226_1338 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,5)],[0,1,3,4,5,6,7],108675072⟩

theorem verified8226_1338 : state8226_1338.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1338 (by kernel_check_true)

def state8226_1339 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,8)],[0,1,3,4,5,6,7],111255552⟩

theorem verified8226_1339 : state8226_1339.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1339 (by kernel_check_true)

def state8226_1340 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,5)],[0,1,3,4,5,6,7],103698432⟩

theorem verified8226_1340 : state8226_1340.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1340 (by kernel_check_true)

def state8226_1341 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,0)],[0,1,3,4,5,6,7],112115712⟩

theorem verified8226_1341 : state8226_1341.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1341 (by kernel_check_true)

def state8226_1342 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,9)],[0,1,3,4,5,6,7],111071232⟩

theorem verified8226_1342 : state8226_1342.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1342 (by kernel_check_true)

def state8226_1343 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,9)],[0,1,3,4,5,6,7],111071232⟩

theorem verified8226_1343 : state8226_1343.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1343 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
