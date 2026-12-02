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
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Sprite/jstatic_TRANS_NONE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/game/Sprite" "jstatic_TRANS_NONE" args))
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(import ./ImageSegmentAnimation :as ImageSegmentAnimation)

# Java class TopToBottomImageAnimation
(var jproto nil)
(var jnew_3 nil)
(var jm_nextFrame nil)
(var jm_previousFrame nil)
(var jm_setFrame nil)
(var jm_update nil)
(var jm_paintXY nil)

    
(set jnew_3 (fn jnew_3 [_image _sequenceArray _animationBehavior]
    (var this (JR/constructorTable @{:jclass "TopToBottomImageAnimation" :jname "org.allbinary.animation.image.TopToBottomImageAnimation" :f_currentHeight 0 :f_anchor 0} jproto))
        (JR/initReceiver this ImageSegmentAnimation/jproto ImageSegmentAnimation/jnew_3 _image _sequenceArray _animationBehavior)
    
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (set (this :f_currentHeight) 0)
        (if (= ((JR/invoke this :jm_getSequence) 0) (JR/i32 (- 1)))
            (do
            (JR/invoke this :jm_setFrame (JR/i32 (- (JR/invoke this :jm_getSize) 1)))))
    this))
    
(set jm_nextFrame (fn jm_nextFrame [this]
        (if (= ((JR/invoke this :jm_getSequence) 0) (JR/i32 (- 1)))
            (do
            (JR/invokeFrom ImageSegmentAnimation/jproto this :jm_previousFrame))
            (do
            (JR/invokeFrom ImageSegmentAnimation/jproto this :jm_nextFrame)))
        (JR/invoke this :jm_update)))
    
(set jm_previousFrame (fn jm_previousFrame [this]
        (if (= ((JR/invoke this :jm_getSequence) 0) (JR/i32 (- 1)))
            (do
            (JR/invokeFrom ImageSegmentAnimation/jproto this :jm_nextFrame))
            (do
            (JR/invokeFrom ImageSegmentAnimation/jproto this :jm_previousFrame)))
        (JR/invoke this :jm_update)))
    
(set jm_setFrame (fn jm_setFrame [this _index]
        (JR/invokeFrom ImageSegmentAnimation/jproto this :jm_setFrame _index)
        (JR/invoke this :jm_update)))
    
(set jm_update (fn jm_update [this]
        (set (this :f_currentHeight) (JR/idiv (JR/i32 (* (JR/invoke this :jm_getDrawHeight) (JR/invoke this :jm_getFrame))) (JR/invoke this :jm_getSize)))))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke _graphics :jm_drawRegion (JR/invoke this :jm_getImage) (JR/invoke this :jm_getStartX) (JR/invoke this :jm_getStartY) (JR/invoke this :jm_getDrawWidth) (this :f_currentHeight) (Sprite/jstatic_TRANS_NONE) _x _y (this :f_anchor))))

(set jproto (table/setproto @{:java-type "TopToBottomImageAnimation" :java-interfaces [] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_previousFrame jm_previousFrame :jm_previousFrame_0 jm_previousFrame :jm_setFrame jm_setFrame :jm_setFrame_1 jm_setFrame :jm_update jm_update :jm_update_0 jm_update :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} ImageSegmentAnimation/jproto))


