# Generated Code Do Not Modify
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./IndexedAnimation :as IndexedAnimation)

# Java class NullIndexedAnimation
(var jproto nil)
(var jnew_1 nil)
(var jm_getAnimationSize nil)

    
(set jnew_1 (fn jnew_1 [_animationBehavior]
    (var this (JR/constructorTable @{:jclass "NullIndexedAnimation" :jname "org.allbinary.animation.NullIndexedAnimation"} jproto))
        (JR/initReceiver this IndexedAnimation/jproto IndexedAnimation/jnew_1 _animationBehavior)
    this))
    
(set jm_getAnimationSize (fn jm_getAnimationSize [this]
        0))

(set jproto (table/setproto @{:java-type "NullIndexedAnimation" :java-interfaces [] :jm_getAnimationSize jm_getAnimationSize :jm_getAnimationSize_0 jm_getAnimationSize} IndexedAnimation/jproto))


