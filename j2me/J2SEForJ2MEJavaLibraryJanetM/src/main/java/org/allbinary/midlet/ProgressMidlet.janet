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
# package org.allbinary.midlet

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PrimaryThreadPool/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/thread/PrimaryThreadPool" "jm_getInstance" args))
(import ../../../java/lang/Runnable :as Runnable)
(import ./AllBinaryMidlet :as AllBinaryMidlet)
(defn- MidletExitProcessorFactory/jm_getInstance [& args] (JR/call jfile "./MidletExitProcessorFactory" "jm_getInstance" args))
(defn- ExitRunnable/jnew_3 [& args] (JR/call jfile "./ExitRunnable" "jnew_3" args))

#J2SEForJ2ME
# Java class ProgressMidlet
(var jproto nil)
(var jnew_1 nil)
(var jm_preInit nil)
(var jm_exitProgress nil)

    
(set jnew_1 (fn jnew_1 [_clientInformationFactory]
    (var this (JR/constructorTable @{:jclass "ProgressMidlet" :jname "org.allbinary.midlet.ProgressMidlet" :f_abeClientInformation nil} jproto))
    (JR/initReceiver this AllBinaryMidlet/jproto AllBinaryMidlet/jnew_0)
    
        (JR/invoke this :jm_preInit)
        (set (this :f_abeClientInformation) (JR/invoke _clientInformationFactory :jm_getInstance))
    this))
    
(set jm_preInit (fn jm_preInit [this]
    nil))
    
(set jm_exitProgress (fn jm_exitProgress [this _isProgress]
        (var _processor (JR/invoke (MidletExitProcessorFactory/jm_getInstance) :jm_getExitInstance this))
        (try
            (do
            (var _primaryThreadPool (PrimaryThreadPool/jm_getInstance))
            (var _runnable (ExitRunnable/jnew_3 this _processor _isProgress))
            (JR/invoke _primaryThreadPool :jm_runTask _runnable))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "exit" _e)
            (try
                (do
                (JR/invoke _processor :jm_process))
                ([_e2 jfiber] (do (unless (and (table? _e2) (get _e2 :jclass)) (propagate _e2 jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "exit" _e)))))))))

(set jproto (table/setproto @{:java-type "ProgressMidlet" :java-interfaces [] :jm_preInit jm_preInit :jm_preInit_0 jm_preInit :jm_exitProgress jm_exitProgress :jm_exitProgress_1 jm_exitProgress} AllBinaryMidlet/jproto))


