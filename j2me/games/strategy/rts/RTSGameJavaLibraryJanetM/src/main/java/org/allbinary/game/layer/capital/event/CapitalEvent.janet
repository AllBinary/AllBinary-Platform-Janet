# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)

# Java class CapitalEvent
(var jproto nil)
(var jnew_1 nil)
(var jm_toString nil)
(var jm_getValue nil)
(var jm_setValue nil)

    
(set jnew_1 (fn jnew_1 [_anyType]
    (var this (table/setproto @{:jclass "CapitalEvent" :f_value 0} jproto))
    
        (JR/superInit this (AllBinaryEventObject/jnew_1 _anyType))
    this))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "CapitalEvent: Value: \n")
        (:jm_appendint _stringBuffer (:jm_getValue this))
        (return jreturn (:jm_toString _stringBuffer)))))
    
(set jm_getValue (fn jm_getValue [this]
    (label jreturn
        (return jreturn (this :f_value)))))
    
(set jm_setValue (fn jm_setValue [this _value]
        (set (this :f_value) _value)))

(set jproto (table/setproto @{:jm_toString jm_toString :jm_getValue jm_getValue :jm_setValue jm_setValue} AllBinaryEventObject/jproto))


