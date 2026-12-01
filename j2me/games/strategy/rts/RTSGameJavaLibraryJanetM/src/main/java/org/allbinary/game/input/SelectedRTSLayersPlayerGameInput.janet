# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
(defn- Canvas/jstatic_KEY_NUM1 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM1" args))
(defn- Canvas/jstatic_KEY_NUM3 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM3" args))
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- DowngradeSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/DowngradeSound" "jm_getInstance" args))
(defn- UpgradeSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/UpgradeSound" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- InputFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" "jm_getInstance" args))
(defn- GameKeyEvent/jstatic_NONE [& args] (JR/call jfile "../../../../org/allbinary/game/input/event/GameKeyEvent" "jstatic_NONE" args))
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jm_getNullInstance" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(import ./PlayerGameInput :as PlayerGameInput)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))
(defn- SelectedRTSLayersPlayerUpgradeGameInputProcessor/jnew_1 [& args] (JR/call jfile "./SelectedRTSLayersPlayerUpgradeGameInputProcessor" "jnew_1" args))
(defn- SelectedRTSLayersPlayerDowngradeGameInputProcessor/jnew_1 [& args] (JR/call jfile "./SelectedRTSLayersPlayerDowngradeGameInputProcessor" "jnew_1" args))
(defn- GameInputProcessorUtil/jm_init [& args] (JR/call jfile "./GameInputProcessorUtil" "jm_init" args))

# Java class SelectedRTSLayersPlayerGameInput
(var jproto nil)
(var jnew_5 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_isSelected nil)
(var jm_upgrade nil)
(var jm_downgrade nil)
(var jm_initInputProcessors nil)
(var jm_processInputKey nil)
(var jm_processInput nil)
(var jm_getSelectedBasicArrayList nil)
(var jm_addSelectedRTSLayer nil)
(var jm_setSelectedRTSLayer nil)
(var jm_getLastSelectedRtsLayer nil)
(var jm_selectAllPreselected nil)
(var jm_deselectAllPreselected nil)
(var jm_deselectAll nil)
(var jm_isAnyRTSLayerSelected nil)
(var jm_getPaintSelectedRTSLayersList nil)
(var jm_getPreSelectedRTSLayersList nil)

    
(set jnew_5 (fn jnew_5 [_towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface]
    (var this (table/setproto @{:jclass "SelectedRTSLayersPlayerGameInput" :f_inputProcessorArray nil :f_list nil :f_isSingleKeyProcessing false :f_selectedRTSLayersList nil :f_preSelectedRTSLayersList nil :f_paintSelectedRTSLayersList nil :f_rtsPlayerLayerInterface nil :f_selectRTSLayerVisitorInterface nil :f_upgradeGameNotificationEvent nil :f_noMoneyGameNotificationEvent nil :f_downgradeGameNotificationEvent nil} jproto))
    (put this :f_inputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    
    (put this :f_isSingleKeyProcessing (or (:jm_isFeature (Features/jm_getInstance) ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_REPEAT_PRESS)) (:jm_isFeature (Features/jm_getInstance) ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_PRESS))))
    (put this :f_selectedRTSLayersList (BasicArrayListD/jnew_0))
    (put this :f_preSelectedRTSLayersList (BasicArrayListD/jnew_0))
    (put this :f_paintSelectedRTSLayersList (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))
    
    
    
    
    
        (JR/superInit this (PlayerGameInput/jnew_3 _list (BasicArrayListD/jnew_0) _playerInputId))
        (:jm_initInputProcessors this)
        (set (this :f_rtsPlayerLayerInterface) _rtsPlayerLayerInterface)
        (set (this :f_list) _list)
        (set (this :f_selectRTSLayerVisitorInterface) (:jm_create _selectRTSLayerVisitorFactoryInterface this))
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_upgradeGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_UPGRADE) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_noMoneyGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NO_MONEY) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_downgradeGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_DOWNGRADE) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_PINK) ((BooleanFactory/jm_getInstance) :f_FALSE)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_upgradeGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_noMoneyGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_downgradeGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_isSelected (fn jm_isSelected [this _rtsLayer]
    (label jreturn
        (if (:jm_contains (this :f_selectedRTSLayersList) _rtsLayer)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_upgrade (fn jm_upgrade [this]
        (var _anyChanged false)
        (do
            (var _index (JR/i32 (- (:jm_size (this :f_selectedRTSLayersList)) 1)))
            (while (>= _index 0)
                (do
            (var _rtsLayer (:jm_get (this :f_selectedRTSLayersList) _index))
            (if (:jm_isUpgradeable _rtsLayer)
                (do
                (var _capital (:jm_getCapital (this :f_rtsPlayerLayerInterface)))
                (var _upgradeCost (:jm_getUpgradeCost _rtsLayer))
                (if (<= _upgradeCost (:jm_getTotalMoney _capital))
                    (do
                    (set _anyChanged true)
                    (:jm_add (this :f_rtsPlayerLayerInterface) (UpgradeSound/jm_getInstance))
                    (:jm_upgrade _rtsLayer)
                    (:jm_removeMoney _capital _upgradeCost)
                    (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface (this :f_rtsPlayerLayerInterface)))
                        (do
                        (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_upgradeGameNotificationEvent)))))
                    (do
                    (:jm_add (this :f_rtsPlayerLayerInterface) (ErrorSound/jm_getInstance))
                    (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface (this :f_rtsPlayerLayerInterface)))
                        (do
                        (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_noMoneyGameNotificationEvent)))))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (if _anyChanged
            (do
            (var _rtsPlayerGameInput (:jm_getPlayerGameInput (this :f_rtsPlayerLayerInterface)))
            (:jm_updatePaintable _rtsPlayerGameInput)))))
    
(set jm_downgrade (fn jm_downgrade [this]
        (var _anyChanged false)
        (do
            (var _index (:jm_size (this :f_selectedRTSLayersList)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (var _rtsLayer (:jm_get (this :f_selectedRTSLayersList) _index))
            (if (:jm_isDowngradeable _rtsLayer)
                (do
                (set _anyChanged true)
                (:jm_add (this :f_rtsPlayerLayerInterface) (DowngradeSound/jm_getInstance))
                (var _downgradeCost (:jm_getDowngradeCost _rtsLayer))
                (:jm_downgrade _rtsLayer)
                (var _capital (:jm_getCapital (this :f_rtsPlayerLayerInterface)))
                (:jm_addMoney _capital _downgradeCost)
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface (this :f_rtsPlayerLayerInterface)))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_downgradeGameNotificationEvent)))))))))
        (if _anyChanged
            (do
            (var _rtsPlayerGameInput (:jm_getPlayerGameInput (this :f_rtsPlayerLayerInterface)))
            (:jm_updatePaintable _rtsPlayerGameInput)))))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_KEY_NUM1)) (SelectedRTSLayersPlayerUpgradeGameInputProcessor/jnew_1 this))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_KEY_NUM3)) (SelectedRTSLayersPlayerDowngradeGameInputProcessor/jnew_1 this))
        (GameInputProcessorUtil/jm_init (this :f_inputProcessorArray))))
    
(set jm_processInputKey (fn jm_processInputKey [this _key]
        (if (not (nil? (this :f_selectedRTSLayersList)))
            (do
            (JR/className ((this :f_inputProcessorArray) _key))))))
    
(set jm_processInput (fn jm_processInput [this _layerManager]
        (try
            (do
            (var _size (:jm_size (this :f_list)))
            (var _key 0)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _gameKeyEvent (:jm_get (this :f_list) _index))
                (set _key (:jm_getKey _gameKeyEvent))
                (:jm_processInputKey this _key))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (if (this :f_isSingleKeyProcessing)
                (do
                (:jm_clear this))
                (do
                (:jm_update this))))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))
    
(set jm_getSelectedBasicArrayList (fn jm_getSelectedBasicArrayList [this]
    (label jreturn
        (return jreturn (this :f_selectedRTSLayersList)))))
    
(set jm_addSelectedRTSLayer (fn jm_addSelectedRTSLayer [this _selectedLayer]
        (set (this :f_paintSelectedRTSLayersList) (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))
        (if (= _selectedLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (:jm_deselectAll this)
            (:jm_clear (this :f_selectedRTSLayersList)))
            (do
            (if (not (:jm_contains (this :f_selectedRTSLayersList) _selectedLayer))
                (do
                (:jm_add (this :f_selectedRTSLayersList) _selectedLayer)))))
        (set (this :f_paintSelectedRTSLayersList) (this :f_selectedRTSLayersList))))
    
(set jm_setSelectedRTSLayer (fn jm_setSelectedRTSLayer [this _selectedLayer]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "Selected Layer: ")
        (if (not (nil? _selectedLayer))
            (do
            (:jm_append _stringBuffer (:jm_getName _selectedLayer))))
        (JR/className (this :f_logUtil))
        (set (this :f_paintSelectedRTSLayersList) (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))
        (:jm_visit (this :f_selectRTSLayerVisitorInterface) _selectedLayer)
        (:jm_deselectAll this)
        (if (> (:jm_size (this :f_selectedRTSLayersList)) 0)
            (do
            (:jm_clear (:jm_getPreSelectedRTSLayersList this))
            (var _tempList (:jm_getPreSelectedRTSLayersList this))
            (set (this :f_preSelectedRTSLayersList) (this :f_selectedRTSLayersList))
            (set (this :f_selectedRTSLayersList) _tempList)
            (JR/className (this :f_logUtil))))
        (if (not= _selectedLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (:jm_add (this :f_selectedRTSLayersList) _selectedLayer)))
        (set (this :f_paintSelectedRTSLayersList) (this :f_selectedRTSLayersList))))
    
(set jm_getLastSelectedRtsLayer (fn jm_getLastSelectedRtsLayer [this]
    (label jreturn
        (if (:jm_isAnyRTSLayerSelected this)
            (do
            (return jreturn (:jm_get (this :f_selectedRTSLayersList) (JR/i32 (- (:jm_size (this :f_selectedRTSLayersList)) 1)))))
            (do
            (return jreturn (CollidableDestroyableDamageableLayer/jm_getNullInstance)))))))
    
(set jm_selectAllPreselected (fn jm_selectAllPreselected [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "Select all Preselected: ")
        (:jm_append _stringBuffer (:jm_toString (this :f_preSelectedRTSLayersList)))
        (JR/className (this :f_logUtil))
        (do
            (var _index (JR/i32 (- (:jm_size (this :f_preSelectedRTSLayersList)) 1)))
            (while (>= _index 0)
                (do
            (var _rtsLayer (:jm_get (this :f_preSelectedRTSLayersList) _index))
            (:jm_select _rtsLayer))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_deselectAllPreselected (fn jm_deselectAllPreselected [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "Deselect all Preselected: ")
        (:jm_append _stringBuffer (:jm_toString (this :f_preSelectedRTSLayersList)))
        (JR/className (this :f_logUtil))
        (do
            (var _index (JR/i32 (- (:jm_size (this :f_preSelectedRTSLayersList)) 1)))
            (while (>= _index 0)
                (do
            (var _rtsLayer (:jm_get (this :f_preSelectedRTSLayersList) _index))
            (:jm_deselect _rtsLayer))
                (do (set _index (JR/i32 (- _index 1))))))
        (:jm_clear (this :f_preSelectedRTSLayersList))))
    
(set jm_deselectAll (fn jm_deselectAll [this]
        (do
            (var _index (JR/i32 (- (:jm_size (this :f_selectedRTSLayersList)) 1)))
            (while (>= _index 0)
                (do
            (var _rtsLayer (:jm_get (this :f_selectedRTSLayersList) _index))
            (:jm_deselect _rtsLayer))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_isAnyRTSLayerSelected (fn jm_isAnyRTSLayerSelected [this]
    (label jreturn
        (if (= (:jm_size (this :f_selectedRTSLayersList)) 0)
            (do
            (return jreturn false)))
        (return jreturn true))))
    
(set jm_getPaintSelectedRTSLayersList (fn jm_getPaintSelectedRTSLayersList [this]
    (label jreturn
        (return jreturn (this :f_paintSelectedRTSLayersList)))))
    
(set jm_getPreSelectedRTSLayersList (fn jm_getPreSelectedRTSLayersList [this]
    (label jreturn
        (return jreturn (this :f_preSelectedRTSLayersList)))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_isSelected jm_isSelected :jm_upgrade jm_upgrade :jm_downgrade jm_downgrade :jm_initInputProcessors jm_initInputProcessors :jm_processInputKey jm_processInputKey :jm_processInput jm_processInput :jm_getSelectedBasicArrayList jm_getSelectedBasicArrayList :jm_addSelectedRTSLayer jm_addSelectedRTSLayer :jm_setSelectedRTSLayer jm_setSelectedRTSLayer :jm_getLastSelectedRtsLayer jm_getLastSelectedRtsLayer :jm_selectAllPreselected jm_selectAllPreselected :jm_deselectAllPreselected jm_deselectAllPreselected :jm_deselectAll jm_deselectAll :jm_isAnyRTSLayerSelected jm_isAnyRTSLayerSelected :jm_getPaintSelectedRTSLayersList jm_getPaintSelectedRTSLayersList :jm_getPreSelectedRTSLayersList jm_getPreSelectedRTSLayersList} PlayerGameInput/jproto))


