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
# package org.allbinary.graphics.opengles.renderer

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class AllBinaryRendererBase3
(var jproto nil)
(var jnew_0 nil)
(var jm_update nil)
(var jm_add nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryRendererBase3" :jname "org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3" :f_list nil} jproto))
    (put this :f_list (BasicArrayListD/jnew_0))
    this))

    
(set jm_update (fn jm_update [this _gl]
        (do
            (while (> (JR/invoke (this :f_list) :jm_size) 0)
                (do
            (var _openGLESImage (JR/invoke (this :f_list) :jm_removeAt 0))
            (if (not (nil? _openGLESImage))
                (do
                (JR/invoke _openGLESImage :jm_set _gl))))))))
    
(set jm_add (fn jm_add [this _image]
        (JR/invoke (this :f_list) :jm_add _image)))

(set jproto @{:java-type "AllBinaryRendererBase3" :java-interfaces [] :jm_update jm_update :types_jm_update_1 ["Any" "GL10" ]  :jm_update_1 jm_update :jm_add jm_add :types_jm_add_1 ["Any" "Image" ]  :jm_add_1 jm_add})


