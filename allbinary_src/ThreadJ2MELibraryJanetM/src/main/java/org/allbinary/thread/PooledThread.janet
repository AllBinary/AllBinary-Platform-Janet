# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.thread

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../java/lang/Thread :as Thread)
(import ../../../java/lang/Runnable :as Runnable)
(defn- ThreadObjectUtil/jm_getInstance [& args] (JR/call jfile "./ThreadObjectUtil" "jm_getInstance" args))

# Java class PooledThread
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)

    
(set jnew_1 (fn jnew_1 [_threadPool]
    (var this (JR/constructorTable @{:jclass "PooledThread" :jname "org.allbinary.thread.PooledThread" :f_logUtil nil :f_commonStrings nil :f_threadObjectUtil nil :f_threadPool nil :f_INTERRUPT_EXCEPTION nil} jproto))
        nil
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_threadObjectUtil (ThreadObjectUtil/jm_getInstance))
    
    (put this :f_INTERRUPT_EXCEPTION "Exit InterruptedException")
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (set (this :f_threadPool) _threadPool)
    this))
    
(set jm_run (fn jm_run [this]
        (JR/invoke (this :f_threadPool) :jm_threadStarted)
        (do
            (var jbreak false)
            (while (and (not jbreak) true)
                (label jcontinue
            (var _task2 ((this :f_threadObjectUtil) :f_NULL_PRIORITY_RUNNABLE))
            (try
                (do
                (set _task2 (JR/invoke (this :f_threadPool) :jm_getTask))
                (set ((this :f_threadPool) :f_runningTask) true)
                (JR/invoke (this :f_threadPool) :jm_startTask _task2))
                ([_ex jfiber] (do (unless (and (table? _ex) (get _ex :jclass)) (propagate _ex jfiber))
                (var _logUtil (LogUtil/jm_getInstance))
                (JR/invoke _logUtil :jm_putF (this :f_INTERRUPT_EXCEPTION) this ((this :f_commonStrings) :f_RUN))
                (do (set jbreak true) (return jcontinue)))))
            (if (= _task2 ((this :f_threadObjectUtil) :f_NULL_PRIORITY_RUNNABLE))
                (do
                (do (set jbreak true) (return jcontinue))))
            (try
                (do
                (JR/invoke _task2 :jm_run)
                (JR/invoke (this :f_threadPool) :jm_completedTask _task2)
                (set ((this :f_threadPool) :f_runningTask) false))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (var _logUtil (LogUtil/jm_getInstance))
                (JR/invoke _logUtil :jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_EXCEPTION_LABEL)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task2)) :jm_toString) this ((this :f_commonStrings) :f_RUN) _e)))))))
        (JR/invoke (this :f_threadPool) :jm_threadStopped)))

(set jproto (table/setproto @{:java-type "PooledThread" :java-interfaces [] :jm_run jm_run :jm_run_0 jm_run} Thread/jproto))


