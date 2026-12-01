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
(import ../../../../../../java/lang/Integer :as Integer)

#super.paint(graphics, positionString, currentPostString, offset2, offset);
# Java class PositionWidget
(var jproto nil)
(var jnew_4 nil)
(var jm_get nil)
(var jm_set nil)
(var jm_paint nil)
(var jm_toString_1 nil)

    
(set jnew_4 (fn jnew_4 [_position _location _direction _basicColor]
    (var this (table/setproto @{:jclass "PositionWidget" :f_position 0 :f_positionString nil} jproto))
    
    (put this :f_positionString ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (JR/superInit this (BasicHud/jnew_4 _location _direction 2 _basicColor))
        (set (this :f_updateMaxHeight) 10)
        (set (this :f_updateMaxWidth) 40)
    this))
    
(set jm_get (fn jm_get [this]
    (label jreturn
        (return jreturn (this :f_position)))))
    
(set jm_set (fn jm_set [this _position]
        (set (this :f_position) _position)
        (set (this :f_positionString) (jm_toString_1 (:jm_get this)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get BasicHud/jproto :jm_paintString) this _graphics (this :f_positionString))))
    
(set jm_toString_1 (fn jm_toString_1 [_position]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (JR/str _position))
        (if (= _position 1)
            (do
            (:jm_append _stringBuffer "st"))
            (if (= _position 2)
            (do
            (:jm_append _stringBuffer "nd"))
            (if (= _position 3)
            (do
            (:jm_append _stringBuffer "rd"))
            (do
            (:jm_append _stringBuffer "th")))))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto (table/setproto @{:jm_get jm_get :jm_set jm_set :jm_paint jm_paint} BasicHud/jproto))


