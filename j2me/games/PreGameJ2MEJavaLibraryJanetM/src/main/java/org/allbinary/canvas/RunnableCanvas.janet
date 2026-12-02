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
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- NullWaitGameRunnable/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/displayable/canvas/NullWaitGameRunnable" "jm_getInstance" args))
(import ../../../org/allbinary/graphics/displayable/MyCanvas :as MyCanvas)
(defn- ABSystemWrapper/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/ABSystemWrapper" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- NullThread/jstatic_NULL_THREAD [& args] (JR/call jfile "../../../org/allbinary/thread/NullThread" "jstatic_NULL_THREAD" args))
(defn- ThreadObjectUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/thread/ThreadObjectUtil" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ../../../java/lang/Thread :as Thread)
(defn- Processor/jm_getInstance [& args] (JR/call jfile "./Processor" "jm_getInstance" args))
(defn- RunnableCanvasRefreshHelper/jnew_1 [& args] (JR/call jfile "./RunnableCanvasRefreshHelper" "jnew_1" args))

# Java class RunnableCanvas
(var jproto nil)
(var jnew_3 nil)
(var jm_initCommands nil)
(var jm_isMainCanvas nil)
(var jm_setThread nil)
(var jm_setRunning nil)
(var jm_isRunning nil)
(var jm_getLoopTimeHelperP nil)
(var jm_setWait nil)
(var jm_getWait nil)
(var jm_setCurrentThread nil)
(var jm_setCurrentThreadFake nil)
(var jm_showNotify nil)
(var jm_stopWaiting nil)
(var jm_waitOnNotify nil)
(var jm_processSleep nil)
(var jm_isPausable nil)
(var jm_processGameSleep nil)
(var jm_processLoopSleep nil)
(var jm_isSingleThread nil)
(var jm_run nil)
(var jm_end2 nil)
(var jm_getType nil)

    
(set jnew_3 (fn jnew_3 [_commandListener _childNameList _hasParam]
    (var this (JR/constructorTable @{:jclass "RunnableCanvas" :jname "org.allbinary.canvas.RunnableCanvas" :f_nullUtil nil :f_stdUtil nil :f_systemWrapper nil :f_tsUtil nil :f_thread nil :f_currentThread nil :f_running false :f_loopTimeHelper nil :f_runnableCanvasRefreshHelper nil :f_commonLabels nil :f_threadObjectUtil nil :f_SET_RUNNING nil :f_IS_RUNNING nil :f_THREAD nil :f_NOT_EQUAL nil :f_PAUSE_SLEEP nil :f_START_PAUSE nil :f_END_PAUSE nil :f_PROCESS_LOOP_SLEEP nil :f_pauseWait 0 :f_notified false} jproto))
        (JR/initReceiver this MyCanvas/jproto MyCanvas/jnew_2 ((CommonStrings/jm_getInstance) :f_UNKNOWN) _childNameList)
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_stdUtil (StdUtil/jm_getInstance))
    (put this :f_systemWrapper (ABSystemWrapper/jm_getInstance))
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    (put this :f_thread (NullThread/jstatic_NULL_THREAD))
    (put this :f_currentThread (NullThread/jstatic_NULL_THREAD))
    
    (put this :f_loopTimeHelper (TimeDelayHelper/jnew_1 ((NullWaitGameRunnable/jm_getInstance) :f_WAIT)))
    (put this :f_runnableCanvasRefreshHelper (Processor/jm_getInstance))
    (put this :f_commonLabels (CommonLabels/jm_getInstance))
    (put this :f_threadObjectUtil (ThreadObjectUtil/jm_getInstance))
    (put this :f_SET_RUNNING "setRunning")
    (put this :f_IS_RUNNING "isRunning")
    (put this :f_THREAD "Thread: ")
    (put this :f_NOT_EQUAL " != ")
    (put this :f_PAUSE_SLEEP "pause sleep")
    (put this :f_START_PAUSE "start pause - game thread sleep at: ")
    (put this :f_END_PAUSE "end pause - game thread sleep at: ")
    (put this :f_PROCESS_LOOP_SLEEP "processLoopSleep")
    (put this :f_pauseWait 0)
    (put this :f_notified false)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "RunnableCanvas delay: ") :jm_appendint ((this :f_loopTimeHelper) :f_delay)) :jm_toString) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (set (this :f_runnableCanvasRefreshHelper) (RunnableCanvasRefreshHelper/jnew_1 this))
        (if (not (nil? _commandListener))
            (do
            (JR/invoke this :jm_initCommands _commandListener))
            (if _hasParam
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "commandListener was null" this "initCommands"))))
    this))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this "initCommands")))
    
(set jm_isMainCanvas (fn jm_isMainCanvas [this]
        (if (not (nil? (JR/invoke this :jm_getCustomCommandListener)))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_setThread (fn jm_setThread [this _thread]
        (set (this :f_thread) _thread)))
    
(set jm_setRunning (fn jm_setRunning [this _running]
        (set (this :f_running) _running)
        (if (not (this :f_running))
            (do
            (set (this :f_thread) (NullThread/jstatic_NULL_THREAD))
            (do
                (JR/invoke (this :f_threadObjectUtil) :jm_notifyObject this))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_IS_RUNNING)) :jm_appendboolean (this :f_running)) :jm_toString) this (this :f_SET_RUNNING))))
    
(set jm_isRunning (fn jm_isRunning [this]
        (if (= (this :f_thread) (this :f_currentThread))
            (do
            (break (this :f_running)))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append (this :f_THREAD))
            (if (not (nil? (this :f_thread)))
                (do
                (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_thread) :jm_toString))))
            (JR/invoke _stringBuffer :jm_append (this :f_NOT_EQUAL))
            (if (not (nil? (this :f_currentThread)))
                (do
                (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (this :f_currentThread)))))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (this :f_IS_RUNNING))
            (break false)))))
    
(set jm_getLoopTimeHelperP (fn jm_getLoopTimeHelperP [this]
        (this :f_loopTimeHelper)))
    
(set jm_setWait (fn jm_setWait [this _wait]
        (set ((this :f_loopTimeHelper) :f_delay) _wait)
        (set (this :f_pauseWait) (* _wait 3))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "setWait - delay: ") :jm_appendint ((this :f_loopTimeHelper) :f_delay)) :jm_toString) this ((this :f_commonStrings) :f_CONSTRUCTOR))))
    
(set jm_getWait (fn jm_getWait [this]
        ((this :f_loopTimeHelper) :f_delay)))
    
(set jm_setCurrentThread (fn jm_setCurrentThread [this]
        (set (this :f_currentThread) (Thread/jm_currentThread))))
    
(set jm_setCurrentThreadFake (fn jm_setCurrentThreadFake [this]
        (set (this :f_currentThread) (this :f_thread))))
    
(set jm_showNotify (fn jm_showNotify [this]
        (try
            (do
            (JR/invoke this :jm_stopWaiting))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "showNotify" _e))))))
    
(set jm_stopWaiting (fn jm_stopWaiting [this]
        (set (this :f_notified) true)
        (do
            (JR/invoke (this :f_threadObjectUtil) :jm_notifyObject this))
        (JR/invoke this :jm_repaint)))
    
(set jm_waitOnNotify (fn jm_waitOnNotify [this _wait]
        (if (not (this :f_notified))
            (do
            (if (> _wait 0)
                (do
                (JR/invoke (this :f_threadObjectUtil) :jm_waitObjectFor this _wait))
                (do
                (JR/invoke (this :f_threadObjectUtil) :jm_waitObject this)))))))
    
(set jm_processSleep (fn jm_processSleep [this]
        (Thread/jm_sleep (this :f_pauseWait))))
    
(set jm_isPausable (fn jm_isPausable [this]
        false))
    
(set jm_processGameSleep (fn jm_processGameSleep [this _sleep]
        (Thread/jm_sleep _sleep)))
    
(set jm_processLoopSleep (fn jm_processLoopSleep [this]
    (label jreturn
        (JR/invoke (this :f_runnableCanvasRefreshHelper) :jm_process)
        (if (JR/invoke this :jm_isPaused)
            (do
            (var _stringMaker (StringMaker/jnew_0))
            (if (and (JR/invoke this :jm_isRunning) (not (JR/invoke this :jm_isSingleThread)))
                (do
                (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                (var _currentTimeMillis (JR/invoke (this :f_systemWrapper) :jm_currentTimeMillis))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_START_PAUSE)) :jm_appendlong _currentTimeMillis) :jm_append (this :f_PAUSE_SLEEP)) :jm_appendlong (this :f_pauseWait)) :jm_toString) this (this :f_PROCESS_LOOP_SLEEP))
                (do
                    (while (and (and (JR/invoke this :jm_isPaused) (JR/invoke this :jm_isRunning)) (not (JR/invoke this :jm_isSingleThread)))
                        (do
                    (JR/invoke this :jm_processSleep)
                    (if (not (JR/invoke this :jm_isPausable))
                        (do
                        (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_END_PAUSE)) :jm_appendlong _currentTimeMillis) :jm_toString) this (this :f_PROCESS_LOOP_SLEEP))
                        (return jreturn))))))))))
        (var _elapsedTime (JR/invoke (this :f_loopTimeHelper) :jm_getElapsedTNT))
        (var _wait ((this :f_loopTimeHelper) :f_delay))
        (if (> _elapsedTime _wait)
            (do
            (set _elapsedTime _wait))
            (do
            (JR/invoke this :jm_processGameSleep (- _wait _elapsedTime)))))))
    
(set jm_isSingleThread (fn jm_isSingleThread [this]
        false))
    
(set jm_run (fn jm_run [this]
        (JR/invoke this :jm_setCurrentThread)))
    
(set jm_end2 (fn jm_end2 [this]
    nil))
    
(set jm_getType (fn jm_getType [this]
        (JR/i32 (- 1))))

(set jproto (table/setproto @{:java-type "RunnableCanvas" :java-interfaces ["RunnableInterface" ] :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_isMainCanvas jm_isMainCanvas :jm_isMainCanvas_0 jm_isMainCanvas :jm_setThread jm_setThread :types_jm_setThread_1 ["Any" "Thread" ]  :jm_setThread_1 jm_setThread :jm_setRunning jm_setRunning :jm_setRunning_1 jm_setRunning :jm_isRunning jm_isRunning :jm_isRunning_0 jm_isRunning :jm_getLoopTimeHelperP jm_getLoopTimeHelperP :jm_getLoopTimeHelperP_0 jm_getLoopTimeHelperP :jm_setWait jm_setWait :jm_setWait_1 jm_setWait :jm_getWait jm_getWait :jm_getWait_0 jm_getWait :jm_setCurrentThread jm_setCurrentThread :jm_setCurrentThread_0 jm_setCurrentThread :jm_setCurrentThreadFake jm_setCurrentThreadFake :jm_setCurrentThreadFake_0 jm_setCurrentThreadFake :jm_showNotify jm_showNotify :jm_showNotify_0 jm_showNotify :jm_stopWaiting jm_stopWaiting :jm_stopWaiting_0 jm_stopWaiting :jm_waitOnNotify jm_waitOnNotify :jm_waitOnNotify_1 jm_waitOnNotify :jm_processSleep jm_processSleep :jm_processSleep_0 jm_processSleep :jm_isPausable jm_isPausable :jm_isPausable_0 jm_isPausable :jm_processGameSleep jm_processGameSleep :jm_processGameSleep_1 jm_processGameSleep :jm_processLoopSleep jm_processLoopSleep :jm_processLoopSleep_0 jm_processLoopSleep :jm_isSingleThread jm_isSingleThread :jm_isSingleThread_0 jm_isSingleThread :jm_run jm_run :jm_run_0 jm_run :jm_end2 jm_end2 :jm_end2_0 jm_end2 :jm_getType jm_getType :jm_getType_0 jm_getType} MyCanvas/jproto))


