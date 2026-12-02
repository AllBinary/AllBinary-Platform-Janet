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
(defn- ChoiceGroupImageFactory/jm_getInstance [& args] (JR/call jfile "../../../javax/microedition/lcdui/ChoiceGroupImageFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- PreResourceImageUtil/jm_getInstance [& args] (JR/call jfile "./PreResourceImageUtil" "jm_getInstance" args))

# Java class ChoiceGroupImageUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_update_1 nil)
(var jm_update_1 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ChoiceGroupImageUtil" :jname "org.allbinary.image.ChoiceGroupImageUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this]
        (var _features (Features/jm_getInstance))
        (var _choiceGroupFactory (ChoiceGroupImageFactory/jm_getInstance))
        (var _imageArray (JR/invoke _choiceGroupFactory :jm_getImageArray))
        (if (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (var _preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
            (var _size (length _imageArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set (_imageArray _index) (JR/invoke _preResourceImageUtil :jm_encapsulate (_imageArray _index))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke _choiceGroupFactory :jm_init _imageArray)))))
    
(set jm_update_1 (JR/overload jm_update_1 ["Any" "GL" ] (fn  [this _gl]
        (var _features (Features/jm_getInstance))
        (var _choiceGroupFactory (ChoiceGroupImageFactory/jm_getInstance))
        (var _imageArray (JR/invoke _choiceGroupFactory :jm_getImageArray))
        (if (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (var _preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
            (var _size (length _imageArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (JR/invoke _preResourceImageUtil :jm_updateGL _gl (_imageArray _index)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (JR/invoke _choiceGroupFactory :jm_init _imageArray))))
    
(set jm_update_1 (JR/overload jm_update_1 ["Any" "Graphics" ] (fn  [this _graphics]
        (var _features (Features/jm_getInstance))
        (var _choiceGroupFactory (ChoiceGroupImageFactory/jm_getInstance))
        (var _imageArray (JR/invoke _choiceGroupFactory :jm_getImageArray))
        (if (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (var _preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
            (var _size (length _imageArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (JR/invoke _preResourceImageUtil :jm_update _graphics (_imageArray _index)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (JR/invoke _choiceGroupFactory :jm_init _imageArray))))

(set jproto @{:java-type "ChoiceGroupImageUtil" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_update_1 jm_update_1 :jm_update_1 jm_update_1})


