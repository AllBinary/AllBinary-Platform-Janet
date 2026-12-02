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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ../../../java/lang/Thread :as Thread)

# Java class ThreadUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_isRunning nil)
(var jm_join nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ThreadUtil" :jname "org.allbinary.thread.ThreadUtil" :f_logUtil nil :f_JOIN nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_JOIN "join")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_isRunning (fn jm_isRunning [this _thread]
        (if (and (not (nil? _thread)) (JR/invoke _thread :jm_isAlive))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_join (fn jm_join [this _thread]
        (if (JR/invoke (jm_getInstance) :jm_isRunning _thread)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Waiting for Thread To Join/End" this (this :f_JOIN))
            (JR/invoke _thread :jm_join)))))

(set jproto @{:java-type "ThreadUtil" :java-interfaces [] :jm_isRunning jm_isRunning :types_jm_isRunning_1 ["Any" "Thread" ]  :jm_isRunning_1 jm_isRunning :jm_join jm_join :types_jm_join_1 ["Any" "Thread" ]  :jm_join_1 jm_join})


