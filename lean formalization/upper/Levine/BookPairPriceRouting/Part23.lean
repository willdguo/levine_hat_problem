import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part040
import Levine.BookPairPriceArithmetic.Part045
import Levine.BookPairPriceArithmetic.Part046
import Levine.BookPairPriceChecks.Group012
import Levine.BookPairPriceChecks.Group023
import Levine.BookPairPriceChecks.Group024
import Levine.BookPairPriceChecks.Group025
import Levine.BookPairPriceChecks.Group026
import Levine.BookPairPriceChecks.Group027
import Levine.BookPairPriceChecks.Group028
import Levine.BookPairPriceChecks.Group029
import Levine.BookPairPriceChecks.Suffix039_00
import Levine.BookPairPriceChecks.Suffix041_00
import Levine.BookPairPriceChecks.Suffix043_00
import Levine.BookPairPriceChecks.Suffix046_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0899 : (catalogue 899).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0899 (catalogue 899) (by decide +kernel)
    PriceChecks.covered0899 PriceArithmetic.numeric0899

private theorem accepted0900 : (catalogue 900).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0900 (catalogue 900) (by decide +kernel)
    PriceChecks.covered0900 PriceArithmetic.numeric0900

private theorem accepted0906 : (catalogue 906).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0906 (catalogue 906) (by decide +kernel)
    PriceChecks.covered0906 PriceArithmetic.numeric0906

private theorem accepted0914 : (catalogue 914).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0914 (catalogue 914) (by decide +kernel)
    PriceChecks.covered0914 PriceArithmetic.numeric0914

private theorem accepted0924 : (catalogue 924).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0924 (catalogue 924) (by decide +kernel)
    PriceChecks.covered0924 PriceArithmetic.numeric0924

private theorem accepted0927 : (catalogue 927).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0927 (catalogue 927) (by decide +kernel)
    PriceChecks.covered0927 PriceArithmetic.numeric0927

private theorem accepted0929 : (catalogue 929).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0929 (catalogue 929) (by decide +kernel)
    PriceChecks.covered0929 PriceArithmetic.numeric0929

private theorem accepted0941 : (catalogue 941).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0941 (catalogue 941) (by decide +kernel)
    PriceChecks.covered0941 PriceArithmetic.numeric0941

private theorem accepted0942 : (catalogue 942).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0942 (catalogue 942) (by decide +kernel)
    PriceChecks.covered0942 PriceArithmetic.numeric0942

private theorem accepted0944 : (catalogue 944).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0944 (catalogue 944) (by decide +kernel)
    PriceChecks.covered0944 PriceArithmetic.numeric0944

private theorem accepted0945 : (catalogue 945).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0945 (catalogue 945) (by decide +kernel)
    PriceChecks.covered0945 PriceArithmetic.numeric0945

private theorem accepted0953 : (catalogue 953).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0953 (catalogue 953) (by decide +kernel)
    PriceChecks.covered0953 PriceArithmetic.numeric0953

private theorem accepted0956 : (catalogue 956).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0956 (catalogue 956) (by decide +kernel)
    PriceChecks.covered0956 PriceArithmetic.numeric0956

private theorem accepted0957 : (catalogue 957).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0957 (catalogue 957) (by decide +kernel)
    PriceChecks.covered0957 PriceArithmetic.numeric0957

private theorem accepted0958 : (catalogue 958).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0958 (catalogue 958) (by decide +kernel)
    PriceChecks.covered0958 PriceArithmetic.numeric0958

private theorem accepted0959 : (catalogue 959).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0959 (catalogue 959) (by decide +kernel)
    PriceChecks.covered0959 PriceArithmetic.numeric0959

theorem pricePart18 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (288+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 288)=899 := by decide +kernel
    exact eq.symm ▸ accepted0899
  · have eq : Disposition.positive (Fin.ofNat 779 289)=900 := by decide +kernel
    exact eq.symm ▸ accepted0900
  · have eq : Disposition.positive (Fin.ofNat 779 290)=906 := by decide +kernel
    exact eq.symm ▸ accepted0906
  · have eq : Disposition.positive (Fin.ofNat 779 291)=914 := by decide +kernel
    exact eq.symm ▸ accepted0914
  · have eq : Disposition.positive (Fin.ofNat 779 292)=924 := by decide +kernel
    exact eq.symm ▸ accepted0924
  · have eq : Disposition.positive (Fin.ofNat 779 293)=927 := by decide +kernel
    exact eq.symm ▸ accepted0927
  · have eq : Disposition.positive (Fin.ofNat 779 294)=929 := by decide +kernel
    exact eq.symm ▸ accepted0929
  · have eq : Disposition.positive (Fin.ofNat 779 295)=941 := by decide +kernel
    exact eq.symm ▸ accepted0941
  · have eq : Disposition.positive (Fin.ofNat 779 296)=942 := by decide +kernel
    exact eq.symm ▸ accepted0942
  · have eq : Disposition.positive (Fin.ofNat 779 297)=944 := by decide +kernel
    exact eq.symm ▸ accepted0944
  · have eq : Disposition.positive (Fin.ofNat 779 298)=945 := by decide +kernel
    exact eq.symm ▸ accepted0945
  · have eq : Disposition.positive (Fin.ofNat 779 299)=953 := by decide +kernel
    exact eq.symm ▸ accepted0953
  · have eq : Disposition.positive (Fin.ofNat 779 300)=956 := by decide +kernel
    exact eq.symm ▸ accepted0956
  · have eq : Disposition.positive (Fin.ofNat 779 301)=957 := by decide +kernel
    exact eq.symm ▸ accepted0957
  · have eq : Disposition.positive (Fin.ofNat 779 302)=958 := by decide +kernel
    exact eq.symm ▸ accepted0958
  · have eq : Disposition.positive (Fin.ofNat 779 303)=959 := by decide +kernel
    exact eq.symm ▸ accepted0959

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0960 : (catalogue 960).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0960 (catalogue 960) (by decide +kernel)
    PriceChecks.covered0960 PriceArithmetic.numeric0960

private theorem accepted0961 : (catalogue 961).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0961 (catalogue 961) (by decide +kernel)
    PriceChecks.covered0961 PriceArithmetic.numeric0961

private theorem accepted0965 : (catalogue 965).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0965 (catalogue 965) (by decide +kernel)
    PriceChecks.covered0965 PriceArithmetic.numeric0965

private theorem accepted0968 : (catalogue 968).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0968 (catalogue 968) (by decide +kernel)
    PriceChecks.covered0968 PriceArithmetic.numeric0968

private theorem accepted0969 : (catalogue 969).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0969 (catalogue 969) (by decide +kernel)
    PriceChecks.covered0969 PriceArithmetic.numeric0969

private theorem accepted0970 : (catalogue 970).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0970 (catalogue 970) (by decide +kernel)
    PriceChecks.covered0970 PriceArithmetic.numeric0970

private theorem accepted0972 : (catalogue 972).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0972 (catalogue 972) (by decide +kernel)
    PriceChecks.covered0972 PriceArithmetic.numeric0972

private theorem accepted0973 : (catalogue 973).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0973 (catalogue 973) (by decide +kernel)
    PriceChecks.covered0973 PriceArithmetic.numeric0973

private theorem accepted0974 : (catalogue 974).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0974 (catalogue 974) (by decide +kernel)
    PriceChecks.covered0974 PriceArithmetic.numeric0974

private theorem accepted0975 : (catalogue 975).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0975 (catalogue 975) (by decide +kernel)
    PriceChecks.covered0975 PriceArithmetic.numeric0975

private theorem accepted0976 : (catalogue 976).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0976 (catalogue 976) (by decide +kernel)
    PriceChecks.covered0976 PriceArithmetic.numeric0976

private theorem accepted0982 : (catalogue 982).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0982 (catalogue 982) (by decide +kernel)
    PriceChecks.covered0982 PriceArithmetic.numeric0982

private theorem accepted0987 : (catalogue 987).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0987 (catalogue 987) (by decide +kernel)
    PriceChecks.covered0987 PriceArithmetic.numeric0987

private theorem accepted0988 : (catalogue 988).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0988 (catalogue 988) (by decide +kernel)
    PriceChecks.covered0988 PriceArithmetic.numeric0988

private theorem accepted0989 : (catalogue 989).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0989 (catalogue 989) (by decide +kernel)
    PriceChecks.covered0989 PriceArithmetic.numeric0989

private theorem accepted0991 : (catalogue 991).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0991 (catalogue 991) (by decide +kernel)
    PriceChecks.covered0991 PriceArithmetic.numeric0991

theorem pricePart19 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (304+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 304)=960 := by decide +kernel
    exact eq.symm ▸ accepted0960
  · have eq : Disposition.positive (Fin.ofNat 779 305)=961 := by decide +kernel
    exact eq.symm ▸ accepted0961
  · have eq : Disposition.positive (Fin.ofNat 779 306)=965 := by decide +kernel
    exact eq.symm ▸ accepted0965
  · have eq : Disposition.positive (Fin.ofNat 779 307)=968 := by decide +kernel
    exact eq.symm ▸ accepted0968
  · have eq : Disposition.positive (Fin.ofNat 779 308)=969 := by decide +kernel
    exact eq.symm ▸ accepted0969
  · have eq : Disposition.positive (Fin.ofNat 779 309)=970 := by decide +kernel
    exact eq.symm ▸ accepted0970
  · have eq : Disposition.positive (Fin.ofNat 779 310)=972 := by decide +kernel
    exact eq.symm ▸ accepted0972
  · have eq : Disposition.positive (Fin.ofNat 779 311)=973 := by decide +kernel
    exact eq.symm ▸ accepted0973
  · have eq : Disposition.positive (Fin.ofNat 779 312)=974 := by decide +kernel
    exact eq.symm ▸ accepted0974
  · have eq : Disposition.positive (Fin.ofNat 779 313)=975 := by decide +kernel
    exact eq.symm ▸ accepted0975
  · have eq : Disposition.positive (Fin.ofNat 779 314)=976 := by decide +kernel
    exact eq.symm ▸ accepted0976
  · have eq : Disposition.positive (Fin.ofNat 779 315)=982 := by decide +kernel
    exact eq.symm ▸ accepted0982
  · have eq : Disposition.positive (Fin.ofNat 779 316)=987 := by decide +kernel
    exact eq.symm ▸ accepted0987
  · have eq : Disposition.positive (Fin.ofNat 779 317)=988 := by decide +kernel
    exact eq.symm ▸ accepted0988
  · have eq : Disposition.positive (Fin.ofNat 779 318)=989 := by decide +kernel
    exact eq.symm ▸ accepted0989
  · have eq : Disposition.positive (Fin.ofNat 779 319)=991 := by decide +kernel
    exact eq.symm ▸ accepted0991

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0992 : (catalogue 992).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0992 (catalogue 992) (by decide +kernel)
    PriceChecks.covered0992 PriceArithmetic.numeric0992

private theorem accepted0993 : (catalogue 993).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0993 (catalogue 993) (by decide +kernel)
    PriceChecks.covered0993 PriceArithmetic.numeric0993

private theorem accepted0994 : (catalogue 994).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0994 (catalogue 994) (by decide +kernel)
    PriceChecks.covered0994 PriceArithmetic.numeric0994

private theorem accepted0995 : (catalogue 995).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0995 (catalogue 995) (by decide +kernel)
    PriceChecks.covered0995 PriceArithmetic.numeric0995

private theorem accepted0996 : (catalogue 996).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0996 (catalogue 996) (by decide +kernel)
    PriceChecks.covered0996 PriceArithmetic.numeric0996

private theorem accepted0997 : (catalogue 997).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0997 (catalogue 997) (by decide +kernel)
    PriceChecks.covered0997 PriceArithmetic.numeric0997

private theorem accepted0998 : (catalogue 998).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0998 (catalogue 998) (by decide +kernel)
    PriceChecks.covered0998 PriceArithmetic.numeric0998

private theorem accepted1000 : (catalogue 1000).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1000 (catalogue 1000) (by decide +kernel)
    PriceChecks.covered1000 PriceArithmetic.numeric1000

private theorem accepted1001 : (catalogue 1001).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1001 (catalogue 1001) (by decide +kernel)
    PriceChecks.covered1001 PriceArithmetic.numeric1001

private theorem accepted1002 : (catalogue 1002).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1002 (catalogue 1002) (by decide +kernel)
    PriceChecks.covered1002 PriceArithmetic.numeric1002

private theorem accepted1003 : (catalogue 1003).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1003 (catalogue 1003) (by decide +kernel)
    PriceChecks.covered1003 PriceArithmetic.numeric1003

private theorem accepted1008 : (catalogue 1008).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1008 (catalogue 1008) (by decide +kernel)
    PriceChecks.covered1008 PriceArithmetic.numeric1008

private theorem accepted1011 : (catalogue 1011).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1011 (catalogue 1011) (by decide +kernel)
    PriceChecks.covered1011 PriceArithmetic.numeric1011

private theorem accepted1012 : (catalogue 1012).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1012 (catalogue 1012) (by decide +kernel)
    PriceChecks.covered1012 PriceArithmetic.numeric1012

private theorem accepted1013 : (catalogue 1013).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1013 (catalogue 1013) (by decide +kernel)
    PriceChecks.covered1013 PriceArithmetic.numeric1013

private theorem accepted1016 : (catalogue 1016).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1016 (catalogue 1016) (by decide +kernel)
    PriceChecks.covered1016 PriceArithmetic.numeric1016

theorem pricePart20 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (320+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 320)=992 := by decide +kernel
    exact eq.symm ▸ accepted0992
  · have eq : Disposition.positive (Fin.ofNat 779 321)=993 := by decide +kernel
    exact eq.symm ▸ accepted0993
  · have eq : Disposition.positive (Fin.ofNat 779 322)=994 := by decide +kernel
    exact eq.symm ▸ accepted0994
  · have eq : Disposition.positive (Fin.ofNat 779 323)=995 := by decide +kernel
    exact eq.symm ▸ accepted0995
  · have eq : Disposition.positive (Fin.ofNat 779 324)=996 := by decide +kernel
    exact eq.symm ▸ accepted0996
  · have eq : Disposition.positive (Fin.ofNat 779 325)=997 := by decide +kernel
    exact eq.symm ▸ accepted0997
  · have eq : Disposition.positive (Fin.ofNat 779 326)=998 := by decide +kernel
    exact eq.symm ▸ accepted0998
  · have eq : Disposition.positive (Fin.ofNat 779 327)=1000 := by decide +kernel
    exact eq.symm ▸ accepted1000
  · have eq : Disposition.positive (Fin.ofNat 779 328)=1001 := by decide +kernel
    exact eq.symm ▸ accepted1001
  · have eq : Disposition.positive (Fin.ofNat 779 329)=1002 := by decide +kernel
    exact eq.symm ▸ accepted1002
  · have eq : Disposition.positive (Fin.ofNat 779 330)=1003 := by decide +kernel
    exact eq.symm ▸ accepted1003
  · have eq : Disposition.positive (Fin.ofNat 779 331)=1008 := by decide +kernel
    exact eq.symm ▸ accepted1008
  · have eq : Disposition.positive (Fin.ofNat 779 332)=1011 := by decide +kernel
    exact eq.symm ▸ accepted1011
  · have eq : Disposition.positive (Fin.ofNat 779 333)=1012 := by decide +kernel
    exact eq.symm ▸ accepted1012
  · have eq : Disposition.positive (Fin.ofNat 779 334)=1013 := by decide +kernel
    exact eq.symm ▸ accepted1013
  · have eq : Disposition.positive (Fin.ofNat 779 335)=1016 := by decide +kernel
    exact eq.symm ▸ accepted1016

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1018 : (catalogue 1018).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1018 (catalogue 1018) (by decide +kernel)
    PriceChecks.covered1018 PriceArithmetic.numeric1018

private theorem accepted1020 : (catalogue 1020).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1020 (catalogue 1020) (by decide +kernel)
    PriceChecks.covered1020 PriceArithmetic.numeric1020

private theorem accepted1021 : (catalogue 1021).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1021 (catalogue 1021) (by decide +kernel)
    PriceChecks.covered1021 PriceArithmetic.numeric1021

private theorem accepted1022 : (catalogue 1022).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1022 (catalogue 1022) (by decide +kernel)
    PriceChecks.covered1022 PriceArithmetic.numeric1022

private theorem accepted1023 : (catalogue 1023).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1023 (catalogue 1023) (by decide +kernel)
    PriceChecks.covered1023 PriceArithmetic.numeric1023

private theorem accepted1024 : (catalogue 1024).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1024 (catalogue 1024) (by decide +kernel)
    PriceChecks.covered1024 PriceArithmetic.numeric1024

private theorem accepted1025 : (catalogue 1025).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1025 (catalogue 1025) (by decide +kernel)
    PriceChecks.covered1025 PriceArithmetic.numeric1025

private theorem accepted1027 : (catalogue 1027).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1027 (catalogue 1027) (by decide +kernel)
    PriceChecks.covered1027 PriceArithmetic.numeric1027

private theorem accepted1028 : (catalogue 1028).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1028 (catalogue 1028) (by decide +kernel)
    PriceChecks.covered1028 PriceArithmetic.numeric1028

private theorem accepted1030 : (catalogue 1030).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1030 (catalogue 1030) (by decide +kernel)
    PriceChecks.covered1030 PriceArithmetic.numeric1030

private theorem accepted1031 : (catalogue 1031).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1031 (catalogue 1031) (by decide +kernel)
    PriceChecks.covered1031 PriceArithmetic.numeric1031

private theorem accepted1033 : (catalogue 1033).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1033 (catalogue 1033) (by decide +kernel)
    PriceChecks.covered1033 PriceArithmetic.numeric1033

private theorem accepted1035 : (catalogue 1035).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1035 (catalogue 1035) (by decide +kernel)
    PriceChecks.covered1035 PriceArithmetic.numeric1035

private theorem accepted1036 : (catalogue 1036).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1036 (catalogue 1036) (by decide +kernel)
    PriceChecks.covered1036 PriceArithmetic.numeric1036

private theorem accepted1038 : (catalogue 1038).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1038 (catalogue 1038) (by decide +kernel)
    PriceChecks.covered1038 PriceArithmetic.numeric1038

private theorem accepted1039 : (catalogue 1039).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1039 (catalogue 1039) (by decide +kernel)
    PriceChecks.covered1039 PriceArithmetic.numeric1039

theorem pricePart21 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (336+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 336)=1018 := by decide +kernel
    exact eq.symm ▸ accepted1018
  · have eq : Disposition.positive (Fin.ofNat 779 337)=1020 := by decide +kernel
    exact eq.symm ▸ accepted1020
  · have eq : Disposition.positive (Fin.ofNat 779 338)=1021 := by decide +kernel
    exact eq.symm ▸ accepted1021
  · have eq : Disposition.positive (Fin.ofNat 779 339)=1022 := by decide +kernel
    exact eq.symm ▸ accepted1022
  · have eq : Disposition.positive (Fin.ofNat 779 340)=1023 := by decide +kernel
    exact eq.symm ▸ accepted1023
  · have eq : Disposition.positive (Fin.ofNat 779 341)=1024 := by decide +kernel
    exact eq.symm ▸ accepted1024
  · have eq : Disposition.positive (Fin.ofNat 779 342)=1025 := by decide +kernel
    exact eq.symm ▸ accepted1025
  · have eq : Disposition.positive (Fin.ofNat 779 343)=1027 := by decide +kernel
    exact eq.symm ▸ accepted1027
  · have eq : Disposition.positive (Fin.ofNat 779 344)=1028 := by decide +kernel
    exact eq.symm ▸ accepted1028
  · have eq : Disposition.positive (Fin.ofNat 779 345)=1030 := by decide +kernel
    exact eq.symm ▸ accepted1030
  · have eq : Disposition.positive (Fin.ofNat 779 346)=1031 := by decide +kernel
    exact eq.symm ▸ accepted1031
  · have eq : Disposition.positive (Fin.ofNat 779 347)=1033 := by decide +kernel
    exact eq.symm ▸ accepted1033
  · have eq : Disposition.positive (Fin.ofNat 779 348)=1035 := by decide +kernel
    exact eq.symm ▸ accepted1035
  · have eq : Disposition.positive (Fin.ofNat 779 349)=1036 := by decide +kernel
    exact eq.symm ▸ accepted1036
  · have eq : Disposition.positive (Fin.ofNat 779 350)=1038 := by decide +kernel
    exact eq.symm ▸ accepted1038
  · have eq : Disposition.positive (Fin.ofNat 779 351)=1039 := by decide +kernel
    exact eq.symm ▸ accepted1039

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1041 : (catalogue 1041).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1041 (catalogue 1041) (by decide +kernel)
    PriceChecks.covered1041 PriceArithmetic.numeric1041

private theorem accepted1042 : (catalogue 1042).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1042 (catalogue 1042) (by decide +kernel)
    PriceChecks.covered1042 PriceArithmetic.numeric1042

private theorem accepted1043 : (catalogue 1043).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1043 (catalogue 1043) (by decide +kernel)
    PriceChecks.covered1043 PriceArithmetic.numeric1043

private theorem accepted1044 : (catalogue 1044).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1044 (catalogue 1044) (by decide +kernel)
    PriceChecks.covered1044 PriceArithmetic.numeric1044

private theorem accepted1046 : (catalogue 1046).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1046 (catalogue 1046) (by decide +kernel)
    PriceChecks.covered1046 PriceArithmetic.numeric1046

private theorem accepted1049 : (catalogue 1049).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1049 (catalogue 1049) (by decide +kernel)
    PriceChecks.covered1049 PriceArithmetic.numeric1049

private theorem accepted1060 : (catalogue 1060).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1060 (catalogue 1060) (by decide +kernel)
    PriceChecks.covered1060 PriceArithmetic.numeric1060

private theorem accepted1065 : (catalogue 1065).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1065 (catalogue 1065) (by decide +kernel)
    PriceChecks.covered1065 PriceArithmetic.numeric1065

private theorem accepted1071 : (catalogue 1071).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1071 (catalogue 1071) (by decide +kernel)
    PriceChecks.covered1071 PriceArithmetic.numeric1071

private theorem accepted1086 : (catalogue 1086).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1086 (catalogue 1086) (by decide +kernel)
    PriceChecks.covered1086 PriceArithmetic.numeric1086

private theorem accepted1093 : (catalogue 1093).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1093 (catalogue 1093) (by decide +kernel)
    PriceChecks.covered1093 PriceArithmetic.numeric1093

private theorem accepted1094 : (catalogue 1094).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1094 (catalogue 1094) (by decide +kernel)
    PriceChecks.covered1094 PriceArithmetic.numeric1094

private theorem accepted1103 : (catalogue 1103).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1103 (catalogue 1103) (by decide +kernel)
    PriceChecks.covered1103 PriceArithmetic.numeric1103

private theorem accepted1122 : (catalogue 1122).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1122 (catalogue 1122) (by decide +kernel)
    PriceChecks.covered1122 PriceArithmetic.numeric1122

private theorem accepted1124 : (catalogue 1124).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1124 (catalogue 1124) (by decide +kernel)
    PriceChecks.covered1124 PriceArithmetic.numeric1124

private theorem accepted1125 : (catalogue 1125).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1125 (catalogue 1125) (by decide +kernel)
    PriceChecks.covered1125 PriceArithmetic.numeric1125

theorem pricePart22 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (352+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 352)=1041 := by decide +kernel
    exact eq.symm ▸ accepted1041
  · have eq : Disposition.positive (Fin.ofNat 779 353)=1042 := by decide +kernel
    exact eq.symm ▸ accepted1042
  · have eq : Disposition.positive (Fin.ofNat 779 354)=1043 := by decide +kernel
    exact eq.symm ▸ accepted1043
  · have eq : Disposition.positive (Fin.ofNat 779 355)=1044 := by decide +kernel
    exact eq.symm ▸ accepted1044
  · have eq : Disposition.positive (Fin.ofNat 779 356)=1046 := by decide +kernel
    exact eq.symm ▸ accepted1046
  · have eq : Disposition.positive (Fin.ofNat 779 357)=1049 := by decide +kernel
    exact eq.symm ▸ accepted1049
  · have eq : Disposition.positive (Fin.ofNat 779 358)=1060 := by decide +kernel
    exact eq.symm ▸ accepted1060
  · have eq : Disposition.positive (Fin.ofNat 779 359)=1065 := by decide +kernel
    exact eq.symm ▸ accepted1065
  · have eq : Disposition.positive (Fin.ofNat 779 360)=1071 := by decide +kernel
    exact eq.symm ▸ accepted1071
  · have eq : Disposition.positive (Fin.ofNat 779 361)=1086 := by decide +kernel
    exact eq.symm ▸ accepted1086
  · have eq : Disposition.positive (Fin.ofNat 779 362)=1093 := by decide +kernel
    exact eq.symm ▸ accepted1093
  · have eq : Disposition.positive (Fin.ofNat 779 363)=1094 := by decide +kernel
    exact eq.symm ▸ accepted1094
  · have eq : Disposition.positive (Fin.ofNat 779 364)=1103 := by decide +kernel
    exact eq.symm ▸ accepted1103
  · have eq : Disposition.positive (Fin.ofNat 779 365)=1122 := by decide +kernel
    exact eq.symm ▸ accepted1122
  · have eq : Disposition.positive (Fin.ofNat 779 366)=1124 := by decide +kernel
    exact eq.symm ▸ accepted1124
  · have eq : Disposition.positive (Fin.ofNat 779 367)=1125 := by decide +kernel
    exact eq.symm ▸ accepted1125

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1131 : (catalogue 1131).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1131 (catalogue 1131) (by decide +kernel)
    PriceChecks.covered1131 PriceArithmetic.numeric1131

private theorem accepted1133 : (catalogue 1133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1133 (catalogue 1133) (by decide +kernel)
    PriceChecks.covered1133 PriceArithmetic.numeric1133

private theorem accepted1134 : (catalogue 1134).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1134 (catalogue 1134) (by decide +kernel)
    PriceChecks.covered1134 PriceArithmetic.numeric1134

private theorem accepted1137 : (catalogue 1137).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1137 (catalogue 1137) (by decide +kernel)
    PriceChecks.covered1137 PriceArithmetic.numeric1137

private theorem accepted1141 : (catalogue 1141).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1141 (catalogue 1141) (by decide +kernel)
    PriceChecks.covered1141 PriceArithmetic.numeric1141

private theorem accepted1145 : (catalogue 1145).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1145 (catalogue 1145) (by decide +kernel)
    PriceChecks.covered1145 PriceArithmetic.numeric1145

private theorem accepted1146 : (catalogue 1146).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1146 (catalogue 1146) (by decide +kernel)
    PriceChecks.covered1146 PriceArithmetic.numeric1146

private theorem accepted1147 : (catalogue 1147).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1147 (catalogue 1147) (by decide +kernel)
    PriceChecks.covered1147 PriceArithmetic.numeric1147

private theorem accepted1158 : (catalogue 1158).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1158 (catalogue 1158) (by decide +kernel)
    PriceChecks.covered1158 PriceArithmetic.numeric1158

private theorem accepted1164 : (catalogue 1164).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1164 (catalogue 1164) (by decide +kernel)
    PriceChecks.covered1164 PriceArithmetic.numeric1164

private theorem accepted1188 : (catalogue 1188).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1188 (catalogue 1188) (by decide +kernel)
    PriceChecks.covered1188 PriceArithmetic.numeric1188

private theorem accepted1194 : (catalogue 1194).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1194 (catalogue 1194) (by decide +kernel)
    PriceChecks.covered1194 PriceArithmetic.numeric1194

private theorem accepted1203 : (catalogue 1203).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1203 (catalogue 1203) (by decide +kernel)
    PriceChecks.covered1203 PriceArithmetic.numeric1203

private theorem accepted1214 : (catalogue 1214).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1214 (catalogue 1214) (by decide +kernel)
    PriceChecks.covered1214 PriceArithmetic.numeric1214

private theorem accepted1215 : (catalogue 1215).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1215 (catalogue 1215) (by decide +kernel)
    PriceChecks.covered1215 PriceArithmetic.numeric1215

private theorem accepted1216 : (catalogue 1216).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1216 (catalogue 1216) (by decide +kernel)
    PriceChecks.covered1216 PriceArithmetic.numeric1216

theorem pricePart23 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (368+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 368)=1131 := by decide +kernel
    exact eq.symm ▸ accepted1131
  · have eq : Disposition.positive (Fin.ofNat 779 369)=1133 := by decide +kernel
    exact eq.symm ▸ accepted1133
  · have eq : Disposition.positive (Fin.ofNat 779 370)=1134 := by decide +kernel
    exact eq.symm ▸ accepted1134
  · have eq : Disposition.positive (Fin.ofNat 779 371)=1137 := by decide +kernel
    exact eq.symm ▸ accepted1137
  · have eq : Disposition.positive (Fin.ofNat 779 372)=1141 := by decide +kernel
    exact eq.symm ▸ accepted1141
  · have eq : Disposition.positive (Fin.ofNat 779 373)=1145 := by decide +kernel
    exact eq.symm ▸ accepted1145
  · have eq : Disposition.positive (Fin.ofNat 779 374)=1146 := by decide +kernel
    exact eq.symm ▸ accepted1146
  · have eq : Disposition.positive (Fin.ofNat 779 375)=1147 := by decide +kernel
    exact eq.symm ▸ accepted1147
  · have eq : Disposition.positive (Fin.ofNat 779 376)=1158 := by decide +kernel
    exact eq.symm ▸ accepted1158
  · have eq : Disposition.positive (Fin.ofNat 779 377)=1164 := by decide +kernel
    exact eq.symm ▸ accepted1164
  · have eq : Disposition.positive (Fin.ofNat 779 378)=1188 := by decide +kernel
    exact eq.symm ▸ accepted1188
  · have eq : Disposition.positive (Fin.ofNat 779 379)=1194 := by decide +kernel
    exact eq.symm ▸ accepted1194
  · have eq : Disposition.positive (Fin.ofNat 779 380)=1203 := by decide +kernel
    exact eq.symm ▸ accepted1203
  · have eq : Disposition.positive (Fin.ofNat 779 381)=1214 := by decide +kernel
    exact eq.symm ▸ accepted1214
  · have eq : Disposition.positive (Fin.ofNat 779 382)=1215 := by decide +kernel
    exact eq.symm ▸ accepted1215
  · have eq : Disposition.positive (Fin.ofNat 779 383)=1216 := by decide +kernel
    exact eq.symm ▸ accepted1216

end Levine.BookPair
