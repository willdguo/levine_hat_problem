import Levine.BookPairLossRouting.Part00
import Levine.BookPairLossRouting.Part01
import Levine.BookPairLossRouting.Part02
import Levine.BookPairLossRouting.Part03
import Levine.BookPairLossRouting.Part04
import Levine.BookPairLossRouting.Part05
import Levine.BookPairLossRouting.Part06
import Levine.BookPairLossRouting.Part07
import Levine.BookPairLossRouting.Part08
import Levine.BookPairLossRouting.Part09
import Levine.BookPairLossRouting.Part10

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536

private theorem negative_low (p : Fin 108) (j : Fin 8371) (h : j∈negatives p) :
    (catalogue j).Low := by
  fin_cases p
  · exact neg000 j h
  · exact neg001 j h
  · exact neg002 j h
  · exact neg003 j h
  · exact neg004 j h
  · exact neg005 j h
  · exact neg006 j h
  · exact neg007 j h
  · exact neg008 j h
  · exact neg009 j h
  · exact neg010 j h
  · exact neg011 j h
  · exact neg012 j h
  · exact neg013 j h
  · exact neg014 j h
  · exact neg015 j h
  · exact neg016 j h
  · exact neg017 j h
  · exact neg018 j h
  · exact neg019 j h
  · exact neg020 j h
  · exact neg021 j h
  · exact neg022 j h
  · exact neg023 j h
  · exact neg024 j h
  · exact neg025 j h
  · exact neg026 j h
  · exact neg027 j h
  · exact neg028 j h
  · exact neg029 j h
  · exact neg030 j h
  · exact neg031 j h
  · exact neg032 j h
  · exact neg033 j h
  · exact neg034 j h
  · exact neg035 j h
  · exact neg036 j h
  · exact neg037 j h
  · exact neg038 j h
  · exact neg039 j h
  · exact neg040 j h
  · exact neg041 j h
  · exact neg042 j h
  · exact neg043 j h
  · exact neg044 j h
  · exact neg045 j h
  · exact neg046 j h
  · exact neg047 j h
  · exact neg048 j h
  · exact neg049 j h
  · exact neg050 j h
  · exact neg051 j h
  · exact neg052 j h
  · exact neg053 j h
  · exact neg054 j h
  · exact neg055 j h
  · exact neg056 j h
  · exact neg057 j h
  · exact neg058 j h
  · exact neg059 j h
  · exact neg060 j h
  · exact neg061 j h
  · exact neg062 j h
  · exact neg063 j h
  · exact neg064 j h
  · exact neg065 j h
  · exact neg066 j h
  · exact neg067 j h
  · exact neg068 j h
  · exact neg069 j h
  · exact neg070 j h
  · exact neg071 j h
  · exact neg072 j h
  · exact neg073 j h
  · exact neg074 j h
  · exact neg075 j h
  · exact neg076 j h
  · exact neg077 j h
  · exact neg078 j h
  · exact neg079 j h
  · exact neg080 j h
  · exact neg081 j h
  · exact neg082 j h
  · exact neg083 j h
  · exact neg084 j h
  · exact neg085 j h
  · exact neg086 j h
  · exact neg087 j h
  · exact neg088 j h
  · exact neg089 j h
  · exact neg090 j h
  · exact neg091 j h
  · exact neg092 j h
  · exact neg093 j h
  · exact neg094 j h
  · exact neg095 j h
  · exact neg096 j h
  · exact neg097 j h
  · exact neg098 j h
  · exact neg099 j h
  · exact neg100 j h
  · exact neg101 j h
  · exact neg102 j h
  · exact neg103 j h
  · exact neg104 j h
  · exact neg105 j h
  · exact neg106 j h
  · exact neg107 j h

theorem low_or_positive (j : Fin 8371) : (catalogue j).Low ∨ ∃ i : Fin 779,positive i=j := by
  rcases classify j with ⟨p,h⟩|h
  · exact Or.inl (negative_low p j h)
  · exact Or.inr h

end Levine.BookPair.Disposition
