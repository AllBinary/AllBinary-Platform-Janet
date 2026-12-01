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
    (var this (table/setproto @{:jclass "Renderer"} jproto))
    this))

    
(set jm_onSurfaceCreated (fn jm_onSurfaceCreated [this _gl _config]
    (error (JR/newException "AbstractMethodError" "onSurfaceCreated"))))
    
(set jm_onSurfaceChanged (fn jm_onSurfaceChanged [this _gl _width _height]
    (error (JR/newException "AbstractMethodError" "onSurfaceChanged"))))
    
(set jm_onDrawFrame (fn jm_onDrawFrame [this _gl]
    (error (JR/newException "AbstractMethodError" "onDrawFrame"))))

(set jproto @{:jm_onSurfaceCreated jm_onSurfaceCreated :jm_onSurfaceChanged jm_onSurfaceChanged :jm_onDrawFrame jm_onDrawFrame})


