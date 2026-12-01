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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ../../../../org/allbinary/graphics/paint/InitUpdatePaintable :as InitUpdatePaintable)
(defn- CommonButtons/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/CommonButtons" "jm_getInstance" args))
(defn- TouchButtonLocationHelper/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchButtonLocationHelper" "jnew_0" args))
(defn- PrimitiveLongUtil/jm_createPowerOfTen [& args] (JR/call jfile "../../../../org/allbinary/logic/math/PrimitiveLongUtil" "jm_createPowerOfTen" args))

# Java class SelectionHudPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_updateMeasurement nil)
(var jm_update nil)
(var jm_updateSelectionInfo nil)
(var jm_updateInfo nil)
(var jm_getPrimitiveLongUtil nil)
(var jm_setAnimationInterface nil)
(var jm_getAnimationInterface nil)
(var jm_setName nil)
(var jm_getName nil)
(var jm_setBasicColorP nil)
(var jm_getBasicColorP nil)
(var jm_setColor nil)
(var jm_getColor nil)
(var jm_getWidth nil)
(var jm_setHeight nil)
(var jm_getHeight nil)
(var jm_getX nil)
(var jm_paint nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "SelectionHudPaintable" :f_y 0 :f_primitiveLongUtil nil :f_updateMyFontProcessor nil :f_myFontProcessor nil :f_x 0 :f_textX 0 :f_imageX 0 :f_basicColor nil :f_color 0 :f_width 0 :f_height 0 :f_name nil :f_animationInterface nil :f_backgroundColor 0} jproto))
    (put this :f_y (JR/i32 (+ ((CommonButtons/jm_getInstance) :f_STANDARD_BUTTON_SIZE) 17)))
    
    (put this :f_updateMyFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_myFontProcessor (this :f_updateMyFontProcessor))
    
    
    
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_BLACK))
    
    
    
    (put this :f_name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_animationInterface (JR/className (NullAnimationFactory/jm_getFactoryInstance)))
    (put this :f_backgroundColor (JR/className ((BasicColorFactory/jm_getInstance) :f_GREY)))
    (JR/superInit this (InitUpdatePaintable/jnew_0))
        (:jm_update this)
        (set (this :f_primitiveLongUtil) (PrimitiveLongUtil/jm_createPowerOfTen 10000))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _commonButtons (CommonButtons/jm_getInstance))
        (var _font (:jm_getFont _graphics))
        (:jm_setHeight this (JR/i32 (+ (_commonButtons :f_STANDARD_BUTTON_SIZE) (:jm_getHeight _font))))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_update (fn jm_update [this]
        (var _commonButtons (CommonButtons/jm_getInstance))
        (var _touchButtonLocationHelper (TouchButtonLocationHelper/jnew_0))
        (var _displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
        (set (this :f_x) (JR/i32 (+ (_commonButtons :f_STANDARD_BUTTON_SIZE) (:jm_getColumnsRemainderHalf _touchButtonLocationHelper))))
        (set (this :f_textX) (JR/i32 (+ (:jm_getX this) 4)))
        (set (this :f_width) (JR/i32 (- (:jm_getLastWidth _displayInfoSingleton) (JR/i32 (* (:jm_getX this) 2)))))
        (set (this :f_imageX) (JR/i32 (- (JR/i32 (+ (:jm_getWidth this) (:jm_getColumnsRemainderHalf _touchButtonLocationHelper))) 10)))
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_updateSelectionInfo (fn jm_updateSelectionInfo [this]
    nil))
    
(set jm_updateInfo (fn jm_updateInfo [this]
    nil))
    
(set jm_getPrimitiveLongUtil (fn jm_getPrimitiveLongUtil [this]
    (label jreturn
        (return jreturn (this :f_primitiveLongUtil)))))
    
(set jm_setAnimationInterface (fn jm_setAnimationInterface [this _animationInterface]
        (set (this :f_animationInterface) _animationInterface)))
    
(set jm_getAnimationInterface (fn jm_getAnimationInterface [this]
    (label jreturn
        (return jreturn (this :f_animationInterface)))))
    
(set jm_setName (fn jm_setName [this _name]
        (set (this :f_name) _name)))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (this :f_name)))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (set (this :f_basicColor) _basicColor)
        (:jm_setColor this (:jm_intValue _basicColor))))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
    (label jreturn
        (return jreturn (this :f_basicColor)))))
    
(set jm_setColor (fn jm_setColor [this _color]
        (set (this :f_color) _color)))
    
(set jm_getColor (fn jm_getColor [this]
    (label jreturn
        (return jreturn (this :f_color)))))
    
(set jm_getWidth (fn jm_getWidth [this]
    (label jreturn
        (return jreturn (this :f_width)))))
    
(set jm_setHeight (fn jm_setHeight [this _height]
        (set (this :f_height) _height)))
    
(set jm_getHeight (fn jm_getHeight [this]
    (label jreturn
        (return jreturn (this :f_height)))))
    
(set jm_getX (fn jm_getX [this]
    (label jreturn
        (return jreturn (this :f_x)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_process (this :f_myFontProcessor) _graphics)
        (:jm_setColor _graphics (this :f_backgroundColor))
        (:jm_drawRect _graphics (:jm_getX this) (this :f_y) (:jm_getWidth this) (:jm_getHeight this))
        (:jm_setColor _graphics (:jm_getColor this))
        (:jm_drawString _graphics (:jm_getName this) (this :f_textX) (this :f_y) 0)))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_update jm_update :jm_updateSelectionInfo jm_updateSelectionInfo :jm_updateInfo jm_updateInfo :jm_getPrimitiveLongUtil jm_getPrimitiveLongUtil :jm_setAnimationInterface jm_setAnimationInterface :jm_getAnimationInterface jm_getAnimationInterface :jm_setName jm_setName :jm_getName jm_getName :jm_setBasicColorP jm_setBasicColorP :jm_getBasicColorP jm_getBasicColorP :jm_setColor jm_setColor :jm_getColor jm_getColor :jm_getWidth jm_getWidth :jm_setHeight jm_setHeight :jm_getHeight jm_getHeight :jm_getX jm_getX :jm_paint jm_paint} InitUpdatePaintable/jproto))


