# Generated Code Do Not Modify
# package org.allbinary.thread

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/TsUtil" "jm_getInstance" args))
(import ../../../java/lang/Thread :as Thread)
(import ../../../java/lang/Runnable :as Runnable)
(defn- NullPriorityRunnable/jnew_0 [& args] (JR/call jfile "./NullPriorityRunnable" "jnew_0" args))

# Java class ThreadObjectUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_notifyObject nil)
(var jm_waitObject nil)
(var jm_waitObjectFor nil)
(var jm_processThread nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ThreadObjectUtil" :jname "org.allbinary.thread.ThreadObjectUtil" :f_NULL_PRIORITY_RUNNABLE nil} jproto))
    (put this :f_NULL_PRIORITY_RUNNABLE (NullPriorityRunnable/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_notifyObject (fn jm_notifyObject [this _anyType]
        (JR/notify _anyType)))
    
(set jm_waitObject (fn jm_waitObject [this _anyType]
        (JR/wait _anyType)))
    
(set jm_waitObjectFor (fn jm_waitObjectFor [this _anyType _delay]
        (JR/invoke (TsUtil/jm_getInstance) :jm_waitFor _anyType _delay)))
    
(set jm_processThread (fn jm_processThread [this _runnable]
        (var _thread (Thread/jnew_1 _runnable))
        (JR/invoke _thread :jm_start)))

(set jproto @{:java-type "ThreadObjectUtil" :java-interfaces [] :jm_notifyObject jm_notifyObject :types_jm_notifyObject_1 ["Any" "Any" ]  :jm_notifyObject_1 jm_notifyObject :jm_waitObject jm_waitObject :types_jm_waitObject_1 ["Any" "Any" ]  :jm_waitObject_1 jm_waitObject :jm_waitObjectFor jm_waitObjectFor :types_jm_waitObjectFor_2 ["Any" "Any" "LONG" ]  :jm_waitObjectFor_2 jm_waitObjectFor :jm_processThread jm_processThread :types_jm_processThread_1 ["Any" "Runnable" ]  :jm_processThread_1 jm_processThread})


