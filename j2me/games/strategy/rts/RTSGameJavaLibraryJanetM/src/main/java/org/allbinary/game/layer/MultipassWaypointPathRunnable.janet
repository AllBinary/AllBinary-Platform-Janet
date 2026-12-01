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
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/thread/ARunnable :as ARunnable)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- MultipassState/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/pathfinding/MultipassState" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../java/lang/Runnable :as Runnable)
(import ./WaypointPathRunnableBase :as WaypointPathRunnableBase)

# Java class MultipassWaypointPathRunnable
(var jproto nil)
(var jnew_0 nil)
(var jm_setRunning nil)
(var jm_run_0 nil)
(var jm_reset2 nil)
(var jm_finish nil)
(var jm_isDone nil)
(var jm_reset nil)
(var jm_processFirstRunnable nil)
(var jm_processSecondRunnable nil)
(var jm_processEndRunnable nil)
(JR/aliasClass (curenv) "MultipassWaypointPathRunnable/")
(var FirstRunnable/jproto nil)
(var FirstRunnable/jnew_1 nil)
(var FirstRunnable/jm_run_0 nil)
(var SecondRunnable/jproto nil)
(var SecondRunnable/jnew_1 nil)
(var SecondRunnable/jm_run_0 nil)
(var EndRunnable/jproto nil)
(var EndRunnable/jnew_1 nil)
(var EndRunnable/jm_run_0 nil)

# Java member class FirstRunnable
(def- jenv_FirstRunnable (make-env (curenv)))
(each jform '[
# Java class FirstRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run_0 nil)

        
(set jnew_1 (fn jnew_1 [_multipassWaypointPathRunnable]
    (var this (table/setproto @{:jclass "FirstRunnable" :f_multipassWaypointPathRunnable nil} jproto))
        
    (JR/superInit this (ARunnable/jnew_0))
            (set (this :f_multipassWaypointPathRunnable) _multipassWaypointPathRunnable)
    this))
        
(set jm_run_0 (fn jm_run_0 [this]
            (:jm_processFirstRunnable (this :f_multipassWaypointPathRunnable))))

(set jproto (table/setproto @{:jm_run_0 jm_run_0} ARunnable/jproto))

] (eval jform jenv_FirstRunnable))
(JR/mergeClass (curenv) jenv_FirstRunnable "FirstRunnable/")

# Java member class SecondRunnable
(def- jenv_SecondRunnable (make-env (curenv)))
(each jform '[
#    private boolean first = true;
# Java class SecondRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run_0 nil)

        
(set jnew_1 (fn jnew_1 [_multipassWaypointPathRunnable]
    (var this (table/setproto @{:jclass "SecondRunnable" :f_multipassWaypointPathRunnable nil} jproto))
        
    (JR/superInit this (ARunnable/jnew_0))
            (set (this :f_multipassWaypointPathRunnable) _multipassWaypointPathRunnable)
    this))
        
(set jm_run_0 (fn jm_run_0 [this]
            (:jm_processSecondRunnable (this :f_multipassWaypointPathRunnable))))

(set jproto (table/setproto @{:jm_run_0 jm_run_0} ARunnable/jproto))

] (eval jform jenv_SecondRunnable))
(JR/mergeClass (curenv) jenv_SecondRunnable "SecondRunnable/")

# Java member class EndRunnable
(def- jenv_EndRunnable (make-env (curenv)))
(each jform '[
# Java class EndRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run_0 nil)

        
(set jnew_1 (fn jnew_1 [_multipassWaypointPathRunnable]
    (var this (table/setproto @{:jclass "EndRunnable" :f_multipassWaypointPathRunnable nil} jproto))
        
    (JR/superInit this (ARunnable/jnew_0))
            (set (this :f_multipassWaypointPathRunnable) _multipassWaypointPathRunnable)
    this))
        
(set jm_run_0 (fn jm_run_0 [this]
            (:jm_processEndRunnable (this :f_multipassWaypointPathRunnable))))

(set jproto (table/setproto @{:jm_run_0 jm_run_0} ARunnable/jproto))

] (eval jform jenv_EndRunnable))
(JR/mergeClass (curenv) jenv_EndRunnable "EndRunnable/")

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "MultipassWaypointPathRunnable" :f_logUtil nil :f_basicArrayListUtil nil :f_multipassState nil :f_done false :f_list nil :f_pathFindingInfo nil :f_FIRST_RUNNABLE nil :f_SECOND_RUNNABLE nil :f_END_RUNNABLE nil :f_ALREADY_ENDED_RUNNABLE nil :f_currentPassRunnable nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    (put this :f_multipassState (MultipassState/jnew_0))
    (put this :f_done false)
    (put this :f_list (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
    (put this :f_pathFindingInfo ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
    (put this :f_FIRST_RUNNABLE (FirstRunnable/jnew_1 this))
    (put this :f_SECOND_RUNNABLE (SecondRunnable/jnew_1 this))
    (put this :f_END_RUNNABLE (EndRunnable/jnew_1 this))
    (put this :f_ALREADY_ENDED_RUNNABLE (ARunnable/jnew_0))
    (put this :f_currentPassRunnable (this :f_FIRST_RUNNABLE))
    (JR/superInit this (WaypointPathRunnableBase/jnew_0))
    this))
    
(set jm_setRunning (fn jm_setRunning [this _isRunning]
        (set (this :f_runningP) _isRunning)
        (if (this :f_runningP)
            (do
            (:jm_reset this)
            (set (this :f_done) false)))))
    
(set jm_run_0 (fn jm_run_0 [this]
        (var _logUtil (LogUtil/jm_getInstance))
        (try
            (do
            (:jm_run_0 (this :f_currentPassRunnable)))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put _logUtil (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e)
            (:jm_setRunning this false))))))
    
(set jm_reset2 (fn jm_reset2 [this]
        (set ((this :f_multipassState) :f_step) 0)
        (set ((this :f_multipassState) :f_iteration) 0)
        (set ((this :f_multipassState) :f_iteration2) 0)
        (set (this :f_pathFindingInfo) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))))
    
(set jm_finish (fn jm_finish [this]
        (:jm_reset2 this)
        (set (this :f_currentPassRunnable) (this :f_ALREADY_ENDED_RUNNABLE))
        (set (this :f_done) true)))
    
(set jm_isDone (fn jm_isDone [this]
    (label jreturn
        (return jreturn (this :f_done)))))
    
(set jm_reset (fn jm_reset [this]
        (:jm_reset2 this)
        (set (this :f_currentPassRunnable) (this :f_FIRST_RUNNABLE))
        (set (this :f_done) false)))
    
(set jm_processFirstRunnable (fn jm_processFirstRunnable [this]
        (try
            (do
            (JR/className (JR/className (this :f_pathFindingLayer)))
            (:jm_reset2 this)
            (var _geographicMapCellPosition (JR/className (this :f_pathFindingLayer)))
            (if (nil? _geographicMapCellPosition)
                (do
                (error (JR/newException "Exception" "Should never be running here"))))
            (set (this :f_pathFindingInfo) (JR/className (JR/className (JR/className (this :f_targetPathFindingLayer)))))
            (var _localPathFindingInfo (this :f_pathFindingInfo))
            (set (this :f_list) (JR/className (JR/className (JR/className (this :f_targetPathFindingLayer)))))
            (if (not= (this :f_list) (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
                (do
                (:jm_run_0 (this :f_END_RUNNABLE)))
                (do
                (set (this :f_currentPassRunnable) (this :f_SECOND_RUNNABLE)))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e)
            (:jm_setRunning this false)
            (:jm_finish this))))))
    
(set jm_processSecondRunnable (fn jm_processSecondRunnable [this]
        (try
            (do
            (var _geographicMapCellPosition (JR/className (this :f_pathFindingLayer)))
            (var _localPathFindingInfo (this :f_pathFindingInfo))
            (set (this :f_list) (JR/className (JR/className (JR/className (this :f_targetPathFindingLayer)))))
            (if (not= (this :f_list) (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
                (do
                (:jm_run_0 (this :f_END_RUNNABLE)))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e)
            (:jm_setRunning this false)
            (:jm_finish this))))))
    
(set jm_processEndRunnable (fn jm_processEndRunnable [this]
        (try
            (do
            (var _waypointBehavior (JR/className (this :f_pathFindingLayer)))
            (:jm_setWaypointPathsList _waypointBehavior (this :f_list))
            (JR/className (JR/className (this :f_pathFindingLayer))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e)
            (:jm_setRunning this false))))
        (:jm_finish this)))

(set jproto (table/setproto @{:jm_setRunning jm_setRunning :jm_run_0 jm_run_0 :jm_reset2 jm_reset2 :jm_finish jm_finish :jm_isDone jm_isDone :jm_reset jm_reset :jm_processFirstRunnable jm_processFirstRunnable :jm_processSecondRunnable jm_processSecondRunnable :jm_processEndRunnable jm_processEndRunnable} WaypointPathRunnableBase/jproto))


