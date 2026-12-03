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

private def family48Prefix : List Projected.Edge := [(1,0,1),(3,0,2),(6,1,7),(7,0,6)]
private def family48Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family48Prefix 2 10 5
def family48 : Sibling.Group := ⟨family48Prefix,5,2,10,family48Caps⟩
theorem family48Valid : family48.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family48Shape0 : Sibling.KeyShape := ⟨[(1,0,1),(7,0,6),(6,1,7),(3,0,2)],[],58553415948054785,17592186044416⟩
theorem family48Shape0Valid : family48Shape0.valid family48 10=true := by kernel_check_true
def family48Shape0Rows : List Nat := [16409864,17628691,17630228,17631765,17633302,17634839,17661721,17666595,17669669,17672743,17707049,17708842,17710641,17712178,17715253,17716790,17752121,17755457,17756994,17758531,17760069,17797449,17798986,17800785,17802322,17803859,17806934,17845601,17847138,17848675,17850212,17851749,17853287,17887593,17889130,17892466,17936761,17940113,17941650,17943187,17949335,17985441,17986978,17988515,17991589,17994663,18035369]
theorem family48Shape0Accepted : family48Shape0Rows.all (fun z=>family48Shape0.accept family48 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family49Prefix : List Projected.Edge := [(1,0,9),(3,0,2),(6,1,7),(7,0,6)]
private def family49Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family49Prefix 2 10 5
def family49 : Sibling.Group := ⟨family49Prefix,5,2,10,family49Caps⟩
theorem family49Valid : family49.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family49Shape0 : Sibling.KeyShape := ⟨[(1,0,9),(7,0,6),(6,1,7),(3,0,2)],[],58553415948054793,17592186044416⟩
theorem family49Shape0Valid : family49Shape0.valid family49 10=true := by kernel_check_true
def family49Shape0Rows : List Nat := [16410120,17628947,17630484,17632021,17633558,17635095,17661977,17666851,17669925,17672999,17707305,17709098,17710897,17712434,17715509,17717046,17752377,17755713,17757250,17758787,17760325,17797705,17799242,17801041,17802578,17804115,17807190,17845857,17847394,17848931,17850468,17852005,17853543,17887849,17889386,17892722,17937017,17940369,17941906,17943443,17949591,17985697,17987234,17988771,17991845,17994919,18035625]
theorem family49Shape0Accepted : family49Shape0Rows.all (fun z=>family49Shape0.accept family49 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family50Prefix : List Projected.Edge := [(1,0,3),(6,1,4)]
private def family50Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family50Prefix 2 10 3
def family50 : Sibling.Group := ⟨family50Prefix,3,2,10,family50Caps⟩
theorem family50Valid : family50.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family50Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,4)],[],11814347011,4194304⟩
theorem family50Shape0Valid : family50Shape0.valid family50 10=true := by kernel_check_true
def family50Shape0Rows : List Nat := [3649556,3671574,3693592,3704345,3729969,3761460,3772469,3783478,3794487,3805496,3816505,3827514,3840065,3893574,3904583,3915592,3950417,3981907,3992916,4003926,4014935,4025944,4036953,4047962,4060513,4103012,4125031,4136040,4218996,4241014,4252024,4331140,4353926,4401041,4432275,4443284,4454293,4465302,4487320,4498330,4510881,4559268,4581286,4592295,4603304,4625323]
theorem family50Shape0Accepted : family50Shape0Rows.all (fun z=>family50Shape0.accept family50 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family51Prefix : List Projected.Edge := [(1,0,5),(6,1,4)]
private def family51Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family51Prefix 2 10 3
def family51 : Sibling.Group := ⟨family51Prefix,3,2,10,family51Caps⟩
theorem family51Valid : family51.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family51Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,4)],[],11814347013,4194304⟩
theorem family51Shape0Valid : family51Shape0.valid family51 10=true := by kernel_check_true
def family51Shape0Rows : List Nat := [3649812,3671830,3693848,3704601,3730225,3761716,3772725,3783734,3794743,3805752,3816761,3827770,3840321,3893830,3904839,3915848,3950673,3982163,3993172,4004182,4015191,4026200,4037209,4048218,4060769,4103268,4125287,4136296,4219252,4241270,4252280,4288129,4331396,4401297,4432531,4443540,4454549,4465558,4487576,4498586,4511137,4559524,4581542,4592551,4603560,4625579]
theorem family51Shape0Accepted : family51Shape0Rows.all (fun z=>family51Shape0.accept family51 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family52Prefix : List Projected.Edge := [(1,0,5),(6,1,6)]
private def family52Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family52Prefix 2 10 3
def family52 : Sibling.Group := ⟨family52Prefix,3,2,10,family52Caps⟩
theorem family52Valid : family52.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family52Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,6)],[],11814351109,4194304⟩
theorem family52Shape0Valid : family52Shape0.valid family52 10=true := by kernel_check_true
def family52Shape0Rows : List Nat := [3652372,3674390,3696408,3707161,3732785,3764276,3775285,3786294,3797303,3808312,3819321,3830330,3842881,3896390,3907399,3918408,3953233,3984723,3995732,4006742,4017751,4028760,4039769,4050778,4063329,4105828,4127847,4138856,4221812,4243830,4254840,4290689,4356742,4403857,4435091,4446100,4457109,4468118,4490136,4501146,4513697,4562084,4584102,4595111,4606120,4628139]
theorem family52Shape0Accepted : family52Shape0Rows.all (fun z=>family52Shape0.accept family52 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family53Prefix : List Projected.Edge := [(1,0,4),(5,0,9),(6,1,7)]
private def family53Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family53Prefix 2 10 3
def family53 : Sibling.Group := ⟨family53Prefix,3,2,10,family53Caps⟩
theorem family53Valid : family53.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family53Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,9)],28671152226564,2048⟩
theorem family53Shape0Valid : family53Shape0.valid family53 10=true := by kernel_check_true
def family53Shape0Rows : List Nat := [11104276,11104818,11105089,11105346,11105603,11105862,11106121,11106378,11106641,11106898,11107155,11107412,11107670,11107929,11108186,11108450,11108707,11108969,11109226,11109489,11110003,11110260,11110517,11110774,11111032,11111289,11111546,11112067,11112324,11112581,11112838,11113097,11113354,11114132,11114390,11114648,11114906,11115169,11115683,11115940,11116197,11116454,11116711,11116968,11117225,11117483]
theorem family53Shape0Accepted : family53Shape0Rows.all (fun z=>family53Shape0.accept family53 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family54Prefix : List Projected.Edge := [(1,0,8),(6,1,8)]
private def family54Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family54Prefix 2 10 3
def family54 : Sibling.Group := ⟨family54Prefix,3,2,10,family54Caps⟩
theorem family54Valid : family54.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family54Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,8)],[],11814355208,4194304⟩
theorem family54Shape0Valid : family54Shape0.valid family54 10=true := by kernel_check_true
def family54Shape0Rows : List Nat := [3644179,3655188,3666197,3677206,3698968,3709977,3720986,3735601,3767092,3778101,3789110,3800119,3811128,3822137,3833146,3845697,3899206,3910215,3921224,3987539,3998548,4009558,4020567,4031576,4042585,4053594,4066145,4108644,4130663,4141672,4224628,4246646,4257656,4406417,4437907,4448916,4459925,4470934,4492952,4503962,4564900,4586918,4597927,4608936,4630955]
theorem family54Shape0Accepted : family54Shape0Rows.all (fun z=>family54Shape0.accept family54 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family55Prefix : List Projected.Edge := [(1,0,5),(6,1,3)]
private def family55Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family55Prefix 2 10 3
def family55 : Sibling.Group := ⟨family55Prefix,3,2,10,family55Caps⟩
theorem family55Valid : family55.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family55Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,3)],[],11814344965,4194304⟩
theorem family55Shape0Valid : family55Shape0.valid family55 10=true := by kernel_check_true
def family55Shape0Rows : List Nat := [3648532,3670550,3692568,3703321,3728945,3760436,3771445,3782454,3793463,3804472,3815481,3826490,3839041,3892550,3903559,3914568,3949393,3980883,3991892,4002902,4013911,4024920,4035929,4046938,4059489,4101988,4124007,4135016,4217972,4239990,4251000,4286849,4400017,4431251,4442260,4453269,4464278,4486296,4497306,4509857,4558244,4580262,4591271,4602280,4624299]
theorem family55Shape0Accepted : family55Shape0Rows.all (fun z=>family55Shape0.accept family55 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family56Prefix : List Projected.Edge := [(1,0,7),(6,1,3)]
private def family56Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family56Prefix 2 10 3
def family56 : Sibling.Group := ⟨family56Prefix,3,2,10,family56Caps⟩
theorem family56Valid : family56.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family56Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,3)],[],11814344967,4194304⟩
theorem family56Shape0Valid : family56Shape0.valid family56 10=true := by kernel_check_true
def family56Shape0Rows : List Nat := [3648788,3670806,3692824,3703577,3729201,3760692,3771701,3782710,3793719,3804728,3815737,3826746,3839297,3892806,3903815,3914824,3949649,3981139,3992148,4003158,4014167,4025176,4036185,4047194,4059745,4102244,4124263,4135272,4218228,4240246,4251256,4287105,4400273,4431507,4442516,4453525,4464534,4486552,4497562,4510113,4558500,4580518,4591527,4602536,4624555]
theorem family56Shape0Accepted : family56Shape0Rows.all (fun z=>family56Shape0.accept family56 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family57Prefix : List Projected.Edge := [(1,0,5),(6,1,5)]
private def family57Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family57Prefix 2 10 3
def family57 : Sibling.Group := ⟨family57Prefix,3,2,10,family57Caps⟩
theorem family57Valid : family57.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family57Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,5)],[],11814349061,4194304⟩
theorem family57Shape0Valid : family57Shape0.valid family57 10=true := by kernel_check_true
def family57Shape0Rows : List Nat := [3651092,3673110,3695128,3705881,3731505,3762996,3774005,3785014,3796023,3807032,3818041,3829050,3841601,3895110,3906119,3917128,3951953,3983443,3994452,4005462,4016471,4027480,4038489,4049498,4062049,4104548,4126567,4137576,4220532,4242550,4253560,4289409,4402577,4433811,4444820,4455829,4466838,4488856,4499866,4512417,4560804,4582822,4593831,4604840,4626859]
theorem family57Shape0Accepted : family57Shape0Rows.all (fun z=>family57Shape0.accept family57 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family58Prefix : List Projected.Edge := [(1,0,7),(6,1,6)]
private def family58Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family58Prefix 2 10 3
def family58 : Sibling.Group := ⟨family58Prefix,3,2,10,family58Caps⟩
theorem family58Valid : family58.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family58Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,6)],[],11814351111,4194304⟩
theorem family58Shape0Valid : family58Shape0.valid family58 10=true := by kernel_check_true
def family58Shape0Rows : List Nat := [3652628,3674646,3696664,3707417,3733041,3764532,3775541,3786550,3797559,3808568,3819577,3830586,3843137,3896646,3907655,3918664,3953489,3984979,3995988,4006998,4018007,4029016,4040025,4051034,4063585,4106084,4128103,4139112,4222068,4244086,4255096,4290945,4404113,4435347,4446356,4457365,4468374,4490392,4501402,4513953,4562340,4584358,4595367,4606376,4628395]
theorem family58Shape0Accepted : family58Shape0Rows.all (fun z=>family58Shape0.accept family58 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family59Prefix : List Projected.Edge := [(1,0,4),(5,0,3),(6,1,7)]
private def family59Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family59Prefix 2 10 3
def family59 : Sibling.Group := ⟨family59Prefix,3,2,10,family59Caps⟩
theorem family59Valid : family59.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family59Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,3)],28619612619012,2048⟩
theorem family59Shape0Valid : family59Shape0.valid family59 10=true := by kernel_check_true
def family59Shape0Rows : List Nat := [9093140,9093402,9093953,9094467,9094726,9094985,9095242,9095505,9095762,9096019,9096276,9096534,9096793,9097050,9097571,9097833,9098090,9098353,9098867,9099124,9099638,9099896,9100153,9100410,9100931,9101188,9101445,9101702,9101961,9102218,9102739,9102996,9103254,9103512,9103770,9104033,9104547,9104804,9105061,9105318,9105575,9105832,9106089,9106347]
theorem family59Shape0Accepted : family59Shape0Rows.all (fun z=>family59Shape0.accept family59 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family59Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,3),(6,1,7)],30989276938500,2048⟩
theorem family59Shape1Valid : family59Shape1.valid family59 10=true := by kernel_check_true
def family59Shape1Rows : List Nat := [12139266]
theorem family59Shape1Accepted : family59Shape1Rows.all (fun z=>family59Shape1.accept family59 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family60Prefix : List Projected.Edge := [(1,0,4),(5,0,4),(6,1,7)]
private def family60Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family60Prefix 2 10 3
def family60 : Sibling.Group := ⟨family60Prefix,3,2,10,family60Caps⟩
theorem family60Valid : family60.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family60Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,4)],28628202553604,2048⟩
theorem family60Shape0Valid : family60Shape0.valid family60 10=true := by kernel_check_true
def family60Shape0Rows : List Nat := [9306388,9306650,9307201,9307458,9307715,9307974,9308233,9308490,9308753,9309267,9309524,9309782,9310041,9310298,9310562,9310819,9311081,9311338,9311601,9312115,9312372,9312886,9313144,9313401,9314179,9314436,9314693,9314950,9315209,9315466,9315987,9316244,9316502,9316760,9317018,9317281,9317538,9317795,9318052,9318309,9318566,9318823,9319080,9319337,9319595]
theorem family60Shape0Accepted : family60Shape0Rows.all (fun z=>family60Shape0.accept family60 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family61Prefix : List Projected.Edge := [(1,0,4),(5,0,9),(6,1,9)]
private def family61Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family61Prefix 2 10 3
def family61 : Sibling.Group := ⟨family61Prefix,3,2,10,family61Caps⟩
theorem family61Valid : family61.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family61Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,9),(5,0,9)],28671160615172,2048⟩
theorem family61Shape0Valid : family61Shape0.valid family61 10=true := by kernel_check_true
def family61Shape0Rows : List Nat := [11120148,11120410,11120690,11120961,11121218,11121475,11121734,11121993,11122250,11122513,11122770,11123027,11123284,11123542,11123801,11124058,11124322,11124579,11124841,11125098,11125361,11125618,11125875,11126132,11126389,11126646,11126905,11127162,11127683,11127940,11128197,11128454,11128713,11128970,11129748,11130006,11130266,11130529,11131043,11131300,11131557,11131814,11132071,11132329,11132587]
theorem family61Shape0Accepted : family61Shape0Rows.all (fun z=>family61Shape0.accept family61 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family62Prefix : List Projected.Edge := [(1,0,2),(6,1,8)]
private def family62Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family62Prefix 2 10 3
def family62 : Sibling.Group := ⟨family62Prefix,3,2,10,family62Caps⟩
theorem family62Valid : family62.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family62Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,8)],[],11814355202,4194304⟩
theorem family62Shape0Valid : family62Shape0.valid family62 10=true := by kernel_check_true
def family62Shape0Rows : List Nat := [3643155,3654164,3665173,3676182,3697944,3708953,3719962,3777077,3788086,3799095,3810104,3821113,3832122,3844673,3898182,3909191,3920200,3955025,3986515,3997524,4008534,4019543,4030552,4041561,4052570,4065121,4107620,4129639,4140648,4223604,4245622,4256632,4405393,4436883,4447892,4458901,4469910,4491928,4502938,4563876,4585894,4596903,4607912,4629931]
theorem family62Shape0Accepted : family62Shape0Rows.all (fun z=>family62Shape0.accept family62 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family63Prefix : List Projected.Edge := [(1,0,8),(6,1,2)]
private def family63Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family63Prefix 2 10 3
def family63 : Sibling.Group := ⟨family63Prefix,3,2,10,family63Caps⟩
theorem family63Valid : family63.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family63Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,2)],[],11814342920,4194304⟩
theorem family63Shape0Valid : family63Shape0.valid family63 10=true := by kernel_check_true
def family63Shape0Rows : List Nat := [3647764,3669782,3691800,3702553,3728177,3759668,3770677,3781686,3792695,3803704,3814713,3825722,3838273,3891782,3902791,3913800,3948625,3980115,3991124,4002134,4013143,4024152,4035161,4046170,4058721,4101220,4123239,4134248,4217204,4239222,4250232,4399249,4430483,4441492,4452501,4463510,4485528,4496538,4509089,4557476,4579494,4590503,4601512,4623531]
theorem family63Shape0Accepted : family63Shape0Rows.all (fun z=>family63Shape0.accept family63 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8227
