import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part004
import Levine.BookPairPriceArithmetic.Part006
import Levine.BookPairPriceArithmetic.Part010
import Levine.BookPairPriceArithmetic.Part011
import Levine.BookPairPriceArithmetic.Part016
import Levine.BookPairPriceArithmetic.Part017
import Levine.BookPairPriceArithmetic.Part022
import Levine.BookPairPriceChecks.Group000
import Levine.BookPairPriceChecks.Group001
import Levine.BookPairPriceChecks.Group002
import Levine.BookPairPriceChecks.Group003
import Levine.BookPairPriceChecks.Group004
import Levine.BookPairPriceChecks.Group005
import Levine.BookPairPriceChecks.Group006
import Levine.BookPairPriceChecks.Group007
import Levine.BookPairPriceChecks.Group008
import Levine.BookPairPriceChecks.Group009
import Levine.BookPairPriceChecks.Single016_00
import Levine.BookPairPriceChecks.Single017_00
import Levine.BookPairPriceChecks.Single018_00
import Levine.BookPairPriceChecks.Single019_00
import Levine.BookPairPriceChecks.Suffix011_00
import Levine.BookPairPriceChecks.Suffix016_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0000 : (catalogue 0).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0000 (catalogue 0) (by decide +kernel)
    PriceChecks.covered0000 PriceArithmetic.numeric0000

private theorem accepted0001 : (catalogue 1).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0001 (catalogue 1) (by decide +kernel)
    PriceChecks.covered0001 PriceArithmetic.numeric0001

private theorem accepted0002 : (catalogue 2).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0002 (catalogue 2) (by decide +kernel)
    PriceChecks.covered0002 PriceArithmetic.numeric0002

private theorem accepted0003 : (catalogue 3).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0003 (catalogue 3) (by decide +kernel)
    PriceChecks.covered0003 PriceArithmetic.numeric0003

private theorem accepted0004 : (catalogue 4).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0004 (catalogue 4) (by decide +kernel)
    PriceChecks.covered0004 PriceArithmetic.numeric0004

private theorem accepted0006 : (catalogue 6).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0006 (catalogue 6) (by decide +kernel)
    PriceChecks.covered0006 PriceArithmetic.numeric0006

private theorem accepted0007 : (catalogue 7).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0007 (catalogue 7) (by decide +kernel)
    PriceChecks.covered0007 PriceArithmetic.numeric0007

private theorem accepted0008 : (catalogue 8).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0008 (catalogue 8) (by decide +kernel)
    PriceChecks.covered0008 PriceArithmetic.numeric0008

private theorem accepted0009 : (catalogue 9).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0009 (catalogue 9) (by decide +kernel)
    PriceChecks.covered0009 PriceArithmetic.numeric0009

private theorem accepted0010 : (catalogue 10).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0010 (catalogue 10) (by decide +kernel)
    PriceChecks.covered0010 PriceArithmetic.numeric0010

private theorem accepted0011 : (catalogue 11).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0011 (catalogue 11) (by decide +kernel)
    PriceChecks.covered0011 PriceArithmetic.numeric0011

private theorem accepted0012 : (catalogue 12).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0012 (catalogue 12) (by decide +kernel)
    PriceChecks.covered0012 PriceArithmetic.numeric0012

private theorem accepted0013 : (catalogue 13).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0013 (catalogue 13) (by decide +kernel)
    PriceChecks.covered0013 PriceArithmetic.numeric0013

private theorem accepted0014 : (catalogue 14).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0014 (catalogue 14) (by decide +kernel)
    PriceChecks.covered0014 PriceArithmetic.numeric0014

private theorem accepted0015 : (catalogue 15).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0015 (catalogue 15) (by decide +kernel)
    PriceChecks.covered0015 PriceArithmetic.numeric0015

private theorem accepted0016 : (catalogue 16).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0016 (catalogue 16) (by decide +kernel)
    PriceChecks.covered0016 PriceArithmetic.numeric0016

theorem pricePart00 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (0+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 0)=0 := by decide +kernel
    exact eq.symm ▸ accepted0000
  · have eq : Disposition.positive (Fin.ofNat 779 1)=1 := by decide +kernel
    exact eq.symm ▸ accepted0001
  · have eq : Disposition.positive (Fin.ofNat 779 2)=2 := by decide +kernel
    exact eq.symm ▸ accepted0002
  · have eq : Disposition.positive (Fin.ofNat 779 3)=3 := by decide +kernel
    exact eq.symm ▸ accepted0003
  · have eq : Disposition.positive (Fin.ofNat 779 4)=4 := by decide +kernel
    exact eq.symm ▸ accepted0004
  · have eq : Disposition.positive (Fin.ofNat 779 5)=6 := by decide +kernel
    exact eq.symm ▸ accepted0006
  · have eq : Disposition.positive (Fin.ofNat 779 6)=7 := by decide +kernel
    exact eq.symm ▸ accepted0007
  · have eq : Disposition.positive (Fin.ofNat 779 7)=8 := by decide +kernel
    exact eq.symm ▸ accepted0008
  · have eq : Disposition.positive (Fin.ofNat 779 8)=9 := by decide +kernel
    exact eq.symm ▸ accepted0009
  · have eq : Disposition.positive (Fin.ofNat 779 9)=10 := by decide +kernel
    exact eq.symm ▸ accepted0010
  · have eq : Disposition.positive (Fin.ofNat 779 10)=11 := by decide +kernel
    exact eq.symm ▸ accepted0011
  · have eq : Disposition.positive (Fin.ofNat 779 11)=12 := by decide +kernel
    exact eq.symm ▸ accepted0012
  · have eq : Disposition.positive (Fin.ofNat 779 12)=13 := by decide +kernel
    exact eq.symm ▸ accepted0013
  · have eq : Disposition.positive (Fin.ofNat 779 13)=14 := by decide +kernel
    exact eq.symm ▸ accepted0014
  · have eq : Disposition.positive (Fin.ofNat 779 14)=15 := by decide +kernel
    exact eq.symm ▸ accepted0015
  · have eq : Disposition.positive (Fin.ofNat 779 15)=16 := by decide +kernel
    exact eq.symm ▸ accepted0016

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0017 : (catalogue 17).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0017 (catalogue 17) (by decide +kernel)
    PriceChecks.covered0017 PriceArithmetic.numeric0017

private theorem accepted0018 : (catalogue 18).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0018 (catalogue 18) (by decide +kernel)
    PriceChecks.covered0018 PriceArithmetic.numeric0018

private theorem accepted0019 : (catalogue 19).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0019 (catalogue 19) (by decide +kernel)
    PriceChecks.covered0019 PriceArithmetic.numeric0019

private theorem accepted0020 : (catalogue 20).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0020 (catalogue 20) (by decide +kernel)
    PriceChecks.covered0020 PriceArithmetic.numeric0020

private theorem accepted0021 : (catalogue 21).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0021 (catalogue 21) (by decide +kernel)
    PriceChecks.covered0021 PriceArithmetic.numeric0021

private theorem accepted0022 : (catalogue 22).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0022 (catalogue 22) (by decide +kernel)
    PriceChecks.covered0022 PriceArithmetic.numeric0022

private theorem accepted0023 : (catalogue 23).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0023 (catalogue 23) (by decide +kernel)
    PriceChecks.covered0023 PriceArithmetic.numeric0023

private theorem accepted0024 : (catalogue 24).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0024 (catalogue 24) (by decide +kernel)
    PriceChecks.covered0024 PriceArithmetic.numeric0024

private theorem accepted0025 : (catalogue 25).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0025 (catalogue 25) (by decide +kernel)
    PriceChecks.covered0025 PriceArithmetic.numeric0025

private theorem accepted0026 : (catalogue 26).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0026 (catalogue 26) (by decide +kernel)
    PriceChecks.covered0026 PriceArithmetic.numeric0026

private theorem accepted0027 : (catalogue 27).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0027 (catalogue 27) (by decide +kernel)
    PriceChecks.covered0027 PriceArithmetic.numeric0027

private theorem accepted0028 : (catalogue 28).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0028 (catalogue 28) (by decide +kernel)
    PriceChecks.covered0028 PriceArithmetic.numeric0028

private theorem accepted0029 : (catalogue 29).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0029 (catalogue 29) (by decide +kernel)
    PriceChecks.covered0029 PriceArithmetic.numeric0029

private theorem accepted0030 : (catalogue 30).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0030 (catalogue 30) (by decide +kernel)
    PriceChecks.covered0030 PriceArithmetic.numeric0030

private theorem accepted0031 : (catalogue 31).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0031 (catalogue 31) (by decide +kernel)
    PriceChecks.covered0031 PriceArithmetic.numeric0031

private theorem accepted0032 : (catalogue 32).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0032 (catalogue 32) (by decide +kernel)
    PriceChecks.covered0032 PriceArithmetic.numeric0032

theorem pricePart01 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (16+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 16)=17 := by decide +kernel
    exact eq.symm ▸ accepted0017
  · have eq : Disposition.positive (Fin.ofNat 779 17)=18 := by decide +kernel
    exact eq.symm ▸ accepted0018
  · have eq : Disposition.positive (Fin.ofNat 779 18)=19 := by decide +kernel
    exact eq.symm ▸ accepted0019
  · have eq : Disposition.positive (Fin.ofNat 779 19)=20 := by decide +kernel
    exact eq.symm ▸ accepted0020
  · have eq : Disposition.positive (Fin.ofNat 779 20)=21 := by decide +kernel
    exact eq.symm ▸ accepted0021
  · have eq : Disposition.positive (Fin.ofNat 779 21)=22 := by decide +kernel
    exact eq.symm ▸ accepted0022
  · have eq : Disposition.positive (Fin.ofNat 779 22)=23 := by decide +kernel
    exact eq.symm ▸ accepted0023
  · have eq : Disposition.positive (Fin.ofNat 779 23)=24 := by decide +kernel
    exact eq.symm ▸ accepted0024
  · have eq : Disposition.positive (Fin.ofNat 779 24)=25 := by decide +kernel
    exact eq.symm ▸ accepted0025
  · have eq : Disposition.positive (Fin.ofNat 779 25)=26 := by decide +kernel
    exact eq.symm ▸ accepted0026
  · have eq : Disposition.positive (Fin.ofNat 779 26)=27 := by decide +kernel
    exact eq.symm ▸ accepted0027
  · have eq : Disposition.positive (Fin.ofNat 779 27)=28 := by decide +kernel
    exact eq.symm ▸ accepted0028
  · have eq : Disposition.positive (Fin.ofNat 779 28)=29 := by decide +kernel
    exact eq.symm ▸ accepted0029
  · have eq : Disposition.positive (Fin.ofNat 779 29)=30 := by decide +kernel
    exact eq.symm ▸ accepted0030
  · have eq : Disposition.positive (Fin.ofNat 779 30)=31 := by decide +kernel
    exact eq.symm ▸ accepted0031
  · have eq : Disposition.positive (Fin.ofNat 779 31)=32 := by decide +kernel
    exact eq.symm ▸ accepted0032

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0033 : (catalogue 33).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0033 (catalogue 33) (by decide +kernel)
    PriceChecks.covered0033 PriceArithmetic.numeric0033

private theorem accepted0034 : (catalogue 34).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0034 (catalogue 34) (by decide +kernel)
    PriceChecks.covered0034 PriceArithmetic.numeric0034

private theorem accepted0035 : (catalogue 35).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0035 (catalogue 35) (by decide +kernel)
    PriceChecks.covered0035 PriceArithmetic.numeric0035

private theorem accepted0036 : (catalogue 36).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0036 (catalogue 36) (by decide +kernel)
    PriceChecks.covered0036 PriceArithmetic.numeric0036

private theorem accepted0037 : (catalogue 37).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0037 (catalogue 37) (by decide +kernel)
    PriceChecks.covered0037 PriceArithmetic.numeric0037

private theorem accepted0038 : (catalogue 38).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0038 (catalogue 38) (by decide +kernel)
    PriceChecks.covered0038 PriceArithmetic.numeric0038

private theorem accepted0039 : (catalogue 39).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0039 (catalogue 39) (by decide +kernel)
    PriceChecks.covered0039 PriceArithmetic.numeric0039

private theorem accepted0040 : (catalogue 40).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0040 (catalogue 40) (by decide +kernel)
    PriceChecks.covered0040 PriceArithmetic.numeric0040

private theorem accepted0041 : (catalogue 41).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0041 (catalogue 41) (by decide +kernel)
    PriceChecks.covered0041 PriceArithmetic.numeric0041

private theorem accepted0042 : (catalogue 42).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0042 (catalogue 42) (by decide +kernel)
    PriceChecks.covered0042 PriceArithmetic.numeric0042

private theorem accepted0043 : (catalogue 43).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0043 (catalogue 43) (by decide +kernel)
    PriceChecks.covered0043 PriceArithmetic.numeric0043

private theorem accepted0044 : (catalogue 44).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0044 (catalogue 44) (by decide +kernel)
    PriceChecks.covered0044 PriceArithmetic.numeric0044

private theorem accepted0045 : (catalogue 45).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0045 (catalogue 45) (by decide +kernel)
    PriceChecks.covered0045 PriceArithmetic.numeric0045

private theorem accepted0046 : (catalogue 46).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0046 (catalogue 46) (by decide +kernel)
    PriceChecks.covered0046 PriceArithmetic.numeric0046

private theorem accepted0047 : (catalogue 47).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0047 (catalogue 47) (by decide +kernel)
    PriceChecks.covered0047 PriceArithmetic.numeric0047

private theorem accepted0048 : (catalogue 48).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0048 (catalogue 48) (by decide +kernel)
    PriceChecks.covered0048 PriceArithmetic.numeric0048

theorem pricePart02 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (32+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 32)=33 := by decide +kernel
    exact eq.symm ▸ accepted0033
  · have eq : Disposition.positive (Fin.ofNat 779 33)=34 := by decide +kernel
    exact eq.symm ▸ accepted0034
  · have eq : Disposition.positive (Fin.ofNat 779 34)=35 := by decide +kernel
    exact eq.symm ▸ accepted0035
  · have eq : Disposition.positive (Fin.ofNat 779 35)=36 := by decide +kernel
    exact eq.symm ▸ accepted0036
  · have eq : Disposition.positive (Fin.ofNat 779 36)=37 := by decide +kernel
    exact eq.symm ▸ accepted0037
  · have eq : Disposition.positive (Fin.ofNat 779 37)=38 := by decide +kernel
    exact eq.symm ▸ accepted0038
  · have eq : Disposition.positive (Fin.ofNat 779 38)=39 := by decide +kernel
    exact eq.symm ▸ accepted0039
  · have eq : Disposition.positive (Fin.ofNat 779 39)=40 := by decide +kernel
    exact eq.symm ▸ accepted0040
  · have eq : Disposition.positive (Fin.ofNat 779 40)=41 := by decide +kernel
    exact eq.symm ▸ accepted0041
  · have eq : Disposition.positive (Fin.ofNat 779 41)=42 := by decide +kernel
    exact eq.symm ▸ accepted0042
  · have eq : Disposition.positive (Fin.ofNat 779 42)=43 := by decide +kernel
    exact eq.symm ▸ accepted0043
  · have eq : Disposition.positive (Fin.ofNat 779 43)=44 := by decide +kernel
    exact eq.symm ▸ accepted0044
  · have eq : Disposition.positive (Fin.ofNat 779 44)=45 := by decide +kernel
    exact eq.symm ▸ accepted0045
  · have eq : Disposition.positive (Fin.ofNat 779 45)=46 := by decide +kernel
    exact eq.symm ▸ accepted0046
  · have eq : Disposition.positive (Fin.ofNat 779 46)=47 := by decide +kernel
    exact eq.symm ▸ accepted0047
  · have eq : Disposition.positive (Fin.ofNat 779 47)=48 := by decide +kernel
    exact eq.symm ▸ accepted0048

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0049 : (catalogue 49).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0049 (catalogue 49) (by decide +kernel)
    PriceChecks.covered0049 PriceArithmetic.numeric0049

private theorem accepted0052 : (catalogue 52).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0052 (catalogue 52) (by decide +kernel)
    PriceChecks.covered0052 PriceArithmetic.numeric0052

private theorem accepted0053 : (catalogue 53).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0053 (catalogue 53) (by decide +kernel)
    PriceChecks.covered0053 PriceArithmetic.numeric0053

private theorem accepted0054 : (catalogue 54).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0054 (catalogue 54) (by decide +kernel)
    PriceChecks.covered0054 PriceArithmetic.numeric0054

private theorem accepted0055 : (catalogue 55).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0055 (catalogue 55) (by decide +kernel)
    PriceChecks.covered0055 PriceArithmetic.numeric0055

private theorem accepted0056 : (catalogue 56).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0056 (catalogue 56) (by decide +kernel)
    PriceChecks.covered0056 PriceArithmetic.numeric0056

private theorem accepted0057 : (catalogue 57).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0057 (catalogue 57) (by decide +kernel)
    PriceChecks.covered0057 PriceArithmetic.numeric0057

private theorem accepted0058 : (catalogue 58).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0058 (catalogue 58) (by decide +kernel)
    PriceChecks.covered0058 PriceArithmetic.numeric0058

private theorem accepted0059 : (catalogue 59).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0059 (catalogue 59) (by decide +kernel)
    PriceChecks.covered0059 PriceArithmetic.numeric0059

private theorem accepted0060 : (catalogue 60).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0060 (catalogue 60) (by decide +kernel)
    PriceChecks.covered0060 PriceArithmetic.numeric0060

private theorem accepted0061 : (catalogue 61).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0061 (catalogue 61) (by decide +kernel)
    PriceChecks.covered0061 PriceArithmetic.numeric0061

private theorem accepted0062 : (catalogue 62).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0062 (catalogue 62) (by decide +kernel)
    PriceChecks.covered0062 PriceArithmetic.numeric0062

private theorem accepted0063 : (catalogue 63).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0063 (catalogue 63) (by decide +kernel)
    PriceChecks.covered0063 PriceArithmetic.numeric0063

private theorem accepted0064 : (catalogue 64).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0064 (catalogue 64) (by decide +kernel)
    PriceChecks.covered0064 PriceArithmetic.numeric0064

private theorem accepted0065 : (catalogue 65).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0065 (catalogue 65) (by decide +kernel)
    PriceChecks.covered0065 PriceArithmetic.numeric0065

private theorem accepted0066 : (catalogue 66).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0066 (catalogue 66) (by decide +kernel)
    PriceChecks.covered0066 PriceArithmetic.numeric0066

theorem pricePart03 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (48+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 48)=49 := by decide +kernel
    exact eq.symm ▸ accepted0049
  · have eq : Disposition.positive (Fin.ofNat 779 49)=52 := by decide +kernel
    exact eq.symm ▸ accepted0052
  · have eq : Disposition.positive (Fin.ofNat 779 50)=53 := by decide +kernel
    exact eq.symm ▸ accepted0053
  · have eq : Disposition.positive (Fin.ofNat 779 51)=54 := by decide +kernel
    exact eq.symm ▸ accepted0054
  · have eq : Disposition.positive (Fin.ofNat 779 52)=55 := by decide +kernel
    exact eq.symm ▸ accepted0055
  · have eq : Disposition.positive (Fin.ofNat 779 53)=56 := by decide +kernel
    exact eq.symm ▸ accepted0056
  · have eq : Disposition.positive (Fin.ofNat 779 54)=57 := by decide +kernel
    exact eq.symm ▸ accepted0057
  · have eq : Disposition.positive (Fin.ofNat 779 55)=58 := by decide +kernel
    exact eq.symm ▸ accepted0058
  · have eq : Disposition.positive (Fin.ofNat 779 56)=59 := by decide +kernel
    exact eq.symm ▸ accepted0059
  · have eq : Disposition.positive (Fin.ofNat 779 57)=60 := by decide +kernel
    exact eq.symm ▸ accepted0060
  · have eq : Disposition.positive (Fin.ofNat 779 58)=61 := by decide +kernel
    exact eq.symm ▸ accepted0061
  · have eq : Disposition.positive (Fin.ofNat 779 59)=62 := by decide +kernel
    exact eq.symm ▸ accepted0062
  · have eq : Disposition.positive (Fin.ofNat 779 60)=63 := by decide +kernel
    exact eq.symm ▸ accepted0063
  · have eq : Disposition.positive (Fin.ofNat 779 61)=64 := by decide +kernel
    exact eq.symm ▸ accepted0064
  · have eq : Disposition.positive (Fin.ofNat 779 62)=65 := by decide +kernel
    exact eq.symm ▸ accepted0065
  · have eq : Disposition.positive (Fin.ofNat 779 63)=66 := by decide +kernel
    exact eq.symm ▸ accepted0066

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0067 : (catalogue 67).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0067 (catalogue 67) (by decide +kernel)
    PriceChecks.covered0067 PriceArithmetic.numeric0067

private theorem accepted0068 : (catalogue 68).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0068 (catalogue 68) (by decide +kernel)
    PriceChecks.covered0068 PriceArithmetic.numeric0068

private theorem accepted0069 : (catalogue 69).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0069 (catalogue 69) (by decide +kernel)
    PriceChecks.covered0069 PriceArithmetic.numeric0069

private theorem accepted0070 : (catalogue 70).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0070 (catalogue 70) (by decide +kernel)
    PriceChecks.covered0070 PriceArithmetic.numeric0070

private theorem accepted0071 : (catalogue 71).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0071 (catalogue 71) (by decide +kernel)
    PriceChecks.covered0071 PriceArithmetic.numeric0071

private theorem accepted0072 : (catalogue 72).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0072 (catalogue 72) (by decide +kernel)
    PriceChecks.covered0072 PriceArithmetic.numeric0072

private theorem accepted0074 : (catalogue 74).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0074 (catalogue 74) (by decide +kernel)
    PriceChecks.covered0074 PriceArithmetic.numeric0074

private theorem accepted0075 : (catalogue 75).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0075 (catalogue 75) (by decide +kernel)
    PriceChecks.covered0075 PriceArithmetic.numeric0075

private theorem accepted0076 : (catalogue 76).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0076 (catalogue 76) (by decide +kernel)
    PriceChecks.covered0076 PriceArithmetic.numeric0076

private theorem accepted0077 : (catalogue 77).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0077 (catalogue 77) (by decide +kernel)
    PriceChecks.covered0077 PriceArithmetic.numeric0077

private theorem accepted0079 : (catalogue 79).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0079 (catalogue 79) (by decide +kernel)
    PriceChecks.covered0079 PriceArithmetic.numeric0079

private theorem accepted0081 : (catalogue 81).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0081 (catalogue 81) (by decide +kernel)
    PriceChecks.covered0081 PriceArithmetic.numeric0081

private theorem accepted0082 : (catalogue 82).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0082 (catalogue 82) (by decide +kernel)
    PriceChecks.covered0082 PriceArithmetic.numeric0082

private theorem accepted0083 : (catalogue 83).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0083 (catalogue 83) (by decide +kernel)
    PriceChecks.covered0083 PriceArithmetic.numeric0083

private theorem accepted0084 : (catalogue 84).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0084 (catalogue 84) (by decide +kernel)
    PriceChecks.covered0084 PriceArithmetic.numeric0084

private theorem accepted0086 : (catalogue 86).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0086 (catalogue 86) (by decide +kernel)
    PriceChecks.covered0086 PriceArithmetic.numeric0086

theorem pricePart04 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (64+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 64)=67 := by decide +kernel
    exact eq.symm ▸ accepted0067
  · have eq : Disposition.positive (Fin.ofNat 779 65)=68 := by decide +kernel
    exact eq.symm ▸ accepted0068
  · have eq : Disposition.positive (Fin.ofNat 779 66)=69 := by decide +kernel
    exact eq.symm ▸ accepted0069
  · have eq : Disposition.positive (Fin.ofNat 779 67)=70 := by decide +kernel
    exact eq.symm ▸ accepted0070
  · have eq : Disposition.positive (Fin.ofNat 779 68)=71 := by decide +kernel
    exact eq.symm ▸ accepted0071
  · have eq : Disposition.positive (Fin.ofNat 779 69)=72 := by decide +kernel
    exact eq.symm ▸ accepted0072
  · have eq : Disposition.positive (Fin.ofNat 779 70)=74 := by decide +kernel
    exact eq.symm ▸ accepted0074
  · have eq : Disposition.positive (Fin.ofNat 779 71)=75 := by decide +kernel
    exact eq.symm ▸ accepted0075
  · have eq : Disposition.positive (Fin.ofNat 779 72)=76 := by decide +kernel
    exact eq.symm ▸ accepted0076
  · have eq : Disposition.positive (Fin.ofNat 779 73)=77 := by decide +kernel
    exact eq.symm ▸ accepted0077
  · have eq : Disposition.positive (Fin.ofNat 779 74)=79 := by decide +kernel
    exact eq.symm ▸ accepted0079
  · have eq : Disposition.positive (Fin.ofNat 779 75)=81 := by decide +kernel
    exact eq.symm ▸ accepted0081
  · have eq : Disposition.positive (Fin.ofNat 779 76)=82 := by decide +kernel
    exact eq.symm ▸ accepted0082
  · have eq : Disposition.positive (Fin.ofNat 779 77)=83 := by decide +kernel
    exact eq.symm ▸ accepted0083
  · have eq : Disposition.positive (Fin.ofNat 779 78)=84 := by decide +kernel
    exact eq.symm ▸ accepted0084
  · have eq : Disposition.positive (Fin.ofNat 779 79)=86 := by decide +kernel
    exact eq.symm ▸ accepted0086

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0087 : (catalogue 87).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0087 (catalogue 87) (by decide +kernel)
    PriceChecks.covered0087 PriceArithmetic.numeric0087

private theorem accepted0088 : (catalogue 88).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0088 (catalogue 88) (by decide +kernel)
    PriceChecks.covered0088 PriceArithmetic.numeric0088

private theorem accepted0089 : (catalogue 89).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0089 (catalogue 89) (by decide +kernel)
    PriceChecks.covered0089 PriceArithmetic.numeric0089

private theorem accepted0090 : (catalogue 90).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0090 (catalogue 90) (by decide +kernel)
    PriceChecks.covered0090 PriceArithmetic.numeric0090

private theorem accepted0091 : (catalogue 91).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0091 (catalogue 91) (by decide +kernel)
    PriceChecks.covered0091 PriceArithmetic.numeric0091

private theorem accepted0092 : (catalogue 92).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0092 (catalogue 92) (by decide +kernel)
    PriceChecks.covered0092 PriceArithmetic.numeric0092

private theorem accepted0093 : (catalogue 93).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0093 (catalogue 93) (by decide +kernel)
    PriceChecks.covered0093 PriceArithmetic.numeric0093

private theorem accepted0094 : (catalogue 94).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0094 (catalogue 94) (by decide +kernel)
    PriceChecks.covered0094 PriceArithmetic.numeric0094

private theorem accepted0095 : (catalogue 95).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0095 (catalogue 95) (by decide +kernel)
    PriceChecks.covered0095 PriceArithmetic.numeric0095

private theorem accepted0098 : (catalogue 98).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0098 (catalogue 98) (by decide +kernel)
    PriceChecks.covered0098 PriceArithmetic.numeric0098

private theorem accepted0099 : (catalogue 99).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0099 (catalogue 99) (by decide +kernel)
    PriceChecks.covered0099 PriceArithmetic.numeric0099

private theorem accepted0100 : (catalogue 100).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0100 (catalogue 100) (by decide +kernel)
    PriceChecks.covered0100 PriceArithmetic.numeric0100

private theorem accepted0101 : (catalogue 101).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0101 (catalogue 101) (by decide +kernel)
    PriceChecks.covered0101 PriceArithmetic.numeric0101

private theorem accepted0102 : (catalogue 102).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0102 (catalogue 102) (by decide +kernel)
    PriceChecks.covered0102 PriceArithmetic.numeric0102

private theorem accepted0103 : (catalogue 103).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0103 (catalogue 103) (by decide +kernel)
    PriceChecks.covered0103 PriceArithmetic.numeric0103

private theorem accepted0104 : (catalogue 104).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0104 (catalogue 104) (by decide +kernel)
    PriceChecks.covered0104 PriceArithmetic.numeric0104

theorem pricePart05 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (80+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 80)=87 := by decide +kernel
    exact eq.symm ▸ accepted0087
  · have eq : Disposition.positive (Fin.ofNat 779 81)=88 := by decide +kernel
    exact eq.symm ▸ accepted0088
  · have eq : Disposition.positive (Fin.ofNat 779 82)=89 := by decide +kernel
    exact eq.symm ▸ accepted0089
  · have eq : Disposition.positive (Fin.ofNat 779 83)=90 := by decide +kernel
    exact eq.symm ▸ accepted0090
  · have eq : Disposition.positive (Fin.ofNat 779 84)=91 := by decide +kernel
    exact eq.symm ▸ accepted0091
  · have eq : Disposition.positive (Fin.ofNat 779 85)=92 := by decide +kernel
    exact eq.symm ▸ accepted0092
  · have eq : Disposition.positive (Fin.ofNat 779 86)=93 := by decide +kernel
    exact eq.symm ▸ accepted0093
  · have eq : Disposition.positive (Fin.ofNat 779 87)=94 := by decide +kernel
    exact eq.symm ▸ accepted0094
  · have eq : Disposition.positive (Fin.ofNat 779 88)=95 := by decide +kernel
    exact eq.symm ▸ accepted0095
  · have eq : Disposition.positive (Fin.ofNat 779 89)=98 := by decide +kernel
    exact eq.symm ▸ accepted0098
  · have eq : Disposition.positive (Fin.ofNat 779 90)=99 := by decide +kernel
    exact eq.symm ▸ accepted0099
  · have eq : Disposition.positive (Fin.ofNat 779 91)=100 := by decide +kernel
    exact eq.symm ▸ accepted0100
  · have eq : Disposition.positive (Fin.ofNat 779 92)=101 := by decide +kernel
    exact eq.symm ▸ accepted0101
  · have eq : Disposition.positive (Fin.ofNat 779 93)=102 := by decide +kernel
    exact eq.symm ▸ accepted0102
  · have eq : Disposition.positive (Fin.ofNat 779 94)=103 := by decide +kernel
    exact eq.symm ▸ accepted0103
  · have eq : Disposition.positive (Fin.ofNat 779 95)=104 := by decide +kernel
    exact eq.symm ▸ accepted0104

end Levine.BookPair
