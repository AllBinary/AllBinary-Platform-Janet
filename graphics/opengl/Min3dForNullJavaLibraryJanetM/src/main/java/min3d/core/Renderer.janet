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
# package min3d.core

(import ../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class Renderer
(var jproto nil)
(var jnew_0 nil)
(var jm_onSurfaceCreated nil)
(var jm_onSurfaceChanged nil)
(var jm_onDrawFrame nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Renderer" :jname "min3d.core.Renderer"} jproto))
    this))

    
(set jm_onSurfaceCreated (fn jm_onSurfaceCreated [this _gl _config]
    (error (JR/newException "AbstractMethodError" "onSurfaceCreated"))))
    
(set jm_onSurfaceChanged (fn jm_onSurfaceChanged [this _gl _width _height]
    (error (JR/newException "AbstractMethodError" "onSurfaceChanged"))))
    
(set jm_onDrawFrame (fn jm_onDrawFrame [this _gl]
    (error (JR/newException "AbstractMethodError" "onDrawFrame"))))

(set jproto @{:java-type "Renderer" :java-interfaces [] :jm_onSurfaceCreated jm_onSurfaceCreated :types_jm_onSurfaceCreated_2 ["Any" "GL10" "EGLConfig" ]  :jm_onSurfaceCreated_2 jm_onSurfaceCreated :jm_onSurfaceChanged jm_onSurfaceChanged :types_jm_onSurfaceChanged_3 ["Any" "GL10" "INT" "INT" ]  :jm_onSurfaceChanged_3 jm_onSurfaceChanged :jm_onDrawFrame jm_onDrawFrame :types_jm_onDrawFrame_1 ["Any" "GL10" ]  :jm_onDrawFrame_1 jm_onDrawFrame})


