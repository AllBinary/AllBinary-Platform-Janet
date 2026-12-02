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
# package org.allbinary.thread

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../java/lang/System :as System)
(import ../../../java/lang/Runnable :as Runnable)
(import ./ThreadPool :as ThreadPool)

# Java class MusicThreadPool
(var jproto nil)
(var jcell_THREAD_POOL :jnone)
(var jstatic_THREAD_POOL nil)
(var jsetstatic_THREAD_POOL nil)
(var jnew_3 nil)
(var jm_getInstance nil)
(var jm_runTask nil)
(var jm_startTask nil)
(var jm_completedTask nil)

(set jstatic_THREAD_POOL (fn jstatic_THREAD_POOL []
  (when (= jcell_THREAD_POOL :jnone) (set jcell_THREAD_POOL (ThreadPool/jnew_3 "Music" 2 (ThreadPool/jstatic_NORMAL_PRIORITY))))
  jcell_THREAD_POOL))
(set jsetstatic_THREAD_POOL (fn jsetstatic_THREAD_POOL [value] (set jcell_THREAD_POOL value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_THREAD_POOL)))
    
(set jnew_3 (fn jnew_3 [_poolName _numThreads _priority]
    (var this (JR/constructorTable @{:jclass "MusicThreadPool" :jname "org.allbinary.thread.MusicThreadPool"} jproto))
        (JR/initReceiver this ThreadPool/jproto ThreadPool/jnew_3 _poolName _numThreads _priority)
    this))
    
(set jm_runTask (fn jm_runTask [this _task]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task)) :jm_appendlong (JR/currentTimeMillis)) :jm_toString) this ((this :f_threadPoolStrings) :f_ADD_TASK))
        (JR/invokeFrom ThreadPool/jproto this :jm_runTask _task)))
    
(set jm_startTask (fn jm_startTask [this _task]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_threadPoolStrings) :f_START_TASK)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task)) :jm_appendlong (JR/currentTimeMillis)) :jm_toString) this ((this :f_commonStrings) :f_RUN))))
    
(set jm_completedTask (fn jm_completedTask [this _task]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_threadPoolStrings) :f_COMPLETE_TASK)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task)) :jm_appendlong (JR/currentTimeMillis)) :jm_toString) this ((this :f_commonStrings) :f_RUN))))

(set jproto (table/setproto @{:java-type "MusicThreadPool" :java-interfaces [] :jm_runTask jm_runTask :types_jm_runTask_1 ["Any" "Runnable" ]  :jm_runTask_1 jm_runTask :jm_startTask jm_startTask :types_jm_startTask_1 ["Any" "Runnable" ]  :jm_startTask_1 jm_startTask :jm_completedTask jm_completedTask :types_jm_completedTask_1 ["Any" "Runnable" ]  :jm_completedTask_1 jm_completedTask} ThreadPool/jproto))


