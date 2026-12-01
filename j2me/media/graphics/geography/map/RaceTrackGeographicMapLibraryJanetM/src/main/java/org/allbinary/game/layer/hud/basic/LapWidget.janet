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
# package org.allbinary.game.layer.hud.basic

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../../../org/allbinary/game/graphics/hud/BasicHud :as BasicHud)

# Java class LapWidget
(var jproto nil)
(var jnew_3 nil)
(var jm_update nil)
(var jm_paint nil)

    
(set jnew_3 (fn jnew_3 [_location _direction _basicColor]
    (var this (table/setproto @{:jclass "LapWidget" :f_LAP_STR nil :f_OF_STR nil :f_string nil} jproto))
    (put this :f_LAP_STR "Lap ")
    (put this :f_OF_STR " of ")
    (put this :f_string ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (JR/superInit this (BasicHud/jnew_4 _location _direction 2 _basicColor))
        (set (this :f_updateMaxHeight) 15)
        (set (this :f_updateMaxWidth) 40)
    this))
    
(set jm_update (fn jm_update [this _lapInfo]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_delete _stringBuffer 0 (:jm_length _stringBuffer))
        (:jm_append _stringBuffer (this :f_LAP_STR))
        (:jm_appendint _stringBuffer (:jm_getCurrentLap _lapInfo))
        (:jm_append _stringBuffer (this :f_OF_STR))
        (:jm_appendint _stringBuffer (:jm_getTotalLaps _lapInfo))
        (set (this :f_string) (:jm_toString _stringBuffer))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get BasicHud/jproto :jm_paintString) this _graphics (this :f_string))))

(set jproto (table/setproto @{:jm_update jm_update :jm_paint jm_paint} BasicHud/jproto))


