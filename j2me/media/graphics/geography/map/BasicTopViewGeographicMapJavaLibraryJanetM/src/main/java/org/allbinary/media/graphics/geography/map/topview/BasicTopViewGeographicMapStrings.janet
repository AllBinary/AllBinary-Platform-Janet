# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map.topview

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class BasicTopViewGeographicMapStrings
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
    (var this (table/setproto @{:jclass "BasicTopViewGeographicMapStrings" :f_DEFAULT nil :f_OTHER nil :f_WALL nil :f_OFF_MAP nil :f_FLOOR nil :f_DOOR nil :f_STAIRS_UP nil :f_STAIRS_DOWN nil} jproto))
    (put this :f_DEFAULT "Default")
    (put this :f_OTHER "Other")
    (put this :f_WALL "Wall")
    (put this :f_OFF_MAP "OffMap")
    (put this :f_FLOOR "Floor")
    (put this :f_DOOR "Door")
    (put this :f_STAIRS_UP "StairsUp")
    (put this :f_STAIRS_DOWN "StairsDown")
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))

(set jproto @{})


