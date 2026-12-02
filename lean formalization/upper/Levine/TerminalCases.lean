import Levine.Terminal.Group00
import Levine.Terminal.Group01
import Levine.Terminal.Group02
import Levine.Terminal.Group03
import Levine.Terminal.Group04
import Levine.Terminal.Group05
import Levine.Terminal.Group06
import Levine.Terminal.Group07
import Levine.Terminal.Group08
import Levine.Terminal.Group09
import Levine.Terminal.Group10
import Levine.Terminal.Group11
import Levine.Terminal.Group12
import Levine.Terminal.Group13
import Levine.Terminal.Group14
import Levine.Terminal.Group15
import Levine.Terminal.Group16
import Levine.Terminal.Group17
import Levine.Terminal.Group18
import Levine.Terminal.Group19
import Levine.Terminal.Group20
import Levine.Terminal.Group21
import Levine.Terminal.Group22
import Levine.Terminal.Group23
import Levine.Terminal.Group24
import Levine.Terminal.Group25
import Levine.Terminal.Group26
import Levine.Terminal.Group27
import Levine.Terminal.Group28
import Levine.Terminal.Group29

namespace Levine.Terminal

set_option maxRecDepth 32768
set_option maxHeartbeats 1000000

/-- The 356 terminal records eliminated at the 16/5 cutoff. Every entry
contains proofs of its incidence weights and its support inequality. -/
def rejected : List Verified := [
  Data.entry0, Data.entry1, Data.entry2, Data.entry3, Data.entry4, Data.entry5,
  Data.entry6, Data.entry7, Data.entry8, Data.entry9, Data.entry10, Data.entry11,
  Data.entry12, Data.entry13, Data.entry14, Data.entry15, Data.entry16, Data.entry17,
  Data.entry18, Data.entry19, Data.entry20, Data.entry21, Data.entry22, Data.entry23,
  Data.entry24, Data.entry25, Data.entry26, Data.entry27, Data.entry28, Data.entry29,
  Data.entry30, Data.entry31, Data.entry32, Data.entry33, Data.entry34, Data.entry35,
  Data.entry36, Data.entry37, Data.entry38, Data.entry39, Data.entry40, Data.entry41,
  Data.entry42, Data.entry43, Data.entry44, Data.entry45, Data.entry46, Data.entry47,
  Data.entry48, Data.entry49, Data.entry50, Data.entry51, Data.entry52, Data.entry53,
  Data.entry54, Data.entry55, Data.entry56, Data.entry57, Data.entry58, Data.entry59,
  Data.entry60, Data.entry61, Data.entry62, Data.entry63, Data.entry64, Data.entry65,
  Data.entry66, Data.entry67, Data.entry68, Data.entry69, Data.entry70, Data.entry71,
  Data.entry72, Data.entry73, Data.entry74, Data.entry75, Data.entry76, Data.entry77,
  Data.entry78, Data.entry79, Data.entry80, Data.entry81, Data.entry82, Data.entry83,
  Data.entry84, Data.entry85, Data.entry86, Data.entry87, Data.entry88, Data.entry89,
  Data.entry90, Data.entry91, Data.entry92, Data.entry93, Data.entry94, Data.entry95,
  Data.entry96, Data.entry97, Data.entry98, Data.entry99, Data.entry100, Data.entry101,
  Data.entry102, Data.entry103, Data.entry104, Data.entry105, Data.entry106, Data.entry107,
  Data.entry108, Data.entry109, Data.entry110, Data.entry111, Data.entry112, Data.entry113,
  Data.entry114, Data.entry115, Data.entry116, Data.entry117, Data.entry118, Data.entry119,
  Data.entry120, Data.entry121, Data.entry122, Data.entry123, Data.entry124, Data.entry125,
  Data.entry126, Data.entry127, Data.entry128, Data.entry129, Data.entry130, Data.entry131,
  Data.entry132, Data.entry133, Data.entry134, Data.entry135, Data.entry136, Data.entry137,
  Data.entry138, Data.entry139, Data.entry140, Data.entry141, Data.entry142, Data.entry143,
  Data.entry144, Data.entry145, Data.entry146, Data.entry147, Data.entry148, Data.entry149,
  Data.entry150, Data.entry151, Data.entry152, Data.entry153, Data.entry154, Data.entry155,
  Data.entry156, Data.entry157, Data.entry158, Data.entry159, Data.entry160, Data.entry161,
  Data.entry162, Data.entry163, Data.entry164, Data.entry165, Data.entry166, Data.entry167,
  Data.entry168, Data.entry169, Data.entry170, Data.entry171, Data.entry172, Data.entry173,
  Data.entry174, Data.entry175, Data.entry176, Data.entry177, Data.entry178, Data.entry179,
  Data.entry180, Data.entry181, Data.entry182, Data.entry183, Data.entry184, Data.entry185,
  Data.entry186, Data.entry187, Data.entry188, Data.entry189, Data.entry190, Data.entry191,
  Data.entry192, Data.entry193, Data.entry194, Data.entry195, Data.entry196, Data.entry197,
  Data.entry198, Data.entry199, Data.entry200, Data.entry201, Data.entry202, Data.entry203,
  Data.entry204, Data.entry205, Data.entry206, Data.entry207, Data.entry208, Data.entry209,
  Data.entry210, Data.entry211, Data.entry212, Data.entry213, Data.entry214, Data.entry215,
  Data.entry216, Data.entry217, Data.entry218, Data.entry219, Data.entry220, Data.entry221,
  Data.entry222, Data.entry223, Data.entry224, Data.entry225, Data.entry226, Data.entry227,
  Data.entry228, Data.entry229, Data.entry230, Data.entry231, Data.entry232, Data.entry233,
  Data.entry234, Data.entry235, Data.entry236, Data.entry237, Data.entry238, Data.entry239,
  Data.entry240, Data.entry241, Data.entry242, Data.entry243, Data.entry244, Data.entry245,
  Data.entry246, Data.entry247, Data.entry248, Data.entry249, Data.entry250, Data.entry251,
  Data.entry252, Data.entry253, Data.entry254, Data.entry255, Data.entry256, Data.entry257,
  Data.entry258, Data.entry259, Data.entry260, Data.entry261, Data.entry262, Data.entry263,
  Data.entry264, Data.entry265, Data.entry266, Data.entry267, Data.entry268, Data.entry269,
  Data.entry270, Data.entry271, Data.entry272, Data.entry273, Data.entry274, Data.entry275,
  Data.entry276, Data.entry277, Data.entry278, Data.entry279, Data.entry280, Data.entry281,
  Data.entry282, Data.entry283, Data.entry284, Data.entry285, Data.entry286, Data.entry287,
  Data.entry288, Data.entry289, Data.entry290, Data.entry291, Data.entry292, Data.entry293,
  Data.entry294, Data.entry295, Data.entry296, Data.entry297, Data.entry298, Data.entry299,
  Data.entry300, Data.entry301, Data.entry302, Data.entry303, Data.entry304, Data.entry305,
  Data.entry306, Data.entry307, Data.entry308, Data.entry309, Data.entry310, Data.entry311,
  Data.entry312, Data.entry313, Data.entry314, Data.entry315, Data.entry316, Data.entry317,
  Data.entry318, Data.entry319, Data.entry320, Data.entry321, Data.entry322, Data.entry323,
  Data.entry324, Data.entry325, Data.entry326, Data.entry327, Data.entry328, Data.entry329,
  Data.entry330, Data.entry331, Data.entry332, Data.entry333, Data.entry334, Data.entry335,
  Data.entry336, Data.entry337, Data.entry338, Data.entry339, Data.entry340, Data.entry341,
  Data.entry342, Data.entry343, Data.entry344, Data.entry345, Data.entry346, Data.entry347,
  Data.entry348, Data.entry349, Data.entry350, Data.entry351, Data.entry352, Data.entry353,
  Data.entry354, Data.entry355]

theorem rejected_count : rejected.length = 356 := rfl

end Levine.Terminal
