# Generated Code Do Not Modify
# package org.allbinary.view

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../org/allbinary/game/configuration/event/GameInitializedListenerInterface :as GameInitializedListenerInterface)
(import ../../../org/allbinary/game/midlet/DemoGameMidletEventListener :as DemoGameMidletEventListener)
(import ../../../org/allbinary/midlet/MidletCompositeInterface :as MidletCompositeInterface)
(import ./EmulatorViewInterface :as EmulatorViewInterface)

# Java class AllBinaryMidletViewInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onResume nil)
(var jm_onPause nil)
(var jm_onDestroy nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryMidletViewInterface" :jname "org.allbinary.view.AllBinaryMidletViewInterface"} jproto))
    this))

    
(set jm_onResume (fn jm_onResume [this]
    (error (JR/newException "AbstractMethodError" "onResume"))))
    
(set jm_onPause (fn jm_onPause [this]
    (error (JR/newException "AbstractMethodError" "onPause"))))
    
(set jm_onDestroy (fn jm_onDestroy [this]
    (error (JR/newException "AbstractMethodError" "onDestroy"))))

(set jproto @{:java-type "AllBinaryMidletViewInterface" :java-interfaces ["MidletCompositeInterface" "EmulatorViewInterface" "DemoGameMidletEventListener" "GameInitializedListenerInterface" ] :jm_onResume jm_onResume :jm_onResume_0 jm_onResume :jm_onPause jm_onPause :jm_onPause_0 jm_onPause :jm_onDestroy jm_onDestroy :jm_onDestroy_0 jm_onDestroy})


