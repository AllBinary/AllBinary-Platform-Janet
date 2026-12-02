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
(defn- GameTickDisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(import ./GameRunnable :as GameRunnable)

# Java class GameCanvasRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)
(var jm_processLoopSleep nil)

    
(set jnew_1 (fn jnew_1 [_allBinaryGameCanvas]
    (var this (JR/constructorTable @{:jclass "GameCanvasRunnable" :jname "org.allbinary.game.displayable.canvas.GameCanvasRunnable" :f_logUtil nil :f_gameTickDisplayInfoSingleton nil :f_allBinaryGameCanvas nil :f_gameTickTimeDelayHelper nil} jproto))
    (JR/initReceiver this GameRunnable/jproto GameRunnable/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
        (set (this :f_allBinaryGameCanvas) _allBinaryGameCanvas)
    this))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/invoke (JR/invoke (this :f_allBinaryGameCanvas) :jm_getLoopTimeHelperP) :jm_setStartTime (JR/invoke (this :f_gameTickTimeDelayHelper) :jm_setStartTime))
            (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_update)
            (JR/invoke (this :f_allBinaryGameCanvas) :jm_processGame))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e))))))
    
(set jm_processLoopSleep (fn jm_processLoopSleep [this]
        (JR/invoke (this :f_allBinaryGameCanvas) :jm_processLoopSleep)))

(set jproto (table/setproto @{:java-type "GameCanvasRunnable" :java-interfaces [] :jm_run jm_run :jm_run_0 jm_run :jm_processLoopSleep jm_processLoopSleep :jm_processLoopSleep_0 jm_processLoopSleep} GameRunnable/jproto))


