# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class RTSGameStrings
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSGameStrings" :f_DRAG_TO_SPOT nil :f_NOT_YOURS nil :f_NEW_UNIT nil :f_NEW_WAYPOINT nil :f_BUILDING nil :f_UPGRADE nil :f_DOWNGRADE nil :f_NO_MONEY nil :f_SPOT_TAKEN nil :f_BUILDING_COLLISION nil :f_STRUCTURE_TO_CLOSE nil :f_MAP_EDGE nil :f_ROAD_COLLISION nil :f_SELECT_BUILD_SPOT nil :f_BUILD_ON_PATH nil :f_DRAGGABLE nil} jproto))
    (put this :f_DRAG_TO_SPOT "Please Drag")
    (put this :f_NOT_YOURS "Not Yours")
    (put this :f_NEW_UNIT "New Unit")
    (put this :f_NEW_WAYPOINT "New Waypoint")
    (put this :f_BUILDING "Building")
    (put this :f_UPGRADE "Upgrading")
    (put this :f_DOWNGRADE "Downgrading")
    (put this :f_NO_MONEY "Not Enough Money")
    (put this :f_SPOT_TAKEN "Spot Taken")
    (put this :f_BUILDING_COLLISION "Building Collision")
    (put this :f_STRUCTURE_TO_CLOSE "Building To Close")
    (put this :f_MAP_EDGE "Map Edge")
    (put this :f_ROAD_COLLISION "Road Collision")
    (put this :f_SELECT_BUILD_SPOT "Select Build Spot")
    (put this :f_BUILD_ON_PATH "Not On Path")
    (put this :f_DRAGGABLE "Draggable")
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))

(set jproto @{})


