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
# package org.allbinary.game.init

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- GameInitializedEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/GameInitializedEventHandler" "jm_getInstance" args))
(defn- FeatureResourceInitializationUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/resource/FeatureResourceInitializationUtil" "jm_getInstance" args))
(defn- SWTJOGLProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/threed/SWTJOGLProcessor" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(import ../../../../java/lang/Thread :as Thread)

# Java class DefaultGameInitializationListener
(var jproto nil)
(var jnew_0 nil)
(var jm_onEvent nil)
(var jm_onGameInitialized nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DefaultGameInitializationListener" :jname "org.allbinary.game.init.DefaultGameInitializationListener" :f_logUtil nil :f_swtJOGLProcessor nil :f_firstTime false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_swtJOGLProcessor (SWTJOGLProcessor/jm_getInstance))
    (put this :f_firstTime true)
        (var _gameInitializedEventHandler (GameInitializedEventHandler/jm_getInstance))
        (JR/invoke _gameInitializedEventHandler :jm_removeAllListeners)
        (JR/invoke _gameInitializedEventHandler :jm_addListenerInterface this)
    this))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onGameInitialized (fn jm_onGameInitialized [this _gameInitializedEvent]
        (var _ON_GAME_INITIALIZED "onGameInitialized")
        (var _commonStrings (CommonStrings/jm_getInstance))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (_commonStrings :f_START) this _ON_GAME_INITIALIZED)
            (do
                (while (not (JR/invoke (this :f_swtJOGLProcessor) :jm_isHolderCreated))
                    (do
                (JR/invoke (this :f_logUtil) :jm_putF (_commonStrings :f_UPDATE) this _ON_GAME_INITIALIZED)
                (Thread/jm_sleep 20))))
            (JR/invoke (FeatureResourceInitializationUtil/jm_getInstance) :jm_init (JR/invoke _gameInitializedEvent :jm_getLevel))
            (if (this :f_firstTime)
                (do
                (set (this :f_firstTime) false))
                (do
                (JR/invoke (this :f_swtJOGLProcessor) :jm_onSurfaceChanged))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this _ON_GAME_INITIALIZED _e))))))

(set jproto @{:java-type "DefaultGameInitializationListener" :java-interfaces ["GameInitializedListenerInterface" ] :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onGameInitialized jm_onGameInitialized :types_jm_onGameInitialized_1 ["Any" "GameInitializedEvent" ]  :jm_onGameInitialized_1 jm_onGameInitialized})


