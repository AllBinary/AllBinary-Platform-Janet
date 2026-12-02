# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- WeaponProperties/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/weapon/WeaponProperties" "jnew_5" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [& args] (JR/call jfile "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ./SimpleWeaponLayer :as SimpleWeaponLayer)

# Java class TempExplosionWeaponLayer
(var jproto nil)
(var jnew_6 nil)
(var jm_processTick nil)

    
(set jnew_6 (fn jnew_6 [_name _movement _animationInterface _rectangle _viewPosition _timeDelay]
    (var this (JR/constructorTable @{:jclass "TempExplosionWeaponLayer" :jname "org.allbinary.game.layer.weapon.TempExplosionWeaponLayer" :f_weaponProperties nil :f_timeDelayHelper nil} jproto))
        (JR/initReceiver this SimpleWeaponLayer/jproto SimpleWeaponLayer/jnew_8 _name (RemoteInfo/jstatic_REMOTE_INFO) (JR/i32 (- 1)) _movement _animationInterface (SimpleWeaponLayer/jm_createDestroyed) _rectangle _viewPosition)
    (put this :f_weaponProperties (WeaponProperties/jnew_5 (- 1) (- 1) 0 1000 (JR/i16 0)))
    (put this :f_timeDelayHelper (TimeDelayHelper/jnew_1 0))
        (set ((this :f_timeDelayHelper) :f_delay) _timeDelay)
    this))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (if (JR/invoke (this :f_timeDelayHelper) :jm_isTime ((GameTickTimeDelayHelperFactory/jm_getInstance) :f_startTime))
            (do
            (JR/invoke (JR/invoke this :jm_getCollidableInferface) :jm_collide this this)
            (set (this :f_totalDamage) (JR/i32 (+ (JR/invoke this :jm_getInitDamage) 1)))))
        (JR/invokeFrom SimpleWeaponLayer/jproto this :jm_processTick _allBinaryLayerManager)))

(set jproto (table/setproto @{:java-type "TempExplosionWeaponLayer" :java-interfaces [] :jm_processTick jm_processTick :types_jm_processTick_1 ["Any" "AllBinaryLayerManager" ]  :jm_processTick_1 jm_processTick} SimpleWeaponLayer/jproto))


