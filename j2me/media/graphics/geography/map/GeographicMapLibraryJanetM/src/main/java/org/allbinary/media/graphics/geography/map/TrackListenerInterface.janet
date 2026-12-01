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
# package org.allbinary.media.graphics.geography.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class TrackListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_finished nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TrackListenerInterface"} jproto))
    this))

    
(set jm_finished (fn jm_finished [this _layerInterface]
    (error (JR/newException "AbstractMethodError" "finished"))))

(set jproto @{:jm_finished jm_finished})


