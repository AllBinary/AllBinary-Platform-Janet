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
(import ./GameRunnable :as GameRunnable)

# Java class RunnableCanvasSingleThreadStartRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)
(var jm_processLoopSleep nil)

    
(set jnew_1 (fn jnew_1 [_demoCanvas]
    (var this (JR/constructorTable @{:jclass "RunnableCanvasSingleThreadStartRunnable" :jname "org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable" :f_logUtil nil :f_runnableCanvas nil} jproto))
    (JR/initReceiver this GameRunnable/jproto GameRunnable/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
        (set (this :f_runnableCanvas) _demoCanvas)
    this))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/invoke (this :f_runnableCanvas) :jm_run))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e))))))
    
(set jm_processLoopSleep (fn jm_processLoopSleep [this]
        (JR/invoke (this :f_runnableCanvas) :jm_processLoopSleep)))

(set jproto (table/setproto @{:java-type "RunnableCanvasSingleThreadStartRunnable" :java-interfaces [] :jm_run jm_run :jm_run_0 jm_run :jm_processLoopSleep jm_processLoopSleep :jm_processLoopSleep_0 jm_processLoopSleep} GameRunnable/jproto))


