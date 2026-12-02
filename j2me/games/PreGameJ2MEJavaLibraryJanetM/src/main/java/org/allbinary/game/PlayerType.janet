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
# package org.allbinary.game

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class PlayerType
(var jproto nil)
(var jnew_2 nil)
(var jm_getId nil)
(var jm_getName nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_name _value]
    (var this (JR/constructorTable @{:jclass "PlayerType" :jname "org.allbinary.game.PlayerType" :f_id 0 :f_name nil} jproto))
    
    (put this :f_name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (set (this :f_name) _name)
        (set (this :f_id) _value)
    this))
    
(set jm_getId (fn jm_getId [this]
        (this :f_id)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke this :jm_getName)))

(set jproto @{:java-type "PlayerType" :java-interfaces [] :jm_getId jm_getId :jm_getId_0 jm_getId :jm_getName jm_getName :jm_getName_0 jm_getName :jm_toString jm_toString :jm_toString_0 jm_toString})


