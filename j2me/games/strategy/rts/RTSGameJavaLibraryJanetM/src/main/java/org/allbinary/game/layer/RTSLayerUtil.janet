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
(defn- GroupCommonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupCommonFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- GameInfo/jstatic_NONE [& args] (JR/call jfile "../../../../org/allbinary/game/GameInfo" "jstatic_NONE" args))
(defn- WeaponProperties/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/game/combat/weapon/WeaponProperties" "jnew_5" args))
(defn- BasicGroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/BasicGroupFactory" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- FakeLayerManager/jnew_1 [& args] (JR/call jfile "./FakeLayerManager" "jnew_1" args))
(defn- AllBinaryGameLayerManager/jstatic_ID [& args] (JR/call jfile "./AllBinaryGameLayerManager" "jstatic_ID" args))

# Java class RTSLayerUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createWeaponProperties nil)
(var jm_downgrade nil)
(var jm_upgrade nil)
(var jm_getCostExponential nil)
(var jm_getWeaponPropertiesCost nil)
(var jm_getCost nil)
(var jm_getDowngradeCost nil)
(var jm_getUpgradeCost nil)
(var jm_destroyAndClear nil)
(var jm_createFakeRTSLayerHashtable nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSLayerUtil" :f_logUtil nil :f_groupCommonFactory nil :f_MAX_RELOAD_TIME 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_groupCommonFactory (GroupCommonFactory/jm_getInstance))
    (put this :f_MAX_RELOAD_TIME (JR/ldiv (Integer/jstatic_MAX_VALUE) 100000))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_createWeaponProperties (fn jm_createWeaponProperties [this _weaponProperties _currentLevel _lastLevel]
    (label jreturn
        (var _reloadTime (:jm_getReloadTime _weaponProperties))
        (if (> _lastLevel _currentLevel)
            (do
            (set _reloadTime (+ _reloadTime 50)))
            (if (< _lastLevel _currentLevel)
            (do
            (set _reloadTime (- _reloadTime 50)))))
        (var _newWeaponProperties (WeaponProperties/jnew_5 _reloadTime (:jm_getTargetingTime _weaponProperties) (JR/className (:jm_getSpeed _weaponProperties)) (JR/i32 (* (JR/idiv (:jm_getDamage _weaponProperties) _lastLevel) _currentLevel)) (:jm_getDissipation _weaponProperties)))
        (return jreturn _newWeaponProperties))))
    
(set jm_downgrade (fn jm_downgrade [this _rtsLayer]
        (:jm_setLevel _rtsLayer (JR/i32 (- (:jm_getLevel _rtsLayer) 1)))
        (var _partInterfaceArray (:jm_getPartInterfaceArray _rtsLayer))
        (var _size (length _partInterfaceArray))
        (var _partInterface nil)
        (do
            (var _index _size)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _partInterface (_partInterfaceArray _index))
            (:jm_setWeaponProperties _partInterface (:jm_createWeaponProperties this (:jm_getWeaponProperties _partInterface) (:jm_getLevel _rtsLayer) (JR/i32 (+ (:jm_getLevel _rtsLayer) 1)))))))
        (:jm_select _rtsLayer)))
    
(set jm_upgrade (fn jm_upgrade [this _rtsLayer]
        (:jm_setLevel _rtsLayer (JR/i32 (+ (:jm_getLevel _rtsLayer) 1)))
        (var _partInterfaceArray (:jm_getPartInterfaceArray _rtsLayer))
        (var _size (length _partInterfaceArray))
        (var _partInterface nil)
        (do
            (var _index _size)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _partInterface (_partInterfaceArray _index))
            (:jm_setWeaponProperties _partInterface (:jm_createWeaponProperties this (:jm_getWeaponProperties _partInterface) (:jm_getLevel _rtsLayer) (JR/i32 (- (:jm_getLevel _rtsLayer) 1)))))))
        (:jm_select _rtsLayer)))
    
(set jm_getCostExponential (fn jm_getCostExponential [this _cost]
    (label jreturn
        (return jreturn (JR/ldiv (* (* _cost _cost) _cost) (* _cost 1000))))))
    
(set jm_getWeaponPropertiesCost (fn jm_getWeaponPropertiesCost [this _weaponProperties]
    (label jreturn
        (var _cost (JR/i32 (+ (JR/i32 (+ (:jm_getDamage _weaponProperties) (:jm_getRange _weaponProperties))) (brshift (JR/ldiv (this :f_MAX_RELOAD_TIME) (:jm_getReloadTime _weaponProperties)) 1))))
        (set _cost (:jm_getCostExponential this _cost))
        (return jreturn (JR/i32 _cost)))))
    
(set jm_getCost (fn jm_getCost [this _rtsLayer]
    (label jreturn
        (var _total 0)
        (var _partInterfaceArray (:jm_getPartInterfaceArray _rtsLayer))
        (var _size (length _partInterfaceArray))
        (var _partInterface nil)
        (var _weaponProperties nil)
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _partInterface (_partInterfaceArray _index))
            (set _weaponProperties (:jm_getWeaponProperties _partInterface))
            (set _total (JR/i32 (+ _total (:jm_getWeaponPropertiesCost this _weaponProperties)))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn _total))))
    
(set jm_getDowngradeCost (fn jm_getDowngradeCost [this _rtsLayer]
    (label jreturn
        (var _partInterfaceArray (:jm_getPartInterfaceArray _rtsLayer))
        (var _size (length _partInterfaceArray))
        (var _downgradeCost 0)
        (var _partInterface nil)
        (var _weaponProperties nil)
        (var _downgradeWeaponCost 0)
        (var _currentWeaponCost 0)
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _partInterface (_partInterfaceArray _index))
            (set _weaponProperties (:jm_getWeaponProperties _partInterface))
            (set _downgradeWeaponCost (:jm_getWeaponPropertiesCost this (:jm_createWeaponProperties this _weaponProperties (JR/i32 (- (:jm_getLevel _rtsLayer) 1)) (:jm_getLevel _rtsLayer))))
            (set _currentWeaponCost (:jm_getWeaponPropertiesCost this _weaponProperties))
            (set _downgradeCost (JR/i32 (+ _downgradeCost (JR/i32 (- _currentWeaponCost _downgradeWeaponCost))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (set _downgradeCost (JR/idiv (JR/i32 (* _downgradeCost 9)) 10))
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (StringMaker/jnew_0) "Total Cost: ") _downgradeCost)) this "getDowngradeCost")
        (return jreturn _downgradeCost))))
    
(set jm_getUpgradeCost (fn jm_getUpgradeCost [this _rtsLayer]
    (label jreturn
        (var _upgradeCost 0)
        (var _partInterfaceArray (:jm_getPartInterfaceArray _rtsLayer))
        (var _size (length _partInterfaceArray))
        (var _partInterface nil)
        (var _weaponProperties nil)
        (var _upgradedWeaponCost 0)
        (var _currentWeaponCost 0)
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _partInterface (_partInterfaceArray _index))
            (set _weaponProperties (:jm_getWeaponProperties _partInterface))
            (set _upgradedWeaponCost (:jm_getWeaponPropertiesCost this (:jm_createWeaponProperties this _weaponProperties (JR/i32 (+ (:jm_getLevel _rtsLayer) 1)) (:jm_getLevel _rtsLayer))))
            (set _currentWeaponCost (:jm_getWeaponPropertiesCost this _weaponProperties))
            (set _upgradeCost (JR/i32 (+ _upgradeCost (JR/i32 (- _upgradedWeaponCost _currentWeaponCost))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (StringMaker/jnew_0) "Total Cost: ") _upgradeCost)) this "getUpgradeCost")
        (return jreturn _upgradeCost))))
    
(set jm_destroyAndClear (fn jm_destroyAndClear [this _list]
        (var _rtsLayer nil)
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (set _rtsLayer (:jm_get _list _index))
            (:jm_setDestroyed _rtsLayer true))
                (do (set _index (JR/i32 (- _index 1))))))
        (:jm_clear _list)))
    
(set jm_createFakeRTSLayerHashtable (fn jm_createFakeRTSLayerHashtable [this _baseRaceTrackGeographicMap]
    (label jreturn
        (var _hashtable (:jm_createHashtable (StdUtil/jm_getInstance)))
        (var _layerManager (FakeLayerManager/jnew_1 (GameInfo/jstatic_NONE)))
        (:jm_setGeographicMapInterface _layerManager @[_baseRaceTrackGeographicMap])
        (:jm_put _hashtable (AllBinaryGameLayerManager/jstatic_ID) _layerManager)
        (:jm_put _hashtable ((DirectionFactory/jm_getInstance) :f_NAME) ((DirectionFactory/jm_getInstance) :f_LEFT))
        (:jm_put _hashtable ((this :f_groupCommonFactory) :f_ID) ((BasicGroupFactory/jm_getInstance) :f_NONE_ARRAY))
        (return jreturn _hashtable))))

(set jproto @{:jm_createWeaponProperties jm_createWeaponProperties :jm_downgrade jm_downgrade :jm_upgrade jm_upgrade :jm_getCostExponential jm_getCostExponential :jm_getWeaponPropertiesCost jm_getWeaponPropertiesCost :jm_getCost jm_getCost :jm_getDowngradeCost jm_getDowngradeCost :jm_getUpgradeCost jm_getUpgradeCost :jm_destroyAndClear jm_destroyAndClear :jm_createFakeRTSLayerHashtable jm_createFakeRTSLayerHashtable})


