#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../org/allbinary/game/configuration/feature/GameFeature :as GameFeature)

# Java class RaceTrackGameFeature
(var jproto nil)
(var jcell_MINI_MAP :jnone)
(var jstatic_MINI_MAP nil)
(var jsetstatic_MINI_MAP nil)
(var jcell_AUTO_FINISH_AI :jnone)
(var jstatic_AUTO_FINISH_AI nil)
(var jsetstatic_AUTO_FINISH_AI nil)
(var jnew_1 nil)

(set jstatic_MINI_MAP (fn jstatic_MINI_MAP []
  (when (= jcell_MINI_MAP :jnone) (set jcell_MINI_MAP (jnew_1 "Mini Map")))
  jcell_MINI_MAP))
(set jsetstatic_MINI_MAP (fn jsetstatic_MINI_MAP [value] (set jcell_MINI_MAP value)))

(set jstatic_AUTO_FINISH_AI (fn jstatic_AUTO_FINISH_AI []
  (when (= jcell_AUTO_FINISH_AI :jnone) (set jcell_AUTO_FINISH_AI (jnew_1 "Auto Finish AI")))
  jcell_AUTO_FINISH_AI))
(set jsetstatic_AUTO_FINISH_AI (fn jsetstatic_AUTO_FINISH_AI [value] (set jcell_AUTO_FINISH_AI value)))

    
(set jnew_1 (fn jnew_1 [_name]
    (var this (table/setproto @{:jclass "RaceTrackGameFeature"} jproto))
        (JR/superInit this (GameFeature/jnew_1 _name))
    this))

(set jproto (table/setproto @{} GameFeature/jproto))


