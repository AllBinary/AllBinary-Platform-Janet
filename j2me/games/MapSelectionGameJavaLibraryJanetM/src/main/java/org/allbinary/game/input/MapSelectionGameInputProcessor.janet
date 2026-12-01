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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Canvas/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_LEFT" args))
(defn- Canvas/jstatic_RIGHT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(defn- Canvas/jstatic_UP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_UP" args))
(defn- Canvas/jstatic_DOWN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_DOWN" args))
(defn- Canvas/jstatic_KEY_NUM0 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM0" args))
(defn- LockedFeatureNotificationUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/system/security/licensing/LockedFeatureNotificationUtil" "jm_getInstance" args))
(defn- LockedUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/system/security/licensing/LockedUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/canvas/Processor :as Processor)
(defn- GameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/event/GameKeyEventHandler" "jm_getInstance" args))
(defn- GameKeyEventUtil/jm_getKey [& args] (JR/call jfile "../../../../org/allbinary/game/input/event/GameKeyEventUtil" "jm_getKey" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SelectSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/SelectSound" "jm_getInstance" args))
(import ../../../../org/allbinary/thread/ABRunnable :as ABRunnable)
(defn- ThreadObjectUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/thread/ThreadObjectUtil" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- GameInputProcessorComposite/jnew_2 [& args] (JR/call jfile "./GameInputProcessorComposite" "jnew_2" args))

# Java class MapSelectionGameInputProcessor
(var jproto nil)
(var jnew_4 nil)
(var jm_process nil)
(var jm_onInput nil)
(var jm_processInput nil)
(var jm_initInputProcessors nil)
(var jm_getName nil)
(var jm_getPlayerGameInput nil)
(JR/aliasClass (curenv) "MapSelectionGameInputProcessor/")
(var MapSelectionRunnable/jproto nil)
(var MapSelectionRunnable/jnew_1 nil)
(var MapSelectionRunnable/jm_run nil)

# Java member class MapSelectionRunnable
(def- jenv_MapSelectionRunnable (make-env (curenv)))
(each jform '[
# Java class MapSelectionRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)

        
(set jnew_1 (fn jnew_1 [_inputProcessor]
    (var this (table/setproto @{:jclass "MapSelectionRunnable" :f_inputProcessor nil} jproto))
        
    (JR/superInit this (ABRunnable/jnew_0))
            (set (this :f_inputProcessor) _inputProcessor)
    this))
        
(set jm_run (fn jm_run [this]
            (try
                (do
                (:jm_setRunning this true)
                (:jm_add (SecondaryPlayerQueueFactory/jm_getInstance) (SelectSound/jm_getInstance))
                (var _track (JR/i32 (+ (JR/className (JR/className ((this :f_inputProcessor) :f_preGameSelectorPaintable))) 1)))
                (var _wave (JR/className ((this :f_inputProcessor) :f_raceTrackGeographicMapInterfaceFactoryInterface)))
                (JR/className (JR/className (JR/className ((this :f_inputProcessor) :f_gameCanvas))))
                (JR/className ((this :f_inputProcessor) :f_gameCanvas))
                (:jm_removeListener (GameKeyEventHandler/jm_getInstance) (:jm_getPlayerGameInput (this :f_inputProcessor)))
                (:jm_setRunning this false))
                ([_e] (do
                (:jm_setRunning this false)
                (var _logUtil (LogUtil/jm_getInstance))
                (var _commonStrings (CommonStrings/jm_getInstance))
                (:jm_put _logUtil (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e))))))

(set jproto (table/setproto @{:jm_run jm_run} ABRunnable/jproto))

] (eval jform jenv_MapSelectionRunnable))
(JR/mergeClass (curenv) jenv_MapSelectionRunnable "MapSelectionRunnable/")

    
(set jnew_4 (fn jnew_4 [_gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex]
    (var this (table/setproto @{:jclass "MapSelectionGameInputProcessor" :f_logUtil nil :f_gameCanvas nil :f_raceTrackGeographicMapInterfaceFactoryInterface nil :f_preGameSelectorPaintable nil :f_inputTimeHelper nil :f_playerGameInput nil :f_lockedIndex 0 :f_abRunnable nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    (put this :f_inputTimeHelper (TimeDelayHelper/jnew_1 650))
    
    
    (put this :f_abRunnable (MapSelectionRunnable/jnew_1 this))
    (JR/superInit this (Processor/jnew_0))
        (set (this :f_gameCanvas) _gameCanvas)
        (set (this :f_raceTrackGeographicMapInterfaceFactoryInterface) _raceTrackGeographicMapInterfaceFactoryInterface)
        (set (this :f_preGameSelectorPaintable) _mapSelectorPaintable)
        (set (this :f_playerGameInput) (GameInputProcessorComposite/jnew_2 "Map Selection" this))
        (set (this :f_lockedIndex) _lockedIndex)
    this))
    
(set jm_process (fn jm_process [this]
        (:jm_update (:jm_getPlayerGameInput this))))
    
(set jm_onInput (fn jm_onInput [this _list]
        (var _size (:jm_size _list))
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (< _index _size))
                (label jcontinue
            (var _anyType (:jm_get _list _index))
            (var _key (GameKeyEventUtil/jm_getKey _anyType))
            (if (or (or (or (= _key (Canvas/jstatic_LEFT)) (= _key (Canvas/jstatic_RIGHT))) (= _key (Canvas/jstatic_UP))) (= _key (Canvas/jstatic_DOWN)))
                (do
                (if (:jm_isTimeTNT (this :f_inputTimeHelper))
                    (do
                    (:jm_add (SecondaryPlayerQueueFactory/jm_getInstance) (SelectSound/jm_getInstance))
                    (JR/className (:jm_getPreGameSelectionForm (this :f_preGameSelectorPaintable)))
                    (do (set jbreak true) (return jcontinue)))))
                (if (= _key (Canvas/jstatic_KEY_NUM0))
                (do
                (var _selectedIndex (JR/className (:jm_getPreGameSelectionForm (this :f_preGameSelectorPaintable))))
                (if (or (< _selectedIndex (this :f_lockedIndex)) (not (:jm_isLocked (LockedUtil/jm_getInstance))))
                    (do
                    (if (not (:jm_isRunning (this :f_abRunnable)))
                        (do
                        (:jm_setRunning (this :f_abRunnable) true)
                        (:jm_processThread (ThreadObjectUtil/jm_getInstance) (this :f_abRunnable))))
                    (do (set jbreak true) (return jcontinue)))
                    (do
                    (:jm_fire (LockedFeatureNotificationUtil/jm_getInstance)))))))
            (:jm_clear _list))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_processInput (fn jm_processInput [this _layerManager]
    nil))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
    nil))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (:jm_toString this)))))
    
(set jm_getPlayerGameInput (fn jm_getPlayerGameInput [this]
    (label jreturn
        (return jreturn (this :f_playerGameInput)))))

(set jproto (table/setproto @{:jm_process jm_process :jm_onInput jm_onInput :jm_processInput jm_processInput :jm_initInputProcessors jm_initInputProcessors :jm_getName jm_getName :jm_getPlayerGameInput jm_getPlayerGameInput} Processor/jproto))


