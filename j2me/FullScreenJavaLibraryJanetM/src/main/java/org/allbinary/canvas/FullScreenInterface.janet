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
# package org.allbinary.canvas

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class FullScreenInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_isFullScreenMode nil)
(var jm_setFullScreenMode nil)
(var jm_stopWaiting nil)
(var jm_waitOnNotify nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FullScreenInterface" :jname "org.allbinary.canvas.FullScreenInterface"} jproto))
    this))

    
(set jm_isFullScreenMode (fn jm_isFullScreenMode [this]
    (error (JR/newException "AbstractMethodError" "isFullScreenMode"))))
    
(set jm_setFullScreenMode (fn jm_setFullScreenMode [this _mode]
    (error (JR/newException "AbstractMethodError" "setFullScreenMode"))))
    
(set jm_stopWaiting (fn jm_stopWaiting [this]
    (error (JR/newException "AbstractMethodError" "stopWaiting"))))
    
(set jm_waitOnNotify (fn jm_waitOnNotify [this _wait]
    (error (JR/newException "AbstractMethodError" "waitOnNotify"))))

(set jproto @{:java-type "FullScreenInterface" :java-interfaces [] :jm_isFullScreenMode jm_isFullScreenMode :jm_isFullScreenMode_0 jm_isFullScreenMode :jm_setFullScreenMode jm_setFullScreenMode :jm_setFullScreenMode_1 jm_setFullScreenMode :jm_stopWaiting jm_stopWaiting :jm_stopWaiting_0 jm_stopWaiting :jm_waitOnNotify jm_waitOnNotify :jm_waitOnNotify_1 jm_waitOnNotify})


