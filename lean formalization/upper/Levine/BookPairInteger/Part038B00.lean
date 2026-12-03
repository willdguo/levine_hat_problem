import Levine.BookPairNumbers.Part038
import Levine.BookPairPriceData.Part038

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w0862_0000 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 0=true := by decide +kernel

private theorem w0862_0001 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 1=true := by decide +kernel

private theorem w0862_0002 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 2=true := by decide +kernel

private theorem w0862_0003 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 3=true := by decide +kernel

private theorem w0862_0004 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 4=true := by decide +kernel

private theorem w0862_0005 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 5=true := by decide +kernel

private theorem w0862_0006 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 6=true := by decide +kernel

private theorem w0862_0007 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 7=true := by decide +kernel

theorem batch0862_0000 : Machine.batch 8 0 Numbers.base0862 PriceData.ledger0862 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0862_0000) w0862_0001) w0862_0002) w0862_0003) w0862_0004) w0862_0005) w0862_0006) w0862_0007)

private theorem w0839_0000 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 0=true := by decide +kernel

private theorem w0839_0001 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 1=true := by decide +kernel

private theorem w0839_0002 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 2=true := by decide +kernel

private theorem w0839_0003 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 3=true := by decide +kernel

private theorem w0839_0004 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 4=true := by decide +kernel

private theorem w0839_0005 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 5=true := by decide +kernel

private theorem w0839_0006 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 6=true := by decide +kernel

private theorem w0839_0007 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 7=true := by decide +kernel

theorem batch0839_0000 : Machine.batch 9 0 Numbers.base0839 PriceData.ledger0839 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0839_0000) w0839_0001) w0839_0002) w0839_0003) w0839_0004) w0839_0005) w0839_0006) w0839_0007)

private theorem w0753_0000 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 0=true := by decide +kernel

private theorem w0753_0001 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 1=true := by decide +kernel

private theorem w0753_0002 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 2=true := by decide +kernel

private theorem w0753_0003 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 3=true := by decide +kernel

private theorem w0753_0004 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 4=true := by decide +kernel

private theorem w0753_0005 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 5=true := by decide +kernel

private theorem w0753_0006 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 6=true := by decide +kernel

private theorem w0753_0007 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 7=true := by decide +kernel

private theorem w0753_0008 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 8=true := by decide +kernel

theorem batch0753_0000 : Machine.batch 9 0 Numbers.base0753 PriceData.ledger0753 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0753_0000) w0753_0001) w0753_0002) w0753_0003) w0753_0004) w0753_0005) w0753_0006) w0753_0007) w0753_0008)

private theorem w0837_0000 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 0=true := by decide +kernel

private theorem w0837_0001 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 1=true := by decide +kernel

private theorem w0837_0002 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 2=true := by decide +kernel

private theorem w0837_0003 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 3=true := by decide +kernel

private theorem w0837_0004 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 4=true := by decide +kernel

private theorem w0837_0005 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 5=true := by decide +kernel

private theorem w0837_0006 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 6=true := by decide +kernel

private theorem w0837_0007 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 7=true := by decide +kernel

private theorem w0837_0008 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 8=true := by decide +kernel

private theorem w0837_0009 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 9=true := by decide +kernel

theorem batch0837_0000 : Machine.batch 10 0 Numbers.base0837 PriceData.ledger0837 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0837_0000) w0837_0001) w0837_0002) w0837_0003) w0837_0004) w0837_0005) w0837_0006) w0837_0007) w0837_0008) w0837_0009)

private theorem w0865_0000 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 0=true := by decide +kernel

private theorem w0865_0001 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 1=true := by decide +kernel

private theorem w0865_0002 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 2=true := by decide +kernel

private theorem w0865_0003 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 3=true := by decide +kernel

private theorem w0865_0004 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 4=true := by decide +kernel

private theorem w0865_0005 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 5=true := by decide +kernel

private theorem w0865_0006 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 6=true := by decide +kernel

private theorem w0865_0007 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 7=true := by decide +kernel

private theorem w0865_0008 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 8=true := by decide +kernel

private theorem w0865_0009 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 9=true := by decide +kernel

theorem batch0865_0000 : Machine.batch 9 0 Numbers.base0865 PriceData.ledger0865 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0865_0000) w0865_0001) w0865_0002) w0865_0003) w0865_0004) w0865_0005) w0865_0006) w0865_0007) w0865_0008) w0865_0009)

private theorem w0723_0000 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 0=true := by decide +kernel

private theorem w0723_0001 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 1=true := by decide +kernel

private theorem w0723_0002 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 2=true := by decide +kernel

private theorem w0723_0003 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 3=true := by decide +kernel

private theorem w0723_0004 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 4=true := by decide +kernel

private theorem w0723_0005 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 5=true := by decide +kernel

private theorem w0723_0006 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 6=true := by decide +kernel

private theorem w0723_0007 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 7=true := by decide +kernel

private theorem w0723_0008 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 8=true := by decide +kernel

private theorem w0723_0009 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 9=true := by decide +kernel

private theorem w0723_0010 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 10=true := by decide +kernel

theorem batch0723_0000 : Machine.batch 9 0 Numbers.base0723 PriceData.ledger0723 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0723_0000) w0723_0001) w0723_0002) w0723_0003) w0723_0004) w0723_0005) w0723_0006) w0723_0007) w0723_0008) w0723_0009) w0723_0010)

private theorem w0727_0000 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 0=true := by decide +kernel

private theorem w0727_0001 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 1=true := by decide +kernel

private theorem w0727_0002 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 2=true := by decide +kernel

private theorem w0727_0003 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 3=true := by decide +kernel

private theorem w0727_0004 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 4=true := by decide +kernel

private theorem w0727_0005 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 5=true := by decide +kernel

private theorem w0727_0006 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 6=true := by decide +kernel

private theorem w0727_0007 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 7=true := by decide +kernel

private theorem w0727_0008 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 8=true := by decide +kernel

private theorem w0727_0009 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 9=true := by decide +kernel

private theorem w0727_0010 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 10=true := by decide +kernel

theorem batch0727_0000 : Machine.batch 9 0 Numbers.base0727 PriceData.ledger0727 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0727_0000) w0727_0001) w0727_0002) w0727_0003) w0727_0004) w0727_0005) w0727_0006) w0727_0007) w0727_0008) w0727_0009) w0727_0010)

end Levine.BookPair.IntegerChecks
