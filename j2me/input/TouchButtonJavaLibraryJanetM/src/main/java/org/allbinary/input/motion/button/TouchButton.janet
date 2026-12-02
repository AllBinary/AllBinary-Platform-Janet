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
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(import ../../../../../org/allbinary/graphics/paint/Paintable :as Paintable)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class TouchButton
(var jproto nil)
(var jnew_7 nil)
(var jm_createButton nil)
(var jm_paintHint nil)
(var jm_paint nil)
(var jm_updateRectangle nil)
(var jm_getCellPosition nil)
(var jm_getRectangle nil)
(var jm_getTouchButtonInput nil)
(var jm_toString nil)

    
(set jm_createButton (fn jm_createButton [_touchButtonInput _touchButtonResource _rawRectangle _cellPosition _xBorder _yBorder]
        (jnew_7 _touchButtonInput (JR/invoke (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_get (_touchButtonResource :f_RESOURCE)) :jm_getInstance 0) (JR/invoke (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_get (_touchButtonResource :f_HINT)) :jm_getInstance 0) _rawRectangle _cellPosition _xBorder _yBorder)))
    
(set jnew_7 (fn jnew_7 [_touchButtonInput _animationInterface _hintAnimationInterface _rawRectangle _cellPosition _xBorder _yBorder]
    (var this (JR/constructorTable @{:jclass "TouchButton" :jname "org.allbinary.input.motion.button.TouchButton" :f_logUtil nil :f_commonStrings nil :f_touchButtonInput nil :f_animationInterface nil :f_hintAnimationInterface nil :f_rawRectangle nil :f_xBorder 0 :f_yBorder 0 :f_rectangleP nil :f_cellPositionP nil :f_animationX 0 :f_animationY 0 :f_hintAnimationY 0} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    
    
    
    
    
    (put this :f_rectangleP (RectangleFactory/jstatic_SINGLETON))
    
    
    
    
        (set (this :f_touchButtonInput) _touchButtonInput)
        (set (this :f_animationInterface) _animationInterface)
        (set (this :f_hintAnimationInterface) _hintAnimationInterface)
        (set (this :f_rawRectangle) _rawRectangle)
        (set (this :f_cellPositionP) _cellPosition)
        (set (this :f_xBorder) _xBorder)
        (set (this :f_yBorder) _yBorder)
        (JR/invoke this :jm_updateRectangle)
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Created: ") :jm_append (JR/invoke this :jm_toString)) :jm_toString) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_paintHint (fn jm_paintHint [this _graphics]
        (JR/invoke (this :f_hintAnimationInterface) :jm_paintXY _graphics (this :f_animationX) (this :f_hintAnimationY))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics (this :f_animationX) (this :f_animationY))))
    
(set jm_updateRectangle (fn jm_updateRectangle [this]
        (try
            (do
            (var _pointFactory (PointFactory/jm_getInstance))
            (var _x (JR/i32 (* (JR/invoke (this :f_rawRectangle) :jm_getWidth) (JR/invoke (this :f_cellPositionP) :jm_getColumn))))
            (var _y (JR/i32 (* (JR/invoke (this :f_rawRectangle) :jm_getHeight) (JR/invoke (this :f_cellPositionP) :jm_getRow))))
            (set (this :f_rectangleP) (Rectangle/jnew_3 (JR/invoke _pointFactory :jm_createXY (JR/i32 (+ _x (this :f_xBorder))) (JR/i32 (+ _y (this :f_yBorder)))) (JR/invoke (this :f_rawRectangle) :jm_getWidth) (JR/invoke (this :f_rawRectangle) :jm_getHeight)))
            (var _point (JR/invoke (this :f_rectangleP) :jm_getPoint))
            (set (this :f_animationX) (JR/invoke _point :jm_getX))
            (set (this :f_animationY) (JR/invoke _point :jm_getY))
            (set (this :f_hintAnimationY) (JR/i32 (- (this :f_animationY) 32))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "updateRectangle" _e))))))
    
(set jm_getCellPosition (fn jm_getCellPosition [this]
        (this :f_cellPositionP)))
    
(set jm_getRectangle (fn jm_getRectangle [this]
        (this :f_rectangleP)))
    
(set jm_getTouchButtonInput (fn jm_getTouchButtonInput [this]
        (this :f_touchButtonInput)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _stringUtil (StringUtil/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append "TouchButton: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (JR/invoke this :jm_getRectangle)))
        (JR/invoke _stringBuffer :jm_append " CellPosition: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_cellPositionP)))
        (JR/invoke _stringBuffer :jm_append " xBorder: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_xBorder))
        (JR/invoke _stringBuffer :jm_append " yBorder: ")
        (JR/invoke _stringBuffer :jm_appendint (this :f_yBorder))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "TouchButton" :java-interfaces [] :jm_paintHint jm_paintHint :types_jm_paintHint_1 ["Any" "Graphics" ]  :jm_paintHint_1 jm_paintHint :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_updateRectangle jm_updateRectangle :jm_updateRectangle_0 jm_updateRectangle :jm_getCellPosition jm_getCellPosition :jm_getCellPosition_0 jm_getCellPosition :jm_getRectangle jm_getRectangle :jm_getRectangle_0 jm_getRectangle :jm_getTouchButtonInput jm_getTouchButtonInput :jm_getTouchButtonInput_0 jm_getTouchButtonInput :jm_toString jm_toString :jm_toString_0 jm_toString} Paintable/jproto))


