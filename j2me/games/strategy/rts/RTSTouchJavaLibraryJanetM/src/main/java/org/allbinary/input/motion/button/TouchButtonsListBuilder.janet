# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./BaseTouchInput :as BaseTouchInput)

# Java class TouchButtonsListBuilder
(var jproto nil)
(var jnew_0 nil)
(var jm_addList nil)
(var jm_add nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TouchButtonsListBuilder" :f_baseTouchInputList nil} jproto))
    (put this :f_baseTouchInputList (BasicArrayListD/jnew_0))
    (JR/superInit this (BaseTouchInput/jnew_0))
    this))

    
(set jm_addList (fn jm_addList [this _list]
        (var _size (:jm_size (this :f_baseTouchInputList)))
        (var _baseTouchInput nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _baseTouchInput (:jm_get (this :f_baseTouchInputList) _index))
            (:jm_addAllList _list (:jm_getList _baseTouchInput)))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_add (fn jm_add [this _baseTouchInput]
        (:jm_add (this :f_baseTouchInputList) _baseTouchInput)))

(set jproto (table/setproto @{:jm_addList jm_addList :jm_add jm_add} BaseTouchInput/jproto))


