import Levine.BookSingles.Tables
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Singles

set_option maxHeartbeats 20000000
set_option maxRecDepth 65536

private theorem part0 : block 1 0 0=true := by kernel_check_true
private theorem part1 : block 1 0 1=true := by kernel_check_true
private theorem part2 : block 1 0 2=true := by kernel_check_true
private theorem part3 : block 1 0 3=true := by kernel_check_true
private theorem part4 : block 1 0 4=true := by kernel_check_true
private theorem part5 : block 1 0 5=true := by kernel_check_true
private theorem part6 : block 1 0 6=true := by kernel_check_true
private theorem part7 : block 1 0 7=true := by kernel_check_true
private theorem part8 : block 1 0 8=true := by kernel_check_true
private theorem part9 : block 1 0 9=true := by kernel_check_true
private theorem part10 : block 1 0 10=true := by kernel_check_true
private theorem part11 : block 1 0 11=true := by kernel_check_true
private theorem part12 : block 1 0 12=true := by kernel_check_true
private theorem part13 : block 1 0 13=true := by kernel_check_true
private theorem part14 : block 1 0 14=true := by kernel_check_true
private theorem part15 : block 1 0 15=true := by kernel_check_true

theorem check10 : ∀ r,menu.check template 1 0 r=true := by
  apply recover
  intro b
  fin_cases b
  · exact part0
  · exact part1
  · exact part2
  · exact part3
  · exact part4
  · exact part5
  · exact part6
  · exact part7
  · exact part8
  · exact part9
  · exact part10
  · exact part11
  · exact part12
  · exact part13
  · exact part14
  · exact part15

end Levine.BookPair.Singles
