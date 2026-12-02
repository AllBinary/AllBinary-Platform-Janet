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
(import ./TouchButton :as TouchButton)

# Java class FullTouchButton
(var jproto nil)
(var jnew_7 nil)
(var jm_createButton nil)
(var jm_updateRectangle nil)

    
(set jm_createButton (fn jm_createButton [_touchButtonInput _touchButtonResource _rawRectangle _cellPosition _xBorder _yBorder]
        (jnew_7 _touchButtonInput (JR/invoke (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_get (_touchButtonResource :f_RESOURCE)) :jm_getInstance 0) (JR/invoke (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_get (_touchButtonResource :f_HINT)) :jm_getInstance 0) _rawRectangle _cellPosition _xBorder _yBorder)))
    
(set jnew_7 (fn jnew_7 [_touchButtonInput _animationInterface _hintAnimationInterface _rawRectangle _cellPosition _xBorder _yBorder]
    (var this (JR/constructorTable @{:jclass "FullTouchButton" :jname "org.allbinary.input.motion.button.FullTouchButton"} jproto))
        (JR/initReceiver this TouchButton/jproto TouchButton/jnew_7 _touchButtonInput _animationInterface _hintAnimationInterface _rawRectangle _cellPosition _xBorder _yBorder)
    this))
    
(set jm_updateRectangle (fn jm_updateRectangle [this]
        (try
            (do
            (var _pointFactory (PointFactory/jm_getInstance))
            (var _x (JR/i32 (* (JR/invoke (this :f_rawRectangle) :jm_getWidth) (JR/invoke (this :f_cellPositionP) :jm_getColumn))))
            (var _y (JR/i32 (* (JR/invoke (this :f_rawRectangle) :jm_getHeight) (JR/invoke (this :f_cellPositionP) :jm_getRow))))
            (set (this :f_rectangleP) (Rectangle/jnew_3 (JR/invoke _pointFactory :jm_createXY _x _y) (JR/add (JR/invoke (this :f_rawRectangle) :jm_getWidth) (JR/i32 (* 2 (this :f_xBorder))) true) (JR/add (JR/invoke (this :f_rawRectangle) :jm_getHeight) (JR/i32 (* 2 (this :f_yBorder))) true)))
            (var _point (JR/invoke (this :f_rectangleP) :jm_getPoint))
            (set (this :f_animationX) (JR/add (JR/invoke _point :jm_getX) (this :f_xBorder) true))
            (set (this :f_animationY) (JR/add (JR/invoke _point :jm_getY) (this :f_yBorder) true))
            (set (this :f_hintAnimationY) (brshift (JR/i32 (- (this :f_animationY) (JR/invoke (this :f_rectangleP) :jm_getHeight))) 1)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "updateRectangle" _e))))))

(set jproto (table/setproto @{:java-type "FullTouchButton" :java-interfaces [] :jm_updateRectangle jm_updateRectangle :jm_updateRectangle_0 jm_updateRectangle} TouchButton/jproto))


