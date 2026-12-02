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
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./GameRunnable :as GameRunnable)

# Java class GameCanvasPauseRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)
(var jm_processLoopSleep nil)

    
(set jnew_1 (fn jnew_1 [_allBinaryGameCanvas]
    (var this (JR/constructorTable @{:jclass "GameCanvasPauseRunnable" :jname "org.allbinary.game.displayable.canvas.GameCanvasPauseRunnable" :f_logUtil nil :f_allBinaryGameCanvas nil} jproto))
    (JR/initReceiver this GameRunnable/jproto GameRunnable/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
        (set (this :f_allBinaryGameCanvas) _allBinaryGameCanvas)
    this))
    
(set jm_run (fn jm_run [this]
    nil))
    
(set jm_processLoopSleep (fn jm_processLoopSleep [this]
        (try
            (do
            (var _features (Features/jm_getInstance))
            (var _isOpenGL (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)))
            (if _isOpenGL
                (do
                (JR/invoke (this :f_allBinaryGameCanvas) :jm_processSleep))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e))))))

(set jproto (table/setproto @{:java-type "GameCanvasPauseRunnable" :java-interfaces [] :jm_run jm_run :jm_run_0 jm_run :jm_processLoopSleep jm_processLoopSleep :jm_processLoopSleep_0 jm_processLoopSleep} GameRunnable/jproto))


