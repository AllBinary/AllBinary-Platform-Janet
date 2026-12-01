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
    (var this (table/setproto @{:jclass "ChoiceGroupImageUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_init (fn jm_init [this]
        (var _features (Features/jm_getInstance))
        (var _choiceGroupFactory (ChoiceGroupImageFactory/jm_getInstance))
        (var _imageArray (:jm_getImageArray _choiceGroupFactory))
        (if (:jm_isDefault _features ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (var _preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
            (var _size (length _imageArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set (_imageArray _index) (:jm_encapsulate _preResourceImageUtil (_imageArray _index))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (:jm_init _choiceGroupFactory _imageArray)))))
    
(set jm_update_1 (fn jm_update_1 [this _gl]
        (var _features (Features/jm_getInstance))
        (var _choiceGroupFactory (ChoiceGroupImageFactory/jm_getInstance))
        (var _imageArray (:jm_getImageArray _choiceGroupFactory))
        (if (:jm_isDefault _features ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (var _preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
            (var _size (length _imageArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (:jm_updateGL _preResourceImageUtil _gl (_imageArray _index)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (:jm_init _choiceGroupFactory _imageArray)))
    
(set jm_update_1 (fn jm_update_1 [this _graphics]
        (var _features (Features/jm_getInstance))
        (var _choiceGroupFactory (ChoiceGroupImageFactory/jm_getInstance))
        (var _imageArray (:jm_getImageArray _choiceGroupFactory))
        (if (:jm_isDefault _features ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (var _preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
            (var _size (length _imageArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (:jm_update_2 _preResourceImageUtil _graphics (_imageArray _index)))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (:jm_init _choiceGroupFactory _imageArray)))

(set jproto @{:jm_init jm_init :jm_update_1 jm_update_1 :jm_update_1 jm_update_1})


