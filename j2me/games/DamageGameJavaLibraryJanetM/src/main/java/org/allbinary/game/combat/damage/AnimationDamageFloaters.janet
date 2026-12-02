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
# package org.allbinary.game.combat.damage

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/CanvasStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))
(import ./DamageFloaters :as DamageFloaters)

# Java class AnimationDamageFloaters
(var jproto nil)
(var jnew_4 nil)
(var jm_add nil)
(var jm_paint nil)

    
(set jnew_4 (fn jnew_4 [_layerInterface _animationInterfaceArray _dx _dy]
    (var this (JR/constructorTable @{:jclass "AnimationDamageFloaters" :jname "org.allbinary.game.combat.damage.AnimationDamageFloaters" :f_logUtil nil :f_layerInterface nil :f_animationInterfaceArray nil :f_circularIndexUtil nil :f_dx 0 :f_dy 0} jproto))
    (JR/initReceiver this DamageFloaters/jproto DamageFloaters/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
        (set (this :f_animationInterfaceArray) _animationInterfaceArray)
        (do
            (var _index (JR/i32 (- (length (this :f_animationInterfaceArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_setFrame (JR/i32 (- (JR/invoke ((this :f_animationInterfaceArray) _index) :jm_getSize) 1))))
                (do (set _index (JR/i32 (- _index 1))))))
        (set (this :f_layerInterface) _layerInterface)
        (set (this :f_circularIndexUtil) (CircularIndexUtil/jm_createInstance (length (this :f_animationInterfaceArray))))
        (set (this :f_dx) _dx)
        (set (this :f_dy) _dy)
    this))
    
(set jm_add (fn jm_add [this _damage]
        (var _i (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (JR/invoke ((this :f_animationInterfaceArray) _i) :jm_setFrame 0)
        (JR/invoke (this :f_circularIndexUtil) :jm_next)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (try
            (do
            (var _viewPosition (JR/invoke (this :f_layerInterface) :jm_getViewPosition))
            (var _x (JR/invoke _viewPosition :jm_getX))
            (var _y (JR/invoke _viewPosition :jm_getY))
            (do
                (var _index 0)
                (while (< _index (length (this :f_animationInterfaceArray)))
                    (do
                (var _animationInterface ((this :f_animationInterfaceArray) _index))
                (if (< (JR/invoke _animationInterface :jm_getFrame) (JR/i32 (- (JR/invoke _animationInterface :jm_getAnimationSize) 1)))
                    (do
                    (var _delta (JR/i32 (* (JR/invoke _animationInterface :jm_getFrame) 20)))
                    (JR/invoke _animationInterface :jm_paintXY _graphics (JR/i32 (+ _x (this :f_dx))) (JR/i32 (+ (JR/i32 (- _y _delta)) (this :f_dy))))
                    (JR/invoke _animationInterface :jm_nextFrame))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (var _canvasStrings (CanvasStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_canvasStrings :f_PAINT) _e))))))

(set jproto (table/setproto @{:java-type "AnimationDamageFloaters" :java-interfaces [] :jm_add jm_add :jm_add_1 jm_add :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} DamageFloaters/jproto))


