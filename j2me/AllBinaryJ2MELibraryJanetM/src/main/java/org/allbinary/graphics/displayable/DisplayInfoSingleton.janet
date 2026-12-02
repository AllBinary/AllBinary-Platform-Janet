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
# package org.allbinary.graphics.displayable

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- DisplayChangeEvent/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/event/DisplayChangeEvent" "jnew_1" args))
(defn- DisplayChangeEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventHandler" "jm_getInstance" args))
(defn- LastDisplayChangeEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- SWTJOGLProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/threed/SWTJOGLProcessor" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- OperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/system/os/OperatingSystemFactory" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BaseScalable/jnew_0 [& args] (JR/call jfile "./BaseScalable" "jnew_0" args))

# Java class DisplayInfoSingleton
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getLastHalf nil)
(var jm_getLast nil)
(var jm_getFull nil)
(var jm_getScaleLargestTo nil)
(var jm_setScaleLargestTo nil)
(var jm_setLastSize nil)
(var jm_setLastSizeForce nil)
(var jm_isPortraitWH nil)
(var jm_isPortrait nil)
(var jm_add nil)
(var jm_process nil)
(var jm_processForced nil)
(var jm_update nil)
(var jm_toString nil)
(var jm_toStringAppend nil)
(var jm_getTop nil)
(var jm_getLeft nil)
(var jm_getLastWidth nil)
(var jm_getLastHeight nil)
(var jm_getLastHalfWidth nil)
(var jm_getLastHalfHeight nil)
(var jm_getCustomLastWidth nil)
(var jm_getCustomLastHeight nil)
(var jm_getRawLastWidth nil)
(var jm_getRawLastHeight nil)
(var jm_setCustom nil)
(var jm_setScalableListener nil)
(var jm_getScalableListener nil)
(var jm_getRatio nil)
(var jm_getDisplayRatio nil)
(var jm_setOffset nil)
(var jm_getxOffset nil)
(var jm_getyOffset nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DisplayInfoSingleton" :jname "org.allbinary.graphics.displayable.DisplayInfoSingleton" :f_logUtil nil :f_commonLabels nil :f_commonSeps nil :f_commonStrings nil :f_ORIENTATION nil :f_ADJUSTING_FOR_SCALING_IN_PORTRAIT nil :f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE nil :f_last nil :f_lastHalf nil :f_full nil :f_top 0 :f_left 0 :f_xOffset 0 :f_yOffset 0 :f_scaleLargestTo 0.0 :f_WIDTH 0 :f_HEIGHT 0 :f_CUSTOM_WIDTH 0 :f_CUSTOM_HEIGHT 0 :f_scalableListener nil :f_displayRatio 0.0 :f_ratio 0.0 :f_SET_LAST_SIZE_METHOD_NAME nil :f_FULL_WIDTH nil :f_FULL_HEIGHT nil :f_LAST_WIDTH nil :f_LAST_HEIGHT nil :f_PORTRAIT nil :f_LANDSCAPE nil :f_displayChangeEvent nil :f_FIRE_METHOD_NAME nil :f_REASON nil :f_UPDATE_FROM_ORIENTATION_CHANGE nil :f_list nil :f_DISPLAY_INFO nil :f_FULL nil :f_LAST nil :f_LAST_HALF nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonLabels (CommonLabels/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_ORIENTATION "ORIENTATION")
    (put this :f_ADJUSTING_FOR_SCALING_IN_PORTRAIT "Adjusting for Scaling in portrait display ratio: ")
    (put this :f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE "Adjusting for Scaling in landscape display ratio: ")
    (put this :f_last (JR/tagArray "I" (array/new-filled 4 0)))
    (put this :f_lastHalf (JR/tagArray "I" (array/new-filled 4 0)))
    (put this :f_full (JR/tagArray "I" (array/new-filled 4 0)))
    
    
    
    
    
    (put this :f_WIDTH 0)
    (put this :f_HEIGHT 1)
    (put this :f_CUSTOM_WIDTH 2)
    (put this :f_CUSTOM_HEIGHT 3)
    (put this :f_scalableListener (BaseScalable/jnew_0))
    
    (put this :f_ratio 1.0)
    (put this :f_SET_LAST_SIZE_METHOD_NAME "setLastSize")
    (put this :f_FULL_WIDTH " FullWidth: ")
    (put this :f_FULL_HEIGHT " FullHeight: ")
    (put this :f_LAST_WIDTH "LastWidth: ")
    (put this :f_LAST_HEIGHT " LastHeight: ")
    (put this :f_PORTRAIT "Portrait")
    (put this :f_LANDSCAPE "Landscape")
    (put this :f_displayChangeEvent (DisplayChangeEvent/jnew_1 this))
    (put this :f_FIRE_METHOD_NAME "fire")
    (put this :f_REASON "reason: ")
    (put this :f_UPDATE_FROM_ORIENTATION_CHANGE "Updating from Orientation Change ")
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_DISPLAY_INFO "Display Info: ")
    (put this :f_FULL "full")
    (put this :f_LAST "last")
    (put this :f_LAST_HALF "lastHalf")
        (var _size (length (this :f_last)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set ((this :f_last) _index) 0)
            (set ((this :f_lastHalf) _index) 0)
            (set ((this :f_full) _index) 0))
                (do (set _index (JR/i32 (+ _index 1))))))
        (if (AndroidUtil/jm_isAndroid)
            (do
            (set (this :f_scaleLargestTo) 640))
            (do
            (set (this :f_scaleLargestTo) 1080)))
    this))
    
(set jm_getLastHalf (fn jm_getLastHalf [this]
        (this :f_lastHalf)))
    
(set jm_getLast (fn jm_getLast [this]
        (this :f_last)))
    
(set jm_getFull (fn jm_getFull [this]
        (this :f_full)))
    
(set jm_getScaleLargestTo (fn jm_getScaleLargestTo [this]
        (this :f_scaleLargestTo)))
    
(set jm_setScaleLargestTo (fn jm_setScaleLargestTo [this _scaleLargestTo]
        (set (this :f_scaleLargestTo) _scaleLargestTo)))
    
(set jm_setLastSize (fn jm_setLastSize [this _aLastWidth _aLastHeight _reason]
        (if (or (not= ((this :f_full) (this :f_WIDTH)) _aLastWidth) (not= ((this :f_full) (this :f_HEIGHT)) _aLastHeight))
            (do
            (JR/invoke this :jm_setLastSizeForce _aLastWidth _aLastHeight _reason)))))
    
(set jm_setLastSizeForce (fn jm_setLastSizeForce [this _aLastWidth _aLastHeight _reason]
    (var _aLastWidth _aLastWidth)
    (var _aLastHeight _aLastHeight)
        (var _stringMaker (StringMaker/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append ((CommonLabels/jm_getInstance) :f_START_LABEL)) :jm_append _reason) :jm_toString) this (this :f_SET_LAST_SIZE_METHOD_NAME))
        (var _aFullWidth _aLastWidth)
        (var _aFullHeight _aLastHeight)
        (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_FULL_WIDTH)) :jm_appendint _aFullWidth) :jm_append (this :f_FULL_HEIGHT)) :jm_appendint _aFullHeight) :jm_append (JR/invoke this :jm_toString)) :jm_toString) this (this :f_SET_LAST_SIZE_METHOD_NAME))
        (var _operatingSystemInterface (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance))
        (if (JR/invoke _operatingSystemInterface :jm_isOverScan)
            (do
            (set _aLastWidth (JR/idiv (JR/i32 (* _aLastWidth (JR/invoke _operatingSystemInterface :jm_getOverScanXPercent))) 100))
            (set _aLastHeight (JR/idiv (JR/i32 (* _aLastHeight (JR/invoke _operatingSystemInterface :jm_getOverScanYPercent))) 100))))
        (if (JR/invoke _operatingSystemInterface :jm_isScalable)
            (do
            (if (JR/invoke this :jm_isPortraitWH _aLastWidth _aLastHeight)
                (do
                (if (> _aLastHeight (this :f_scaleLargestTo))
                    (do
                    (set (this :f_displayRatio) (/ (this :f_scaleLargestTo) _aLastHeight))
                    (set (this :f_ratio) (/ _aLastHeight (this :f_scaleLargestTo)))
                    (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                    (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_ADJUSTING_FOR_SCALING_IN_PORTRAIT)) :jm_appendfloat (this :f_displayRatio)) :jm_toString) this (this :f_SET_LAST_SIZE_METHOD_NAME))
                    (set _aLastWidth (JR/d2i (* _aLastWidth (this :f_displayRatio))))
                    (set _aLastHeight (JR/d2i (* _aLastHeight (this :f_displayRatio))))
                    (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio)))
                    (do
                    (set (this :f_ratio) 1.0)
                    (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio)))))
                (do
                (if (> _aLastWidth (this :f_scaleLargestTo))
                    (do
                    (set (this :f_displayRatio) (/ (this :f_scaleLargestTo) _aLastWidth))
                    (set (this :f_ratio) (/ _aLastWidth (this :f_scaleLargestTo)))
                    (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                    (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE)) :jm_appendfloat (this :f_displayRatio)) :jm_toString) this (this :f_SET_LAST_SIZE_METHOD_NAME))
                    (set _aLastWidth (JR/d2i (* _aLastWidth (this :f_displayRatio))))
                    (set _aLastHeight (JR/d2i (* _aLastHeight (this :f_displayRatio))))
                    (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio)))
                    (do
                    (set (this :f_ratio) 1.0)
                    (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio))))))))
        (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_LAST_WIDTH)) :jm_appendint _aLastWidth) :jm_append (this :f_LAST_HEIGHT)) :jm_appendint _aLastHeight) :jm_toString) this (this :f_SET_LAST_SIZE_METHOD_NAME))
        (set (this :f_xOffset) (JR/i32 (- _aFullWidth _aLastWidth)))
        (set (this :f_yOffset) (JR/i32 (- _aFullHeight _aLastHeight)))
        (set (this :f_left) (JR/invoke (this :f_scalableListener) :jm_getLeft (this :f_xOffset)))
        (set (this :f_top) (JR/invoke (this :f_scalableListener) :jm_getTop (this :f_yOffset)))
        (set ((this :f_full) (this :f_WIDTH)) _aFullWidth)
        (set ((this :f_full) (this :f_HEIGHT)) _aFullHeight)
        (set ((this :f_last) (this :f_WIDTH)) _aLastWidth)
        (set ((this :f_lastHalf) (this :f_WIDTH)) (brshift ((this :f_last) (this :f_WIDTH)) 1))
        (set ((this :f_last) (this :f_HEIGHT)) _aLastHeight)
        (set ((this :f_lastHalf) (this :f_HEIGHT)) (brshift ((this :f_last) (this :f_HEIGHT)) 1))
        (JR/invoke (SWTJOGLProcessor/jm_getInstance) :jm_setCustom _aLastWidth _aLastHeight (this :f_ratio))
        (JR/invoke this :jm_add (this :f_SET_LAST_SIZE_METHOD_NAME))))
    
(set jm_isPortraitWH (fn jm_isPortraitWH [this _lastWidth _lastHeight]
        (if (> _lastHeight _lastWidth)
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_isPortrait (fn jm_isPortrait [this]
        (JR/invoke this :jm_isPortraitWH ((this :f_last) (this :f_WIDTH)) ((this :f_last) (this :f_HEIGHT)))))
    
(set jm_add (fn jm_add [this _reason]
        (var _stringMaker (StringMaker/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_REASON)) :jm_append _reason) :jm_toString) this (this :f_FIRE_METHOD_NAME))
        (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke this :jm_toStringAppend _stringMaker) this (this :f_FIRE_METHOD_NAME))
        (JR/invoke (this :f_list) :jm_add _reason)))
    
(set jm_process (fn jm_process [this]
        (try
            (do
            (if (> (JR/invoke (this :f_list) :jm_size) 0)
                (do
                (JR/invoke this :jm_processForced)))
            (JR/invoke (this :f_list) :jm_clear))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (PreLogUtil/jm_putOE ((this :f_commonStrings) :f_EXCEPTION) this (this :f_FIRE_METHOD_NAME) _e))))))
    
(set jm_processForced (fn jm_processForced [this]
        (try
            (do
            (var _swtJOGLProcessor (SWTJOGLProcessor/jm_getInstance))
            (JR/invoke _swtJOGLProcessor :jm_clear)
            (JR/invoke (DisplayChangeEventHandler/jm_getInstance) :jm_fireEvent (this :f_displayChangeEvent))
            (JR/invoke (LastDisplayChangeEventHandler/jm_getInstance) :jm_fireEvent (this :f_displayChangeEvent))
            (JR/invoke _swtJOGLProcessor :jm_onSurfaceChanged))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (PreLogUtil/jm_putOE ((this :f_commonStrings) :f_EXCEPTION) this (this :f_FIRE_METHOD_NAME) _e))))))
    
(set jm_update (fn jm_update [this _displayable _reason]
        (var _aLastWidth (JR/invoke _displayable :jm_getWidth))
        (var _aLastHeight (JR/invoke _displayable :jm_getHeight))
        (var _aFullWidth _aLastWidth)
        (var _aFullHeight _aLastHeight)
        (var _stringMaker (StringMaker/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append ((CommonLabels/jm_getInstance) :f_START_LABEL)) :jm_append _reason) :jm_append (this :f_LAST_WIDTH)) :jm_appendint _aLastWidth) :jm_append (this :f_LAST_HEIGHT)) :jm_appendint _aLastHeight) :jm_append ((this :f_commonSeps) :f_SPACE)) :jm_append (JR/invoke this :jm_toString)) :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
        (if (and (> _aLastWidth 0) (> _aLastHeight 0))
            (do
            (var _features (Features/jm_getInstance))
            (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
            (if (or (or (not (JR/invoke _features :jm_isDefault (_openGLFeatureFactory :f_OPENGL))) (not= ((this :f_last) (this :f_WIDTH)) _aLastWidth)) (not= ((this :f_last) (this :f_HEIGHT)) _aLastHeight))
                (do
                (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_UPDATE_FROM_ORIENTATION_CHANGE)) :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
                (var _operatingSystemInterface (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance))
                (if (JR/invoke _operatingSystemInterface :jm_isOverScan)
                    (do
                    (set _aLastWidth (JR/idiv (JR/i32 (* _aLastWidth (JR/invoke _operatingSystemInterface :jm_getOverScanXPercent))) 100))
                    (set _aLastHeight (JR/idiv (JR/i32 (* _aLastHeight (JR/invoke _operatingSystemInterface :jm_getOverScanYPercent))) 100))))
                (if (JR/invoke _operatingSystemInterface :jm_isScalable)
                    (do
                    (if (JR/invoke this :jm_isPortraitWH _aLastWidth _aLastHeight)
                        (do
                        (if (> _aLastHeight (this :f_scaleLargestTo))
                            (do
                            (set (this :f_displayRatio) (/ (this :f_scaleLargestTo) _aLastHeight))
                            (set (this :f_ratio) (/ _aLastHeight (this :f_scaleLargestTo)))
                            (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_ADJUSTING_FOR_SCALING_IN_PORTRAIT)) :jm_appendfloat (this :f_displayRatio)) :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
                            (set _aLastWidth (JR/d2i (* _aLastWidth (this :f_displayRatio))))
                            (set _aLastHeight (JR/d2i (* _aLastHeight (this :f_displayRatio))))
                            (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio)))
                            (do
                            (set (this :f_ratio) 1.0)
                            (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio)))))
                        (do
                        (if (> _aLastWidth (this :f_scaleLargestTo))
                            (do
                            (set (this :f_displayRatio) (/ (this :f_scaleLargestTo) _aLastWidth))
                            (set (this :f_ratio) (/ _aLastWidth (this :f_scaleLargestTo)))
                            (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_ADJUSTING_FOR_SCALING_IN_LANDSCAPE)) :jm_appendfloat (this :f_displayRatio)) :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
                            (set _aLastWidth (JR/d2i (* _aLastWidth (this :f_displayRatio))))
                            (set _aLastHeight (JR/d2i (* _aLastHeight (this :f_displayRatio))))
                            (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio)))
                            (do
                            (set (this :f_ratio) 1.0)
                            (JR/invoke (this :f_scalableListener) :jm_scale (this :f_ratio))))))))
                (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (this :f_UPDATE_FROM_ORIENTATION_CHANGE)) :jm_append (this :f_LAST_WIDTH)) :jm_appendint _aLastWidth) :jm_append (this :f_LAST_HEIGHT)) :jm_appendint _aLastHeight) :jm_toString) this ((this :f_commonStrings) :f_UPDATE))
                (set (this :f_xOffset) (JR/i32 (- _aFullWidth _aLastWidth)))
                (set (this :f_yOffset) (JR/i32 (- _aFullHeight _aLastHeight)))
                (set (this :f_left) (JR/invoke (this :f_scalableListener) :jm_getLeft (this :f_xOffset)))
                (set (this :f_top) (JR/invoke (this :f_scalableListener) :jm_getTop (this :f_yOffset)))
                (set ((this :f_full) (this :f_WIDTH)) _aFullWidth)
                (set ((this :f_full) (this :f_HEIGHT)) _aFullHeight)
                (set ((this :f_last) (this :f_WIDTH)) _aLastWidth)
                (set ((this :f_lastHalf) (this :f_WIDTH)) (brshift ((this :f_last) (this :f_WIDTH)) 1))
                (set ((this :f_last) (this :f_HEIGHT)) _aLastHeight)
                (set ((this :f_lastHalf) (this :f_HEIGHT)) (brshift ((this :f_last) (this :f_HEIGHT)) 1))
                (JR/invoke (SWTJOGLProcessor/jm_getInstance) :jm_setCustom _aLastWidth _aLastHeight (this :f_ratio))
                (JR/invoke this :jm_add ((this :f_commonStrings) :f_UPDATE))))))))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke this :jm_toStringAppend _stringBuffer)))
    
(set jm_toStringAppend (fn jm_toStringAppend [this _stringBuffer]
        (JR/invoke _stringBuffer :jm_append (this :f_DISPLAY_INFO))
        (JR/invoke _stringBuffer :jm_append (this :f_FULL))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_WIDTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint ((this :f_full) (this :f_WIDTH)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (this :f_FULL))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint ((this :f_full) (this :f_HEIGHT)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (this :f_LAST))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_WIDTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint ((this :f_last) (this :f_WIDTH)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (this :f_LAST))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint ((this :f_last) (this :f_HEIGHT)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (this :f_LAST_HALF))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_WIDTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint ((this :f_lastHalf) (this :f_WIDTH)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (this :f_LAST_HALF))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint ((this :f_lastHalf) (this :f_HEIGHT)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (if (JR/invoke this :jm_isPortrait) (this :f_PORTRAIT) (this :f_LANDSCAPE)))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getTop (fn jm_getTop [this]
        (this :f_top)))
    
(set jm_getLeft (fn jm_getLeft [this]
        (this :f_left)))
    
(set jm_getLastWidth (fn jm_getLastWidth [this]
        ((this :f_last) (this :f_WIDTH))))
    
(set jm_getLastHeight (fn jm_getLastHeight [this]
        ((this :f_last) (this :f_HEIGHT))))
    
(set jm_getLastHalfWidth (fn jm_getLastHalfWidth [this]
        ((this :f_lastHalf) (this :f_WIDTH))))
    
(set jm_getLastHalfHeight (fn jm_getLastHalfHeight [this]
        ((this :f_lastHalf) (this :f_HEIGHT))))
    
(set jm_getCustomLastWidth (fn jm_getCustomLastWidth [this]
        ((this :f_last) (this :f_CUSTOM_WIDTH))))
    
(set jm_getCustomLastHeight (fn jm_getCustomLastHeight [this]
        ((this :f_last) (this :f_CUSTOM_HEIGHT))))
    
(set jm_getRawLastWidth (fn jm_getRawLastWidth [this]
        ((this :f_last) (this :f_WIDTH))))
    
(set jm_getRawLastHeight (fn jm_getRawLastHeight [this]
        ((this :f_last) (this :f_HEIGHT))))
    
(set jm_setCustom (fn jm_setCustom [this _width _height]
        (set ((this :f_last) (this :f_CUSTOM_WIDTH)) _width)
        (set ((this :f_lastHalf) (this :f_CUSTOM_WIDTH)) (brshift ((this :f_last) (this :f_CUSTOM_WIDTH)) 1))
        (set ((this :f_last) (this :f_CUSTOM_HEIGHT)) _height)
        (set ((this :f_lastHalf) (this :f_CUSTOM_HEIGHT)) (brshift ((this :f_last) (this :f_CUSTOM_HEIGHT)) 1))))
    
(set jm_setScalableListener (fn jm_setScalableListener [this _scalableListener]
        (set (this :f_scalableListener) _scalableListener)))
    
(set jm_getScalableListener (fn jm_getScalableListener [this]
        (this :f_scalableListener)))
    
(set jm_getRatio (fn jm_getRatio [this]
        (this :f_ratio)))
    
(set jm_getDisplayRatio (fn jm_getDisplayRatio [this]
        (this :f_displayRatio)))
    
(set jm_setOffset (fn jm_setOffset [this _left _top]
        (set (this :f_left) _left)))
    
(set jm_getxOffset (fn jm_getxOffset [this]
        (this :f_xOffset)))
    
(set jm_getyOffset (fn jm_getyOffset [this]
        (this :f_yOffset)))

(set jproto @{:java-type "DisplayInfoSingleton" :java-interfaces [] :jm_getLastHalf jm_getLastHalf :jm_getLastHalf_0 jm_getLastHalf :jm_getLast jm_getLast :jm_getLast_0 jm_getLast :jm_getFull jm_getFull :jm_getFull_0 jm_getFull :jm_getScaleLargestTo jm_getScaleLargestTo :jm_getScaleLargestTo_0 jm_getScaleLargestTo :jm_setScaleLargestTo jm_setScaleLargestTo :jm_setScaleLargestTo_1 jm_setScaleLargestTo :jm_setLastSize jm_setLastSize :types_jm_setLastSize_3 ["Any" "INT" "INT" "String" ]  :jm_setLastSize_3 jm_setLastSize :jm_setLastSizeForce jm_setLastSizeForce :types_jm_setLastSizeForce_3 ["Any" "INT" "INT" "String" ]  :jm_setLastSizeForce_3 jm_setLastSizeForce :jm_isPortraitWH jm_isPortraitWH :jm_isPortraitWH_2 jm_isPortraitWH :jm_isPortrait jm_isPortrait :jm_isPortrait_0 jm_isPortrait :jm_add jm_add :types_jm_add_1 ["Any" "String" ]  :jm_add_1 jm_add :jm_process jm_process :jm_process_0 jm_process :jm_processForced jm_processForced :jm_processForced_0 jm_processForced :jm_update jm_update :types_jm_update_2 ["Any" "Displayable" "String" ]  :jm_update_2 jm_update :jm_toString jm_toString :jm_toString_0 jm_toString :jm_toStringAppend jm_toStringAppend :types_jm_toStringAppend_1 ["Any" "StringMaker" ]  :jm_toStringAppend_1 jm_toStringAppend :jm_getTop jm_getTop :jm_getTop_0 jm_getTop :jm_getLeft jm_getLeft :jm_getLeft_0 jm_getLeft :jm_getLastWidth jm_getLastWidth :jm_getLastWidth_0 jm_getLastWidth :jm_getLastHeight jm_getLastHeight :jm_getLastHeight_0 jm_getLastHeight :jm_getLastHalfWidth jm_getLastHalfWidth :jm_getLastHalfWidth_0 jm_getLastHalfWidth :jm_getLastHalfHeight jm_getLastHalfHeight :jm_getLastHalfHeight_0 jm_getLastHalfHeight :jm_getCustomLastWidth jm_getCustomLastWidth :jm_getCustomLastWidth_0 jm_getCustomLastWidth :jm_getCustomLastHeight jm_getCustomLastHeight :jm_getCustomLastHeight_0 jm_getCustomLastHeight :jm_getRawLastWidth jm_getRawLastWidth :jm_getRawLastWidth_0 jm_getRawLastWidth :jm_getRawLastHeight jm_getRawLastHeight :jm_getRawLastHeight_0 jm_getRawLastHeight :jm_setCustom jm_setCustom :jm_setCustom_2 jm_setCustom :jm_setScalableListener jm_setScalableListener :types_jm_setScalableListener_1 ["Any" "BaseScalable" ]  :jm_setScalableListener_1 jm_setScalableListener :jm_getScalableListener jm_getScalableListener :jm_getScalableListener_0 jm_getScalableListener :jm_getRatio jm_getRatio :jm_getRatio_0 jm_getRatio :jm_getDisplayRatio jm_getDisplayRatio :jm_getDisplayRatio_0 jm_getDisplayRatio :jm_setOffset jm_setOffset :jm_setOffset_2 jm_setOffset :jm_getxOffset jm_getxOffset :jm_getxOffset_0 jm_getxOffset :jm_getyOffset jm_getyOffset :jm_getyOffset_0 jm_getyOffset})


