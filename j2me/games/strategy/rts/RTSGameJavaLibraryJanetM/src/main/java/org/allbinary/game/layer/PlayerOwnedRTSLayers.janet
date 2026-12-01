# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class PlayerOwnedRTSLayers
(var jproto nil)
(var jnew_0 nil)
(var jm_toString nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PlayerOwnedRTSLayers" :f_rtsLayerList nil} jproto))
    (put this :f_rtsLayerList (BasicArrayListD/jnew_0))
    this))

    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "All: ")
        (:jm_appendint _stringBuffer (:jm_size (this :f_rtsLayerList)))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_toString jm_toString})


