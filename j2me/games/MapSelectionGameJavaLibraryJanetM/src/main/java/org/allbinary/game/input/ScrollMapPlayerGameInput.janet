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
(defn- Canvas/jstatic_UP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_UP" args))
(defn- Canvas/jstatic_DOWN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_DOWN" args))
(defn- Canvas/jstatic_KEY_NUM9 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM9" args))
(defn- Canvas/jstatic_KEY_NUM7 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM7" args))
(defn- Graphics/jstatic_TOP [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_TOP" args))
(defn- Graphics/jstatic_BOTTOM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_BOTTOM" args))
(defn- Graphics/jstatic_VCENTER [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Graphics" "jstatic_VCENTER" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- InputFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" "jm_getInstance" args))
(defn- GameKeyEvent/jstatic_NONE [& args] (JR/call jfile "../../../../org/allbinary/game/input/event/GameKeyEvent" "jstatic_NONE" args))
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jm_getNullInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- ScrollMapEvent/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/layer/event/ScrollMapEvent" "jnew_1" args))
(defn- ScrollMapEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/layer/event/ScrollMapEventHandler" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./PlayerGameInput :as PlayerGameInput)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))
(defn- ScrollMapUpGameInputProcessor/jnew_1 [& args] (JR/call jfile "./ScrollMapUpGameInputProcessor" "jnew_1" args))
(defn- ScrollMapDownGameInputProcessor/jnew_1 [& args] (JR/call jfile "./ScrollMapDownGameInputProcessor" "jnew_1" args))
(defn- ScrollMapRightGameInputProcessor/jnew_1 [& args] (JR/call jfile "./ScrollMapRightGameInputProcessor" "jnew_1" args))
(defn- ScrollMapLeftGameInputProcessor/jnew_1 [& args] (JR/call jfile "./ScrollMapLeftGameInputProcessor" "jnew_1" args))
(defn- GameInputProcessorUtil/jm_init [& args] (JR/call jfile "./GameInputProcessorUtil" "jm_init" args))

# Java class ScrollMapPlayerGameInput
(var jproto nil)
(var jnew_3 nil)
(var jm_move nil)
(var jm_init nil)
(var jm_scrollMiddleX nil)
(var jm_scrollY nil)
(var jm_up nil)
(var jm_down nil)
(var jm_right nil)
(var jm_left nil)
(var jm_initInputProcessors nil)
(var jm_processInputKey nil)
(var jm_processInput nil)
(var jm_getSpecialHeight nil)
(var jm_getSpecialWidth nil)
(var jm_keepOnMapMaxY nil)
(var jm_keepOnMapMinY nil)
(var jm_keepOnMapMaxX nil)
(var jm_keepOnMapMinX nil)

    
(set jnew_3 (fn jnew_3 [_geographicMapInterface _list _playerInputId]
    (var this (table/setproto @{:jclass "ScrollMapPlayerGameInput" :f_inputProcessorArray nil :f_border 0 :f_inputList nil :f_isSingleKeyProcessing false :f_geographicMapInterface nil :f_maxBottom 0 :f_maxRight 0 :f_scrollMapEvent nil} jproto))
    (put this :f_inputProcessorArray (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    (put this :f_border 150)
    
    (put this :f_isSingleKeyProcessing (or (:jm_isFeature (Features/jm_getInstance) ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_REPEAT_PRESS)) (:jm_isFeature (Features/jm_getInstance) ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_PRESS))))
    
    
    
    (put this :f_scrollMapEvent (ScrollMapEvent/jnew_1 this))
        (JR/superInit this (PlayerGameInput/jnew_3 _list (BasicArrayListD/jnew_0) _playerInputId))
        (:jm_initInputProcessors this)
        (set (this :f_geographicMapInterface) _geographicMapInterface)
        (set (this :f_inputList) _list)
        (:jm_init this)
    this))
    
(set jm_move (fn jm_move [this _dx _dy]
        (var _terrainTiledLayer (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface)))
        (:jm_moveDXY _terrainTiledLayer (JR/i32 (- _dx)) (JR/i32 (- _dy)))
        (:jm_setDxDy (this :f_scrollMapEvent) (JR/i32 (- _dx)) (JR/i32 (- _dy)))
        (:jm_fireEvent (ScrollMapEventHandler/jm_getInstance) (this :f_scrollMapEvent))))
    
(set jm_init (fn jm_init [this]
        (set (this :f_maxBottom) (:jm_getSpecialHeight this))
        (set (this :f_maxRight) (:jm_getSpecialWidth this))))
    
(set jm_scrollMiddleX (fn jm_scrollMiddleX [this]
        (var _terrainTiledLayer (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface)))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (:jm_move this (JR/i32 (- (:jm_getXP _terrainTiledLayer))) 0)
        (if (< (:jm_getWidth _terrainTiledLayer) (:jm_getLastWidth _displayInfo))
            (do
            (var _diffX (brshift (JR/i32 (- (:jm_getLastWidth _displayInfo) (:jm_getWidth _terrainTiledLayer))) 1))
            (:jm_move this (JR/i32 (- _diffX)) 0))
            (do
            (var _diffX (brshift (JR/i32 (- (:jm_getWidth _terrainTiledLayer) (:jm_getLastWidth _displayInfo))) 1))
            (:jm_move this _diffX 0)))))
    
(set jm_scrollY (fn jm_scrollY [this _anchor]
        (var _terrainTiledLayer (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface)))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (if (= _anchor (Graphics/jstatic_TOP))
            (do
            (JR/className (this :f_logUtil)))
            (if (= _anchor (Graphics/jstatic_BOTTOM))
            (do
            (JR/className (this :f_logUtil))
            (var _diffY (JR/i32 (- (:jm_getHeight _terrainTiledLayer) (:jm_getLastHeight _displayInfo))))
            (:jm_move this 0 _diffY))
            (if (= _anchor (Graphics/jstatic_VCENTER))
            (do
            (JR/className (this :f_logUtil))
            (var _diffY (JR/idiv (JR/i32 (- (:jm_getHeight _terrainTiledLayer) (:jm_getLastHeight _displayInfo))) 2))
            (:jm_move this 0 _diffY))
            (do
            (error (JR/newException "Exception" "No Such Anchor Supported"))))))))
    
(set jm_up (fn jm_up [this]
        (var _y (JR/i32 (- (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))) 10)))
        (if (:jm_keepOnMapMinY this _y)
            (do
            (:jm_move this 0 (JR/i32 (- 10)))))))
    
(set jm_down (fn jm_down [this]
        (var _y (JR/i32 (+ (JR/i32 (- (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))))) 10)))
        (if (:jm_keepOnMapMaxY this _y)
            (do
            (:jm_move this 0 10)))))
    
(set jm_right (fn jm_right [this]
        (var _x (JR/i32 (+ (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))) 10)))
        (if (:jm_keepOnMapMinX this _x)
            (do
            (:jm_move this 10 0)))))
    
(set jm_left (fn jm_left [this]
        (var _x (JR/i32 (- (JR/i32 (- (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))))) 10)))
        (if (:jm_keepOnMapMaxX this _x)
            (do
            (:jm_move this (JR/i32 (- 10)) 0)))))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_UP)) (ScrollMapUpGameInputProcessor/jnew_1 this))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_DOWN)) (ScrollMapDownGameInputProcessor/jnew_1 this))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_KEY_NUM9)) (ScrollMapRightGameInputProcessor/jnew_1 this))
        (set ((this :f_inputProcessorArray) (Canvas/jstatic_KEY_NUM7)) (ScrollMapLeftGameInputProcessor/jnew_1 this))
        (GameInputProcessorUtil/jm_init (this :f_inputProcessorArray))))
    
(set jm_processInputKey (fn jm_processInputKey [this _key]
        (JR/className ((this :f_inputProcessorArray) _key))))
    
(set jm_processInput (fn jm_processInput [this _layerManager]
        (try
            (do
            (var _size (:jm_size (this :f_inputList)))
            (var _key 0)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _gameKeyEvent (:jm_get (this :f_inputList) _index))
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
    
(set jm_getSpecialHeight (fn jm_getSpecialHeight [this]
    (label jreturn
        (var _terrainTiledLayer (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface)))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (if (> (:jm_getHeight _terrainTiledLayer) (:jm_getLastHeight _displayInfo))
            (do
            (return jreturn (JR/i32 (- (:jm_getHeight _terrainTiledLayer) (:jm_getLastHeight _displayInfo)))))
            (do
            (return jreturn (JR/i32 (+ (JR/i32 (- (:jm_getLastHeight _displayInfo) (:jm_getHeight _terrainTiledLayer))) (:jm_getCellHeight _terrainTiledLayer)))))))))
    
(set jm_getSpecialWidth (fn jm_getSpecialWidth [this]
    (label jreturn
        (var _terrainTiledLayer (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface)))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (if (> (:jm_getWidth _terrainTiledLayer) (:jm_getLastWidth _displayInfo))
            (do
            (return jreturn (JR/i32 (- (:jm_getWidth _terrainTiledLayer) (:jm_getLastWidth _displayInfo)))))
            (do
            (return jreturn (JR/i32 (+ (JR/i32 (- (:jm_getLastWidth _displayInfo) (:jm_getWidth _terrainTiledLayer))) (:jm_getCellWidth _terrainTiledLayer)))))))))
    
(set jm_keepOnMapMaxY (fn jm_keepOnMapMaxY [this _newY]
    (label jreturn
        (var _y (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))))
        (if (> _y (JR/i32 (+ (this :f_maxBottom) (this :f_border))))
            (do
            (return jreturn false))
            (do
            (return jreturn true))))))
    
(set jm_keepOnMapMinY (fn jm_keepOnMapMinY [this _newY]
    (label jreturn
        (var _y (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))))
        (if (< _y (JR/i32 (- (this :f_border))))
            (do
            (return jreturn false))
            (do
            (return jreturn true))))))
    
(set jm_keepOnMapMaxX (fn jm_keepOnMapMaxX [this _newX]
    (label jreturn
        (var _x (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))))
        (if (< _x (JR/i32 (- (JR/i32 (- (this :f_maxRight))) (this :f_border))))
            (do
            (return jreturn false))
            (do
            (return jreturn true))))))
    
(set jm_keepOnMapMinX (fn jm_keepOnMapMinX [this _newX]
    (label jreturn
        (var _x (JR/className (:jm_getAllBinaryTiledLayer (this :f_geographicMapInterface))))
        (if (> _x (this :f_border))
            (do
            (return jreturn false))
            (do
            (return jreturn true))))))

(set jproto (table/setproto @{:jm_move jm_move :jm_init jm_init :jm_scrollMiddleX jm_scrollMiddleX :jm_scrollY jm_scrollY :jm_up jm_up :jm_down jm_down :jm_right jm_right :jm_left jm_left :jm_initInputProcessors jm_initInputProcessors :jm_processInputKey jm_processInputKey :jm_processInput jm_processInput :jm_getSpecialHeight jm_getSpecialHeight :jm_getSpecialWidth jm_getSpecialWidth :jm_keepOnMapMaxY jm_keepOnMapMaxY :jm_keepOnMapMinY jm_keepOnMapMinY :jm_keepOnMapMaxX jm_keepOnMapMaxX :jm_keepOnMapMinX jm_keepOnMapMinX} PlayerGameInput/jproto))


