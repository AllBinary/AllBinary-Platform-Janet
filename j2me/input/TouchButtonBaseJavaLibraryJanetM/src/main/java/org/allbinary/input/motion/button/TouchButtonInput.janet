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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/input/Input :as Input)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- GameKeyEvent/jstatic_NONE [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEvent" "jstatic_NONE" args))
(defn- GameKeyEventFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEventFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class TouchButtonInput
(var jproto nil)
(var jnew_2 nil)
(var jm_update nil)
(var jm_getSourceId nil)
(var jm_getGameKeyEvent nil)

    
(set jnew_2 (fn jnew_2 [_id _name]
    (var this (JR/constructorTable @{:jclass "TouchButtonInput" :jname "org.allbinary.input.motion.button.TouchButtonInput" :f_logUtil nil :f_gameKeyEventFactory nil :f_TOUCH_BUTTON_SOURCE_ID 0 :f_gameKeyEvent nil} jproto))
        (JR/initReceiver this Input/jproto Input/jnew_2 _id _name)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_gameKeyEventFactory (GameKeyEventFactory/jm_getInstance))
    (put this :f_TOUCH_BUTTON_SOURCE_ID ((this :f_gameKeyEventFactory) :f_TOUCH_BUTTON_SOURCE_ID))
    (put this :f_gameKeyEvent (GameKeyEvent/jstatic_NONE))
        (var _inputFactory (InputFactory/jm_getInstance))
        (JR/invoke _inputFactory :jm_add (JR/invoke this :jm_getId) this)
    this))
    
(set jm_update (fn jm_update [this _inputToGameKeyMapping]
        (try
            (do
            (var _gameKey (JR/invoke _inputToGameKeyMapping :jm_getInstance (JR/invoke this :jm_getId)))
            (set (this :f_gameKeyEvent) (JR/invoke (this :f_gameKeyEventFactory) :jm_getInstanceForInput this _gameKey)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_UPDATE) _e))))))
    
(set jm_getSourceId (fn jm_getSourceId [this]
        (this :f_TOUCH_BUTTON_SOURCE_ID)))
    
(set jm_getGameKeyEvent (fn jm_getGameKeyEvent [this]
        (this :f_gameKeyEvent)))

(set jproto (table/setproto @{:java-type "TouchButtonInput" :java-interfaces ["GameKeyEventSourceInterface" ] :jm_update jm_update :types_jm_update_1 ["Any" "InputToGameKeyMapping" ]  :jm_update_1 jm_update :jm_getSourceId jm_getSourceId :jm_getSourceId_0 jm_getSourceId :jm_getGameKeyEvent jm_getGameKeyEvent :jm_getGameKeyEvent_0 jm_getGameKeyEvent} Input/jproto))


