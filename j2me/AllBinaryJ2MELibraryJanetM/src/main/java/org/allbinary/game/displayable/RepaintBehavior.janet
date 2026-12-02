# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.displayable

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ../../../../java/lang/Thread :as Thread)
(defn- RepaintRunnable/jnew_1 [& args] (JR/call jfile "./RepaintRunnable" "jnew_1" args))

# Java class RepaintBehavior
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_repaint nil)
(var jm_onChangeRepaint nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "RepaintBehavior" :jname "org.allbinary.game.displayable.RepaintBehavior" :f_logUtil nil :f_NAME nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_NAME "RepaintBehavior")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_repaint (fn jm_repaint [this _canvas]
    nil))
    
(set jm_onChangeRepaint (fn jm_onChangeRepaint [this _canvas]
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL))
            (do
            (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_process))
            (do
            (var _thread (Thread/jnew_2 (RepaintRunnable/jnew_1 _canvas) (this :f_NAME)))
            (JR/invoke _thread :jm_start)))))

(set jproto @{:java-type "RepaintBehavior" :java-interfaces [] :jm_repaint jm_repaint :types_jm_repaint_1 ["Any" "Canvas" ]  :jm_repaint_1 jm_repaint :jm_onChangeRepaint jm_onChangeRepaint :types_jm_onChangeRepaint_1 ["Any" "Canvas" ]  :jm_onChangeRepaint_1 jm_onChangeRepaint})


