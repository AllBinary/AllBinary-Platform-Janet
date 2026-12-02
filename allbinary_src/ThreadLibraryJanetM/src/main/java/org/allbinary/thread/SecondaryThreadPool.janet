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
# package org.allbinary.thread

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../java/lang/System :as System)
(import ../../../java/lang/Runnable :as Runnable)
(import ./ThreadPool :as ThreadPool)

#This is mainly for network communications.
# Java class SecondaryThreadPool
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_3 nil)
(var jm_getInstance nil)
(var jm_runTask nil)
(var jm_startTask nil)
(var jm_completedTask nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_3 "Secondary" 1 (ThreadPool/jstatic_NORMAL_PRIORITY))))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_3 (fn jnew_3 [_poolName _numThreads _priority]
    (var this (JR/constructorTable @{:jclass "SecondaryThreadPool" :jname "org.allbinary.thread.SecondaryThreadPool"} jproto))
        (JR/initReceiver this ThreadPool/jproto ThreadPool/jnew_3 _poolName _numThreads _priority)
    this))
    
(set jm_runTask (fn jm_runTask [this _task]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task)) :jm_appendlong (JR/currentTimeMillis)) :jm_toString) this ((this :f_threadPoolStrings) :f_ADD_TASK))
        (JR/invokeFrom ThreadPool/jproto this :jm_runTask _task)))
    
(set jm_startTask (fn jm_startTask [this _task]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_threadPoolStrings) :f_START_TASK)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task)) :jm_appendlong (JR/currentTimeMillis)) :jm_toString) this ((this :f_commonStrings) :f_RUN))))
    
(set jm_completedTask (fn jm_completedTask [this _task]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_threadPoolStrings) :f_COMPLETE_TASK)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _task)) :jm_appendlong (JR/currentTimeMillis)) :jm_toString) this ((this :f_commonStrings) :f_RUN))))

(set jproto (table/setproto @{:java-type "SecondaryThreadPool" :java-interfaces [] :jm_runTask jm_runTask :types_jm_runTask_1 ["Any" "Runnable" ]  :jm_runTask_1 jm_runTask :jm_startTask jm_startTask :types_jm_startTask_1 ["Any" "Runnable" ]  :jm_startTask_1 jm_startTask :jm_completedTask jm_completedTask :types_jm_completedTask_1 ["Any" "Runnable" ]  :jm_completedTask_1 jm_completedTask} ThreadPool/jproto))


