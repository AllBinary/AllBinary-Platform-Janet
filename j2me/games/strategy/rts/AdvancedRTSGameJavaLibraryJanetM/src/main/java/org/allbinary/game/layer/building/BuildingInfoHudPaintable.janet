# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.building

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHud :as NumberStringHud)
(defn- NumberStringHudFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHudFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/SelectionHudPaintable :as SelectionHudPaintable)
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicHudFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/graphics/hud/BasicHudFactory" "jm_getInstance" args))
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(defn- MyFontProcessor/jm_defaultStringWidth [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_defaultStringWidth" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))

# Java class BuildingInfoHudPaintable
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_updateMeasurement_1 nil)
(var jm_setBasicColorP nil)
(var jm_paint nil)
(var jm_updateSelectionInfo nil)
(var jm_setRtsLayer nil)
(JR/aliasClass (curenv) "BuildingInfoHudPaintable/")
(var BuildingNumberHud/jproto nil)
(var BuildingNumberHud/jnew_9 nil)
(var BuildingNumberHud/jm_updateMeasurement_1 nil)

# Java member class BuildingNumberHud
(def- jenv_BuildingNumberHud (make-env (curenv)))
(each jform '[
# Java class BuildingNumberHud
(var jproto nil)
(var jnew_9 nil)
(var jm_updateMeasurement_1 nil)

        
(set jnew_9 (fn jnew_9 [_label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement]
    (var this (table/setproto @{:jclass "BuildingNumberHud" :f_baseTextX 0 :f_baseY 0 :f_row 0 :f_prefixLength 0 :f_positionBeforeMeasurement false} jproto))
        
        
        
        
        
            (JR/superInit this (NumberStringHud/jnew_6 _label _maximum (_basicHudFactory :f_ABSOLUTE) (_basicHudFactory :f_HORIZONTAL) 0 _basicColor))
            (set (this :f_baseTextX) _baseTextX)
            (set (this :f_baseY) _baseY)
            (set (this :f_row) _row)
            (set (this :f_prefixLength) _prefixLength)
            (set (this :f_positionBeforeMeasurement) _positionBeforeMeasurement)
    this))
        
(set jm_updateMeasurement_1 (fn jm_updateMeasurement_1 [this _graphics]
            (if (not (this :f_positionBeforeMeasurement))
                (do
                ((get NumberStringHud/jproto :jm_updateMeasurement_1) this _graphics)))
            (var _font (:jm_getFont _graphics))
            (set (this :f_updateMaxWidth) (JR/i32 (+ (this :f_baseTextX) (JR/i32 (* (this :f_prefixLength) (:jm_getHeight _font))))))
            (set (this :f_updateMaxHeight) (JR/i32 (+ (this :f_baseY) (JR/i32 (* (this :f_row) (:jm_getHeight _font))))))
            (if (this :f_positionBeforeMeasurement)
                (do
                ((get NumberStringHud/jproto :jm_updateMeasurement_1) this _graphics)))))

(set jproto (table/setproto @{:jm_updateMeasurement_1 jm_updateMeasurement_1} NumberStringHud/jproto))

] (eval jform jenv_BuildingNumberHud))
(JR/mergeClass (curenv) jenv_BuildingNumberHud "BuildingNumberHud/")

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BuildingInfoHudPaintable" :f_logUtil nil :f_HEALTH nil :f_productivityHud nil :f_efficiencyHud nil :f_healthHud nil :f_maxHealthHud nil :f_rtsLayer nil :f_currentHealth 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_HEALTH "Health:")
    
    
    
    
    (put this :f_rtsLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
    (put this :f_currentHealth 0)
    (JR/superInit this (SelectionHudPaintable/jnew_0))
        (var _numberStringHudFactory (NumberStringHudFactory/jm_getInstance))
        (var _productivityHud (_numberStringHudFactory :f_NULL_NUMBER_STRING_HUD))
        (var _efficiencyHud (_numberStringHudFactory :f_NULL_NUMBER_STRING_HUD))
        (var _healthHud (_numberStringHudFactory :f_NULL_NUMBER_STRING_HUD))
        (var _maxHealthHud (_numberStringHudFactory :f_NULL_NUMBER_STRING_HUD))
        (try
            (do
            (var _basicHudFactory (BasicHudFactory/jm_getInstance))
            (var _basicColor (:jm_getBasicColorP this))
            (var _textX (this :f_textX))
            (var _y (this :f_y))
            (set _productivityHud (BuildingNumberHud/jnew_9 "Productivity:" 999 _basicHudFactory _basicColor _textX _y 1 0 true))
            (set _efficiencyHud (BuildingNumberHud/jnew_9 "Efficiency:" 999 _basicHudFactory _basicColor _textX _y 2 0 false))
            (set _healthHud (BuildingNumberHud/jnew_9 (this :f_HEALTH) 99999 _basicHudFactory _basicColor _textX _y 3 0 true))
            (set _maxHealthHud (BuildingNumberHud/jnew_9 "/ " 99999 _basicHudFactory _basicColor _textX _y 3 (JR/i32 (+ (length (this :f_HEALTH)) 1)) false)))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) _e))))
        (set (this :f_productivityHud) _productivityHud)
        (set (this :f_efficiencyHud) _efficiencyHud)
        (set (this :f_healthHud) _healthHud)
        (set (this :f_maxHealthHud) _maxHealthHud)
    this))
    
(set jm_updateMeasurement_1 (fn jm_updateMeasurement_1 [this _graphics]
        (var _font (:jm_getFont _graphics))
        (var _totalLength (JR/i32 (+ (length (this :f_HEALTH)) (:jm_getTotalDigits (MathUtil/jm_getInstance) (this :f_currentHealth)))))
        (:jm_setX (this :f_maxHealthHud) (JR/i32 (+ (this :f_textX) (MyFontProcessor/jm_defaultStringWidth _font _totalLength))))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        ((get SelectionHudPaintable/jproto :jm_setBasicColorP) this _basicColor)
        (:jm_setBasicColorP (this :f_productivityHud) _basicColor)
        (:jm_setBasicColorP (this :f_efficiencyHud) _basicColor)
        (:jm_setBasicColorP (this :f_healthHud) _basicColor)
        (:jm_setBasicColorP (this :f_maxHealthHud) _basicColor)))
    
(set jm_paint (fn jm_paint [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_paint) this _graphics)
        (JR/className (this :f_myFontProcessor))
        (:jm_paint (this :f_productivityHud) _graphics)
        (:jm_paint (this :f_efficiencyHud) _graphics)
        (:jm_paint (this :f_healthHud) _graphics)
        (:jm_paint (this :f_maxHealthHud) _graphics)
        (JR/className (:jm_getAnimationInterface this))))
    
(set jm_updateSelectionInfo (fn jm_updateSelectionInfo [this]
        (var _buildingLayer (this :f_rtsLayer))
        (:jm_setName this (:jm_getName _buildingLayer))
        (:jm_setAnimationInterface this (:jm_getVerticleBuildAnimationInterface _buildingLayer))
        (:jm_set (this :f_productivityHud) (:jm_getProductivity _buildingLayer))
        (:jm_set (this :f_efficiencyHud) (JR/idiv (:jm_getEfficiency _buildingLayer) 100))
        (set (this :f_currentHealth) (JR/className (:jm_getHealthInterface _buildingLayer)))
        (:jm_set (this :f_healthHud) (this :f_currentHealth))
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))
        (:jm_set (this :f_maxHealthHud) (JR/className (:jm_getHealthInterface _buildingLayer)))))
    
(set jm_setRtsLayer (fn jm_setRtsLayer [this _rtsLayer]
        (set (this :f_rtsLayer) _rtsLayer)))

(set jproto (table/setproto @{:jm_updateMeasurement_1 jm_updateMeasurement_1 :jm_setBasicColorP jm_setBasicColorP :jm_paint jm_paint :jm_updateSelectionInfo jm_updateSelectionInfo :jm_setRtsLayer jm_setRtsLayer} SelectionHudPaintable/jproto))


