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
# package org.allbinary.image

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationFrameToImageUtil/jm_getInstance [& args] (JR/call jfile "./AnimationFrameToImageUtil" "jm_getInstance" args))

# Java class IndexedAnimationToImageArrayUtil
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "IndexedAnimationToImageArrayUtil" :jname "org.allbinary.image.IndexedAnimationToImageArrayUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [_width _height _sequentialAnimationInterface]
        (var _size (JR/invoke _sequentialAnimationInterface :jm_getAnimationSize))
        (var _imageArray (array/new-filled _size nil))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _sequentialAnimationInterface :jm_setFrame _index)
            (set (_imageArray _index) (JR/invoke (AnimationFrameToImageUtil/jm_getInstance) :jm_getInstanceWH _width _height _sequentialAnimationInterface)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _imageArray))

(set jproto @{:java-type "IndexedAnimationToImageArrayUtil" :java-interfaces [] })


