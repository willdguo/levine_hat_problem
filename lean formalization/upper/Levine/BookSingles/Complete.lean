import Levine.BookSingles.Axis0Book0
import Levine.BookSingles.Axis0Book1
import Levine.BookSingles.Axis0Book2
import Levine.BookSingles.Axis0Book3
import Levine.BookSingles.Axis0Book4
import Levine.BookSingles.Axis0Book5
import Levine.BookSingles.Axis1Book0
import Levine.BookSingles.Axis1Book1
import Levine.BookSingles.Axis1Book2
import Levine.BookSingles.Axis1Book3
import Levine.BookSingles.Axis1Book4
import Levine.BookSingles.Axis1Book5
import Levine.BookSingles.Axis2Book0
import Levine.BookSingles.Axis2Book1
import Levine.BookSingles.Axis2Book2
import Levine.BookSingles.Axis2Book3
import Levine.BookSingles.Axis2Book4
import Levine.BookSingles.Axis2Book5

namespace Levine.BookPair.Singles

theorem valid : menu.Valid template := by
  intro a k
  fin_cases a <;> fin_cases k
  · exact check00
  · exact check01
  · exact check02
  · exact check03
  · exact check04
  · exact check05
  · exact check10
  · exact check11
  · exact check12
  · exact check13
  · exact check14
  · exact check15
  · exact check20
  · exact check21
  · exact check22
  · exact check23
  · exact check24
  · exact check25

end Levine.BookPair.Singles
