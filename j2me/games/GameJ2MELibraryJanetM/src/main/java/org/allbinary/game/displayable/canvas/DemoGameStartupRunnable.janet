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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../org/allbinary/thread/ABRunnable :as ABRunnable)

# Java class DemoGameStartupRunnable
(var jproto nil)
(var jcell_TYPE :jnone)
(var jstatic_TYPE nil)
(var jsetstatic_TYPE nil)
(var jnew_1 nil)
(var jm_run nil)
(var jm_getType nil)

(set jstatic_TYPE (fn jstatic_TYPE []
  (when (= jcell_TYPE :jnone) (set jcell_TYPE 4))
  jcell_TYPE))
(set jsetstatic_TYPE (fn jsetstatic_TYPE [value] (set jcell_TYPE value)))

    
(set jnew_1 (fn jnew_1 [_demoCanvas]
    (var this (JR/constructorTable @{:jclass "DemoGameStartupRunnable" :jname "org.allbinary.game.displayable.canvas.DemoGameStartupRunnable" :f_logUtil nil :f_demoCanvas nil} jproto))
    (JR/initReceiver this ABRunnable/jproto ABRunnable/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
        (set (this :f_demoCanvas) _demoCanvas)
    this))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/invoke this :jm_setRunning true)
            (JR/invoke (this :f_demoCanvas) :jm_stopGameDemo)
            (JR/invoke (this :f_demoCanvas) :jm_create)
            (JR/invoke (this :f_demoCanvas) :jm_start)
            (JR/invoke this :jm_setRunning false))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke this :jm_setRunning false)
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e))))))
    
(set jm_getType (fn jm_getType [this]
        (jstatic_TYPE)))

(set jproto (table/setproto @{:java-type "DemoGameStartupRunnable" :java-interfaces [] :jm_run jm_run :jm_run_0 jm_run :jm_getType jm_getType :jm_getType_0 jm_getType} ABRunnable/jproto))


