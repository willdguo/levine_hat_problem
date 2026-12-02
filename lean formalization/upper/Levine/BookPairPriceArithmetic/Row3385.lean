import Levine.BookPairArithmetic
import Levine.BookPairCatalogue
import Levine.BookPairPriceData.Part058

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxHeartbeats 180000000
set_option maxRecDepth 65536

private theorem bledger3385_0000 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 0=true := by decide +kernel

private theorem bledger3385_0001 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 1=true := by decide +kernel

private theorem bledger3385_0002 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 2=true := by decide +kernel

private theorem bledger3385_0003 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 3=true := by decide +kernel

private theorem bledger3385_0004 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 4=true := by decide +kernel

private theorem bledger3385_0005 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 5=true := by decide +kernel

private theorem bledger3385_0006 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 6=true := by decide +kernel

private theorem bledger3385_0007 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 7=true := by decide +kernel

private theorem bledger3385_0008 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 8=true := by decide +kernel

private theorem bledger3385_0009 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 9=true := by decide +kernel

private theorem bledger3385_0010 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 10=true := by decide +kernel

private theorem bledger3385_0011 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 11=true := by decide +kernel

private theorem bledger3385_0012 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 12=true := by decide +kernel

private theorem bledger3385_0013 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 13=true := by decide +kernel

private theorem bledger3385_0014 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 14=true := by decide +kernel

private theorem bledger3385_0015 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 15=true := by decide +kernel

private theorem bledger3385_0016 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 16=true := by decide +kernel

private theorem bledger3385_0017 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 17=true := by decide +kernel

private theorem bledger3385_0018 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 18=true := by decide +kernel

private theorem bledger3385_0019 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 19=true := by decide +kernel

private theorem bledger3385_0020 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 20=true := by decide +kernel

private theorem bledger3385_0021 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 21=true := by decide +kernel

private theorem bledger3385_0022 : Arithmetic.window (catalogue 3385) PriceData.ledger3385 32 22=true := by decide +kernel

theorem numeric3385 (i : Fin PriceData.ledger3385.ticketCount) :
    Supported (catalogue 3385) (PriceData.ledger3385.ticket i).terms
      (PriceData.ledger3385.ticket i).price (PriceData.ledger3385.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 32 23 (by decide) (by decide +kernel) _ i
  intro k
  fin_cases k
  · exact bledger3385_0000
  · exact bledger3385_0001
  · exact bledger3385_0002
  · exact bledger3385_0003
  · exact bledger3385_0004
  · exact bledger3385_0005
  · exact bledger3385_0006
  · exact bledger3385_0007
  · exact bledger3385_0008
  · exact bledger3385_0009
  · exact bledger3385_0010
  · exact bledger3385_0011
  · exact bledger3385_0012
  · exact bledger3385_0013
  · exact bledger3385_0014
  · exact bledger3385_0015
  · exact bledger3385_0016
  · exact bledger3385_0017
  · exact bledger3385_0018
  · exact bledger3385_0019
  · exact bledger3385_0020
  · exact bledger3385_0021
  · exact bledger3385_0022

end Levine.BookPair.PriceArithmetic
