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
# package org.allbinary.game.input.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class RawKeyEventListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onEventRaw nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "RawKeyEventListener" :jname "org.allbinary.game.input.event.RawKeyEventListener"} jproto))
    this))

    
(set jm_onEventRaw (fn jm_onEventRaw [this _keyCode _deviceId _repeated]
    (error (JR/newException "AbstractMethodError" "onEventRaw"))))

(set jproto @{:java-type "RawKeyEventListener" :java-interfaces [] :jm_onEventRaw jm_onEventRaw :jm_onEventRaw_3 jm_onEventRaw})


