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
# package org.allbinary.game.layer.capital.event

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CapitalEventHandler/jnew_0 [& args] (JR/call jfile "./CapitalEventHandler" "jnew_0" args))

# Java class CapitalEventHandlerFactory
(var jproto nil)
(var jcell_capitalEventHandlerArray :jnone)
(var jstatic_capitalEventHandlerArray nil)
(var jsetstatic_capitalEventHandlerArray nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_removeAll nil)
(var jinitializer nil)

(set jstatic_capitalEventHandlerArray (fn jstatic_capitalEventHandlerArray []
  (when (= jcell_capitalEventHandlerArray :jnone) (set jcell_capitalEventHandlerArray (array/new-filled 10 nil)))
  jcell_capitalEventHandlerArray))
(set jsetstatic_capitalEventHandlerArray (fn jsetstatic_capitalEventHandlerArray [value] (set jcell_capitalEventHandlerArray value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "CapitalEventHandlerFactory"} jproto))
    this))

    
(set jinitializer (fn jinitializer []
        (do
            (var _index (JR/i32 (- (length (jstatic_capitalEventHandlerArray)) 1)))
            (while (>= _index 0)
                (do
            (set ((jstatic_capitalEventHandlerArray) _index) (CapitalEventHandler/jnew_0)))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_getInstance (fn jm_getInstance [_groupInterface]
    (label jreturn
        (var _groupId (:jm_getGroupId _groupInterface))
        (return jreturn ((jstatic_capitalEventHandlerArray) _groupId)))))
    
(set jm_removeAll (fn jm_removeAll []
        (do
            (var _index (JR/i32 (- (length (jstatic_capitalEventHandlerArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/className ((jstatic_capitalEventHandlerArray) _index)))
                (do (set _index (JR/i32 (- _index 1))))))))

(set jproto @{})


