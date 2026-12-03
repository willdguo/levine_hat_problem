import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part013
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part013

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def rack0032 : PriceSearch.ProgramReplay.Rack := ⟨111,#[
  0x23600001238940812389407123894061238940512471c09124938041249380312493802124a280a1275fc008281780782817806828178058283580072835800628358005288da00a28b1407628b1407528b1406728b1406528b1405728b1405628d3004828d3003828d3002828da809a290780452907803629078027290b4072290b4063290b40542912c0972912c0962912c095291c204a291c203a291c202a291e007a291e006a291e005a2921c0942921c0932921c092294380042943800329438002294740a8294740872947408629474085294b0009295640702956406029564050296540472965404629654037296540352965402629654025296900742969007329690064296900622969005329690052297e90ab298ac0982999c0792999c0692999c05929a5004929a5003929a5002929b0408029b5e08a29df20a729df20a629df20a529e100a429e100a329e100a229e4c09029f0004329f0004229f0003429f0003229f0002429f000232a0680842a0680832a0680822a22a0a92a6080402a6080302a6080202a6f80a02b4180892cd2c0182e0280172e0280162e0280152e5aa01a2eca00102f1080142f1080132f1080122f720019,
  0x182780201d3900101e1640801e1a00601e1a00501e4e80701efec0401efec0301f5c80901f8d40a0258740272668402926c4202426c4202326dc802a26e2202626e220252705c028271c40212aab80172b7240192b8140162b8140152b8aa0672b8aa0572bb980182bea40872c00c0142c00c0132c02a01a2c2dc0892c3cc0632c3cc0542c4260472c4260372c4800862c4800852c4800692c4800592c4f80682c4f80582c84008a2c8400492c8400392c87c06a2c87c05a2c8b80612c8b80512c9300652c9300562ca200452ca200362ca7a0762ca7a0752cb4c0842cb4c0832cb4c0642cb4c0532cba604a2cba603a2cbc40812cd2c0712ceb20a92ceb20a72cfa20742cfa20732d00b0ab2d0ec0972d0ec0792d0ec0782d16409a2d16407a2d1a00462d1a00352d1dc0432d1dc0342d2180482d2180382d3bc0942d3bc0932d4700a42d4700a32d5240982d6500962d6500952d7040412d7040312d79a0a62d79a0a52d7d60a82d9980912dfec0a13168801231fac0723238a0623238a0523254c082327fe042327fe03232dbc0923324e0a2390a400739f2c00639f2c00539f680083a1840093a1c00013a7240043a7240033a74200a3f56c002,
  0x182780211d3900011e1a00611e1a00511e4e80711e7f40811ef380911efec0411efec0311f8d40a125874027266c002926c4202426c4202326dc802a26e2202626e2202527020028271c40202aab80072b5080082b8140062b8140052b8aa0672b8aa0572bdb40092c00c0042c00c0032c02a00a2c1b00682c1b00582c3cc0632c3cc0542c4260472c4260372c7c80862c7c80852c7c80692c7c80592c8400872c87c06a2c87c05a2c8b80602c8b80502c96c0892ca200452ca200362ca7a0762ca7a0752cb8808a2cb880492cb880392cba604a2cba603a2cbc40802cc3c0642cc3c0532cd2c0702ce1c09a2ce940982ce940842ce940832ceb20a72ced00482ced00382cfa20742cfa20732d00b0ab2d0740942d0740932d0b00972d0b00652d0b00562d16407a2d1fa0a92d2900462d2900352d3080962d3080952d3f80782d4700a42d4700a32d48e0a82d7040402d7040302d7400792d79a0a62d79a0a52d95c0432d95c0342d9980902dfec0a03168800231fac0723238a0623238a05232768092327fe042327fe03232ba00823324e0a2390a401739f2c01639f2c01539f680183a1840193a1c00103a7240143a7240133a74201a3f56c012,
  0x125000101b6440801b7340701b7340601b7340501c6ac0901c7d80401c7d80301c7d80201c8c80a01f19c0181fca00171fca00161fca00152027c01a20d8001420d8001320d800122117c01928da807828da806828da8058293fc076293fc075293fc067293fc065293fc057293fc056298700452987003629870027298ac072298ac063298ac054299600482996003829960028299d809a29a1408729a1408629a1408529aaa04a29aaa03a29aaa02a29ac807a29ac806a29ac805a29d5c09729d5c09629d5c09529e4c09429e4c09329e4c09229f3c07929f3c06929f3c05929f3c04729f3c04629f3c03729f3c03529f3c02629f3c02529f7807429f7807329f7806429f7806229f7805329f7805229ff004929ff003929ff00292a0a40a82a0d10ab2a0fe08a2a6080842a6080832a6080822a6bc0982a6da0a72a6da0a62a6da0a52a6f80a42a6f80a32a6f80a22a7ca0a92a7e80432a7e80422a7e80342a7e80322a7e80242a7e80232b508089328940813289407132894061328940513371c09133938041339380313393802133a280a1365fc008373580073735800637358005378da00a384380043843800338438002384b000941600001,
  0x182780311d3900011e1a00711e1a00511e4e80611e7f40811ef380911efec0411efec0211f8d40a125874036266c003926c4203426c4203226dc803a26e2203726e2203527020038271c40302aab80062b5080082b8140072b8140052b8aa0762b8aa0562bdb40092c00c0042c00c0022c02a00a2c1b00782c1b00582c3cc0722c3cc0542c4260462c4260262c7c80872c7c80852c7c80792c7c80592c8400862c87c07a2c87c05a2c8b80702c8b80502c96c0892ca200452ca200272ca7a0672ca7a0652cb8808a2cb880492cb880292cba604a2cba602a2cbc40802cc3c0742cc3c0522cd2c0602ce1c09a2ce940982ce940842ce940822ceb20a62ced00482ced00282cfa20642cfa20622d00b0ab2d0740942d0740922d0b00962d0b00752d0b00572d16406a2d1fa0a92d2900472d2900252d3080972d3080952d3f80682d4700a42d4700a22d48e0a82d7040402d7040202d7400692d79a0a72d79a0a52d95c0422d95c0242d9980902dfec0a03168800331fac0633238a0733238a05332768093327fe043327fe02332ba00833324e0a3390a401639f2c01739f2c01539f680183a1840193a1c00103a7240143a7240123a74201a3f56c013,
  0x182780401d3900101e1640801e1a00701e1a00601e4e80501efec0301efec0201f5c80901f8d40a0258740452668404926c4204326c4204226dc804a26e2204726e220462705c048271c40412aab80152b7240192b8140172b8140162b8aa0752b8aa0652bb980182bea40852c00c0132c00c0122c02a01a2c2dc0892c3cc0722c3cc0632c4260352c4260252c4800872c4800862c4800792c4800692c4f80782c4f80682c84008a2c8400392c8400292c87c07a2c87c06a2c8b80712c8b80612c9300762c9300672ca200362ca200272ca7a0572ca7a0562cb4c0832cb4c0822cb4c0732cb4c0622cba603a2cba602a2cbc40812cd2c0512ceb20a92ceb20a52cfa20532cfa20522d00b0ab2d0ec0952d0ec0592d0ec0582d16409a2d16405a2d1a00372d1a00262d1dc0322d1dc0232d2180382d2180282d3bc0932d3bc0922d4700a32d4700a22d5240982d6500972d6500962d7040312d7040212d79a0a72d79a0a62d7d60a82d9980912dfec0a13168801431fac0543238a0743238a0643254c084327fe034327fe02432dbc0943324e0a4390a400539f2c00739f2c00639f680083a1840093a1c00013a7240033a7240023a74200a3f56c004,
  0x182780411d3900011e1a00711e1a00611e4e80511e7f40811ef380911efec0311efec0211f8d40a125874045266c004926c4204326c4204226dc804a26e2204726e2204627020048271c40402aab80052b5080082b8140072b8140062b8aa0752b8aa0652bdb40092c00c0032c00c0022c02a00a2c1b00782c1b00682c3cc0722c3cc0632c4260352c4260252c7c80872c7c80862c7c80792c7c80692c8400852c87c07a2c87c06a2c8b80702c8b80602c96c0892ca200362ca200272ca7a0572ca7a0562cb8808a2cb880392cb880292cba603a2cba602a2cbc40802cc3c0732cc3c0622cd2c0502ce1c09a2ce940982ce940832ce940822ceb20a52ced00382ced00282cfa20532cfa20522d00b0ab2d0740932d0740922d0b00952d0b00762d0b00672d16405a2d1fa0a92d2900372d2900262d3080972d3080962d3f80582d4700a32d4700a22d48e0a82d7040302d7040202d7400592d79a0a72d79a0a62d95c0322d95c0232d9980902dfec0a03168800431fac0543238a0743238a06432768094327fe034327fe02432ba00843324e0a4390a401539f2c01739f2c01639f680183a1840193a1c00103a7240133a7240123a74201a3f56c014,
  0x182780301d3900101e1640801e1a00701e1a00501e4e80601efec0401efec0201f5c80901f8d40a0258740362668403926c4203426c4203226dc803a26e2203726e220352705c038271c40312aab80162b7240192b8140172b8140152b8aa0762b8aa0562bb980182bea40862c00c0142c00c0122c02a01a2c2dc0892c3cc0722c3cc0542c4260462c4260262c4800872c4800852c4800792c4800592c4f80782c4f80582c84008a2c8400492c8400292c87c07a2c87c05a2c8b80712c8b80512c9300752c9300572ca200452ca200272ca7a0672ca7a0652cb4c0842cb4c0822cb4c0742cb4c0522cba604a2cba602a2cbc40812cd2c0612ceb20a92ceb20a62cfa20642cfa20622d00b0ab2d0ec0962d0ec0692d0ec0682d16409a2d16406a2d1a00472d1a00252d1dc0422d1dc0242d2180482d2180282d3bc0942d3bc0922d4700a42d4700a22d5240982d6500972d6500952d7040412d7040212d79a0a72d79a0a52d7d60a82d9980912dfec0a13168801331fac0633238a0733238a0533254c083327fe043327fe02332dbc0933324e0a3390a400639f2c00739f2c00539f680083a1840093a1c00013a7240043a7240023a74200a3f56c003]⟩

theorem rack0032_ok : rack0032.valid ledger0032 ranks0032=true := by kernel_check_true

def state0032_0000 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,10)],[0],1546739712⟩

theorem verified0032_0000 : state0032_0000.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0000 (by kernel_check_true)

def state0032_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1585815552⟩

theorem verified0032_0001 : state0032_0001.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0001 (by kernel_check_true)

def state0032_0002 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0],1545019392⟩

theorem verified0032_0002 : state0032_0002.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0002 (by kernel_check_true)

def state0032_0003 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0],1543790592⟩

theorem verified0032_0003 : state0032_0003.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0003 (by kernel_check_true)

def state0032_0004 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0],1544650752⟩

theorem verified0032_0004 : state0032_0004.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0004 (by kernel_check_true)

def state0032_0005 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0],1544650752⟩

theorem verified0032_0005 : state0032_0005.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0005 (by kernel_check_true)

def state0032_0006 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0],1538629632⟩

theorem verified0032_0006 : state0032_0006.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0006 (by kernel_check_true)

def state0032_0007 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1398915072⟩

private def saved0032_0007 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0000 verified0032_0000 (
    PriceSearch.Saved.insert state0032_0001 verified0032_0001 (
    PriceSearch.Saved.insert state0032_0002 verified0032_0002 (
    PriceSearch.Saved.insert state0032_0003 verified0032_0003 (
    PriceSearch.Saved.insert state0032_0004 verified0032_0004 (
    PriceSearch.Saved.insert state0032_0005 verified0032_0005 (
    PriceSearch.Saved.insert state0032_0006 verified0032_0006 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))

theorem verified0032_0007 : state0032_0007.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0007 state0032_0007 (by kernel_check_true)

def state0032_0008 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,10)],[0,7],1336369152⟩

theorem verified0032_0008 : state0032_0008.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0008 (by kernel_check_true)

def state0032_0009 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9)],[0,7],1332498432⟩

theorem verified0032_0009 : state0032_0009.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0009 (by kernel_check_true)

def state0032_0010 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6)],[0,7],1333850112⟩

theorem verified0032_0010 : state0032_0010.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0010 (by kernel_check_true)

def state0032_0011 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,8)],[0,7],1332989952⟩

theorem verified0032_0011 : state0032_0011.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0011 (by kernel_check_true)

def state0032_0012 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7)],[0,7],1332559872⟩

theorem verified0032_0012 : state0032_0012.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0012 (by kernel_check_true)

def state0032_0013 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0,7],1328259072⟩

theorem verified0032_0013 : state0032_0013.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0013 (by kernel_check_true)

def state0032_0014 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,3)],[0,7],1325985792⟩

theorem verified0032_0014 : state0032_0014.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0014 (by kernel_check_true)

def state0032_0015 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,2)],[0,7],1312776192⟩

theorem verified0032_0015 : state0032_0015.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0015 (by kernel_check_true)

def state0032_0016 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,0)],[0,7],1307553792⟩

theorem verified0032_0016 : state0032_0016.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0016 (by kernel_check_true)

def state0032_0017 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,4)],[0,7],1336369152⟩

theorem verified0032_0017 : state0032_0017.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0017 (by kernel_check_true)

def state0032_0018 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,4)],[0,7],1332498432⟩

theorem verified0032_0018 : state0032_0018.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0018 (by kernel_check_true)

def state0032_0019 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,4)],[0,7],1332989952⟩

theorem verified0032_0019 : state0032_0019.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0019 (by kernel_check_true)

def state0032_0020 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(6,1,4)],[0,7],1333850112⟩

theorem verified0032_0020 : state0032_0020.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0020 (by kernel_check_true)

def state0032_0021 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,4)],[0,7],1332559872⟩

theorem verified0032_0021 : state0032_0021.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0021 (by kernel_check_true)

def state0032_0022 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1181724672⟩

private def saved0032_0022 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0007 verified0032_0007 (
    PriceSearch.Saved.insert state0032_0008 verified0032_0008 (
    PriceSearch.Saved.insert state0032_0009 verified0032_0009 (
    PriceSearch.Saved.insert state0032_0010 verified0032_0010 (
    PriceSearch.Saved.insert state0032_0011 verified0032_0011 (
    PriceSearch.Saved.insert state0032_0012 verified0032_0012 (
    PriceSearch.Saved.insert state0032_0013 verified0032_0013 (
    PriceSearch.Saved.insert state0032_0014 verified0032_0014 (
    PriceSearch.Saved.insert state0032_0015 verified0032_0015 (
    PriceSearch.Saved.insert state0032_0016 verified0032_0016 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))))

theorem verified0032_0022 : state0032_0022.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0022 state0032_0022 (by kernel_check_true)

def state0032_0023 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1131528192⟩

theorem verified0032_0023 : state0032_0023.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0023 (by kernel_check_true)

def state0032_0024 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1141051392⟩

private def saved0032_0024 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0017 verified0032_0017 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0024 : state0032_0024.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0024 state0032_0024 (by kernel_check_true)

def state0032_0025 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1137979392⟩

private def saved0032_0025 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0019 verified0032_0019 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0025 : state0032_0025.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0025 state0032_0025 (by kernel_check_true)

def state0032_0026 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1137979392⟩

private def saved0032_0026 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0020 verified0032_0020 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0026 : state0032_0026.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0026 state0032_0026 (by kernel_check_true)

def state0032_0027 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1138470912⟩

private def saved0032_0027 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0018 verified0032_0018 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0027 : state0032_0027.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0027 state0032_0027 (by kernel_check_true)

def state0032_0028 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1137549312⟩

private def saved0032_0028 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0021 verified0032_0021 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0028 : state0032_0028.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0028 state0032_0028 (by kernel_check_true)

def state0032_0029 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1129684992⟩

theorem verified0032_0029 : state0032_0029.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0029 (by kernel_check_true)

def state0032_0030 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1113403392⟩

theorem verified0032_0030 : state0032_0030.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0030 (by kernel_check_true)

def state0032_0031 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1134108672⟩

theorem verified0032_0031 : state0032_0031.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0031 (by kernel_check_true)

def state0032_0032 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,10,4)],[0,6,7],1082437632⟩

theorem verified0032_0032 : state0032_0032.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0032 (by kernel_check_true)

def state0032_0033 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)],[0,6,7],1076416512⟩

theorem verified0032_0033 : state0032_0033.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0033 (by kernel_check_true)

def state0032_0034 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4)],[0,6,7],1100009472⟩

theorem verified0032_0034 : state0032_0034.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0034 (by kernel_check_true)

def state0032_0035 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,3,4)],[0,6,7],1085079552⟩

theorem verified0032_0035 : state0032_0035.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0035 (by kernel_check_true)

def state0032_0036 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,8,4)],[0,6,7],1078013952⟩

theorem verified0032_0036 : state0032_0036.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0036 (by kernel_check_true)

def state0032_0037 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,5,4)],[0,6,7],1075863552⟩

theorem verified0032_0037 : state0032_0037.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0037 (by kernel_check_true)

def state0032_0038 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,3)],[0],1546739712⟩

theorem verified0032_0038 : state0032_0038.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0038 (by kernel_check_true)

def state0032_0039 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4)],[0,7],1368317952⟩

private def saved0032_0039 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0038 verified0032_0038 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0039 : state0032_0039.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0039 state0032_0039 (by kernel_check_true)

def state0032_0040 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4)],[0,6,7],1141051392⟩

private def saved0032_0040 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0039 verified0032_0039 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0040 : state0032_0040.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0040 state0032_0040 (by kernel_check_true)

def state0032_0041 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,11)],[0,6,7],1085571072⟩

theorem verified0032_0041 : state0032_0041.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0041 (by kernel_check_true)

def state0032_0042 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,9)],[0,6,7],1083389952⟩

theorem verified0032_0042 : state0032_0042.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0042 (by kernel_check_true)

def state0032_0043 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,6)],[0,6,7],1082969088⟩

theorem verified0032_0043 : state0032_0043.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0043 (by kernel_check_true)

def state0032_0044 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4)],[0,6,7],1134907392⟩

theorem verified0032_0044 : state0032_0044.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0044 (by kernel_check_true)

def state0032_0045 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4)],[0,6,7],1129684992⟩

theorem verified0032_0045 : state0032_0045.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0045 (by kernel_check_true)

def state0032_0046 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4)],[0,6,7],1134108672⟩

theorem verified0032_0046 : state0032_0046.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0046 (by kernel_check_true)

def state0032_0047 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(6,1,4)],[0,7],1364017152⟩

theorem verified0032_0047 : state0032_0047.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0047 (by kernel_check_true)

def state0032_0048 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0,6,7],1137610752⟩

private def saved0032_0048 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0047 verified0032_0047 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0048 : state0032_0048.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0048 state0032_0048 (by kernel_check_true)

def state0032_0049 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(6,1,4)],[0,7],1366683648⟩

theorem verified0032_0049 : state0032_0049.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0049 (by kernel_check_true)

def state0032_0050 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4)],[0,6,7],1138839552⟩

private def saved0032_0050 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0049 verified0032_0049 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0050 : state0032_0050.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0050 state0032_0050 (by kernel_check_true)

def state0032_0051 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(6,1,4)],[0,7],1365245952⟩

theorem verified0032_0051 : state0032_0051.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0051 (by kernel_check_true)

def state0032_0052 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4)],[0,6,7],1137979392⟩

private def saved0032_0052 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0051 verified0032_0051 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0052 : state0032_0052.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0052 state0032_0052 (by kernel_check_true)

def state0032_0053 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(6,1,4)],[0,7],1365245952⟩

theorem verified0032_0053 : state0032_0053.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0053 (by kernel_check_true)

def state0032_0054 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4)],[0,6,7],1137549312⟩

private def saved0032_0054 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0053 verified0032_0053 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0054 : state0032_0054.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0054 state0032_0054 (by kernel_check_true)

def state0032_0055 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4)],[0,6,7],1131528192⟩

theorem verified0032_0055 : state0032_0055.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0055 (by kernel_check_true)

def state0032_0056 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],921403392⟩

private def saved0032_0056 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0048 verified0032_0048 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0056 : state0032_0056.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0056 state0032_0056 (by kernel_check_true)

def state0032_0057 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],925827072⟩

private def saved0032_0057 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0050 verified0032_0050 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0057 : state0032_0057.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0057 state0032_0057 (by kernel_check_true)

def state0032_0058 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],922509312⟩

private def saved0032_0058 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0054 verified0032_0054 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0058 : state0032_0058.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0058 state0032_0058 (by kernel_check_true)

def state0032_0059 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],927301632⟩

private def saved0032_0059 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0040 verified0032_0040 (
    PriceSearch.Saved.insert state0032_0041 verified0032_0041 (
    PriceSearch.Saved.insert state0032_0042 verified0032_0042 (
    PriceSearch.Saved.insert state0032_0043 verified0032_0043 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))

theorem verified0032_0059 : state0032_0059.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0059 state0032_0059 (by kernel_check_true)

def state0032_0060 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],924106752⟩

private def saved0032_0060 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0052 verified0032_0052 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0060 : state0032_0060.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0060 state0032_0060 (by kernel_check_true)

def state0032_0061 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],917962752⟩

private def saved0032_0061 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0046 verified0032_0046 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0061 : state0032_0061.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0061 state0032_0061 (by kernel_check_true)

def state0032_0062 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],983212032⟩

private def saved0032_0062 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0022 verified0032_0022 (
    PriceSearch.Saved.insert state0032_0023 verified0032_0023 (
    PriceSearch.Saved.insert state0032_0024 verified0032_0024 (
    PriceSearch.Saved.insert state0032_0025 verified0032_0025 (
    PriceSearch.Saved.insert state0032_0026 verified0032_0026 (
    PriceSearch.Saved.insert state0032_0027 verified0032_0027 (
    PriceSearch.Saved.insert state0032_0028 verified0032_0028 (
    PriceSearch.Saved.insert state0032_0029 verified0032_0029 (
    PriceSearch.Saved.insert state0032_0030 verified0032_0030 (
    PriceSearch.Saved.insert state0032_0031 verified0032_0031 (
    PriceSearch.Saved.insert state0032_0032 verified0032_0032 (
    PriceSearch.Saved.insert state0032_0033 verified0032_0033 (
    PriceSearch.Saved.insert state0032_0034 verified0032_0034 (
    PriceSearch.Saved.insert state0032_0035 verified0032_0035 (
    PriceSearch.Saved.insert state0032_0036 verified0032_0036 (
    PriceSearch.Saved.insert state0032_0037 verified0032_0037 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))))))))))

theorem verified0032_0062 : state0032_0062.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0062 state0032_0062 (by kernel_check_true)

def state0032_0063 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],917102592⟩

private def saved0032_0063 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0055 verified0032_0055 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0063 : state0032_0063.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0063 state0032_0063 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0064 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],918331392⟩

private def saved0032_0064 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0045 verified0032_0045 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0064 : state0032_0064.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0064 state0032_0064 (by kernel_check_true)

def state0032_0065 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],921034752⟩

private def saved0032_0065 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0044 verified0032_0044 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0065 : state0032_0065.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0065 state0032_0065 (by kernel_check_true)

def state0032_0066 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,3)],[0,5,6,7],875814912⟩

theorem verified0032_0066 : state0032_0066.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0066 (by kernel_check_true)

def state0032_0067 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],871268352⟩

theorem verified0032_0067 : state0032_0067.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0067 (by kernel_check_true)

def state0032_0068 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],870346752⟩

theorem verified0032_0068 : state0032_0068.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0068 (by kernel_check_true)

def state0032_0069 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],872374272⟩

theorem verified0032_0069 : state0032_0069.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0069 (by kernel_check_true)

def state0032_0070 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],868073472⟩

theorem verified0032_0070 : state0032_0070.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0070 (by kernel_check_true)

def state0032_0071 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],869363712⟩

theorem verified0032_0071 : state0032_0071.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0071 (by kernel_check_true)

def state0032_0072 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],869117952⟩

theorem verified0032_0072 : state0032_0072.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0072 (by kernel_check_true)

def state0032_0073 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],868503552⟩

theorem verified0032_0073 : state0032_0073.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0073 (by kernel_check_true)

def state0032_0074 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],858243072⟩

theorem verified0032_0074 : state0032_0074.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0074 (by kernel_check_true)

def state0032_0075 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,2),(4,10,11)],[0,5,6,7],812163072⟩

theorem verified0032_0075 : state0032_0075.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0075 (by kernel_check_true)

def state0032_0076 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,0)],[0,5,6,7],820211712⟩

theorem verified0032_0076 : state0032_0076.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0076 (by kernel_check_true)

def state0032_0077 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,5)],[0,5,6,7],815081472⟩

theorem verified0032_0077 : state0032_0077.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0077 (by kernel_check_true)

def state0032_0078 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,7)],[0,5,6,7],814958592⟩

theorem verified0032_0078 : state0032_0078.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0078 (by kernel_check_true)

def state0032_0079 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,8)],[0,5,6,7],815296512⟩

theorem verified0032_0079 : state0032_0079.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0079 (by kernel_check_true)

def state0032_0080 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,2)],[0,5,6,7],815757312⟩

theorem verified0032_0080 : state0032_0080.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0080 (by kernel_check_true)

def state0032_0081 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,4)],[0,5,6,7],805804032⟩

theorem verified0032_0081 : state0032_0081.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0081 (by kernel_check_true)

def state0032_0082 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,9)],[0,5,6,7],810934272⟩

theorem verified0032_0082 : state0032_0082.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0082 (by kernel_check_true)

def state0032_0083 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,6,10)],[0,5,6,7],813821952⟩

theorem verified0032_0083 : state0032_0083.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0083 (by kernel_check_true)

def state0032_0084 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,6)],[0,5,6,7],810504192⟩

theorem verified0032_0084 : state0032_0084.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0084 (by kernel_check_true)

def state0032_0085 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,9,10)],[0,5,6,7],813391872⟩

theorem verified0032_0085 : state0032_0085.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0085 (by kernel_check_true)

def state0032_0086 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,2,10)],[0,5,6,7],808568832⟩

theorem verified0032_0086 : state0032_0086.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0086 (by kernel_check_true)

def state0032_0087 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,4,10)],[0,5,6,7],818522112⟩

theorem verified0032_0087 : state0032_0087.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0087 (by kernel_check_true)

def state0032_0088 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,8,10)],[0,5,6,7],809029632⟩

theorem verified0032_0088 : state0032_0088.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0088 (by kernel_check_true)

def state0032_0089 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,5,10)],[0,5,6,7],809244672⟩

theorem verified0032_0089 : state0032_0089.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0089 (by kernel_check_true)

def state0032_0090 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,7,10)],[0,5,6,7],809367552⟩

theorem verified0032_0090 : state0032_0090.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0090 (by kernel_check_true)

def state0032_0091 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],816340992⟩

theorem verified0032_0091 : state0032_0091.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0091 (by kernel_check_true)

def state0032_0092 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,4)],[0,5,6,7],805834752⟩

theorem verified0032_0092 : state0032_0092.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0092 (by kernel_check_true)

def state0032_0093 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],825741312⟩

theorem verified0032_0093 : state0032_0093.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0093 (by kernel_check_true)

def state0032_0094 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,9)],[0,5,6,7],813883392⟩

theorem verified0032_0094 : state0032_0094.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0094 (by kernel_check_true)

def state0032_0095 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,0)],[0,5,6,7],806756352⟩

theorem verified0032_0095 : state0032_0095.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0095 (by kernel_check_true)

def state0032_0096 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,0)],[0,5,6,7],823959552⟩

theorem verified0032_0096 : state0032_0096.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0096 (by kernel_check_true)

def state0032_0097 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,8)],[0,5,6,7],816340992⟩

theorem verified0032_0097 : state0032_0097.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0097 (by kernel_check_true)

def state0032_0098 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,5)],[0,5,6,7],815173632⟩

theorem verified0032_0098 : state0032_0098.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0098 (by kernel_check_true)

def state0032_0099 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,7)],[0,5,6,7],816525312⟩

theorem verified0032_0099 : state0032_0099.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0099 (by kernel_check_true)

def state0032_0100 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,5)],[0,5,6,7],808599552⟩

theorem verified0032_0100 : state0032_0100.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0100 (by kernel_check_true)

def state0032_0101 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,7)],[0,5,6,7],820396032⟩

theorem verified0032_0101 : state0032_0101.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0101 (by kernel_check_true)

def state0032_0102 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,7)],[0,5,6,7],812470272⟩

theorem verified0032_0102 : state0032_0102.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0102 (by kernel_check_true)

def state0032_0103 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,5)],[0,5,6,7],812716032⟩

theorem verified0032_0103 : state0032_0103.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0103 (by kernel_check_true)

def state0032_0104 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,6)],[0,5,6,7],813023232⟩

theorem verified0032_0104 : state0032_0104.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0104 (by kernel_check_true)

def state0032_0105 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],817631232⟩

theorem verified0032_0105 : state0032_0105.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0105 (by kernel_check_true)

def state0032_0106 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,4)],[0,5,6,7],805834752⟩

theorem verified0032_0106 : state0032_0106.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0106 (by kernel_check_true)

def state0032_0107 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,2)],[0,5,6,7],812101632⟩

theorem verified0032_0107 : state0032_0107.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0107 (by kernel_check_true)

def state0032_0108 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,8)],[0,5,6,7],808046592⟩

theorem verified0032_0108 : state0032_0108.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0108 (by kernel_check_true)

def state0032_0109 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,8)],[0,5,6,7],820826112⟩

theorem verified0032_0109 : state0032_0109.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0109 (by kernel_check_true)

def state0032_0110 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,2)],[0,5,6,7],808968192⟩

theorem verified0032_0110 : state0032_0110.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0110 (by kernel_check_true)

def state0032_0111 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],813883392⟩

theorem verified0032_0111 : state0032_0111.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0111 (by kernel_check_true)

def state0032_0112 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,0)],[0,5,6,7],812900352⟩

theorem verified0032_0112 : state0032_0112.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0112 (by kernel_check_true)

def state0032_0113 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,2)],[0,5,6,7],809951232⟩

theorem verified0032_0113 : state0032_0113.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0113 (by kernel_check_true)

def state0032_0114 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,0)],[0,5,6,7],812900352⟩

theorem verified0032_0114 : state0032_0114.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0114 (by kernel_check_true)

def state0032_0115 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,9)],[0,5,6,7],807985152⟩

theorem verified0032_0115 : state0032_0115.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0115 (by kernel_check_true)

def state0032_0116 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],816095232⟩

theorem verified0032_0116 : state0032_0116.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0116 (by kernel_check_true)

def state0032_0117 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,5)],[0,5,6,7],811732992⟩

theorem verified0032_0117 : state0032_0117.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0117 (by kernel_check_true)

def state0032_0118 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,7)],[0,5,6,7],810872832⟩

theorem verified0032_0118 : state0032_0118.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0118 (by kernel_check_true)

def state0032_0119 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,7)],[0,5,6,7],806449152⟩

theorem verified0032_0119 : state0032_0119.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0119 (by kernel_check_true)

def state0032_0120 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,5)],[0,5,6,7],816893952⟩

theorem verified0032_0120 : state0032_0120.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0120 (by kernel_check_true)

def state0032_0121 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,9)],[0,5,6,7],805158912⟩

theorem verified0032_0121 : state0032_0121.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0121 (by kernel_check_true)

def state0032_0122 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,0)],[0,5,6,7],811180032⟩

theorem verified0032_0122 : state0032_0122.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0122 (by kernel_check_true)

def state0032_0123 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,0)],[0,5,6,7],809828352⟩

theorem verified0032_0123 : state0032_0123.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0123 (by kernel_check_true)

def state0032_0124 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,6)],[0,5,6,7],806756352⟩

theorem verified0032_0124 : state0032_0124.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0124 (by kernel_check_true)

def state0032_0125 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,9)],[0,5,6,7],806879232⟩

theorem verified0032_0125 : state0032_0125.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0125 (by kernel_check_true)

def state0032_0126 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,9)],[0,5,6,7],808476672⟩

theorem verified0032_0126 : state0032_0126.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0126 (by kernel_check_true)

def state0032_0127 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,5)],[0,5,6,7],807862272⟩

theorem verified0032_0127 : state0032_0127.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0127 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0128 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,7)],[0,5,6,7],810196992⟩

theorem verified0032_0128 : state0032_0128.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0128 (by kernel_check_true)

def state0032_0129 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],813883392⟩

theorem verified0032_0129 : state0032_0129.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0129 (by kernel_check_true)

def state0032_0130 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,2)],[0,5,6,7],808046592⟩

theorem verified0032_0130 : state0032_0130.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0130 (by kernel_check_true)

def state0032_0131 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4)],[0,6,7],1113833472⟩

theorem verified0032_0131 : state0032_0131.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0131 (by kernel_check_true)

def state0032_0132 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3)],[0,5,6,7],907855872⟩

private def saved0032_0132 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0131 verified0032_0131 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0132 : state0032_0132.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0132 state0032_0132 (by kernel_check_true)

def state0032_0133 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,10),(4,1,11)],[0,5,6,7],851791872⟩

theorem verified0032_0133 : state0032_0133.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0133 (by kernel_check_true)

def state0032_0134 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,2)],[0,5,6,7],856307712⟩

theorem verified0032_0134 : state0032_0134.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0134 (by kernel_check_true)

def state0032_0135 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,9)],[0,5,6,7],845125632⟩

theorem verified0032_0135 : state0032_0135.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0135 (by kernel_check_true)

def state0032_0136 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,5)],[0,5,6,7],848842752⟩

theorem verified0032_0136 : state0032_0136.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0136 (by kernel_check_true)

def state0032_0137 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,7)],[0,5,6,7],847706112⟩

theorem verified0032_0137 : state0032_0137.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0137 (by kernel_check_true)

def state0032_0138 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,10)],[0,5,6,7],841009152⟩

theorem verified0032_0138 : state0032_0138.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0138 (by kernel_check_true)

def state0032_0139 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,0)],[0,5,6,7],846077952⟩

theorem verified0032_0139 : state0032_0139.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0139 (by kernel_check_true)

def state0032_0140 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,8)],[0,5,6,7],851791872⟩

theorem verified0032_0140 : state0032_0140.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0140 (by kernel_check_true)

def state0032_0141 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,3)],[0,5,6,7],897134592⟩

theorem verified0032_0141 : state0032_0141.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0141 (by kernel_check_true)

def state0032_0142 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,3),(4,1,10)],[0,5,6,7],851853312⟩

theorem verified0032_0142 : state0032_0142.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0142 (by kernel_check_true)

def state0032_0143 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,0)],[0,5,6,7],846630912⟩

theorem verified0032_0143 : state0032_0143.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0143 (by kernel_check_true)

def state0032_0144 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,8)],[0,5,6,7],851607552⟩

theorem verified0032_0144 : state0032_0144.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0144 (by kernel_check_true)

def state0032_0145 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3)],[0,5,6,7],902356992⟩

theorem verified0032_0145 : state0032_0145.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0145 (by kernel_check_true)

def state0032_0146 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0,5,6,7],905981952⟩

theorem verified0032_0146 : state0032_0146.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0146 (by kernel_check_true)

def state0032_0147 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,9),(4,1,10)],[0,5,6,7],851607552⟩

theorem verified0032_0147 : state0032_0147.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0147 (by kernel_check_true)

def state0032_0148 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,8)],[0,5,6,7],853942272⟩

theorem verified0032_0148 : state0032_0148.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0148 (by kernel_check_true)

def state0032_0149 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,0)],[0,5,6,7],844173312⟩

theorem verified0032_0149 : state0032_0149.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0149 (by kernel_check_true)

def state0032_0150 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,5)],[0,5,6,7],849764352⟩

theorem verified0032_0150 : state0032_0150.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0150 (by kernel_check_true)

def state0032_0151 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(5,0,4)],[0,4,6,7],902356992⟩

theorem verified0032_0151 : state0032_0151.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0151 (by kernel_check_true)

def state0032_0152 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,5),(5,0,4),(4,1,3)],[0,6,7],1109839872⟩

theorem verified0032_0152 : state0032_0152.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0152 (by kernel_check_true)

def state0032_0153 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(5,0,4)],[0,4,6,7],902909952⟩

private def saved0032_0153 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0152 verified0032_0152 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0153 : state0032_0153.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0153 state0032_0153 (by kernel_check_true)

def state0032_0154 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,5),(5,0,10)],[0,4,6,7],848719872⟩

theorem verified0032_0154 : state0032_0154.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0154 (by kernel_check_true)

def state0032_0155 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,6),(5,0,4),(4,1,3)],[0,6,7],1109839872⟩

theorem verified0032_0155 : state0032_0155.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0155 (by kernel_check_true)

def state0032_0156 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(5,0,4)],[0,4,6,7],903340032⟩

private def saved0032_0156 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0155 verified0032_0155 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0156 : state0032_0156.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0156 state0032_0156 (by kernel_check_true)

def state0032_0157 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,6),(5,0,10)],[0,4,6,7],848934912⟩

theorem verified0032_0157 : state0032_0157.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0157 (by kernel_check_true)

def state0032_0158 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(5,0,4)],[0,4,6,7],898486272⟩

theorem verified0032_0158 : state0032_0158.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0158 (by kernel_check_true)

def state0032_0159 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],752566272⟩

private def saved0032_0159 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0056 verified0032_0056 (
    PriceSearch.Saved.insert state0032_0057 verified0032_0057 (
    PriceSearch.Saved.insert state0032_0058 verified0032_0058 (
    PriceSearch.Saved.insert state0032_0059 verified0032_0059 (
    PriceSearch.Saved.insert state0032_0060 verified0032_0060 (
    PriceSearch.Saved.insert state0032_0061 verified0032_0061 (
    PriceSearch.Saved.insert state0032_0062 verified0032_0062 (
    PriceSearch.Saved.insert state0032_0063 verified0032_0063 (
    PriceSearch.Saved.insert state0032_0064 verified0032_0064 (
    PriceSearch.Saved.insert state0032_0065 verified0032_0065 (
    PriceSearch.Saved.insert state0032_0066 verified0032_0066 (
    PriceSearch.Saved.insert state0032_0067 verified0032_0067 (
    PriceSearch.Saved.insert state0032_0068 verified0032_0068 (
    PriceSearch.Saved.insert state0032_0069 verified0032_0069 (
    PriceSearch.Saved.insert state0032_0070 verified0032_0070 (
    PriceSearch.Saved.insert state0032_0071 verified0032_0071 (
    PriceSearch.Saved.insert state0032_0072 verified0032_0072 (
    PriceSearch.Saved.insert state0032_0073 verified0032_0073 (
    PriceSearch.Saved.insert state0032_0074 verified0032_0074 (
    PriceSearch.Saved.insert state0032_0075 verified0032_0075 (
    PriceSearch.Saved.insert state0032_0076 verified0032_0076 (
    PriceSearch.Saved.insert state0032_0077 verified0032_0077 (
    PriceSearch.Saved.insert state0032_0078 verified0032_0078 (
    PriceSearch.Saved.insert state0032_0079 verified0032_0079 (
    PriceSearch.Saved.insert state0032_0080 verified0032_0080 (
    PriceSearch.Saved.insert state0032_0081 verified0032_0081 (
    PriceSearch.Saved.insert state0032_0082 verified0032_0082 (
    PriceSearch.Saved.insert state0032_0083 verified0032_0083 (
    PriceSearch.Saved.insert state0032_0084 verified0032_0084 (
    PriceSearch.Saved.insert state0032_0085 verified0032_0085 (
    PriceSearch.Saved.insert state0032_0086 verified0032_0086 (
    PriceSearch.Saved.insert state0032_0087 verified0032_0087 (
    PriceSearch.Saved.insert state0032_0088 verified0032_0088 (
    PriceSearch.Saved.insert state0032_0089 verified0032_0089 (
    PriceSearch.Saved.insert state0032_0090 verified0032_0090 (
    PriceSearch.Saved.insert state0032_0091 verified0032_0091 (
    PriceSearch.Saved.insert state0032_0092 verified0032_0092 (
    PriceSearch.Saved.insert state0032_0093 verified0032_0093 (
    PriceSearch.Saved.insert state0032_0094 verified0032_0094 (
    PriceSearch.Saved.insert state0032_0095 verified0032_0095 (
    PriceSearch.Saved.insert state0032_0096 verified0032_0096 (
    PriceSearch.Saved.insert state0032_0097 verified0032_0097 (
    PriceSearch.Saved.insert state0032_0098 verified0032_0098 (
    PriceSearch.Saved.insert state0032_0099 verified0032_0099 (
    PriceSearch.Saved.insert state0032_0100 verified0032_0100 (
    PriceSearch.Saved.insert state0032_0101 verified0032_0101 (
    PriceSearch.Saved.insert state0032_0102 verified0032_0102 (
    PriceSearch.Saved.insert state0032_0103 verified0032_0103 (
    PriceSearch.Saved.insert state0032_0104 verified0032_0104 (
    PriceSearch.Saved.insert state0032_0105 verified0032_0105 (
    PriceSearch.Saved.insert state0032_0106 verified0032_0106 (
    PriceSearch.Saved.insert state0032_0107 verified0032_0107 (
    PriceSearch.Saved.insert state0032_0108 verified0032_0108 (
    PriceSearch.Saved.insert state0032_0109 verified0032_0109 (
    PriceSearch.Saved.insert state0032_0110 verified0032_0110 (
    PriceSearch.Saved.insert state0032_0111 verified0032_0111 (
    PriceSearch.Saved.insert state0032_0112 verified0032_0112 (
    PriceSearch.Saved.insert state0032_0113 verified0032_0113 (
    PriceSearch.Saved.insert state0032_0114 verified0032_0114 (
    PriceSearch.Saved.insert state0032_0115 verified0032_0115 (
    PriceSearch.Saved.insert state0032_0116 verified0032_0116 (
    PriceSearch.Saved.insert state0032_0117 verified0032_0117 (
    PriceSearch.Saved.insert state0032_0118 verified0032_0118 (
    PriceSearch.Saved.insert state0032_0119 verified0032_0119 (
    PriceSearch.Saved.insert state0032_0120 verified0032_0120 (
    PriceSearch.Saved.insert state0032_0121 verified0032_0121 (
    PriceSearch.Saved.insert state0032_0122 verified0032_0122 (
    PriceSearch.Saved.insert state0032_0123 verified0032_0123 (
    PriceSearch.Saved.insert state0032_0124 verified0032_0124 (
    PriceSearch.Saved.insert state0032_0125 verified0032_0125 (
    PriceSearch.Saved.insert state0032_0126 verified0032_0126 (
    PriceSearch.Saved.insert state0032_0127 verified0032_0127 (
    PriceSearch.Saved.insert state0032_0128 verified0032_0128 (
    PriceSearch.Saved.insert state0032_0129 verified0032_0129 (
    PriceSearch.Saved.insert state0032_0130 verified0032_0130 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0032_0159 : state0032_0159.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0159 state0032_0159 (by kernel_check_true)

def state0032_0160 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],687501312⟩

private def saved0032_0160 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0141 verified0032_0141 (
    PriceSearch.Saved.insert state0032_0142 verified0032_0142 (
    PriceSearch.Saved.insert state0032_0143 verified0032_0143 (
    PriceSearch.Saved.insert state0032_0144 verified0032_0144 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))

theorem verified0032_0160 : state0032_0160.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0160 state0032_0160 (by kernel_check_true)

def state0032_0161 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],683200512⟩

private def saved0032_0161 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0153 verified0032_0153 (
    PriceSearch.Saved.insert state0032_0154 verified0032_0154 (
    PriceSearch.Saved.empty ledger0032 ranks0032))

theorem verified0032_0161 : state0032_0161.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0161 state0032_0161 (by kernel_check_true)

def state0032_0162 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],687501312⟩

private def saved0032_0162 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0145 verified0032_0145 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0162 : state0032_0162.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0162 state0032_0162 (by kernel_check_true)

def state0032_0163 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],688054272⟩

private def saved0032_0163 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0146 verified0032_0146 (
    PriceSearch.Saved.insert state0032_0147 verified0032_0147 (
    PriceSearch.Saved.insert state0032_0148 verified0032_0148 (
    PriceSearch.Saved.insert state0032_0149 verified0032_0149 (
    PriceSearch.Saved.insert state0032_0150 verified0032_0150 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))

theorem verified0032_0163 : state0032_0163.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0163 state0032_0163 (by kernel_check_true)

def state0032_0164 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],683200512⟩

private def saved0032_0164 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0156 verified0032_0156 (
    PriceSearch.Saved.insert state0032_0157 verified0032_0157 (
    PriceSearch.Saved.empty ledger0032 ranks0032))

theorem verified0032_0164 : state0032_0164.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0164 state0032_0164 (by kernel_check_true)

def state0032_0165 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],686948352⟩

private def saved0032_0165 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0132 verified0032_0132 (
    PriceSearch.Saved.insert state0032_0133 verified0032_0133 (
    PriceSearch.Saved.insert state0032_0134 verified0032_0134 (
    PriceSearch.Saved.insert state0032_0135 verified0032_0135 (
    PriceSearch.Saved.insert state0032_0136 verified0032_0136 (
    PriceSearch.Saved.insert state0032_0137 verified0032_0137 (
    PriceSearch.Saved.insert state0032_0138 verified0032_0138 (
    PriceSearch.Saved.insert state0032_0139 verified0032_0139 (
    PriceSearch.Saved.insert state0032_0140 verified0032_0140 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))))

theorem verified0032_0165 : state0032_0165.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0165 state0032_0165 (by kernel_check_true)

def state0032_0166 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],678715392⟩

private def saved0032_0166 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0151 verified0032_0151 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0166 : state0032_0166.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0166 state0032_0166 (by kernel_check_true)

def state0032_0167 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,2)],[0,4,5,6,7],645844992⟩

theorem verified0032_0167 : state0032_0167.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0167 (by kernel_check_true)

def state0032_0168 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],659423232⟩

theorem verified0032_0168 : state0032_0168.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0168 (by kernel_check_true)

def state0032_0169 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],676134912⟩

private def saved0032_0169 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0158 verified0032_0158 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0169 : state0032_0169.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0169 state0032_0169 (by kernel_check_true)

def state0032_0170 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],642220032⟩

theorem verified0032_0170 : state0032_0170.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0170 (by kernel_check_true)

def state0032_0171 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],639823872⟩

theorem verified0032_0171 : state0032_0171.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0171 (by kernel_check_true)

def state0032_0172 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],640253952⟩

theorem verified0032_0172 : state0032_0172.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0172 (by kernel_check_true)

def state0032_0173 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],639823872⟩

theorem verified0032_0173 : state0032_0173.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0173 (by kernel_check_true)

def state0032_0174 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],637612032⟩

theorem verified0032_0174 : state0032_0174.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0174 (by kernel_check_true)

def state0032_0175 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],637612032⟩

theorem verified0032_0175 : state0032_0175.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0175 (by kernel_check_true)

def state0032_0176 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],635584512⟩

theorem verified0032_0176 : state0032_0176.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0176 (by kernel_check_true)

def state0032_0177 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,2)],[0,4,5,6,7],630300672⟩

theorem verified0032_0177 : state0032_0177.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0177 (by kernel_check_true)

def state0032_0178 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,0,10)],[0,4,5,6,7],576417792⟩

theorem verified0032_0178 : state0032_0178.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0178 (by kernel_check_true)

def state0032_0179 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,9)],[0,4,5,6,7],574513152⟩

theorem verified0032_0179 : state0032_0179.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0179 (by kernel_check_true)

def state0032_0180 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,5)],[0,4,5,6,7],572669952⟩

theorem verified0032_0180 : state0032_0180.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0180 (by kernel_check_true)

def state0032_0181 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,6)],[0,4,5,6,7],572669952⟩

theorem verified0032_0181 : state0032_0181.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0181 (by kernel_check_true)

def state0032_0182 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,8)],[0,4,5,6,7],571195392⟩

theorem verified0032_0182 : state0032_0182.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0182 (by kernel_check_true)

def state0032_0183 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,3)],[0,4,5,6,7],576970752⟩

theorem verified0032_0183 : state0032_0183.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0183 (by kernel_check_true)

def state0032_0184 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,4)],[0,4,5,6,7],576970752⟩

theorem verified0032_0184 : state0032_0184.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0184 (by kernel_check_true)

def state0032_0185 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,9)],[0,4,5,6,7],565420032⟩

theorem verified0032_0185 : state0032_0185.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0185 (by kernel_check_true)

def state0032_0186 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,7)],[0,4,5,6,7],565174272⟩

theorem verified0032_0186 : state0032_0186.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0186 (by kernel_check_true)

def state0032_0187 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,3)],[0,4,5,6,7],564436992⟩

theorem verified0032_0187 : state0032_0187.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0187 (by kernel_check_true)

def state0032_0188 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,4)],[0,4,5,6,7],564436992⟩

theorem verified0032_0188 : state0032_0188.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0188 (by kernel_check_true)

def state0032_0189 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,3)],[0,4,5,6,7],563177472⟩

theorem verified0032_0189 : state0032_0189.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0189 (by kernel_check_true)

def state0032_0190 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,4)],[0,4,5,6,7],563177472⟩

theorem verified0032_0190 : state0032_0190.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0190 (by kernel_check_true)

def state0032_0191 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1111099392⟩

theorem verified0032_0191 : state0032_0191.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0191 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0192 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3)],[0,5,6,7],907855872⟩

private def saved0032_0192 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0191 verified0032_0191 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0192 : state0032_0192.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0192 state0032_0192 (by kernel_check_true)

def state0032_0193 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,2),(4,1,11)],[0,5,6,7],851791872⟩

theorem verified0032_0193 : state0032_0193.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0193 (by kernel_check_true)

def state0032_0194 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,9)],[0,5,6,7],845125632⟩

theorem verified0032_0194 : state0032_0194.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0194 (by kernel_check_true)

def state0032_0195 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,7)],[0,5,6,7],848136192⟩

theorem verified0032_0195 : state0032_0195.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0195 (by kernel_check_true)

def state0032_0196 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,10)],[0,5,6,7],850532352⟩

theorem verified0032_0196 : state0032_0196.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0196 (by kernel_check_true)

def state0032_0197 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,0)],[0,5,6,7],846077952⟩

theorem verified0032_0197 : state0032_0197.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0197 (by kernel_check_true)

def state0032_0198 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,8)],[0,5,6,7],851791872⟩

theorem verified0032_0198 : state0032_0198.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0198 (by kernel_check_true)

def state0032_0199 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,5)],[0,5,6,7],848842752⟩

theorem verified0032_0199 : state0032_0199.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0199 (by kernel_check_true)

def state0032_0200 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,2)],[0,5,6,7],846784512⟩

theorem verified0032_0200 : state0032_0200.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0200 (by kernel_check_true)

def state0032_0201 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0,4,5,6,7],686948352⟩

private def saved0032_0201 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0192 verified0032_0192 (
    PriceSearch.Saved.insert state0032_0193 verified0032_0193 (
    PriceSearch.Saved.insert state0032_0194 verified0032_0194 (
    PriceSearch.Saved.insert state0032_0195 verified0032_0195 (
    PriceSearch.Saved.insert state0032_0196 verified0032_0196 (
    PriceSearch.Saved.insert state0032_0197 verified0032_0197 (
    PriceSearch.Saved.insert state0032_0198 verified0032_0198 (
    PriceSearch.Saved.insert state0032_0199 verified0032_0199 (
    PriceSearch.Saved.insert state0032_0200 verified0032_0200 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))))

theorem verified0032_0201 : state0032_0201.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0201 state0032_0201 (by kernel_check_true)

def state0032_0202 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,10)],[0,4,5,6,7],662427648⟩

theorem verified0032_0202 : state0032_0202.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0202 (by kernel_check_true)

def state0032_0203 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,1,11)],[0,4,5,6,7],641974272⟩

theorem verified0032_0203 : state0032_0203.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0203 (by kernel_check_true)

def state0032_0204 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,3)],[0,4,5,6,7],644186112⟩

theorem verified0032_0204 : state0032_0204.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0204 (by kernel_check_true)

def state0032_0205 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,9)],[0,4,5,6,7],644001792⟩

theorem verified0032_0205 : state0032_0205.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0205 (by kernel_check_true)

def state0032_0206 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,6)],[0,4,5,6,7],638103552⟩

theorem verified0032_0206 : state0032_0206.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0206 (by kernel_check_true)

def state0032_0207 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,5)],[0,4,5,6,7],638103552⟩

theorem verified0032_0207 : state0032_0207.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0207 (by kernel_check_true)

def state0032_0208 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,8)],[0,4,5,6,7],633372672⟩

theorem verified0032_0208 : state0032_0208.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0208 (by kernel_check_true)

def state0032_0209 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,7)],[0,4,5,6,7],632020992⟩

theorem verified0032_0209 : state0032_0209.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0209 (by kernel_check_true)

def state0032_0210 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,4)],[0,4,5,6,7],644186112⟩

theorem verified0032_0210 : state0032_0210.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0210 (by kernel_check_true)

def state0032_0211 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3)],[0,5,6,7],906657792⟩

theorem verified0032_0211 : state0032_0211.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0211 (by kernel_check_true)

def state0032_0212 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,2),(4,1,10)],[0,5,6,7],851853312⟩

theorem verified0032_0212 : state0032_0212.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0212 (by kernel_check_true)

def state0032_0213 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,0)],[0,5,6,7],846630912⟩

theorem verified0032_0213 : state0032_0213.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0213 (by kernel_check_true)

def state0032_0214 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,8)],[0,5,6,7],851607552⟩

theorem verified0032_0214 : state0032_0214.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0214 (by kernel_check_true)

def state0032_0215 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,7)],[0,5,6,7],847429632⟩

theorem verified0032_0215 : state0032_0215.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0215 (by kernel_check_true)

def state0032_0216 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,9)],[0,5,6,7],843497472⟩

theorem verified0032_0216 : state0032_0216.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0216 (by kernel_check_true)

def state0032_0217 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],687501312⟩

private def saved0032_0217 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0211 verified0032_0211 (
    PriceSearch.Saved.insert state0032_0212 verified0032_0212 (
    PriceSearch.Saved.insert state0032_0213 verified0032_0213 (
    PriceSearch.Saved.insert state0032_0214 verified0032_0214 (
    PriceSearch.Saved.insert state0032_0215 verified0032_0215 (
    PriceSearch.Saved.insert state0032_0216 verified0032_0216 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))

theorem verified0032_0217 : state0032_0217.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0217 state0032_0217 (by kernel_check_true)

def state0032_0218 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,3)],[0,4,5,6,7],664793088⟩

theorem verified0032_0218 : state0032_0218.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0218 (by kernel_check_true)

def state0032_0219 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,1,10)],[0,4,5,6,7],644186112⟩

theorem verified0032_0219 : state0032_0219.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0219 (by kernel_check_true)

def state0032_0220 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,6)],[0,4,5,6,7],640253952⟩

theorem verified0032_0220 : state0032_0220.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0220 (by kernel_check_true)

def state0032_0221 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,9)],[0,4,5,6,7],645070848⟩

theorem verified0032_0221 : state0032_0221.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0221 (by kernel_check_true)

def state0032_0222 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,8)],[0,4,5,6,7],636137472⟩

theorem verified0032_0222 : state0032_0222.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0222 (by kernel_check_true)

def state0032_0223 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,5)],[0,4,5,6,7],639393792⟩

theorem verified0032_0223 : state0032_0223.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0223 (by kernel_check_true)

def state0032_0224 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,4)],[0,4,5,6,7],648603648⟩

theorem verified0032_0224 : state0032_0224.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0224 (by kernel_check_true)

def state0032_0225 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3)],[0,5,6,7],902356992⟩

theorem verified0032_0225 : state0032_0225.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0225 (by kernel_check_true)

def state0032_0226 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],687501312⟩

private def saved0032_0226 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0225 verified0032_0225 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0226 : state0032_0226.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0226 state0032_0226 (by kernel_check_true)

def state0032_0227 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,4)],[0,4,5,6,7],664793088⟩

theorem verified0032_0227 : state0032_0227.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0227 (by kernel_check_true)

def state0032_0228 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,1,10)],[0,4,5,6,7],644186112⟩

theorem verified0032_0228 : state0032_0228.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0228 (by kernel_check_true)

def state0032_0229 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,3)],[0,4,5,6,7],648603648⟩

theorem verified0032_0229 : state0032_0229.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0229 (by kernel_check_true)

def state0032_0230 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,9)],[0,4,5,6,7],645070848⟩

theorem verified0032_0230 : state0032_0230.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0230 (by kernel_check_true)

def state0032_0231 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,5)],[0,4,5,6,7],640253952⟩

theorem verified0032_0231 : state0032_0231.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0231 (by kernel_check_true)

def state0032_0232 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,6)],[0,4,5,6,7],639393792⟩

theorem verified0032_0232 : state0032_0232.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0232 (by kernel_check_true)

def state0032_0233 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,2)],[0,4,5,6,7],659423232⟩

theorem verified0032_0233 : state0032_0233.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0233 (by kernel_check_true)

def state0032_0234 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,1),(2,1,10)],[0,4,5,6,7],609042432⟩

theorem verified0032_0234 : state0032_0234.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0234 (by kernel_check_true)

def state0032_0235 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,3)],[0,4,5,6,7],608980992⟩

theorem verified0032_0235 : state0032_0235.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0235 (by kernel_check_true)

def state0032_0236 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,9)],[0,4,5,6,7],611622912⟩

theorem verified0032_0236 : state0032_0236.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0236 (by kernel_check_true)

def state0032_0237 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,8)],[0,4,5,6,7],599334912⟩

theorem verified0032_0237 : state0032_0237.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0237 (by kernel_check_true)

def state0032_0238 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,5)],[0,4,5,6,7],604803072⟩

theorem verified0032_0238 : state0032_0238.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0238 (by kernel_check_true)

def state0032_0239 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,4),(4,1,3)],[0,6,7],1106829312⟩

theorem verified0032_0239 : state0032_0239.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0239 (by kernel_check_true)

def state0032_0240 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,4)],[0,4,6,7],902971392⟩

private def saved0032_0240 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0239 verified0032_0239 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0240 : state0032_0240.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0240 state0032_0240 (by kernel_check_true)

def state0032_0241 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0,4,5,6,7],682033152⟩

private def saved0032_0241 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0240 verified0032_0240 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0241 : state0032_0241.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0241 state0032_0241 (by kernel_check_true)

def state0032_0242 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0,4,5,6,7],658894848⟩

theorem verified0032_0242 : state0032_0242.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0242 (by kernel_check_true)

def state0032_0243 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0,4,5,6,7],637980672⟩

theorem verified0032_0243 : state0032_0243.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0243 (by kernel_check_true)

def state0032_0244 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,6)],[0,4,5,6,7],634171392⟩

theorem verified0032_0244 : state0032_0244.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0244 (by kernel_check_true)

def state0032_0245 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,3)],[0,4,5,6,7],639086592⟩

theorem verified0032_0245 : state0032_0245.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0245 (by kernel_check_true)

def state0032_0246 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,8)],[0,4,5,6,7],634478592⟩

theorem verified0032_0246 : state0032_0246.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0246 (by kernel_check_true)

def state0032_0247 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,5)],[0,4,5,6,7],634171392⟩

theorem verified0032_0247 : state0032_0247.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0247 (by kernel_check_true)

def state0032_0248 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,7)],[0,4,5,6,7],630054912⟩

theorem verified0032_0248 : state0032_0248.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0248 (by kernel_check_true)

def state0032_0249 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3)],[0,5,6,7],905367552⟩

theorem verified0032_0249 : state0032_0249.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0249 (by kernel_check_true)

def state0032_0250 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,8),(2,1,2),(4,1,10)],[0,5,6,7],849549312⟩

theorem verified0032_0250 : state0032_0250.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0250 (by kernel_check_true)

def state0032_0251 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,8)],[0,5,6,7],848289792⟩

theorem verified0032_0251 : state0032_0251.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0251 (by kernel_check_true)

def state0032_0252 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,5)],[0,5,6,7],848965632⟩

theorem verified0032_0252 : state0032_0252.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0252 (by kernel_check_true)

def state0032_0253 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,0)],[0,5,6,7],840855552⟩

theorem verified0032_0253 : state0032_0253.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0253 (by kernel_check_true)

def state0032_0254 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,2)],[0,4,5,6,7],684736512⟩

private def saved0032_0254 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0249 verified0032_0249 (
    PriceSearch.Saved.insert state0032_0250 verified0032_0250 (
    PriceSearch.Saved.insert state0032_0251 verified0032_0251 (
    PriceSearch.Saved.insert state0032_0252 verified0032_0252 (
    PriceSearch.Saved.insert state0032_0253 verified0032_0253 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))

theorem verified0032_0254 : state0032_0254.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0254 state0032_0254 (by kernel_check_true)

def state0032_0255 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,8)],[0,4,5,6,7],651436032⟩

theorem verified0032_0255 : state0032_0255.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0255 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0256 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,1,10)],[0,4,5,6,7],639393792⟩

theorem verified0032_0256 : state0032_0256.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0256 (by kernel_check_true)

def state0032_0257 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,3)],[0,4,5,6,7],642158592⟩

theorem verified0032_0257 : state0032_0257.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0257 (by kernel_check_true)

def state0032_0258 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,9)],[0,4,5,6,7],646520832⟩

theorem verified0032_0258 : state0032_0258.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0258 (by kernel_check_true)

def state0032_0259 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,5)],[0,4,5,6,7],634294272⟩

theorem verified0032_0259 : state0032_0259.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0259 (by kernel_check_true)

def state0032_0260 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,6)],[0,4,5,6,7],634294272⟩

theorem verified0032_0260 : state0032_0260.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0260 (by kernel_check_true)

def state0032_0261 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,7)],[0,4,5,6,7],629809152⟩

theorem verified0032_0261 : state0032_0261.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0261 (by kernel_check_true)

def state0032_0262 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,2),(5,0,4),(4,1,3)],[0,6,7],1107320832⟩

theorem verified0032_0262 : state0032_0262.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0262 (by kernel_check_true)

def state0032_0263 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(5,0,4)],[0,4,6,7],903340032⟩

private def saved0032_0263 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0262 verified0032_0262 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0263 : state0032_0263.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0263 state0032_0263 (by kernel_check_true)

def state0032_0264 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,5),(2,1,2),(5,0,10)],[0,4,6,7],848719872⟩

theorem verified0032_0264 : state0032_0264.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0264 (by kernel_check_true)

def state0032_0265 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(5,0,9)],[0,4,6,7],845094912⟩

theorem verified0032_0265 : state0032_0265.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0265 (by kernel_check_true)

def state0032_0266 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,2)],[0,4,5,6,7],683200512⟩

private def saved0032_0266 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0263 verified0032_0263 (
    PriceSearch.Saved.insert state0032_0264 verified0032_0264 (
    PriceSearch.Saved.insert state0032_0265 verified0032_0265 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))

theorem verified0032_0266 : state0032_0266.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0266 state0032_0266 (by kernel_check_true)

def state0032_0267 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,5)],[0,4,5,6,7],654102528⟩

theorem verified0032_0267 : state0032_0267.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0267 (by kernel_check_true)

def state0032_0268 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,1,10)],[0,4,5,6,7],638103552⟩

theorem verified0032_0268 : state0032_0268.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0268 (by kernel_check_true)

def state0032_0269 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,9)],[0,4,5,6,7],640192512⟩

theorem verified0032_0269 : state0032_0269.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0269 (by kernel_check_true)

def state0032_0270 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,6)],[0,4,5,6,7],636690432⟩

theorem verified0032_0270 : state0032_0270.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0270 (by kernel_check_true)

def state0032_0271 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,3)],[0,4,5,6,7],639393792⟩

theorem verified0032_0271 : state0032_0271.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0271 (by kernel_check_true)

def state0032_0272 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,8)],[0,4,5,6,7],628273152⟩

theorem verified0032_0272 : state0032_0272.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0272 (by kernel_check_true)

def state0032_0273 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,7)],[0,4,5,6,7],626429952⟩

theorem verified0032_0273 : state0032_0273.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0273 (by kernel_check_true)

def state0032_0274 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,2),(5,0,4),(4,1,3)],[0,6,7],1106890752⟩

theorem verified0032_0274 : state0032_0274.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0274 (by kernel_check_true)

def state0032_0275 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(5,0,4)],[0,4,6,7],903340032⟩

private def saved0032_0275 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0274 verified0032_0274 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0275 : state0032_0275.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0275 state0032_0275 (by kernel_check_true)

def state0032_0276 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,2)],[0,4,5,6,7],683200512⟩

private def saved0032_0276 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0275 verified0032_0275 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0276 : state0032_0276.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0276 state0032_0276 (by kernel_check_true)

def state0032_0277 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,6)],[0,4,5,6,7],654102528⟩

theorem verified0032_0277 : state0032_0277.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0277 (by kernel_check_true)

def state0032_0278 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,1,10)],[0,4,5,6,7],638103552⟩

theorem verified0032_0278 : state0032_0278.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0278 (by kernel_check_true)

def state0032_0279 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,3)],[0,4,5,6,7],640253952⟩

theorem verified0032_0279 : state0032_0279.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0279 (by kernel_check_true)

def state0032_0280 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,9)],[0,4,5,6,7],640192512⟩

theorem verified0032_0280 : state0032_0280.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0280 (by kernel_check_true)

def state0032_0281 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,5)],[0,4,5,6,7],636690432⟩

theorem verified0032_0281 : state0032_0281.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0281 (by kernel_check_true)

def state0032_0282 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,8)],[0,4,5,6,7],628273152⟩

theorem verified0032_0282 : state0032_0282.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0282 (by kernel_check_true)

def state0032_0283 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,7)],[0,4,5,6,7],626429952⟩

theorem verified0032_0283 : state0032_0283.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0283 (by kernel_check_true)

def state0032_0284 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(5,0,4)],[0,4,6,7],898486272⟩

theorem verified0032_0284 : state0032_0284.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0284 (by kernel_check_true)

def state0032_0285 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,2)],[0,4,5,6,7],676134912⟩

private def saved0032_0285 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0284 verified0032_0284 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0285 : state0032_0285.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0285 state0032_0285 (by kernel_check_true)

def state0032_0286 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,7)],[0,4,5,6,7],640217088⟩

theorem verified0032_0286 : state0032_0286.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0286 (by kernel_check_true)

def state0032_0287 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,7),(2,1,10)],[0,4,5,6,7],632020992⟩

theorem verified0032_0287 : state0032_0287.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0287 (by kernel_check_true)

def state0032_0288 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,9)],[0,4,5,6,7],635240448⟩

theorem verified0032_0288 : state0032_0288.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0288 (by kernel_check_true)

def state0032_0289 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,6)],[0,4,5,6,7],626429952⟩

theorem verified0032_0289 : state0032_0289.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0289 (by kernel_check_true)

def state0032_0290 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,5)],[0,4,5,6,7],626429952⟩

theorem verified0032_0290 : state0032_0290.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0290 (by kernel_check_true)

def state0032_0291 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,3)],[0,4,5,6,7],633556992⟩

theorem verified0032_0291 : state0032_0291.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0291 (by kernel_check_true)

def state0032_0292 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,2)],[0,4,5,6,7],645844992⟩

theorem verified0032_0292 : state0032_0292.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0292 (by kernel_check_true)

def state0032_0293 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,2)],[0,4,5,6,7],630300672⟩

theorem verified0032_0293 : state0032_0293.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0293 (by kernel_check_true)

def state0032_0294 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],514547712⟩

private def saved0032_0294 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0159 verified0032_0159 (
    PriceSearch.Saved.insert state0032_0160 verified0032_0160 (
    PriceSearch.Saved.insert state0032_0161 verified0032_0161 (
    PriceSearch.Saved.insert state0032_0162 verified0032_0162 (
    PriceSearch.Saved.insert state0032_0163 verified0032_0163 (
    PriceSearch.Saved.insert state0032_0164 verified0032_0164 (
    PriceSearch.Saved.insert state0032_0165 verified0032_0165 (
    PriceSearch.Saved.insert state0032_0166 verified0032_0166 (
    PriceSearch.Saved.insert state0032_0167 verified0032_0167 (
    PriceSearch.Saved.insert state0032_0168 verified0032_0168 (
    PriceSearch.Saved.insert state0032_0169 verified0032_0169 (
    PriceSearch.Saved.insert state0032_0170 verified0032_0170 (
    PriceSearch.Saved.insert state0032_0171 verified0032_0171 (
    PriceSearch.Saved.insert state0032_0172 verified0032_0172 (
    PriceSearch.Saved.insert state0032_0173 verified0032_0173 (
    PriceSearch.Saved.insert state0032_0174 verified0032_0174 (
    PriceSearch.Saved.insert state0032_0175 verified0032_0175 (
    PriceSearch.Saved.insert state0032_0176 verified0032_0176 (
    PriceSearch.Saved.insert state0032_0177 verified0032_0177 (
    PriceSearch.Saved.insert state0032_0178 verified0032_0178 (
    PriceSearch.Saved.insert state0032_0179 verified0032_0179 (
    PriceSearch.Saved.insert state0032_0180 verified0032_0180 (
    PriceSearch.Saved.insert state0032_0181 verified0032_0181 (
    PriceSearch.Saved.insert state0032_0182 verified0032_0182 (
    PriceSearch.Saved.insert state0032_0183 verified0032_0183 (
    PriceSearch.Saved.insert state0032_0184 verified0032_0184 (
    PriceSearch.Saved.insert state0032_0185 verified0032_0185 (
    PriceSearch.Saved.insert state0032_0186 verified0032_0186 (
    PriceSearch.Saved.insert state0032_0187 verified0032_0187 (
    PriceSearch.Saved.insert state0032_0188 verified0032_0188 (
    PriceSearch.Saved.insert state0032_0189 verified0032_0189 (
    PriceSearch.Saved.insert state0032_0190 verified0032_0190 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))))))))))))))))))))))))))

theorem verified0032_0294 : state0032_0294.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0294 state0032_0294 (by kernel_check_true)

def state0032_0295 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],403709952⟩

theorem verified0032_0295 : state0032_0295.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0295 (by kernel_check_true)

def state0032_0296 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],464105472⟩

private def saved0032_0296 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0226 verified0032_0226 (
    PriceSearch.Saved.insert state0032_0227 verified0032_0227 (
    PriceSearch.Saved.insert state0032_0228 verified0032_0228 (
    PriceSearch.Saved.insert state0032_0229 verified0032_0229 (
    PriceSearch.Saved.insert state0032_0230 verified0032_0230 (
    PriceSearch.Saved.insert state0032_0231 verified0032_0231 (
    PriceSearch.Saved.insert state0032_0232 verified0032_0232 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))

theorem verified0032_0296 : state0032_0296.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0296 state0032_0296 (by kernel_check_true)

def state0032_0297 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],451878912⟩

private def saved0032_0297 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0233 verified0032_0233 (
    PriceSearch.Saved.insert state0032_0234 verified0032_0234 (
    PriceSearch.Saved.insert state0032_0235 verified0032_0235 (
    PriceSearch.Saved.insert state0032_0236 verified0032_0236 (
    PriceSearch.Saved.insert state0032_0237 verified0032_0237 (
    PriceSearch.Saved.insert state0032_0238 verified0032_0238 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))

theorem verified0032_0297 : state0032_0297.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0297 state0032_0297 (by kernel_check_true)

def state0032_0298 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],464105472⟩

private def saved0032_0298 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0217 verified0032_0217 (
    PriceSearch.Saved.insert state0032_0218 verified0032_0218 (
    PriceSearch.Saved.insert state0032_0219 verified0032_0219 (
    PriceSearch.Saved.insert state0032_0220 verified0032_0220 (
    PriceSearch.Saved.insert state0032_0221 verified0032_0221 (
    PriceSearch.Saved.insert state0032_0222 verified0032_0222 (
    PriceSearch.Saved.insert state0032_0223 verified0032_0223 (
    PriceSearch.Saved.insert state0032_0224 verified0032_0224 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0298 : state0032_0298.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0298 state0032_0298 (by kernel_check_true)

def state0032_0299 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],451878912⟩

private def saved0032_0299 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0285 verified0032_0285 (
    PriceSearch.Saved.insert state0032_0286 verified0032_0286 (
    PriceSearch.Saved.insert state0032_0287 verified0032_0287 (
    PriceSearch.Saved.insert state0032_0288 verified0032_0288 (
    PriceSearch.Saved.insert state0032_0289 verified0032_0289 (
    PriceSearch.Saved.insert state0032_0290 verified0032_0290 (
    PriceSearch.Saved.insert state0032_0291 verified0032_0291 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))

theorem verified0032_0299 : state0032_0299.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0299 state0032_0299 (by kernel_check_true)

def state0032_0300 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],398548992⟩

theorem verified0032_0300 : state0032_0300.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0300 (by kernel_check_true)

def state0032_0301 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],402358272⟩

theorem verified0032_0301 : state0032_0301.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0301 (by kernel_check_true)

def state0032_0302 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],402604032⟩

theorem verified0032_0302 : state0032_0302.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0302 (by kernel_check_true)

def state0032_0303 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],402358272⟩

theorem verified0032_0303 : state0032_0303.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0303 (by kernel_check_true)

def state0032_0304 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],459927552⟩

private def saved0032_0304 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0266 verified0032_0266 (
    PriceSearch.Saved.insert state0032_0267 verified0032_0267 (
    PriceSearch.Saved.insert state0032_0268 verified0032_0268 (
    PriceSearch.Saved.insert state0032_0269 verified0032_0269 (
    PriceSearch.Saved.insert state0032_0270 verified0032_0270 (
    PriceSearch.Saved.insert state0032_0271 verified0032_0271 (
    PriceSearch.Saved.insert state0032_0272 verified0032_0272 (
    PriceSearch.Saved.insert state0032_0273 verified0032_0273 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0304 : state0032_0304.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0304 state0032_0304 (by kernel_check_true)

def state0032_0305 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],400023552⟩

theorem verified0032_0305 : state0032_0305.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0305 (by kernel_check_true)

def state0032_0306 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],400023552⟩

theorem verified0032_0306 : state0032_0306.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0306 (by kernel_check_true)

def state0032_0307 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],464166912⟩

private def saved0032_0307 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0201 verified0032_0201 (
    PriceSearch.Saved.insert state0032_0202 verified0032_0202 (
    PriceSearch.Saved.insert state0032_0203 verified0032_0203 (
    PriceSearch.Saved.insert state0032_0204 verified0032_0204 (
    PriceSearch.Saved.insert state0032_0205 verified0032_0205 (
    PriceSearch.Saved.insert state0032_0206 verified0032_0206 (
    PriceSearch.Saved.insert state0032_0207 verified0032_0207 (
    PriceSearch.Saved.insert state0032_0208 verified0032_0208 (
    PriceSearch.Saved.insert state0032_0209 verified0032_0209 (
    PriceSearch.Saved.insert state0032_0210 verified0032_0210 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))))

theorem verified0032_0307 : state0032_0307.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0307 state0032_0307 (by kernel_check_true)

def state0032_0308 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],459927552⟩

private def saved0032_0308 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0276 verified0032_0276 (
    PriceSearch.Saved.insert state0032_0277 verified0032_0277 (
    PriceSearch.Saved.insert state0032_0278 verified0032_0278 (
    PriceSearch.Saved.insert state0032_0279 verified0032_0279 (
    PriceSearch.Saved.insert state0032_0280 verified0032_0280 (
    PriceSearch.Saved.insert state0032_0281 verified0032_0281 (
    PriceSearch.Saved.insert state0032_0282 verified0032_0282 (
    PriceSearch.Saved.insert state0032_0283 verified0032_0283 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0308 : state0032_0308.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0308 state0032_0308 (by kernel_check_true)

def state0032_0309 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],460480512⟩

private def saved0032_0309 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0254 verified0032_0254 (
    PriceSearch.Saved.insert state0032_0255 verified0032_0255 (
    PriceSearch.Saved.insert state0032_0256 verified0032_0256 (
    PriceSearch.Saved.insert state0032_0257 verified0032_0257 (
    PriceSearch.Saved.insert state0032_0258 verified0032_0258 (
    PriceSearch.Saved.insert state0032_0259 verified0032_0259 (
    PriceSearch.Saved.insert state0032_0260 verified0032_0260 (
    PriceSearch.Saved.insert state0032_0261 verified0032_0261 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0309 : state0032_0309.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0309 state0032_0309 (by kernel_check_true)

def state0032_0310 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],460726272⟩

private def saved0032_0310 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0241 verified0032_0241 (
    PriceSearch.Saved.insert state0032_0242 verified0032_0242 (
    PriceSearch.Saved.insert state0032_0243 verified0032_0243 (
    PriceSearch.Saved.insert state0032_0244 verified0032_0244 (
    PriceSearch.Saved.insert state0032_0245 verified0032_0245 (
    PriceSearch.Saved.insert state0032_0246 verified0032_0246 (
    PriceSearch.Saved.insert state0032_0247 verified0032_0247 (
    PriceSearch.Saved.insert state0032_0248 verified0032_0248 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0310 : state0032_0310.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0310 state0032_0310 (by kernel_check_true)

def state0032_0311 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],388718592⟩

private def saved0032_0311 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0293 verified0032_0293 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0311 : state0032_0311.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0311 state0032_0311 (by kernel_check_true)

def state0032_0312 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],407764992⟩

private def saved0032_0312 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0292 verified0032_0292 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0312 : state0032_0312.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0312 state0032_0312 (by kernel_check_true)

def state0032_0313 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,1,10)],[0,2,4,5,6,7],338337792⟩

theorem verified0032_0313 : state0032_0313.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0313 (by kernel_check_true)

def state0032_0314 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,5)],[0,2,4,5,6,7],334098432⟩

theorem verified0032_0314 : state0032_0314.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0314 (by kernel_check_true)

def state0032_0315 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,9)],[0,2,4,5,6,7],335757312⟩

theorem verified0032_0315 : state0032_0315.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0315 (by kernel_check_true)

def state0032_0316 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,8)],[0,2,4,5,6,7],333791232⟩

theorem verified0032_0316 : state0032_0316.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0316 (by kernel_check_true)

def state0032_0317 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,6)],[0,2,4,5,6,7],334098432⟩

theorem verified0032_0317 : state0032_0317.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0317 (by kernel_check_true)

def state0032_0318 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,3)],[0,2,4,5,6,7],338276352⟩

theorem verified0032_0318 : state0032_0318.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0318 (by kernel_check_true)

def state0032_0319 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,4)],[0,2,4,5,6,7],338276352⟩

theorem verified0032_0319 : state0032_0319.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0319 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0320 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,7)],[0,2,4,5,6,7],326049792⟩

theorem verified0032_0320 : state0032_0320.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0320 (by kernel_check_true)

def state0032_0321 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],351916032⟩

theorem verified0032_0321 : state0032_0321.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0321 (by kernel_check_true)

def state0032_0322 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,8)],[0,2,4,5,6,7],350994432⟩

theorem verified0032_0322 : state0032_0322.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0322 (by kernel_check_true)

def state0032_0323 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],351854592⟩

theorem verified0032_0323 : state0032_0323.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0323 (by kernel_check_true)

def state0032_0324 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],347369472⟩

theorem verified0032_0324 : state0032_0324.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0324 (by kernel_check_true)

def state0032_0325 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,5)],[0,2,4,5,6,7],347369472⟩

theorem verified0032_0325 : state0032_0325.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0325 (by kernel_check_true)

def state0032_0326 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,8)],[0,2,4,5,6,7],352223232⟩

theorem verified0032_0326 : state0032_0326.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0326 (by kernel_check_true)

def state0032_0327 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,5)],[0,2,4,5,6,7],352960512⟩

theorem verified0032_0327 : state0032_0327.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0327 (by kernel_check_true)

def state0032_0328 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,6)],[0,2,4,5,6,7],352960512⟩

theorem verified0032_0328 : state0032_0328.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0328 (by kernel_check_true)

def state0032_0329 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,3)],[0,2,4,5,6,7],351301632⟩

theorem verified0032_0329 : state0032_0329.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0329 (by kernel_check_true)

def state0032_0330 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,4)],[0,2,4,5,6,7],351301632⟩

theorem verified0032_0330 : state0032_0330.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0330 (by kernel_check_true)

def state0032_0331 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],350072832⟩

theorem verified0032_0331 : state0032_0331.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0331 (by kernel_check_true)

def state0032_0332 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],350072832⟩

theorem verified0032_0332 : state0032_0332.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0332 (by kernel_check_true)

def state0032_0333 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,7,10)],[0,2,4,5,6,7],350441472⟩

theorem verified0032_0333 : state0032_0333.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0333 (by kernel_check_true)

def state0032_0334 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],348844032⟩

theorem verified0032_0334 : state0032_0334.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0334 (by kernel_check_true)

def state0032_0335 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],348659712⟩

theorem verified0032_0335 : state0032_0335.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0335 (by kernel_check_true)

def state0032_0336 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],341655552⟩

theorem verified0032_0336 : state0032_0336.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0336 (by kernel_check_true)

def state0032_0337 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],351424512⟩

theorem verified0032_0337 : state0032_0337.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0337 (by kernel_check_true)

def state0032_0338 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],351424512⟩

theorem verified0032_0338 : state0032_0338.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0338 (by kernel_check_true)

def state0032_0339 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],346816512⟩

theorem verified0032_0339 : state0032_0339.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0339 (by kernel_check_true)

def state0032_0340 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],349519872⟩

theorem verified0032_0340 : state0032_0340.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0340 (by kernel_check_true)

def state0032_0341 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],349519872⟩

theorem verified0032_0341 : state0032_0341.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0341 (by kernel_check_true)

def state0032_0342 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],351916032⟩

theorem verified0032_0342 : state0032_0342.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0342 (by kernel_check_true)

def state0032_0343 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,3)],[0,2,4,5,6,7],347369472⟩

theorem verified0032_0343 : state0032_0343.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0343 (by kernel_check_true)

def state0032_0344 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],347369472⟩

theorem verified0032_0344 : state0032_0344.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0344 (by kernel_check_true)

def state0032_0345 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,10,11)],[0,2,4,5,6,7],348997632⟩

theorem verified0032_0345 : state0032_0345.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0345 (by kernel_check_true)

def state0032_0346 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,1)],[0,2,4,5,6,7],359657472⟩

theorem verified0032_0346 : state0032_0346.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0346 (by kernel_check_true)

def state0032_0347 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,7)],[0,2,4,5,6,7],347553792⟩

theorem verified0032_0347 : state0032_0347.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0347 (by kernel_check_true)

def state0032_0348 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,9)],[0,2,4,5,6,7],349151232⟩

theorem verified0032_0348 : state0032_0348.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0348 (by kernel_check_true)

def state0032_0349 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,3,10)],[0,2,4,5,6,7],346693632⟩

theorem verified0032_0349 : state0032_0349.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0349 (by kernel_check_true)

def state0032_0350 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,4,10)],[0,2,4,5,6,7],346693632⟩

theorem verified0032_0350 : state0032_0350.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0350 (by kernel_check_true)

def state0032_0351 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,5)],[0,2,4,5,6,7],346816512⟩

theorem verified0032_0351 : state0032_0351.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0351 (by kernel_check_true)

def state0032_0352 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,6)],[0,2,4,5,6,7],346816512⟩

theorem verified0032_0352 : state0032_0352.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0352 (by kernel_check_true)

def state0032_0353 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,5,10)],[0,2,4,5,6,7],345034752⟩

theorem verified0032_0353 : state0032_0353.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0353 (by kernel_check_true)

def state0032_0354 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,6,10)],[0,2,4,5,6,7],345034752⟩

theorem verified0032_0354 : state0032_0354.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0354 (by kernel_check_true)

def state0032_0355 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,8,10)],[0,2,4,5,6,7],345772032⟩

theorem verified0032_0355 : state0032_0355.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0355 (by kernel_check_true)

def state0032_0356 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],349212672⟩

theorem verified0032_0356 : state0032_0356.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0356 (by kernel_check_true)

def state0032_0357 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,5)],[0,2,4,5,6,7],350072832⟩

theorem verified0032_0357 : state0032_0357.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0357 (by kernel_check_true)

def state0032_0358 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],350072832⟩

theorem verified0032_0358 : state0032_0358.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0358 (by kernel_check_true)

def state0032_0359 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,3)],[0,2,4,5,6,7],346755072⟩

theorem verified0032_0359 : state0032_0359.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0359 (by kernel_check_true)

def state0032_0360 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],346755072⟩

theorem verified0032_0360 : state0032_0360.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0360 (by kernel_check_true)

def state0032_0361 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,5)],[0,2,4,5,6,7],346570752⟩

theorem verified0032_0361 : state0032_0361.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0361 (by kernel_check_true)

def state0032_0362 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],345772032⟩

theorem verified0032_0362 : state0032_0362.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0362 (by kernel_check_true)

def state0032_0363 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],345772032⟩

theorem verified0032_0363 : state0032_0363.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0363 (by kernel_check_true)

def state0032_0364 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,8)],[0,2,4,5,6,7],342331392⟩

theorem verified0032_0364 : state0032_0364.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0364 (by kernel_check_true)

def state0032_0365 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,8)],[0,2,4,5,6,7],342331392⟩

theorem verified0032_0365 : state0032_0365.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0365 (by kernel_check_true)

def state0032_0366 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],343805952⟩

theorem verified0032_0366 : state0032_0366.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0366 (by kernel_check_true)

def state0032_0367 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],343805952⟩

theorem verified0032_0367 : state0032_0367.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0367 (by kernel_check_true)

def state0032_0368 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,5)],[0,2,4,5,6,7],343805952⟩

theorem verified0032_0368 : state0032_0368.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0368 (by kernel_check_true)

def state0032_0369 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,6)],[0,2,4,5,6,7],343805952⟩

theorem verified0032_0369 : state0032_0369.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0369 (by kernel_check_true)

def state0032_0370 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],342024192⟩

theorem verified0032_0370 : state0032_0370.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0370 (by kernel_check_true)

def state0032_0371 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],343252992⟩

theorem verified0032_0371 : state0032_0371.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0371 (by kernel_check_true)

def state0032_0372 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],340672512⟩

theorem verified0032_0372 : state0032_0372.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0372 (by kernel_check_true)

def state0032_0373 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,8)],[0,2,4,5,6,7],349212672⟩

theorem verified0032_0373 : state0032_0373.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0373 (by kernel_check_true)

def state0032_0374 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(5,0,4)],[0,2,4,6,7],628027392⟩

theorem verified0032_0374 : state0032_0374.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0374 (by kernel_check_true)

def state0032_0375 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,2),(5,0,10)],[0,2,4,6,7],590825472⟩

theorem verified0032_0375 : state0032_0375.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0375 (by kernel_check_true)

def state0032_0376 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0,2,4,5,6,7],414892032⟩

private def saved0032_0376 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0374 verified0032_0374 (
    PriceSearch.Saved.insert state0032_0375 verified0032_0375 (
    PriceSearch.Saved.empty ledger0032 ranks0032))

theorem verified0032_0376 : state0032_0376.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0376 state0032_0376 (by kernel_check_true)

def state0032_0377 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,0,10)],[0,2,4,5,6,7],386844672⟩

theorem verified0032_0377 : state0032_0377.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0377 (by kernel_check_true)

def state0032_0378 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,4)],[0,2,4,5,6,7],391544832⟩

theorem verified0032_0378 : state0032_0378.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0378 (by kernel_check_true)

def state0032_0379 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,3)],[0,2,4,5,6,7],391544832⟩

theorem verified0032_0379 : state0032_0379.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0379 (by kernel_check_true)

def state0032_0380 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,8)],[0,2,4,5,6,7],385646592⟩

theorem verified0032_0380 : state0032_0380.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0380 (by kernel_check_true)

def state0032_0381 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,5)],[0,2,4,5,6,7],383864832⟩

theorem verified0032_0381 : state0032_0381.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0381 (by kernel_check_true)

def state0032_0382 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,6)],[0,2,4,5,6,7],383864832⟩

theorem verified0032_0382 : state0032_0382.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0382 (by kernel_check_true)

def state0032_0383 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,9)],[0,2,4,5,6,7],373297152⟩

theorem verified0032_0383 : state0032_0383.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0383 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0384 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,2)],[0,2,4,5,6,7],398057472⟩

theorem verified0032_0384 : state0032_0384.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0384 (by kernel_check_true)

def state0032_0385 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,10)],[0,2,4,5,6,7],377106432⟩

theorem verified0032_0385 : state0032_0385.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0385 (by kernel_check_true)

def state0032_0386 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,3)],[0,2,4,5,6,7],381837312⟩

theorem verified0032_0386 : state0032_0386.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0386 (by kernel_check_true)

def state0032_0387 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,4)],[0,2,4,5,6,7],381837312⟩

theorem verified0032_0387 : state0032_0387.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0387 (by kernel_check_true)

def state0032_0388 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,5)],[0,2,4,5,6,7],374095872⟩

theorem verified0032_0388 : state0032_0388.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0388 (by kernel_check_true)

def state0032_0389 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,6)],[0,2,4,5,6,7],374095872⟩

theorem verified0032_0389 : state0032_0389.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0389 (by kernel_check_true)

def state0032_0390 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,8)],[0,2,4,5,6,7],376061952⟩

theorem verified0032_0390 : state0032_0390.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0390 (by kernel_check_true)

def state0032_0391 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,9)],[0,2,4,5,6,7],370655232⟩

theorem verified0032_0391 : state0032_0391.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0391 (by kernel_check_true)

def state0032_0392 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,2)],[0,4,5,6,7],663232512⟩

theorem verified0032_0392 : state0032_0392.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0392 (by kernel_check_true)

def state0032_0393 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],422879232⟩

private def saved0032_0393 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0392 verified0032_0392 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0393 : state0032_0393.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0393 state0032_0393 (by kernel_check_true)

def state0032_0394 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],409018368⟩

theorem verified0032_0394 : state0032_0394.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0394 (by kernel_check_true)

def state0032_0395 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,10)],[0,2,4,5,6,7],392804352⟩

theorem verified0032_0395 : state0032_0395.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0395 (by kernel_check_true)

def state0032_0396 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,3)],[0,2,4,5,6,7],386654208⟩

theorem verified0032_0396 : state0032_0396.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0396 (by kernel_check_true)

def state0032_0397 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,8)],[0,2,4,5,6,7],389025792⟩

theorem verified0032_0397 : state0032_0397.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0397 (by kernel_check_true)

def state0032_0398 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,6)],[0,2,4,5,6,7],387735552⟩

theorem verified0032_0398 : state0032_0398.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0398 (by kernel_check_true)

def state0032_0399 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,5)],[0,2,4,5,6,7],389640192⟩

theorem verified0032_0399 : state0032_0399.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0399 (by kernel_check_true)

def state0032_0400 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,9)],[0,2,4,5,6,7],388349952⟩

theorem verified0032_0400 : state0032_0400.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0400 (by kernel_check_true)

def state0032_0401 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,7)],[0,2,4,5,6,7],380731392⟩

theorem verified0032_0401 : state0032_0401.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0401 (by kernel_check_true)

def state0032_0402 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,2)],[0,4,5,6,7],663232512⟩

theorem verified0032_0402 : state0032_0402.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0402 (by kernel_check_true)

def state0032_0403 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],422879232⟩

private def saved0032_0403 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0402 verified0032_0402 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0403 : state0032_0403.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0403 state0032_0403 (by kernel_check_true)

def state0032_0404 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0,2,4,5,6,7],392804352⟩

theorem verified0032_0404 : state0032_0404.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0404 (by kernel_check_true)

def state0032_0405 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],409018368⟩

theorem verified0032_0405 : state0032_0405.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0405 (by kernel_check_true)

def state0032_0406 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,4)],[0,2,4,5,6,7],386654208⟩

theorem verified0032_0406 : state0032_0406.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0406 (by kernel_check_true)

def state0032_0407 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,8)],[0,2,4,5,6,7],389025792⟩

theorem verified0032_0407 : state0032_0407.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0407 (by kernel_check_true)

def state0032_0408 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,5)],[0,2,4,5,6,7],387735552⟩

theorem verified0032_0408 : state0032_0408.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0408 (by kernel_check_true)

def state0032_0409 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,6)],[0,2,4,5,6,7],389640192⟩

theorem verified0032_0409 : state0032_0409.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0409 (by kernel_check_true)

def state0032_0410 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,9)],[0,2,4,5,6,7],388349952⟩

theorem verified0032_0410 : state0032_0410.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0410 (by kernel_check_true)

def state0032_0411 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],380731392⟩

theorem verified0032_0411 : state0032_0411.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0411 (by kernel_check_true)

def state0032_0412 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(5,0,4)],[0,2,4,6,7],628242432⟩

theorem verified0032_0412 : state0032_0412.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0412 (by kernel_check_true)

def state0032_0413 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,10),(1,0,2),(5,0,11)],[0,2,4,6,7],587661312⟩

theorem verified0032_0413 : state0032_0413.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0413 (by kernel_check_true)

def state0032_0414 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(5,0,10)],[0,2,4,6,7],581486592⟩

theorem verified0032_0414 : state0032_0414.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0414 (by kernel_check_true)

def state0032_0415 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,2)],[0,2,4,5,6,7],412127232⟩

private def saved0032_0415 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0412 verified0032_0412 (
    PriceSearch.Saved.insert state0032_0413 verified0032_0413 (
    PriceSearch.Saved.insert state0032_0414 verified0032_0414 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))

theorem verified0032_0415 : state0032_0415.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0415 state0032_0415 (by kernel_check_true)

def state0032_0416 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,10),(1,0,11)],[0,2,4,5,6,7],381868032⟩

theorem verified0032_0416 : state0032_0416.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0416 (by kernel_check_true)

def state0032_0417 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,10)],[0,2,4,5,6,7],372559872⟩

theorem verified0032_0417 : state0032_0417.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0417 (by kernel_check_true)

def state0032_0418 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,3)],[0,2,4,5,6,7],386783232⟩

theorem verified0032_0418 : state0032_0418.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0418 (by kernel_check_true)

def state0032_0419 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,4)],[0,2,4,5,6,7],386783232⟩

theorem verified0032_0419 : state0032_0419.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0419 (by kernel_check_true)

def state0032_0420 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,5)],[0,2,4,5,6,7],378365952⟩

theorem verified0032_0420 : state0032_0420.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0420 (by kernel_check_true)

def state0032_0421 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,6)],[0,2,4,5,6,7],378365952⟩

theorem verified0032_0421 : state0032_0421.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0421 (by kernel_check_true)

def state0032_0422 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,9)],[0,2,4,5,6,7],377628672⟩

theorem verified0032_0422 : state0032_0422.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0422 (by kernel_check_true)

def state0032_0423 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,8)],[0,2,4,5,6,7],378918912⟩

theorem verified0032_0423 : state0032_0423.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0423 (by kernel_check_true)

def state0032_0424 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,7)],[0,2,4,5,6,7],370102272⟩

theorem verified0032_0424 : state0032_0424.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0424 (by kernel_check_true)

def state0032_0425 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,2)],[0,4,5,6,7],649101312⟩

theorem verified0032_0425 : state0032_0425.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0425 (by kernel_check_true)

def state0032_0426 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],410468352⟩

private def saved0032_0426 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0425 verified0032_0425 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0426 : state0032_0426.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0426 state0032_0426 (by kernel_check_true)

def state0032_0427 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,0,10)],[0,2,4,5,6,7],379717632⟩

theorem verified0032_0427 : state0032_0427.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0427 (by kernel_check_true)

def state0032_0428 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,3)],[0,2,4,5,6,7],384970752⟩

theorem verified0032_0428 : state0032_0428.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0428 (by kernel_check_true)

def state0032_0429 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,4)],[0,2,4,5,6,7],383066112⟩

theorem verified0032_0429 : state0032_0429.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0429 (by kernel_check_true)

def state0032_0430 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,8)],[0,2,4,5,6,7],375754752⟩

theorem verified0032_0430 : state0032_0430.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0430 (by kernel_check_true)

def state0032_0431 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,9)],[0,2,4,5,6,7],376000512⟩

theorem verified0032_0431 : state0032_0431.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0431 (by kernel_check_true)

def state0032_0432 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,5)],[0,2,4,5,6,7],366907392⟩

theorem verified0032_0432 : state0032_0432.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0432 (by kernel_check_true)

def state0032_0433 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,6)],[0,2,4,5,6,7],376430592⟩

theorem verified0032_0433 : state0032_0433.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0433 (by kernel_check_true)

def state0032_0434 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,2)],[0,4,5,6,7],649101312⟩

theorem verified0032_0434 : state0032_0434.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0434 (by kernel_check_true)

def state0032_0435 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,2)],[0,2,4,5,6,7],410468352⟩

private def saved0032_0435 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0434 verified0032_0434 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0435 : state0032_0435.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0435 state0032_0435 (by kernel_check_true)

def state0032_0436 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,0,10)],[0,2,4,5,6,7],379717632⟩

theorem verified0032_0436 : state0032_0436.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0436 (by kernel_check_true)

def state0032_0437 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,3)],[0,2,4,5,6,7],383066112⟩

theorem verified0032_0437 : state0032_0437.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0437 (by kernel_check_true)

def state0032_0438 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,4)],[0,2,4,5,6,7],384970752⟩

theorem verified0032_0438 : state0032_0438.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0438 (by kernel_check_true)

def state0032_0439 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,9)],[0,2,4,5,6,7],376000512⟩

theorem verified0032_0439 : state0032_0439.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0439 (by kernel_check_true)

def state0032_0440 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,8)],[0,2,4,5,6,7],375754752⟩

theorem verified0032_0440 : state0032_0440.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0440 (by kernel_check_true)

def state0032_0441 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,5)],[0,2,4,5,6,7],376430592⟩

theorem verified0032_0441 : state0032_0441.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0441 (by kernel_check_true)

def state0032_0442 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,6)],[0,2,4,5,6,7],366907392⟩

theorem verified0032_0442 : state0032_0442.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0442 (by kernel_check_true)

def state0032_0443 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,2)],[0,4,5,6,7],646397952⟩

theorem verified0032_0443 : state0032_0443.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0443 (by kernel_check_true)

def state0032_0444 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,2)],[0,2,4,5,6,7],407273472⟩

private def saved0032_0444 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0443 verified0032_0443 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0444 : state0032_0444.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0444 state0032_0444 (by kernel_check_true)

def state0032_0445 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,0,10)],[0,2,4,5,6,7],379072512⟩

theorem verified0032_0445 : state0032_0445.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0445 (by kernel_check_true)

def state0032_0446 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,3)],[0,2,4,5,6,7],383680512⟩

theorem verified0032_0446 : state0032_0446.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0446 (by kernel_check_true)

def state0032_0447 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,4)],[0,2,4,5,6,7],383680512⟩

theorem verified0032_0447 : state0032_0447.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0447 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
