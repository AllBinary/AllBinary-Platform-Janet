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
(import ../../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler :as BasicEventHandler)

# Java class CapitalEventHandler
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "CapitalEventHandler"} jproto))
    (JR/superInit this (BasicEventHandler/jnew_0))
    this))
    
(set jm_process (fn jm_process [this _eventObject _eventListenerInterface]
        (var _capitalEventListenerInterface _eventListenerInterface)
        (:jm_onCapitalChangeEvent _capitalEventListenerInterface _eventObject)))

(set jproto (table/setproto @{:jm_process jm_process} BasicEventHandler/jproto))


