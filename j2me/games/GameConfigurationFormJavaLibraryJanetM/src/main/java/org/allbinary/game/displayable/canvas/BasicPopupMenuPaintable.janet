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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- J2MEUtil/jm_isJ2SE [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isJ2SE" args))
(defn- J2MEUtil/jm_isJ2ME [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isJ2ME" args))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- RectangleFilledAnimation/jnew_3 [& args] (JR/call jfile "../../../../../org/allbinary/animation/vector/RectangleFilledAnimation" "jnew_3" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- SWTUtil/jstatic_isSWT [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/SWTUtil" "jstatic_isSWT" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorSetUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance" args))
(defn- DrawVerticalStringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/draw/DrawVerticalStringUtil" "jm_getInstance" args))
(defn- MyFontProcessor/jm_defaultCharWidth [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_defaultCharWidth" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- OpenGLFeatureUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" "jm_getInstance" args))
(import ../../../../../org/allbinary/graphics/paint/Paintable :as Paintable)
(defn- SWTJOGLProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/threed/SWTJOGLProcessor" "jm_getInstance" args))

# Java class BasicPopupMenuPaintable
(var jproto nil)
(var jcell_NAME :jnone)
(var jstatic_NAME nil)
(var jsetstatic_NAME nil)
(var jnew_3 nil)
(var jm_updateMeasurement nil)
(var jm_init nil)
(var jm_paint nil)

(set jstatic_NAME (fn jstatic_NAME []
  (when (= jcell_NAME :jnone) (set jcell_NAME "MENU"))
  jcell_NAME))
(set jsetstatic_NAME (fn jsetstatic_NAME [value] (set jcell_NAME value)))

    
(set jnew_3 (fn jnew_3 [_rectangle _backgroundBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "BasicPopupMenuPaintable" :jname "org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable" :f_basicSetColorUtil nil :f_drawStringUtil nil :f_label nil :f_foregroundBasicColor nil :f_myFontProcessor nil :f_rectangle nil :f_BORDER 0 :f_heightOffset 0 :f_offset 0 :f_animationInterface nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    (put this :f_basicSetColorUtil (BasicColorSetUtil/jm_getInstance))
    (put this :f_drawStringUtil (DrawVerticalStringUtil/jm_getInstance))
    
    
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    
    
    
    
    
        (set (this :f_foregroundBasicColor) _foregroundBasicColor)
        (set (this :f_label) (jstatic_NAME))
        (set (this :f_rectangle) _rectangle)
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            (set (this :f_animationInterface) (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0)))
            (do
            (set (this :f_animationInterface) (RectangleFilledAnimation/jnew_3 (JR/invoke (this :f_rectangle) :jm_getWidth) (JR/invoke (this :f_rectangle) :jm_getHeight) ((BasicColorFactory/jm_getInstance) :f_TRANSPARENT_GREY)))))
        (JR/invoke this :jm_init _rectangle)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (var _features (Features/jm_getInstance))
        (var _isOpenGL (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)))
        (JR/invoke (this :f_drawStringUtil) :jm_updateMeasurement _graphics (this :f_label))
        (var _BORDER 0)
        (if (or (J2MEUtil/jm_isHTML) _isOpenGL)
            (do
            (set _BORDER (JR/idiv (MyFontProcessor/jm_defaultCharWidth _font) 2)))
            (if (or (or (AndroidUtil/jm_isAndroid) (J2MEUtil/jm_isJ2SE)) (SWTUtil/jstatic_isSWT))
            (do
            (set _BORDER (MyFontProcessor/jm_defaultCharWidth _font)))
            (do
            (set _BORDER (JR/i32 (* (MyFontProcessor/jm_defaultCharWidth _font) 2))))))
        (set (this :f_BORDER) _BORDER)
        (set (this :f_heightOffset) (JR/i32 (- (JR/invoke (this :f_rectangle) :jm_getHeight) (JR/i32 (* (JR/invoke _font :jm_getHeight) (JR/invoke (jstatic_NAME) :jm_length))))))
        (if (JR/invoke (OpenGLFeatureUtil/jm_getInstance) :jm_isAnyThreed)
            (do
            (set (this :f_heightOffset) (JR/i32 (- (this :f_heightOffset) (JR/i32 (+ (JR/invoke _font :jm_getHeight) 2)))))
            (if (AndroidUtil/jm_isAndroid)
                (do
                (set (this :f_heightOffset) (JR/invoke _font :jm_getHeight)))
                (do
                (set (this :f_heightOffset) (JR/i32 (- (this :f_heightOffset) (JR/i32 (+ (JR/invoke _font :jm_getHeight) 2)))))))))
        (set (this :f_offset) (JR/i32 (+ (brshift (this :f_heightOffset) 1) (if (JR/invoke (SWTJOGLProcessor/jm_getInstance) :jm_isJOGL) 4 0))))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_init (fn jm_init [this _rectangle]
        (set (this :f_rectangle) _rectangle)
        (var _width (JR/invoke (this :f_rectangle) :jm_getWidth))
        (var _height (JR/invoke (this :f_rectangle) :jm_getHeight))
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            nil)
            (do
            (var _rectangleFilledAnimation (this :f_animationInterface))
            (JR/invoke _rectangleFilledAnimation :jm_setWidth _width)
            (JR/invoke _rectangleFilledAnimation :jm_setHeight _height)))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (var _point (JR/invoke (this :f_rectangle) :jm_getPoint))
        (var _x (JR/invoke _point :jm_getX))
        (var _y (JR/invoke _point :jm_getY))
        (var _width (JR/invoke (this :f_rectangle) :jm_getWidth))
        (var _height (JR/invoke (this :f_rectangle) :jm_getHeight))
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics _x _y)
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (this :f_foregroundBasicColor))
        (JR/invoke (this :f_drawStringUtil) :jm_paintVerticle _graphics (this :f_label) (JR/i32 (+ _x (this :f_BORDER))) (JR/i32 (+ _y (this :f_offset))) 0)
        (JR/invoke _graphics :jm_drawRect _x _y _width _height)))

(set jproto (table/setproto @{:java-type "BasicPopupMenuPaintable" :java-interfaces ["UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_init jm_init :types_jm_init_1 ["Any" "Rectangle" ]  :jm_init_1 jm_init :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} Paintable/jproto))


