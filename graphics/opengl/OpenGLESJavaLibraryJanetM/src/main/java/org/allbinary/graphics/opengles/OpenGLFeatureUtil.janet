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
(defn- OpenGLConfiguration/jm_getInstance [& args] (JR/call jfile "./OpenGLConfiguration" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "./OpenGLFeatureFactory" "jm_getInstance" args))

# Java class OpenGLFeatureUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_isAnyThreed nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "OpenGLFeatureUtil" :f_anyThreed false} jproto))
    
        (var _openGLConfiguration (OpenGLConfiguration/jm_getInstance))
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (set (this :f_anyThreed) (and (:jm_isOpenGL _openGLConfiguration) (or (:jm_isFeature _features (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (:jm_isFeature _features (_openGLFeatureFactory :f_OPENGL_3D)))))
    this))
    
(set jm_isAnyThreed (fn jm_isAnyThreed [this]
    (label jreturn
        (return jreturn (this :f_anyThreed)))))

(set jproto @{:jm_isAnyThreed jm_isAnyThreed})


