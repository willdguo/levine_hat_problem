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

private def family64Prefix : List Projected.Edge := [(1,0,8),(6,1,4)]
private def family64Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family64Prefix 2 10 3
def family64 : Sibling.Group := ⟨family64Prefix,3,2,10,family64Caps⟩
theorem family64Valid : family64.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family64Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,4)],[],11814347016,4194304⟩
theorem family64Shape0Valid : family64Shape0.valid family64 10=true := by kernel_check_true
def family64Shape0Rows : List Nat := [3650324,3672342,3694360,3705113,3730737,3762228,3773237,3784246,3795255,3806264,3817273,3828282,3840833,3894342,3905351,3916360,3951185,3982675,3993684,4004694,4015703,4026712,4037721,4048730,4061281,4103780,4125799,4136808,4219764,4252792,4288641,4401809,4433043,4444052,4455061,4466070,4488088,4499098,4511649,4560036,4582054,4593063,4604072,4626091]
theorem family64Shape0Accepted : family64Shape0Rows.all (fun z=>family64Shape0.accept family64 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family65Prefix : List Projected.Edge := [(1,0,7),(6,1,5)]
private def family65Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family65Prefix 2 10 3
def family65 : Sibling.Group := ⟨family65Prefix,3,2,10,family65Caps⟩
theorem family65Valid : family65.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family65Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,5)],[],11814349063,4194304⟩
theorem family65Shape0Valid : family65Shape0.valid family65 10=true := by kernel_check_true
def family65Shape0Rows : List Nat := [3651348,3673366,3695384,3706137,3731761,3763252,3774261,3785270,3796279,3807288,3818297,3829306,3841857,3895366,3906375,3917384,3952209,3983699,3994708,4005718,4016727,4027736,4038745,4049754,4062305,4104804,4126823,4137832,4242806,4253816,4289665,4402833,4434067,4445076,4456085,4467094,4489112,4500122,4512673,4561060,4583078,4594087,4605096,4627115]
theorem family65Shape0Accepted : family65Shape0Rows.all (fun z=>family65Shape0.accept family65 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family66Prefix : List Projected.Edge := [(1,0,3),(6,1,6)]
private def family66Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family66Prefix 2 10 3
def family66 : Sibling.Group := ⟨family66Prefix,3,2,10,family66Caps⟩
theorem family66Valid : family66.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family66Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,6)],[],11814351107,4194304⟩
theorem family66Shape0Valid : family66Shape0.valid family66 10=true := by kernel_check_true
def family66Shape0Rows : List Nat := [3652116,3674134,3696152,3706905,3732529,3764020,3775029,3786038,3797047,3808056,3819065,3830074,3842625,3896134,3907143,3918152,3952977,3984467,3995476,4006486,4017495,4028504,4039513,4050522,4063073,4105572,4127591,4138600,4221556,4243574,4254584,4403601,4434835,4445844,4456853,4467862,4489880,4500890,4513441,4561828,4583846,4594855,4605864,4627883]
theorem family66Shape0Accepted : family66Shape0Rows.all (fun z=>family66Shape0.accept family66 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family67Prefix : List Projected.Edge := [(1,0,10),(3,0,2),(7,0,6)]
private def family67Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family67Prefix 2 11 6
def family67 : Sibling.Group := ⟨family67Prefix,6,2,11,family67Caps⟩
theorem family67Valid : family67.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family67Shape0 : Sibling.KeyShape := ⟨[(1,0,10),(7,0,6)],[(3,0,2)],24212881813770,4194304⟩
theorem family67Shape0Valid : family67Shape0.valid family67 10=true := by kernel_check_true
def family67Shape0Rows : List Nat := [6676994,6677763,6678532,6679301,6680070,6683911,6687240,6689033,6690826,6691083,6899739,6907427,6908197,6909736,6910505,6911531,6912309,6914361,6915139,6915653,6917705,6918474,6918731,6919507,6921561,6922339,6922596,6923109,6924393,6924906,6925163,6925954,6926723,6927493,6929033,6930059,6930839,6931619,6932389,6934185,6934699,6934963,6935221,6935737]
theorem family67Shape0Accepted : family67Shape0Rows.all (fun z=>family67Shape0.accept family67 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family68Prefix : List Projected.Edge := [(1,0,4),(5,0,7),(6,1,7)]
private def family68Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family68Prefix 2 10 3
def family68 : Sibling.Group := ⟨family68Prefix,3,2,10,family68Caps⟩
theorem family68Valid : family68.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family68Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,7)],28653972357380,2048⟩
theorem family68Shape0Valid : family68Shape0.valid family68 10=true := by kernel_check_true
def family68Shape0Rows : List Nat := [9918228,9918490,9919041,9919555,9919814,9920073,9920330,9920593,9921107,9921364,9921622,9921881,9922138,9922659,9922921,9923178,9923955,9924212,9924469,9924726,9924984,9925241,9925498,9926019,9926276,9926533,9926790,9927049,9927306,9927827,9928084,9928342,9928600,9928858,9929121,9929635,9929892,9930149,9930406,9930663,9930920,9931177,9931435]
theorem family68Shape0Accepted : family68Shape0Rows.all (fun z=>family68Shape0.accept family68 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family68Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,7),(6,1,7)],30989293715716,2048⟩
theorem family68Shape1Valid : family68Shape1.valid family68 10=true := by kernel_check_true
def family68Shape1Rows : List Nat := [12147970]
theorem family68Shape1Accepted : family68Shape1Rows.all (fun z=>family68Shape1.accept family68 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family69Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,5)]
private def family69Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family69Prefix 2 10 3
def family69 : Sibling.Group := ⟨family69Prefix,3,2,10,family69Caps⟩
theorem family69Valid : family69.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family69Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,5),(5,0,8)],28662553903364,2048⟩
theorem family69Shape0Valid : family69Shape0.valid family69 10=true := by kernel_check_true
def family69Shape0Rows : List Nat := [10798612,10798874,10799154,10799425,10799682,10799939,10800198,10800457,10800714,10800977,10801234,10801491,10801748,10802006,10802265,10802522,10802786,10803043,10803305,10803562,10803825,10804082,10804339,10804596,10804853,10805110,10805368,10805625,10805882,10806403,10806917,10807433,10807690,10808211,10808984,10809242,10809505,10809762,10810019,10810533,10811047,10811304,10811561,10811819]
theorem family69Shape0Accepted : family69Shape0Rows.all (fun z=>family69Shape0.accept family69 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family70Prefix : List Projected.Edge := [(3,0,2),(7,0,6)]
private def family70Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family70Prefix 2 10 1
def family70 : Sibling.Group := ⟨family70Prefix,1,2,10,family70Caps⟩
theorem family70Valid : family70.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family70Shape0 : Sibling.KeyShape := ⟨[],[(7,0,6),(3,0,2)],11823231232,1⟩
theorem family70Shape0Valid : family70Shape0.valid family70 10=true := by kernel_check_true
def family70Shape0Rows : List Nat := [1633042,1633300,1633560,1633817,1634081,1634340,1634598,1634855,1635112,1635377,1635634,1635892,1636149,1636406,1636663,1636920,1637177,1637434,1637713,1637970,1638227,1638484,1638742,1638999,1639256,1639513,1639770,1640050,1640310,1640568,1640833,1641090,1641348,1641606,1641863,1642131,1642389,1642646,1642906,1643169,1643430,1643687,1643947]
theorem family70Shape0Accepted : family70Shape0Rows.all (fun z=>family70Shape0.accept family70 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family71Prefix : List Projected.Edge := [(1,0,2),(6,1,2)]
private def family71Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family71Prefix 2 10 3
def family71 : Sibling.Group := ⟨family71Prefix,3,2,10,family71Caps⟩
theorem family71Valid : family71.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family71Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,2)],[],11814342914,4194304⟩
theorem family71Shape0Valid : family71Shape0.valid family71 10=true := by kernel_check_true
def family71Shape0Rows : List Nat := [3646740,3668758,3690776,3701529,3727153,3769653,3780662,3791671,3802680,3813689,3824698,3837249,3890758,3901767,3912776,3947601,3979091,3990100,4001110,4012119,4023128,4034137,4045146,4057697,4100196,4122215,4133224,4216180,4238198,4249208,4398225,4429459,4440468,4451477,4462486,4484504,4495514,4508065,4556452,4578470,4589479,4600488,4622507]
theorem family71Shape0Accepted : family71Shape0Rows.all (fun z=>family71Shape0.accept family71 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family72Prefix : List Projected.Edge := [(1,0,3),(6,1,2)]
private def family72Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family72Prefix 2 10 3
def family72 : Sibling.Group := ⟨family72Prefix,3,2,10,family72Caps⟩
theorem family72Valid : family72.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family72Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,2)],[],11814342915,4194304⟩
theorem family72Shape0Valid : family72Shape0.valid family72 10=true := by kernel_check_true
def family72Shape0Rows : List Nat := [3646996,3669014,3691032,3701785,3727409,3758900,3769909,3780918,3791927,3802936,3813945,3824954,3837505,3891014,3902023,3913032,3947857,3979347,3990356,4001366,4012375,4023384,4034393,4045402,4057953,4100452,4122471,4133480,4216436,4238454,4249464,4398481,4429715,4440724,4451733,4462742,4484760,4495770,4556708,4578726,4589735,4600744,4622763]
theorem family72Shape0Accepted : family72Shape0Rows.all (fun z=>family72Shape0.accept family72 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family73Prefix : List Projected.Edge := [(1,0,2),(6,1,4)]
private def family73Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family73Prefix 2 10 3
def family73 : Sibling.Group := ⟨family73Prefix,3,2,10,family73Caps⟩
theorem family73Valid : family73.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family73Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,4)],[],11814347010,4194304⟩
theorem family73Shape0Valid : family73Shape0.valid family73 10=true := by kernel_check_true
def family73Shape0Rows : List Nat := [3649300,3671318,3693336,3704089,3729713,3761204,3772213,3783222,3794231,3805240,3816249,3827258,3839809,3893318,3904327,3915336,3950161,3981651,3992660,4003670,4014679,4025688,4036697,4047706,4060257,4102756,4124775,4135784,4240758,4251768,4287617,4400785,4432019,4443028,4454037,4465046,4487064,4498074,4510625,4581030,4592039,4603048,4625067]
theorem family73Shape0Accepted : family73Shape0Rows.all (fun z=>family73Shape0.accept family73 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family74Prefix : List Projected.Edge := [(1,0,7),(6,1,4)]
private def family74Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family74Prefix 2 10 3
def family74 : Sibling.Group := ⟨family74Prefix,3,2,10,family74Caps⟩
theorem family74Valid : family74.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family74Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,4)],[],11814347015,4194304⟩
theorem family74Shape0Valid : family74Shape0.valid family74 10=true := by kernel_check_true
def family74Shape0Rows : List Nat := [3650068,3672086,3694104,3704857,3730481,3761972,3772981,3783990,3794999,3806008,3817017,3828026,3840577,3894086,3905095,3916104,3950929,3982419,3993428,4004438,4015447,4026456,4037465,4048474,4061025,4103524,4125543,4136552,4241526,4252536,4288385,4401553,4432787,4443796,4465814,4487832,4498842,4511393,4559780,4581798,4592807,4603816,4625835]
theorem family74Shape0Accepted : family74Shape0Rows.all (fun z=>family74Shape0.accept family74 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family75Prefix : List Projected.Edge := [(1,0,8),(6,1,6)]
private def family75Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family75Prefix 2 10 3
def family75 : Sibling.Group := ⟨family75Prefix,3,2,10,family75Caps⟩
theorem family75Valid : family75.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family75Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,6)],[],11814351112,4194304⟩
theorem family75Shape0Valid : family75Shape0.valid family75 10=true := by kernel_check_true
def family75Shape0Rows : List Nat := [3652884,3674902,3696920,3707673,3733297,3764788,3775797,3786806,3797815,3808824,3819833,3830842,3843393,3896902,3907911,3918920,3953745,3985235,3996244,4007254,4018263,4029272,4040281,4051290,4063841,4106340,4128359,4139368,4222324,4255352,4404369,4435603,4446612,4457621,4468630,4490648,4501658,4514209,4562596,4584614,4595623,4606632,4628651]
theorem family75Shape0Accepted : family75Shape0Rows.all (fun z=>family75Shape0.accept family75 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family76Prefix : List Projected.Edge := [(1,0,4),(3,7,2)]
private def family76Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family76Prefix 2 10 6
def family76 : Sibling.Group := ⟨family76Prefix,6,2,10,family76Caps⟩
theorem family76Valid : family76.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family76Shape0 : Sibling.KeyShape := ⟨[(1,0,4),(3,7,2)],[],15034192132,4194304⟩
theorem family76Shape0Valid : family76Shape0.valid family76 10=true := by kernel_check_true
def family76Shape0Rows : List Nat := [4991746,5001475,5011204,5020933,5030662,5054472,5076234,5352471,5441561,5560360,5565737,5574442,5581618,5586740,5591861,5596214,5611064,5617209,5625914,5640006,5656649,5665354,5672530,5677651,5682004,5687126,5701976,5708121,5716826,5729636,5747561,5756266,5763449,5772674,5793417,5802122,5808535,5815970,5823140,5830310,5844392,5849769,5858475]
theorem family76Shape0Accepted : family76Shape0Rows.all (fun z=>family76Shape0.accept family76 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family77Prefix : List Projected.Edge := [(1,0,10),(7,0,7)]
private def family77Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family77Prefix 2 11 6
def family77 : Sibling.Group := ⟨family77Prefix,6,2,11,family77Caps⟩
theorem family77Valid : family77.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family77Shape0 : Sibling.KeyShape := ⟨[(1,0,10),(7,0,7)],[],15036070154,4194304⟩
theorem family77Shape0Valid : family77Shape0.valid family77 10=true := by kernel_check_true
def family77Shape0Rows : List Nat := [4997890,5007619,5017348,5036806,5082378,5086475,5557799,5562920,5571881,5576746,5579051,5584434,5589556,5594421,5599030,5608503,5613880,5623353,5629242,5632827,5642566,5651527,5662793,5667658,5669963,5732196,5742439,5753705,5758570,5760875,5768313,5811863,5818530,5825700,5832870,5861035,5864114,5867956,5871798,5874615,5879993,5882554,5884604]
theorem family77Shape0Accepted : family77Shape0Rows.all (fun z=>family77Shape0.accept family77 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family78Prefix : List Projected.Edge := [(1,0,9),(3,0,2),(7,0,6)]
private def family78Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family78Prefix 2 10 6
def family78 : Sibling.Group := ⟨family78Prefix,6,2,10,family78Caps⟩
theorem family78Valid : family78.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family78Shape0 : Sibling.KeyShape := ⟨[(1,0,9),(7,0,6)],[(3,0,2)],24212881813769,4194304⟩
theorem family78Shape0Valid : family78Shape0.valid family78 10=true := by kernel_check_true
def family78Shape0Rows : List Nat := [6676738,6677507,6678276,6679045,6679814,6683655,6686984,6688777,6690570,6706706,6727955,6770197,6791190,6839320,6860569,6884634,6907171,6907941,6909480,6910249,6911274,6912053,6913079,6914105,6914883,6915397,6917449,6918218,6919251,6921305,6922083,6922853,6924137,6924650,6925698,6926467,6927237,6928777,6929802,6930583,6931363,6932133,6933929]
theorem family78Shape0Accepted : family78Shape0Rows.all (fun z=>family78Shape0.accept family78 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family79Prefix : List Projected.Edge := [(1,0,4),(5,0,6),(6,1,7)]
private def family79Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family79Prefix 2 10 3
def family79 : Sibling.Group := ⟨family79Prefix,3,2,10,family79Caps⟩
theorem family79Valid : family79.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family79Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,6)],28645382422788,2048⟩
theorem family79Shape0Valid : family79Shape0.valid family79 10=true := by kernel_check_true
def family79Shape0Rows : List Nat := [9728026,9728577,9728834,9729091,9729350,9729609,9729866,9730129,9730643,9730900,9731158,9731417,9731674,9732195,9732457,9732714,9732977,9733748,9734005,9734262,9734520,9734777,9735555,9735812,9736069,9736326,9736585,9736842,9737363,9737620,9737878,9738136,9738394,9738657,9739171,9739428,9739685,9739942,9740199,9740456,9740713,9740971]
theorem family79Shape0Accepted : family79Shape0Rows.all (fun z=>family79Shape0.accept family79 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family79Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,6),(6,1,7)],30989289521412,2048⟩
theorem family79Shape1Valid : family79Shape1.valid family79 10=true := by kernel_check_true
def family79Shape1Rows : List Nat := [12145922]
theorem family79Shape1Accepted : family79Shape1Rows.all (fun z=>family79Shape1.accept family79 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8227
