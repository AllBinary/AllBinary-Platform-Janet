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
# package org.allbinary.graphics.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureChoiceGroups/jm_getMultipleInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" "jm_getMultipleInstance" args))
(defn- GameFeatureChoiceGroups/jm_getExclusiveInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" "jm_getExclusiveInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "./OpenGLFeatureFactory" "jm_getInstance" args))

# Java class OpenGLOptions
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLOptions" :jname "org.allbinary.graphics.opengles.OpenGLOptions"} jproto))
    this))

    
(set jm_init (fn jm_init [this]
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (JR/invoke (Features/jm_getInstance) :jm_isFeature (_openGLFeatureFactory :f_OPENGL_OPTIONS))
            (do
            (var _openGLMultipleList (BasicArrayListD/jnew_0))
            (JR/invoke _openGLMultipleList :jm_add (_openGLFeatureFactory :f_OPENGL))
            (JR/invoke (GameFeatureChoiceGroups/jm_getMultipleInstance) :jm_add "OpenGL (Complete Restart)" _openGLMultipleList)
            (var _openGLVersionSelectorMultipleList (BasicArrayListD/jnew_0))
            (JR/invoke _openGLVersionSelectorMultipleList :jm_add (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT))
            (JR/invoke _openGLVersionSelectorMultipleList :jm_add (_openGLFeatureFactory :f_OPENGL_MINIMUM))
            (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_add "OpenGL Version Selector" _openGLVersionSelectorMultipleList)
            (var _openGLImageColorMultipleList (BasicArrayListD/jnew_0))
            (JR/invoke _openGLImageColorMultipleList :jm_add (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444))
            (JR/invoke _openGLImageColorMultipleList :jm_add (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_8888))
            (JR/invoke (GameFeatureChoiceGroups/jm_getExclusiveInstance) :jm_add "OpenGL Image Color RGBA" _openGLImageColorMultipleList)))))

(set jproto @{:java-type "OpenGLOptions" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init})


