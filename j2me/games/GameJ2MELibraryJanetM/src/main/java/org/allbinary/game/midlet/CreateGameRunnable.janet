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
# package org.allbinary.game.midlet

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Runnable :as Runnable)
(defn- DemoGameMidletEvent/jnew_2 [& args] (JR/call jfile "./DemoGameMidletEvent" "jnew_2" args))
(defn- DemoGameMidletStateFactory/jm_getInstance [& args] (JR/call jfile "./DemoGameMidletStateFactory" "jm_getInstance" args))
(defn- DemoGameMidletEventHandler/jm_getInstance [& args] (JR/call jfile "./DemoGameMidletEventHandler" "jm_getInstance" args))

# Java class CreateGameRunnable
(var jproto nil)
(var jnew_2 nil)
(var jm_run nil)

    
(set jnew_2 (fn jnew_2 [_demoGameMidlet _hashtable]
    (var this (JR/constructorTable @{:jclass "CreateGameRunnable" :jname "org.allbinary.game.midlet.CreateGameRunnable" :f_logUtil nil :f_commonStrings nil :f_demoGameMidlet nil :f_hashtable nil :f_startGameMidletEvent nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    
    
        (set (this :f_demoGameMidlet) _demoGameMidlet)
        (set (this :f_hashtable) _hashtable)
        (set (this :f_startGameMidletEvent) (DemoGameMidletEvent/jnew_2 this ((DemoGameMidletStateFactory/jm_getInstance) :f_START_GAME)))
    this))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START_RUNNABLE) this ((this :f_commonStrings) :f_RUN))
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (JR/invoke (this :f_demoGameMidlet) :jm_commandAction ((MyCommandsFactory/jm_getInstance) :f_SET_DISPLAYABLE) _progressCanvas)
            (JR/invoke (this :f_demoGameMidlet) :jm_stopGameCanvasRunnableInterface)
            (JR/invoke (this :f_demoGameMidlet) :jm_setGameCanvasRunnableInterface (JR/invoke (this :f_demoGameMidlet) :jm_createGameCanvasRunnableInterface))
            (JR/invoke (JR/invoke (this :f_demoGameMidlet) :jm_getGameCanvasRunnableInterface) :jm_setLoadStateHashtable (this :f_hashtable))
            (JR/invoke (this :f_demoGameMidlet) :jm_startGameCanvasRunnableInterface)
            (JR/invoke (DemoGameMidletEventHandler/jm_getInstance) :jm_fireEvent (this :f_startGameMidletEvent))
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END_RUNNABLE) this ((this :f_commonStrings) :f_RUN)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_RUN) _e))))))

(set jproto @{:java-type "CreateGameRunnable" :java-interfaces ["Runnable" ] :jm_run jm_run :jm_run_0 jm_run})


