import Levine.BookPairShapeChecks.Part00
import Levine.BookPairShapeChecks.Part01
import Levine.BookPairShapeChecks.Part02
import Levine.BookPairShapeChecks.Part03
import Levine.BookPairShapeChecks.Part04
import Levine.BookPairShapeChecks.Part05
import Levine.BookPairShapeChecks.Part06
import Levine.BookPairShapeChecks.Part07
import Levine.BookPairShapeChecks.Part08
import Levine.BookPairShapeChecks.Part09

namespace Levine.BookPair

theorem shape_valid (i : Fin 100) : (shape i).valid=true := by
  fin_cases i
  · exact ShapeChecks.row00
  · exact ShapeChecks.row01
  · exact ShapeChecks.row02
  · exact ShapeChecks.row03
  · exact ShapeChecks.row04
  · exact ShapeChecks.row05
  · exact ShapeChecks.row06
  · exact ShapeChecks.row07
  · exact ShapeChecks.row08
  · exact ShapeChecks.row09
  · exact ShapeChecks.row10
  · exact ShapeChecks.row11
  · exact ShapeChecks.row12
  · exact ShapeChecks.row13
  · exact ShapeChecks.row14
  · exact ShapeChecks.row15
  · exact ShapeChecks.row16
  · exact ShapeChecks.row17
  · exact ShapeChecks.row18
  · exact ShapeChecks.row19
  · exact ShapeChecks.row20
  · exact ShapeChecks.row21
  · exact ShapeChecks.row22
  · exact ShapeChecks.row23
  · exact ShapeChecks.row24
  · exact ShapeChecks.row25
  · exact ShapeChecks.row26
  · exact ShapeChecks.row27
  · exact ShapeChecks.row28
  · exact ShapeChecks.row29
  · exact ShapeChecks.row30
  · exact ShapeChecks.row31
  · exact ShapeChecks.row32
  · exact ShapeChecks.row33
  · exact ShapeChecks.row34
  · exact ShapeChecks.row35
  · exact ShapeChecks.row36
  · exact ShapeChecks.row37
  · exact ShapeChecks.row38
  · exact ShapeChecks.row39
  · exact ShapeChecks.row40
  · exact ShapeChecks.row41
  · exact ShapeChecks.row42
  · exact ShapeChecks.row43
  · exact ShapeChecks.row44
  · exact ShapeChecks.row45
  · exact ShapeChecks.row46
  · exact ShapeChecks.row47
  · exact ShapeChecks.row48
  · exact ShapeChecks.row49
  · exact ShapeChecks.row50
  · exact ShapeChecks.row51
  · exact ShapeChecks.row52
  · exact ShapeChecks.row53
  · exact ShapeChecks.row54
  · exact ShapeChecks.row55
  · exact ShapeChecks.row56
  · exact ShapeChecks.row57
  · exact ShapeChecks.row58
  · exact ShapeChecks.row59
  · exact ShapeChecks.row60
  · exact ShapeChecks.row61
  · exact ShapeChecks.row62
  · exact ShapeChecks.row63
  · exact ShapeChecks.row64
  · exact ShapeChecks.row65
  · exact ShapeChecks.row66
  · exact ShapeChecks.row67
  · exact ShapeChecks.row68
  · exact ShapeChecks.row69
  · exact ShapeChecks.row70
  · exact ShapeChecks.row71
  · exact ShapeChecks.row72
  · exact ShapeChecks.row73
  · exact ShapeChecks.row74
  · exact ShapeChecks.row75
  · exact ShapeChecks.row76
  · exact ShapeChecks.row77
  · exact ShapeChecks.row78
  · exact ShapeChecks.row79
  · exact ShapeChecks.row80
  · exact ShapeChecks.row81
  · exact ShapeChecks.row82
  · exact ShapeChecks.row83
  · exact ShapeChecks.row84
  · exact ShapeChecks.row85
  · exact ShapeChecks.row86
  · exact ShapeChecks.row87
  · exact ShapeChecks.row88
  · exact ShapeChecks.row89
  · exact ShapeChecks.row90
  · exact ShapeChecks.row91
  · exact ShapeChecks.row92
  · exact ShapeChecks.row93
  · exact ShapeChecks.row94
  · exact ShapeChecks.row95
  · exact ShapeChecks.row96
  · exact ShapeChecks.row97
  · exact ShapeChecks.row98
  · exact ShapeChecks.row99

end Levine.BookPair
