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
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- OpenGLImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory" "jm_getInstance" args))
(import ./TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory :as TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)

# Java class TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_isFeature nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory"} jproto))
        (JR/initReceiver this TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory/jproto TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory/jnew_1 "OpenGL TouchButton Animations")
    this))
    
(set jm_init (fn jm_init [this _level]
        (JR/invokeFrom TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_initImageCache (OpenGLImageCacheFactory/jm_getInstance) _level)))
    
(set jm_isFeature (fn jm_isFeature [this]
        (if (JR/invoke (Features/jm_getInstance) :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (break true))
            (do
            (break false)))))

(set jproto (table/setproto @{:java-type "TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init jm_init :jm_init_1 jm_init :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature} TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


