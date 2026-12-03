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

private def family80Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,8)]
private def family80Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family80Prefix 2 10 3
def family80 : Sibling.Group := ⟨family80Prefix,3,2,10,family80Caps⟩
theorem family80Valid : family80.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family80Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,8),(5,0,8)],28662566486276,2048⟩
theorem family80Shape0Valid : family80Shape0.valid family80 10=true := by kernel_check_true
def family80Shape0Rows : List Nat := [10839572,10839834,10840114,10840385,10840642,10840899,10841158,10841417,10841674,10841937,10842194,10842451,10842708,10842966,10843225,10843482,10843746,10844003,10844265,10844522,10844785,10845042,10845299,10845556,10845813,10846070,10846328,10846585,10846842,10847363,10847877,10848393,10848650,10849171,10849946,10850209,10850466,10850723,10851237,10851751,10852008,10852265,10852523]
theorem family80Shape0Accepted : family80Shape0Rows.all (fun z=>family80Shape0.accept family80 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family81Prefix : List Projected.Edge := [(1,0,1),(3,0,4)]
private def family81Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family81Prefix 2 10 7
def family81 : Sibling.Group := ⟨family81Prefix,7,2,10,family81Caps⟩
theorem family81Valid : family81.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family81Shape0 : Sibling.KeyShape := ⟨[(1,0,1)],[(3,0,4)],11831607553,2048⟩
theorem family81Shape0Valid : family81Shape0.valid family81 10=true := by kernel_check_true
def family81Shape0Rows : List Nat := [2151698,2152467,2152724,2152981,2153751,2154520,2155289,2155546,2156323,2157092,2158887,2159145,2159658,2160690,2161204,2162231,2162488,2163001,2163514,2165831,2168658,2169172,2170199,2170456,2170969,2171482,2172790,2175876,2176133,2177927,2178185,2178698,2179474,2179987,2180500,2181013,2181527,2182296,2183586,2186151,2186920,2187689]
theorem family81Shape0Accepted : family81Shape0Rows.all (fun z=>family81Shape0.accept family81 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family82Prefix : List Projected.Edge := [(1,0,3),(6,1,3)]
private def family82Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family82Prefix 2 10 3
def family82 : Sibling.Group := ⟨family82Prefix,3,2,10,family82Caps⟩
theorem family82Valid : family82.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family82Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,3)],[],11814344963,4194304⟩
theorem family82Shape0Valid : family82Shape0.valid family82 10=true := by kernel_check_true
def family82Shape0Rows : List Nat := [3648276,3670294,3692312,3703065,3728689,3760180,3771189,3782198,3793207,3804216,3815225,3826234,3838785,3892294,3903303,3914312,3980627,3991636,4002646,4013655,4024664,4035673,4046682,4059233,4101732,4123751,4134760,4217716,4239734,4250744,4399761,4430995,4442004,4453013,4464022,4486040,4497050,4557988,4580006,4591015,4602024,4624043]
theorem family82Shape0Accepted : family82Shape0Rows.all (fun z=>family82Shape0.accept family82 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family83Prefix : List Projected.Edge := [(1,0,3),(6,1,5)]
private def family83Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family83Prefix 2 10 3
def family83 : Sibling.Group := ⟨family83Prefix,3,2,10,family83Caps⟩
theorem family83Valid : family83.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family83Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,5)],[],11814349059,4194304⟩
theorem family83Shape0Valid : family83Shape0.valid family83 10=true := by kernel_check_true
def family83Shape0Rows : List Nat := [3650836,3672854,3694872,3705625,3762740,3773749,3784758,3795767,3806776,3817785,3828794,3841345,3894854,3905863,3916872,3951697,3983187,3994196,4005206,4016215,4027224,4038233,4049242,4061793,4104292,4126311,4137320,4220276,4242294,4253304,4402321,4433555,4444564,4455573,4466582,4488600,4499610,4560548,4582566,4593575,4604584,4626603]
theorem family83Shape0Accepted : family83Shape0Rows.all (fun z=>family83Shape0.accept family83 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family84Prefix : List Projected.Edge := [(1,0,10),(7,0,2)]
private def family84Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family84Prefix 2 11 6
def family84 : Sibling.Group := ⟨family84Prefix,6,2,11,family84Caps⟩
theorem family84Valid : family84.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family84Shape0 : Sibling.KeyShape := ⟨[(1,0,10),(7,0,2)],[],15036059914,4194304⟩
theorem family84Shape0Valid : family84Shape0.valid family84 10=true := by kernel_check_true
def family84Shape0Rows : List Nat := [4993794,5003523,5013252,5032710,5078282,5085195,5561640,5567785,5575466,5578539,5582898,5588020,5593141,5597494,5604407,5612344,5619257,5627194,5631803,5641286,5658697,5666378,5669451,5730916,5738343,5749609,5757290,5760363,5765497,5809815,5817250,5820835,5824420,5831590,5851817,5859755,5863602,5865651,5867444,5871286,5882042,5884092]
theorem family84Shape0Accepted : family84Shape0Rows.all (fun z=>family84Shape0.accept family84 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family85Prefix : List Projected.Edge := [(1,0,5),(6,1,9)]
private def family85Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family85Prefix 3 10 3
def family85 : Sibling.Group := ⟨family85Prefix,3,3,10,family85Caps⟩
theorem family85Valid : family85.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family85Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,9)],[],11814357253,4194304⟩
theorem family85Shape0Valid : family85Shape0.valid family85 10=true := by kernel_check_true
def family85Shape0Rows : List Nat := [1295361,1778691,2020356,2503686,3115529,3357194,3630098,3655700,3688727,3767604,3789622,3800631,3822649,3833658,3846209,3899718,3910727,3956561,3988051,3999060,4010070,4021079,4043097,4054106,4109156,4131175,4225140,4247158,4269177,4294017,4310146,4371079,4449428,4504474,4517025,4554403,4565412,4576421,4587430,4598439,4631467]
theorem family85Shape0Accepted : family85Shape0Rows.all (fun z=>family85Shape0.accept family85 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family86Prefix : List Projected.Edge := [(1,0,3),(6,1,8)]
private def family86Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family86Prefix 2 10 3
def family86 : Sibling.Group := ⟨family86Prefix,3,2,10,family86Caps⟩
theorem family86Valid : family86.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family86Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,8)],[],11814355203,4194304⟩
theorem family86Shape0Valid : family86Shape0.valid family86 10=true := by kernel_check_true
def family86Shape0Rows : List Nat := [3643411,3654420,3665429,3676438,3698200,3709209,3720218,3766324,3777333,3788342,3799351,3810360,3821369,3832378,3898438,3909447,3920456,3986771,3997780,4008790,4019799,4030808,4041817,4052826,4107876,4129895,4140904,4223860,4245878,4256888,4437139,4448148,4459157,4470166,4492184,4503194,4564132,4586150,4597159,4608168,4630187]
theorem family86Shape0Accepted : family86Shape0Rows.all (fun z=>family86Shape0.accept family86 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family87Prefix : List Projected.Edge := [(1,0,2),(6,1,6)]
private def family87Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family87Prefix 2 10 3
def family87 : Sibling.Group := ⟨family87Prefix,3,2,10,family87Caps⟩
theorem family87Valid : family87.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family87Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,6)],[],11814351106,4194304⟩
theorem family87Shape0Valid : family87Shape0.valid family87 10=true := by kernel_check_true
def family87Shape0Rows : List Nat := [3673878,3695896,3706649,3732273,3763764,3774773,3785782,3796791,3807800,3818809,3829818,3842369,3895878,3906887,3917896,3952721,3984211,3995220,4006230,4017239,4028248,4039257,4050266,4062817,4105316,4127335,4138344,4243318,4254328,4290177,4403345,4434579,4456597,4467606,4489624,4500634,4513185,4583590,4594599,4605608,4627627]
theorem family87Shape0Accepted : family87Shape0Rows.all (fun z=>family87Shape0.accept family87 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family88Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,9)]
private def family88Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family88Prefix 2 10 3
def family88 : Sibling.Group := ⟨family88Prefix,3,2,10,family88Caps⟩
theorem family88Valid : family88.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family88Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,9),(5,0,8)],28662570680580,2048⟩
theorem family88Shape0Valid : family88Shape0.valid family88 10=true := by kernel_check_true
def family88Shape0Rows : List Nat := [10852612,10853140,10853402,10853682,10853953,10854210,10854467,10854726,10854985,10855242,10855505,10855762,10856019,10856276,10856534,10856793,10857050,10857314,10857571,10857833,10858090,10858353,10858610,10858867,10859124,10859381,10859638,10859896,10860153,10862739,10863512,10863770,10864033,10864547,10865061,10865575,10865832,10866089,10866347]
theorem family88Shape0Accepted : family88Shape0Rows.all (fun z=>family88Shape0.accept family88 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family88Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,8),(6,1,9)],31006477779204,2048⟩
theorem family88Shape1Valid : family88Shape1.valid family88 10=true := by kernel_check_true
def family88Shape1Rows : List Nat := [12257861,12258661]
theorem family88Shape1Accepted : family88Shape1Rows.all (fun z=>family88Shape1.accept family88 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family89Prefix : List Projected.Edge := [(1,0,6)]
private def family89Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family89Prefix 3 10 6
def family89 : Sibling.Group := ⟨family89Prefix,6,3,10,family89Caps⟩
theorem family89Valid : family89.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family89Shape0 : Sibling.KeyShape := ⟨[(1,0,6)],[],7340294,2048⟩
theorem family89Shape0Valid : family89Shape0.valid family89 10=true := by kernel_check_true
def family89Shape0Rows : List Nat := [302338,304387,306436,310534,319754,322064,339987,366870,424739,426276,427813,429350,430887,432936,436522,439602,441140,442677,445751,447800,451386,454466,456003,459078,460615,466250,484194,485731,487268,490343,493929,495978,497529,517538,519075,520612,523686,525223,528809,530859]
theorem family89Shape0Accepted : family89Shape0Rows.all (fun z=>family89Shape0.accept family89 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family90Prefix : List Projected.Edge := [(1,0,2),(6,1,7)]
private def family90Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family90Prefix 4 10 3
def family90 : Sibling.Group := ⟨family90Prefix,3,4,10,family90Caps⟩
theorem family90Valid : family90.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family90Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,7)],[],11814353154,4194304⟩
theorem family90Shape0Valid : family90Shape0.valid family90 10=true := by kernel_check_true
def family90Shape0Rows : List Nat := [2005252,2729479,3653140,3675158,3707929,3718938,3733553,3765044,3776053,3787062,3798071,3820089,3831098,3954001,3996500,4007510,4051546,4106596,4128615,4211571,4222580,4233589,4244598,4278906,4291457,4334724,4357510,4404625,4435859,4446868,4457877,4468886,4490904,4501914,4514465,4562852,4584870,4595879,4606888,4628907]
theorem family90Shape0Accepted : family90Shape0Rows.all (fun z=>family90Shape0.accept family90 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family91Prefix : List Projected.Edge := [(1,0,6),(6,1,3)]
private def family91Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family91Prefix 2 10 7
def family91 : Sibling.Group := ⟨family91Prefix,7,2,10,family91Caps⟩
theorem family91Valid : family91.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family91Shape0 : Sibling.KeyShape := ⟨[(1,0,6),(6,1,3)],[],16109312262,4194304⟩
theorem family91Shape0Valid : family91Shape0.valid family91 10=true := by kernel_check_true
def family91Shape0Rows : List Nat := [6104851,6110998,6114071,6117402,6120483,6123557,6127398,6129959,6131240,6133801,6136618,6138930,6139957,6143030,6145592,6146617,6147898,6149954,6152771,6163271,6168393,6171978,6186097,6188402,6190707,6192500,6198646,6205305,6208378,6229650,6230675,6238359,6241178,6242977,6244770,6247075,6248868,6259879,6263977,6266539]
theorem family91Shape0Accepted : family91Shape0Rows.all (fun z=>family91Shape0.accept family91 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family92Prefix : List Projected.Edge := [(1,0,4),(5,0,1),(6,1,9)]
private def family92Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family92Prefix 2 10 3
def family92 : Sibling.Group := ⟨family92Prefix,3,2,10,family92Caps⟩
theorem family92Valid : family92.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family92Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,9),(5,0,1)],28602441138436,2048⟩
theorem family92Shape0Valid : family92Shape0.valid family92 10=true := by kernel_check_true
def family92Shape0Rows : List Nat := [8707348,8707610,8708161,8708675,8708934,8709193,8709450,8709713,8710227,8710484,8710742,8711001,8711258,8711779,8712041,8712298,8712561,8712818,8713075,8713332,8713589,8713846,8714105,8714362,8714883,8715397,8715913,8716691,8716948,8717206,8717466,8717729,8717986,8718243,8718500,8718757,8719014,8719271,8719529,8719787]
theorem family92Shape0Accepted : family92Shape0Rows.all (fun z=>family92Shape0.accept family92 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family93Prefix : List Projected.Edge := [(1,0,7),(5,0,8),(6,1,9)]
private def family93Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family93Prefix 2 10 3
def family93 : Sibling.Group := ⟨family93Prefix,3,2,10,family93Caps⟩
theorem family93Valid : family93.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family93Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,9)],[(5,0,8)],28659246221575,4194304⟩
theorem family93Shape0Valid : family93Shape0.valid family93 10=true := by kernel_check_true
def family93Shape0Rows : List Nat := [10065154,10583570,10585875,10586900,10587669,10588694,10589719,10591002,10601522,10605364,10606133,10619458,10622019,10622789,10635858,10653538,10656611,10657892,10658661,10659945,10661489,10671218,10674547,10675572,10676597,10677622,10679161,10680186,10694531,10697093,10701449,10702986,10718356,10719381,10737315,10738596,10739621,10740902,10742953,10744235]
theorem family93Shape0Accepted : family93Shape0Rows.all (fun z=>family93Shape0.accept family93 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family94Prefix : List Projected.Edge := [(1,0,4),(5,0,10),(6,1,7)]
private def family94Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family94Prefix 2 11 3
def family94 : Sibling.Group := ⟨family94Prefix,3,2,11,family94Caps⟩
theorem family94Valid : family94.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family94Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,10)],28679742161156,2048⟩
theorem family94Shape0Valid : family94Shape0.valid family94 10=true := by kernel_check_true
def family94Shape0Rows : List Nat := [11332372,11332634,11333185,11333699,11333958,11334217,11334474,11334737,11335251,11335766,11336025,11336282,11336803,11337065,11337322,11337585,11338356,11338870,11339128,11339385,11340163,11340420,11340677,11340934,11341193,11341450,11341971,11342228,11342486,11342744,11343002,11343265,11343779,11344036,11344293,11344550,11344807,11345064,11345321,11345579]
theorem family94Shape0Accepted : family94Shape0Rows.all (fun z=>family94Shape0.accept family94 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8227
