import Levine.BookPairClassNumbers.Part074
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part074
import Levine.BookPairProgress.SiblingCandidates
import Levine.BookPairSiblingKeyMachine
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.Orbit8227
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def family32Prefix : List Projected.Edge := [(1,0,8),(6,1,9)]
private def family32Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family32Prefix 3 10 2
def family32 : Sibling.Group := ⟨family32Prefix,2,3,10,family32Caps⟩
theorem family32Valid : family32.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family32Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,9)],[],10740615432,4194304⟩
theorem family32Shape0Valid : family32Shape0.valid family32 10=true := by kernel_check_true
def family32Shape0Rows : List Nat := [782084,787208,788489,791056,838418,910612,935445,960278,985111,1032472,1057305,1058842,1127456,1130276,1132838,1134119,1135400,1137962,1140544,1141826,1145926,1149769,1151050,1152336,1154899,1164128,1165410,1168228,1170791,1172072,1173353,1174634,1188994,1191812,1194374,1195655,1196937,1198218,1199504,1200786,1203604,1204885,1208728,1210010,1211296,1212578,1215396,1217958,1221801,1223083]
theorem family32Shape0Accepted : family32Shape0Rows.all (fun z=>family32Shape0.accept family32 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family33Prefix : List Projected.Edge := [(1,0,7),(6,1,8)]
private def family33Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family33Prefix 2 10 3
def family33 : Sibling.Group := ⟨family33Prefix,3,2,10,family33Caps⟩
theorem family33Valid : family33.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family33Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,8)],[],11814355207,4194304⟩
theorem family33Shape0Valid : family33Shape0.valid family33 10=true := by kernel_check_true
def family33Shape0Rows : List Nat := [3643923,3654932,3665941,3676950,3698712,3709721,3720730,3735345,3766836,3777845,3788854,3799863,3810872,3821881,3832890,3845441,3898950,3909959,3920968,3955793,3987283,3998292,4009302,4020311,4031320,4042329,4053338,4065889,4108388,4130407,4141416,4224372,4246390,4257400,4293249,4336516,4359302,4406161,4437651,4448660,4459669,4470678,4492696,4503706,4516257,4564644,4586662,4597671,4608680,4630699]
theorem family33Shape0Accepted : family33Shape0Rows.all (fun z=>family33Shape0.accept family33 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family34Prefix : List Projected.Edge := [(1,0,8),(6,1,10)]
private def family34Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family34Prefix 2 11 3
def family34 : Sibling.Group := ⟨family34Prefix,3,2,11,family34Caps⟩
theorem family34Valid : family34.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family34Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,10)],[],11814359304,4194304⟩
theorem family34Shape0Valid : family34Shape0.valid family34 10=true := by kernel_check_true
def family34Shape0Rows : List Nat := [3657492,3679510,3701272,3712281,3737905,3769396,3780405,3791414,3802423,3813432,3824441,3835450,3836987,3848001,3901510,3912519,3923528,3958353,3989843,4000852,4011862,4022871,4033880,4044889,4055898,4057435,4068449,4110948,4132967,4143976,4226932,4259960,4408721,4440211,4451220,4462229,4495256,4506266,4507803,4518817,4567204,4600231,4611240,4633259,4634801,4644276,4648887,4650424,4653498,4655036]
theorem family34Shape0Accepted : family34Shape0Rows.all (fun z=>family34Shape0.accept family34 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family35Prefix : List Projected.Edge := [(1,0,10),(6,1,9),(7,0,6)]
private def family35Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family35Prefix 2 11 3
def family35 : Sibling.Group := ⟨family35Prefix,3,2,11,family35Caps⟩
theorem family35Valid : family35.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family35Shape0 : Sibling.KeyShape := ⟨[(1,0,10),(7,0,6),(6,1,9)],[],24195806802186,8589934592⟩
theorem family35Shape0Valid : family35Shape0.valid family35 10=true := by kernel_check_true
def family35Shape0Rows : List Nat := [6860802,7476998,7728648,7857161,8001802,8079883,8129042,8132883,8136213,8139543,8143642,8144155,8166962,8204866,8210755,8212805,8219721,8221514,8222027,8244818,8282722,8288867,8292197,8297577,8299370,8299883,8302193,8326002,8332147,8335477,8340857,8342650,8343163,8365954,8372355,8376197,8379527,8381833,8384138,8384651,8406674,8418711,8447906,8454307,8457637,8464297,8472498,8475827,8476597,8477881]
theorem family35Shape0Accepted : family35Shape0Rows.all (fun z=>family35Shape0.accept family35 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family36Prefix : List Projected.Edge := [(1,0,10),(3,0,3)]
private def family36Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family36Prefix 2 11 7
def family36 : Sibling.Group := ⟨family36Prefix,7,2,11,family36Caps⟩
theorem family36Valid : family36.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family36Shape0 : Sibling.KeyShape := ⟨[(1,0,10)],[(3,0,3)],11827413258,2048⟩
theorem family36Shape0Valid : family36Shape0.valid family36 10=true := by kernel_check_true
def family36Shape0Rows : List Nat := [1910546,1912599,1913368,1914138,1914395,1915171,1915941,1917737,1918507,1918769,1921593,1922369,1922882,1923395,1923909,1924679,1925192,1925705,1926218,1926475,1926737,1929561,1930354,1930611,1930869,1933176,1933435,1933955,1934981,1936777,1937547,1938579,1939092,1939605,1940375,1941665,1942434,1942947,1943204,1943717,1944999,1945768,1946281,1946795,1947057,1947314,1947572,1947831,1948088]
theorem family36Shape0Accepted : family36Shape0Rows.all (fun z=>family36Shape0.accept family36 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family37Prefix : List Projected.Edge := [(1,0,10),(3,0,4)]
private def family37Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family37Prefix 2 11 7
def family37 : Sibling.Group := ⟨family37Prefix,7,2,11,family37Caps⟩
theorem family37Valid : family37.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family37Shape0 : Sibling.KeyShape := ⟨[(1,0,10)],[(3,0,4)],11831607562,2048⟩
theorem family37Shape0Valid : family37Shape0.valid family37 10=true := by kernel_check_true
def family37Shape0Rows : List Nat := [2152210,2154263,2155032,2155802,2156059,2156835,2157605,2159401,2160171,2160433,2163257,2164033,2164546,2165059,2165573,2166343,2166856,2167369,2167882,2168139,2168401,2171225,2172018,2172275,2172533,2174840,2175099,2175619,2176645,2178441,2179211,2180243,2180756,2181269,2182039,2183329,2184098,2184611,2184868,2185381,2186663,2187432,2187945,2188459,2188721,2188978,2189236,2189495,2189752]
theorem family37Shape0Accepted : family37Shape0Rows.all (fun z=>family37Shape0.accept family37 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family38Prefix : List Projected.Edge := [(1,0,6),(6,1,7)]
private def family38Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family38Prefix 2 10 3
def family38 : Sibling.Group := ⟨family38Prefix,3,2,10,family38Caps⟩
theorem family38Valid : family38.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family38Shape0 : Sibling.KeyShape := ⟨[(1,0,6),(6,1,7)],[],11814353158,4194304⟩
theorem family38Shape0Valid : family38Shape0.valid family38 10=true := by kernel_check_true
def family38Shape0Rows : List Nat := [1522178,3626258,3653396,3675414,3697432,3708185,3719194,3733809,3748146,3765300,3776309,3787318,3798327,3809336,3820345,3831354,3843905,3858242,3897414,3908423,3919432,3954257,3968594,3985747,3996756,4007766,4018775,4029784,4040793,4051802,4064353,4078690,4106852,4128871,4139880,4190834,4255864,4291713,4306050,4404881,4418962,4436115,4469142,4491160,4502170,4596135,4607144,4629163]
theorem family38Shape0Accepted : family38Shape0Rows.all (fun z=>family38Shape0.accept family38 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family39Prefix : List Projected.Edge := [(1,0,5),(6,1,8)]
private def family39Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family39Prefix 2 10 3
def family39 : Sibling.Group := ⟨family39Prefix,3,2,10,family39Caps⟩
theorem family39Valid : family39.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family39Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,8)],[],11814355205,4194304⟩
theorem family39Shape0Valid : family39Shape0.valid family39 10=true := by kernel_check_true
def family39Shape0Rows : List Nat := [3643667,3654676,3665685,3676694,3698456,3709465,3720474,3735089,3766580,3777589,3788598,3799607,3810616,3821625,3832634,3845185,3898694,3909703,3920712,3955537,3987027,3998036,4009046,4020055,4031064,4042073,4053082,4065633,4108132,4130151,4141160,4224116,4246134,4257144,4336260,4405905,4437395,4448404,4459413,4470422,4492440,4503450,4516001,4564388,4586406,4597415,4608424,4630443]
theorem family39Shape0Accepted : family39Shape0Rows.all (fun z=>family39Shape0.accept family39 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family40Prefix : List Projected.Edge := [(1,0,2),(6,1,10)]
private def family40Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family40Prefix 2 11 3
def family40 : Sibling.Group := ⟨family40Prefix,3,2,11,family40Caps⟩
theorem family40Valid : family40.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family40Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,10)],[],11814359298,4194304⟩
theorem family40Shape0Valid : family40Shape0.valid family40 10=true := by kernel_check_true
def family40Shape0Rows : List Nat := [3656468,3678486,3700248,3711257,3736881,3779381,3790390,3801399,3812408,3823417,3834426,3835963,3846977,3900486,3911495,3922504,3957329,3988819,4010838,4021847,4032856,4043865,4054874,4056411,4067425,4109924,4131943,4142952,4247926,4258936,4407697,4439187,4461205,4472214,4494232,4505242,4506779,4517793,4588198,4599207,4610216,4632235,4633777,4646326,4647863,4649400,4652474,4654012]
theorem family40Shape0Accepted : family40Shape0Rows.all (fun z=>family40Shape0.accept family40 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family41Prefix : List Projected.Edge := [(1,0,4),(5,0,5),(6,1,7)]
private def family41Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family41Prefix 2 10 3
def family41 : Sibling.Group := ⟨family41Prefix,3,2,10,family41Caps⟩
theorem family41Valid : family41.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family41Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,5)],28636792488196,2048⟩
theorem family41Shape0Valid : family41Shape0.valid family41 10=true := by kernel_check_true
def family41Shape0Rows : List Nat := [9514516,9514778,9515058,9515329,9515586,9515843,9516102,9516361,9516618,9516881,9517138,9517395,9517910,9518169,9518426,9518690,9518947,9519209,9519466,9519729,9520500,9520757,9521014,9521272,9521529,9521786,9522307,9522564,9522821,9523078,9523337,9523594,9524115,9524372,9524630,9524888,9525146,9525409,9525666,9525923,9526180,9526437,9526694,9526951,9527208,9527465,9527723]
theorem family41Shape0Accepted : family41Shape0Rows.all (fun z=>family41Shape0.accept family41 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family41Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,5),(6,1,7)],30989285327108,2048⟩
theorem family41Shape1Valid : family41Shape1.valid family41 10=true := by kernel_check_true
def family41Shape1Rows : List Nat := [12143618]
theorem family41Shape1Accepted : family41Shape1Rows.all (fun z=>family41Shape1.accept family41 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family42Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,10)]
private def family42Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family42Prefix 2 11 3
def family42 : Sibling.Group := ⟨family42Prefix,3,2,11,family42Caps⟩
theorem family42Valid : family42.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family42Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,10),(5,0,8)],28662574874884,2048⟩
theorem family42Shape0Valid : family42Shape0.valid family42 10=true := by kernel_check_true
def family42Shape0Rows : List Nat := [10866436,10866708,10866970,10867250,10867521,10867778,10868035,10868294,10868553,10868810,10869073,10869330,10869587,10869844,10870102,10870361,10870618,10870882,10871139,10871401,10871658,10871921,10872178,10872435,10872692,10872949,10873206,10873464,10873721,10873978,10874499,10875013,10875529,10875786,10876307,10877080,10877338,10877601,10877858,10878115,10878629,10879143,10879400,10879657,10879915]
theorem family42Shape0Accepted : family42Shape0Rows.all (fun z=>family42Shape0.accept family42 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family42Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,8),(6,1,10)],31015067713796,2048⟩
theorem family42Shape1Valid : family42Shape1.valid family42 10=true := by kernel_check_true
def family42Shape1Rows : List Nat := [12309271,12310341,12311141]
theorem family42Shape1Accepted : family42Shape1Rows.all (fun z=>family42Shape1.accept family42 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family43Prefix : List Projected.Edge := [(1,0,3),(6,1,7)]
private def family43Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family43Prefix 3 10 2
def family43 : Sibling.Group := ⟨family43Prefix,2,3,10,family43Caps⟩
theorem family43Valid : family43.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family43Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,7)],[],10740611331,4194304⟩
theorem family43Shape0Valid : family43Shape0.valid family43 10=true := by kernel_check_true
def family43Shape0Rows : List Nat := [787465,790032,837394,909588,934421,959254,984087,1031448,1056281,1057818,1126432,1127715,1130533,1134376,1135657,1136938,1139520,1140802,1144902,1146183,1147464,1148745,1150026,1151312,1163104,1164386,1167204,1172329,1173610,1174896,1176178,1178996,1181558,1182840,1184121,1185402,1186688,1187970,1193350,1194631,1195913,1197194,1201043,1210272,1215653,1220777,1222059]
theorem family43Shape0Accepted : family43Shape0Rows.all (fun z=>family43Shape0.accept family43 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family44Prefix : List Projected.Edge := [(1,0,7),(6,1,2)]
private def family44Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family44Prefix 2 10 3
def family44 : Sibling.Group := ⟨family44Prefix,3,2,10,family44Caps⟩
theorem family44Valid : family44.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family44Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,2)],[],11814342919,4194304⟩
theorem family44Shape0Valid : family44Shape0.valid family44 10=true := by kernel_check_true
def family44Shape0Rows : List Nat := [3647508,3669526,3691544,3702297,3727921,3759412,3770421,3781430,3792439,3803448,3814457,3825466,3838017,3891526,3902535,3913544,3948369,3979859,3990868,4001878,4012887,4023896,4034905,4045914,4058465,4100964,4122983,4133992,4216948,4238966,4249976,4285825,4329092,4351878,4398993,4430227,4441236,4452245,4463254,4485272,4496282,4508833,4557220,4579238,4590247,4601256,4623275]
theorem family44Shape0Accepted : family44Shape0Rows.all (fun z=>family44Shape0.accept family44 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family45Prefix : List Projected.Edge := [(1,7,4),(6,1,7)]
private def family45Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family45Prefix 2 10 7
def family45 : Sibling.Group := ⟨family45Prefix,7,2,10,family45Caps⟩
theorem family45Valid : family45.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family45Shape0 : Sibling.KeyShape := ⟨[(1,7,4),(6,1,7)],[],16109320564,4194304⟩
theorem family45Shape0Valid : family45Shape0.valid family45 10=true := by kernel_check_true
def family45Shape0Rows : List Nat := [5893633,5960452,5997062,6103570,6105875,6115095,6116121,6118426,6121507,6122276,6124581,6130727,6131752,6134825,6137642,6138673,6139442,6140469,6145335,6146104,6147385,6148410,6149185,6150722,6153795,6160966,6164295,6169417,6173002,6187121,6189170,6191731,6193012,6206329,6230162,6231187,6231700,6236054,6239383,6241690,6243745,6245538,6248099,6249380,6260647,6265001,6267307]
theorem family45Shape0Accepted : family45Shape0Rows.all (fun z=>family45Shape0.accept family45 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family46Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,3)]
private def family46Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family46Prefix 2 10 3
def family46 : Sibling.Group := ⟨family46Prefix,3,2,10,family46Caps⟩
theorem family46Valid : family46.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family46Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,3),(5,0,8)],28662545514756,2048⟩
theorem family46Shape0Valid : family46Shape0.valid family46 10=true := by kernel_check_true
def family46Shape0Rows : List Nat := [10771476,10771738,10772018,10772289,10772546,10772803,10773062,10773321,10773578,10773841,10774098,10774355,10774612,10774870,10775129,10775386,10775650,10775907,10776169,10776426,10776689,10776946,10777203,10777460,10777717,10777974,10778232,10778489,10778746,10779267,10779781,10780297,10780554,10781075,10781848,10782106,10782369,10782626,10782883,10783397,10783911,10784168,10784425,10784683]
theorem family46Shape0Accepted : family46Shape0Rows.all (fun z=>family46Shape0.accept family46 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family46Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,8),(6,1,3)],30954938171652,2048⟩
theorem family46Shape1Valid : family46Shape1.valid family46 10=true := by kernel_check_true
def family46Shape1Rows : List Nat := [11941911,11942981,11943781]
theorem family46Shape1Accepted : family46Shape1Rows.all (fun z=>family46Shape1.accept family46 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family47Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,4)]
private def family47Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family47Prefix 2 10 3
def family47 : Sibling.Group := ⟨family47Prefix,3,2,10,family47Caps⟩
theorem family47Valid : family47.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family47Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,4),(5,0,8)],28662549709060,2048⟩
theorem family47Shape0Valid : family47Shape0.valid family47 10=true := by kernel_check_true
def family47Shape0Rows : List Nat := [10785044,10785306,10785586,10785857,10786114,10786371,10786630,10786889,10787146,10787409,10787666,10787923,10788180,10788438,10788697,10788954,10789218,10789475,10789737,10789994,10790257,10790514,10790771,10791028,10791285,10791542,10791800,10792057,10792314,10792835,10793349,10793865,10794122,10794643,10795416,10795674,10795937,10796194,10796451,10796965,10797479,10797736,10797993,10798251]
theorem family47Shape0Accepted : family47Shape0Rows.all (fun z=>family47Shape0.accept family47 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family47Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,8),(6,1,4)],30963528106244,2048⟩
theorem family47Shape1Valid : family47Shape1.valid family47 10=true := by kernel_check_true
def family47Shape1Rows : List Nat := [11994391,11995461,11996261]
theorem family47Shape1Accepted : family47Shape1Rows.all (fun z=>family47Shape1.accept family47 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8227
