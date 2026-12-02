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
# package org.allbinary.input

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../org/allbinary/android/input/motion/AnalogLocationInputProcessor :as AnalogLocationInputProcessor)
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(defn- GameKeyEvent/jstatic_NONE [& args] (JR/call jfile "../../../org/allbinary/game/input/event/GameKeyEvent" "jstatic_NONE" args))
(defn- GameKeyEventFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/input/event/GameKeyEventFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class DirectionalAnalogLocationInputProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)
(var jm_getSourceId nil)

    
(set jnew_1 (fn jnew_1 [_inputProcessorArray]
    (var this (JR/constructorTable @{:jclass "DirectionalAnalogLocationInputProcessor" :jname "org.allbinary.input.DirectionalAnalogLocationInputProcessor" :f_logUtil nil :f_inputProcessorArray nil :f_gameKeyFactory nil :f_leftGameKeyEvent nil :f_rightGameKeyEvent nil :f_upGameKeyEvent nil :f_downGameKeyEvent nil :f_leftTriggerGameKeyEvent nil :f_rightTriggerGameKeyEvent nil} jproto))
    (JR/initReceiver this AnalogLocationInputProcessor/jproto AnalogLocationInputProcessor/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    (put this :f_gameKeyFactory (GameKeyFactory/jm_getInstance))
    (put this :f_leftGameKeyEvent (GameKeyEvent/jstatic_NONE))
    (put this :f_rightGameKeyEvent (GameKeyEvent/jstatic_NONE))
    (put this :f_upGameKeyEvent (GameKeyEvent/jstatic_NONE))
    (put this :f_downGameKeyEvent (GameKeyEvent/jstatic_NONE))
    (put this :f_leftTriggerGameKeyEvent (GameKeyEvent/jstatic_NONE))
    (put this :f_rightTriggerGameKeyEvent (GameKeyEvent/jstatic_NONE))
        (set (this :f_inputProcessorArray) _inputProcessorArray)
        (try
            (do
            (set (this :f_leftGameKeyEvent) (JR/invoke (GameKeyEventFactory/jm_getInstance) :jm_getInstanceForInput this ((this :f_gameKeyFactory) :f_LEFT)))
            (set (this :f_rightGameKeyEvent) (JR/invoke (GameKeyEventFactory/jm_getInstance) :jm_getInstanceForInput this ((this :f_gameKeyFactory) :f_RIGHT)))
            (set (this :f_upGameKeyEvent) (JR/invoke (GameKeyEventFactory/jm_getInstance) :jm_getInstanceForInput this ((this :f_gameKeyFactory) :f_UP)))
            (set (this :f_downGameKeyEvent) (JR/invoke (GameKeyEventFactory/jm_getInstance) :jm_getInstanceForInput this ((this :f_gameKeyFactory) :f_DOWN)))
            (set (this :f_leftTriggerGameKeyEvent) (JR/invoke (GameKeyEventFactory/jm_getInstance) :jm_getInstanceForInput this ((this :f_gameKeyFactory) :f_KEY_NUM0)))
            (set (this :f_rightTriggerGameKeyEvent) (JR/invoke (GameKeyEventFactory/jm_getInstance) :jm_getInstanceForInput this ((this :f_gameKeyFactory) :f_KEY_NUM5))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_process (fn jm_process [this _allbinaryLayerManager _analogLocationInput]
        (try
            (do
            (var _customGPoint nil)
            (set _customGPoint (JR/invoke _analogLocationInput :jm_getCustomGPoint))
            (var _x (JR/invoke _customGPoint :jm_getX))
            (var _y (JR/invoke _customGPoint :jm_getY))
            (var _leftTrigger (JR/invoke _analogLocationInput :jm_getLeftTrigger))
            (var _rightTrigger (JR/invoke _analogLocationInput :jm_getRightTrigger))
            (if (< _x 0)
                (do
                (JR/invoke ((this :f_inputProcessorArray) (JR/invoke (this :f_leftGameKeyEvent) :jm_getKey)) :jm_processAnalog _allbinaryLayerManager (this :f_leftGameKeyEvent) _x))
                (if (> _x 0)
                (do
                (JR/invoke ((this :f_inputProcessorArray) (JR/invoke (this :f_rightGameKeyEvent) :jm_getKey)) :jm_processAnalog _allbinaryLayerManager (this :f_rightGameKeyEvent) _x))))
            (if (< _y 0)
                (do
                (JR/invoke ((this :f_inputProcessorArray) (JR/invoke (this :f_downGameKeyEvent) :jm_getKey)) :jm_processAnalog _allbinaryLayerManager (this :f_downGameKeyEvent) _y))
                (if (> _y 0)
                (do
                (JR/invoke ((this :f_inputProcessorArray) (JR/invoke (this :f_upGameKeyEvent) :jm_getKey)) :jm_processAnalog _allbinaryLayerManager (this :f_upGameKeyEvent) _y))))
            (if (> _leftTrigger 0)
                (do
                (JR/invoke ((this :f_inputProcessorArray) (JR/invoke (this :f_leftTriggerGameKeyEvent) :jm_getKey)) :jm_processAnalog _allbinaryLayerManager (this :f_leftTriggerGameKeyEvent) _leftTrigger)))
            (if (> _rightTrigger 0)
                (do
                (JR/invoke ((this :f_inputProcessorArray) (JR/invoke (this :f_rightTriggerGameKeyEvent) :jm_getKey)) :jm_processAnalog _allbinaryLayerManager (this :f_rightTriggerGameKeyEvent) _rightTrigger))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put "Unable to process analog input" this (_commonStrings :f_PROCESS) _e))))))
    
(set jm_getSourceId (fn jm_getSourceId [this]
        0))

(set jproto (table/setproto @{:java-type "DirectionalAnalogLocationInputProcessor" :java-interfaces ["GameKeyEventSourceInterface" ] :jm_process jm_process :types_jm_process_2 ["Any" "AllBinaryLayerManager" "AnalogLocationInput" ]  :jm_process_2 jm_process :jm_getSourceId jm_getSourceId :jm_getSourceId_0 jm_getSourceId} AnalogLocationInputProcessor/jproto))


