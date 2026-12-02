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
# package org.allbinary.graphics.displayable.screen

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/awt/Desktop :as Desktop)
(import ../../../../../java/net/URI :as URI)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- AboutCommandProcessor/jm_getInstance [& args] (JR/call jfile "./AboutCommandProcessor" "jm_getInstance" args))

# Java class WebCommandProcessor
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "WebCommandProcessor" :jname "org.allbinary.graphics.displayable.screen.WebCommandProcessor" :f_logUtil nil :f_aboutCommandProcessor nil :f_list nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_aboutCommandProcessor (AboutCommandProcessor/jm_getInstance))
    (put this :f_list (BasicArrayListD/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_process (fn jm_process [this _midletCommandListener _command _canvas]
        (try
            (do
            (if (and (Desktop/jm_isDesktopSupported) (JR/invoke (Desktop/jm_getDesktop) :jm_isSupported ((Desktop/jstatic_Action) :f_BROWSE)))
                (do
                (JR/invoke (Desktop/jm_getDesktop) :jm_browse (URI/jnew_1 (JR/invoke (this :f_list) :jm_removeAt 0))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_PROCESS) _e))))))

(set jproto @{:java-type "WebCommandProcessor" :java-interfaces [] :jm_process jm_process :types_jm_process_3 ["Any" "CommandListener" "Command" "Canvas" ]  :jm_process_3 jm_process})


