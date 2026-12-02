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
# package org.allbinary.animation.image.sprite

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/AngleFactory" "jm_getInstance" args))
(defn- AngleInfo/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/AngleInfo" "jm_getInstance" args))
(import ./HackRotationSpriteIndexedAnimation :as HackRotationSpriteIndexedAnimation)

# Java class AllBinarySpriteRotationAnimation
(var jproto nil)
(var jnew_3 nil)
(var jm_nextRotation nil)
(var jm_previousRotation nil)
(var jm_setFrameByDirection nil)
(var jm_setFrameToAngle nil)
(var jm_setFrame nil)
(var jm_adjustFrameToAngle nil)
(var jm_adjustFrame nil)

    
(set jnew_3 (fn jnew_3 [_sprite _image _animationBehavior]
    (var this (JR/constructorTable @{:jclass "AllBinarySpriteRotationAnimation" :jname "org.allbinary.animation.image.sprite.AllBinarySpriteRotationAnimation"} jproto))
        (JR/initReceiver this HackRotationSpriteIndexedAnimation/jproto HackRotationSpriteIndexedAnimation/jnew_4 _sprite _image (AngleInfo/jm_getInstance (JR/i16 (JR/idiv ((AngleFactory/jm_getInstance) :f_TOTAL_ANGLE) (JR/invoke _sprite :jm_getRawFrameCount)))) _animationBehavior)
        (JR/invoke (this :f_angleInfo) :jm_adjustAngle (JR/invoke (this :f_sprite) :jm_getFrame))
    this))
    
(set jm_nextRotation (fn jm_nextRotation [this]
        (JR/invoke (this :f_sprite) :jm_nextFrame)
        (JR/invoke (this :f_angleInfo) :jm_adjustAngle (JR/invoke (this :f_sprite) :jm_getFrame))))
    
(set jm_previousRotation (fn jm_previousRotation [this]
        (JR/invoke (this :f_sprite) :jm_prevFrame)
        (JR/invoke (this :f_angleInfo) :jm_adjustAngle (JR/invoke (this :f_sprite) :jm_getFrame))))
    
(set jm_setFrameByDirection (fn jm_setFrameByDirection [this _direction]
        (var _angle (JR/invoke (this :f_directionUtil) :jm_getFrameAngle _direction))
        (JR/invoke this :jm_adjustFrameToAngle _angle)))
    
(set jm_setFrameToAngle (fn jm_setFrameToAngle [this _angle]
        (JR/invoke this :jm_adjustFrameToAngle _angle)))
    
(set jm_setFrame (fn jm_setFrame [this _index]
        (JR/invoke (this :f_sprite) :jm_setFrame _index)
        (JR/invoke (this :f_angleInfo) :jm_adjustAngle (JR/invoke this :jm_getFrame))))
    
(set jm_adjustFrameToAngle (fn jm_adjustFrameToAngle [this _angle]
        (JR/invoke this :jm_adjustFrame (JR/invoke _angle :jm_getValue))))
    
(set jm_adjustFrame (fn jm_adjustFrame [this _angle]
        (JR/invoke this :jm_setFrame (JR/invoke (this :f_frameUtil) :jm_getFrameForAngle _angle (JR/invoke (JR/invoke (this :f_angleInfo) :jm_getAngleIncrementInfo) :jm_getAngleIncrement)))))

(set jproto (table/setproto @{:java-type "AllBinarySpriteRotationAnimation" :java-interfaces [] :jm_nextRotation jm_nextRotation :jm_nextRotation_0 jm_nextRotation :jm_previousRotation jm_previousRotation :jm_previousRotation_0 jm_previousRotation :jm_setFrameByDirection jm_setFrameByDirection :types_jm_setFrameByDirection_1 ["Any" "Direction" ]  :jm_setFrameByDirection_1 jm_setFrameByDirection :jm_setFrameToAngle jm_setFrameToAngle :types_jm_setFrameToAngle_1 ["Any" "Angle" ]  :jm_setFrameToAngle_1 jm_setFrameToAngle :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_adjustFrameToAngle jm_adjustFrameToAngle :types_jm_adjustFrameToAngle_1 ["Any" "Angle" ]  :jm_adjustFrameToAngle_1 jm_adjustFrameToAngle :jm_adjustFrame jm_adjustFrame :jm_adjustFrame_1 jm_adjustFrame} HackRotationSpriteIndexedAnimation/jproto))


