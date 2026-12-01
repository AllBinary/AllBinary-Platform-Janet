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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Thread :as Thread)
(import ./WaypointPathRunnableBase :as WaypointPathRunnableBase)

# Java class WaypointPathRunnable
(var jproto nil)
(var jnew_0 nil)
(var jm_run nil)
(var jm_isDone nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "WaypointPathRunnable" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (JR/superInit this (WaypointPathRunnableBase/jnew_0))
    this))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/className (JR/className (this :f_pathFindingLayer)))
            (var _waypointBehavior (JR/className (this :f_pathFindingLayer)))
            (var _geographicMapCellPosition (JR/className (this :f_pathFindingLayer)))
            (if (nil? _geographicMapCellPosition)
                (do
                (error (JR/newException "Exception" "Should never be running here"))))
            (:jm_setWaypointPathsList _waypointBehavior (JR/className (JR/className (JR/className (this :f_targetPathFindingLayer)))))
            (JR/className (JR/className (this :f_pathFindingLayer)))
            (Thread/jm_sleep (+ 15 (JR/i32 (* (this :f_priorityP) 2)))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e)
            (:jm_setRunning this false))))))
    
(set jm_isDone (fn jm_isDone [this]
    (label jreturn
        (return jreturn true))))

(set jproto (table/setproto @{:jm_run jm_run :jm_isDone jm_isDone} WaypointPathRunnableBase/jproto))


