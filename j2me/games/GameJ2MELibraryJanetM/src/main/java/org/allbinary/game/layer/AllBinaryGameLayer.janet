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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorSetUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(import ../../../../org/allbinary/layer/AllBinaryLayer :as AllBinaryLayer)
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- SWTUtil/jstatic_isSWT [& args] (JR/call jfile "./SWTUtil" "jstatic_isSWT" args))
(defn- SWTBlackPaintable/jnew_0 [& args] (JR/call jfile "./SWTBlackPaintable" "jnew_0" args))
(defn- GameLayerUtil/jm_isOnScreen [& args] (JR/call jfile "./GameLayerUtil" "jm_isOnScreen" args))

# Java class AllBinaryGameLayer
(var jproto nil)
(var jnew_3 nil)
(var jm_createPaintable nil)
(var jm_set nil)
(var jm_move nil)
(var jm_getGameKeyEventList nil)
(var jm_processInput nil)
(var jm_processTick nil)
(var jm_onEvent nil)
(var jm_onViewPositionChangeEvent nil)
(var jm_onChangeEvent nil)
(var jm_paintFirst nil)
(var jm_paintDebug nil)
(var jm_setWidth nil)
(var jm_setHeight nil)

    
(set jm_createPaintable (fn jm_createPaintable []
        (if (SWTUtil/jstatic_isSWT)
            (do
            (break (SWTBlackPaintable/jnew_0))))
        (break (NullPaintable/jm_getInstance))))
    
(set jnew_3 (fn jnew_3 [_name _layerInfo _viewPosition]
    (var this (JR/constructorTable @{:jclass "AllBinaryGameLayer" :jname "org.allbinary.game.layer.AllBinaryGameLayer" :f_commonStrings nil :f_basicSetColorUtil nil :f_RED nil :f_paintable nil :f_gameKeyEventList nil} jproto))
        (JR/initReceiver this AllBinaryLayer/jproto AllBinaryLayer/jnew_3 _name _layerInfo _viewPosition)
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_basicSetColorUtil (BasicColorSetUtil/jm_getInstance))
    (put this :f_RED ((BasicColorFactory/jm_getInstance) :f_RED))
    (put this :f_paintable (jm_createPaintable))
    (put this :f_gameKeyEventList (BasicArrayListD/jnew_0))
    this))
    
(set jm_set (fn jm_set [this _gl]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_move (fn jm_move [this]
    nil))
    
(set jm_getGameKeyEventList (fn jm_getGameKeyEventList [this]
        (this :f_gameKeyEventList)))
    
(set jm_processInput (fn jm_processInput [this _allBinaryLayerManager]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onViewPositionChangeEvent (fn jm_onViewPositionChangeEvent [this]
        (JR/invoke this :jm_onChangeEvent (this :f_viewPositionEvent))))
    
(set jm_onChangeEvent (fn jm_onChangeEvent [this _layerManagerEvent]
        (if (GameLayerUtil/jm_isOnScreen this)
            (do
            (JR/invoke this :jm_setVisible true))
            (do
            (JR/invoke this :jm_setVisible false)))))
    
(set jm_paintFirst (fn jm_paintFirst [this _graphics]
        (JR/invoke (this :f_paintable) :jm_paint _graphics)))
    
(set jm_paintDebug (fn jm_paintDebug [this _graphics]
        (var _viewPosition (JR/invoke this :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (this :f_RED))
        (JR/invoke _graphics :jm_drawRect _viewX _viewY (JR/invoke this :jm_getWidth) (JR/invoke this :jm_getHeight))))
    
(set jm_setWidth (fn jm_setWidth [this _width]
        (JR/invokeFrom AllBinaryLayer/jproto this :jm_setLayerWidth _width)
        (JR/invoke this :jm_setHalfWidth (brshift _width 1))))
    
(set jm_setHeight (fn jm_setHeight [this _height]
        (JR/invokeFrom AllBinaryLayer/jproto this :jm_setLayerHeight _height)
        (JR/invoke this :jm_setHalfHeight (brshift _height 1))))

(set jproto (table/setproto @{:java-type "AllBinaryGameLayer" :java-interfaces ["ViewPositionEventListenerInterface" "OpenGLSurfaceChangedInterface" ] :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set :jm_move jm_move :jm_move_0 jm_move :jm_getGameKeyEventList jm_getGameKeyEventList :jm_getGameKeyEventList_0 jm_getGameKeyEventList :jm_processInput jm_processInput :types_jm_processInput_1 ["Any" "AllBinaryLayerManager" ]  :jm_processInput_1 jm_processInput :jm_processTick jm_processTick :types_jm_processTick_1 ["Any" "AllBinaryLayerManager" ]  :jm_processTick_1 jm_processTick :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onViewPositionChangeEvent jm_onViewPositionChangeEvent :jm_onViewPositionChangeEvent_0 jm_onViewPositionChangeEvent :jm_onChangeEvent jm_onChangeEvent :types_jm_onChangeEvent_1 ["Any" "ViewPositionEvent" ]  :jm_onChangeEvent_1 jm_onChangeEvent :jm_paintFirst jm_paintFirst :types_jm_paintFirst_1 ["Any" "Graphics" ]  :jm_paintFirst_1 jm_paintFirst :jm_paintDebug jm_paintDebug :types_jm_paintDebug_1 ["Any" "Graphics" ]  :jm_paintDebug_1 jm_paintDebug :jm_setWidth jm_setWidth :jm_setWidth_1 jm_setWidth :jm_setHeight jm_setHeight :jm_setHeight_1 jm_setHeight} AllBinaryLayer/jproto))


