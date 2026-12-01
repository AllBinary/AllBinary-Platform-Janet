# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class AllBinaryTiledLayerFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getMiniInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AllBinaryTiledLayerFactoryInterface"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _raceTrackInfo _raceTrackData]
    (error (JR/newException "AbstractMethodError" "getInstance"))))
    
(set jm_getMiniInstance (fn jm_getMiniInstance [this _raceTrackData]
    (error (JR/newException "AbstractMethodError" "getMiniInstance"))))

(set jproto @{:jm_getInstance jm_getInstance :jm_getMiniInstance jm_getMiniInstance})


