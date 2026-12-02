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
# package org.allbinary.util

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(import ./BasicArrayListS :as BasicArrayListS)

# Java class ImmutableBasicArrayList
(var jproto nil)
(var jnew_2 nil)
(var jm_add nil)
(var jm_addAt nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_name _size]
    (var this (JR/constructorTable @{:jclass "ImmutableBasicArrayList" :jname "org.allbinary.util.ImmutableBasicArrayList" :f_name nil} jproto))
        (JR/initReceiver this BasicArrayListS/jproto BasicArrayListS/jnew_1 _size)
    
        (set (this :f_name) _name)
    this))
    
(set jm_add (fn jm_add [this _e]
        (ForcedLogUtil/jm_log (this :f_name) this)
        true))
    
(set jm_addAt (fn jm_addAt [this _index _element]
        (ForcedLogUtil/jm_log (this :f_name) this)))
    
(set jm_toString (fn jm_toString [this]
        (this :f_name)))

(set jproto (table/setproto @{:java-type "ImmutableBasicArrayList" :java-interfaces [] :jm_add jm_add :types_jm_add_1 ["Any" "Any" ]  :jm_add_1 jm_add :jm_addAt jm_addAt :types_jm_addAt_2 ["Any" "INT" "Any" ]  :jm_addAt_2 jm_addAt :jm_toString jm_toString :jm_toString_0 jm_toString} BasicArrayListS/jproto))


