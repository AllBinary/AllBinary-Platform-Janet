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

# Java class FinalPositionRaceTrackFactory
(var jproto nil)
(var jcell_FIRST_POSITION :jnone)
(var jstatic_FIRST_POSITION nil)
(var jsetstatic_FIRST_POSITION nil)
(var jcell_index :jnone)
(var jstatic_index nil)
(var jsetstatic_index nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_reset nil)

(set jstatic_FIRST_POSITION (fn jstatic_FIRST_POSITION []
  (when (= jcell_FIRST_POSITION :jnone) (set jcell_FIRST_POSITION 1))
  jcell_FIRST_POSITION))
(set jsetstatic_FIRST_POSITION (fn jsetstatic_FIRST_POSITION [value] (set jcell_FIRST_POSITION value)))

(set jstatic_index (fn jstatic_index []
  (when (= jcell_index :jnone) (set jcell_index (jstatic_FIRST_POSITION)))
  jcell_index))
(set jsetstatic_index (fn jsetstatic_index [value] (set jcell_index value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "FinalPositionRaceTrackFactory"} jproto))
    this))
    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (do (def jold (jstatic_index)) (set jcell_index (JR/i32 (+ (jstatic_index) 1))) jold)))))
    
(set jm_reset (fn jm_reset []
        (set jcell_index (jstatic_FIRST_POSITION))))

(set jproto @{})


