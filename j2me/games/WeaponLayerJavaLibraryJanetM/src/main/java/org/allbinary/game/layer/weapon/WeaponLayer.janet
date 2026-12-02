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
# package org.allbinary.game.layer.weapon

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- DestroyedLayerProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor" "jm_getInstance" args))
(defn- WeaponProperties/jstatic_NULL_WEAPON_PROPERTIES [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/weapon/WeaponProperties" "jstatic_NULL_WEAPON_PROPERTIES" args))
(defn- GameConfigurationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/GameConfigurationUtil" "jm_getInstance" args))
(defn- BasicGroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/identification/BasicGroupFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer :as MultiPlayerGameLayer)
(defn- NoScoreable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/score/NoScoreable" "jm_getInstance" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- CollidableWeaponBehavior/jm_getNullInstance [& args] (JR/call jfile "./CollidableWeaponBehavior" "jm_getNullInstance" args))

# Java class WeaponLayer
(var jproto nil)
(var jnew_8 nil)
(var jm_setCollidableInferface nil)
(var jm_initXYZ nil)
(var jm_init nil)
(var jm_setGroupInterfaces nil)
(var jm_processTick nil)
(var jm_isDestroyed nil)
(var jm_damage nil)
(var jm_givePoints nil)
(var jm_isExhausted nil)
(var jm_getDamage nil)
(var jm_setDestroyed nil)
(var jm_getInitDamage nil)
(var jm_setAnimationInterface nil)
(var jm_getAnimationInterface nil)
(var jm_getInitAnimationInterfaceP nil)
(var jm_setInitAnimationInterfaceP nil)
(var jm_getDestroyedAnimationInterface nil)
(var jm_getOwnerLayerInterface nil)
(var jm_setOwnerLayerInterface nil)
(var jm_paint nil)
(var jm_paintThreed nil)
(var jm_getMovement nil)
(var jm_setMovement nil)
(var jm_getType nil)
(var jm_getStaticType nil)
(var jm_getMultiPlayerType nil)
(var jm_setWeaponPropertiesP nil)
(var jm_getWeaponPropertiesP nil)
(var jm_implmentsTickableInterface nil)
(var jm_set nil)

    
(set jnew_8 (fn jnew_8 [_name _remoteInfo _multiPlayerType _movement _animationInterface _destroyedAnimationInterface _rectangle _viewPosition]
    (var this (JR/constructorTable @{:jclass "WeaponLayer" :jname "org.allbinary.game.layer.weapon.WeaponLayer" :f_animationInterface nil :f_initAnimationInterface nil :f_destroyedAnimationInterface nil :f_sourceLayerInterface nil :f_totalDamage 0 :f_initDamage 0 :f_destroyed false :f_scoreableInterface nil :f_movement nil :f_weaponProperties nil :f_multiPlayerType 0 :f_collidableWeaponBehavior nil} jproto))
        (JR/initReceiver this MultiPlayerGameLayer/jproto MultiPlayerGameLayer/jnew_5 _remoteInfo ((BasicGroupFactory/jm_getInstance) :f_NONE_ARRAY) _name _rectangle _viewPosition)
    (put this :f_animationInterface (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0))
    
    
    (put this :f_sourceLayerInterface (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
    
    
    (put this :f_destroyed true)
    (put this :f_scoreableInterface (NoScoreable/jm_getInstance))
    
    (put this :f_weaponProperties (WeaponProperties/jstatic_NULL_WEAPON_PROPERTIES))
    
    (put this :f_collidableWeaponBehavior (CollidableWeaponBehavior/jm_getNullInstance))
        (set (this :f_initAnimationInterface) _animationInterface)
        (JR/invoke this :jm_setAnimationInterface _animationInterface)
        (set (this :f_destroyedAnimationInterface) _destroyedAnimationInterface)
        (set (this :f_movement) _movement)
        (set (this :f_multiPlayerType) _multiPlayerType)
    this))
    
(set jm_setCollidableInferface (fn jm_setCollidableInferface [this _collidableInferface]
        (JR/invokeFrom MultiPlayerGameLayer/jproto this :jm_setCollidableInferface _collidableInferface)
        (set (this :f_collidableWeaponBehavior) (JR/invoke this :jm_getCollidableInferface))))
    
(set jm_initXYZ (fn jm_initXYZ [this _x _y _z]
        (set (this :f_x) _x)
        (set (this :f_y) _y)
        (set (this :f_z) _z)))
    
(set jm_init (fn jm_init [this _sourceLayerInterface _angle _otherAngle _weaponProperties _scoreable]
        (JR/invoke this :jm_setWeaponPropertiesP _weaponProperties)
        (JR/invoke this :jm_setReadyForExplosion false)
        (JR/invoke this :jm_setAnimationInterface (JR/invoke this :jm_getInitAnimationInterfaceP))
        (JR/invoke this :jm_setOwnerLayerInterface _sourceLayerInterface)
        (JR/invoke (this :f_collidableWeaponBehavior) :jm_init _sourceLayerInterface)
        (JR/invoke this :jm_setGroupInterfaces)
        (if (not (nil? _scoreable))
            (do
            (set (this :f_scoreableInterface) _scoreable)))
        (set (this :f_totalDamage) 0)
        (set (this :f_initDamage) (JR/invoke _weaponProperties :jm_getDamage))
        (JR/invoke this :jm_setDestroyed false)
        (JR/invoke (this :f_movement) :jm_init (JR/invoke _weaponProperties :jm_getSpeed) _angle _otherAngle)))
    
(set jm_setGroupInterfaces (fn jm_setGroupInterfaces [this]
        (var _basicGroupFactory (BasicGroupFactory/jm_getInstance))
        (if (= ((JR/invoke (this :f_sourceLayerInterface) :jm_getGroupInterface) 0) (_basicGroupFactory :f_ENEMY))
            (do
            (JR/invoke this :jm_setGroupInterface (_basicGroupFactory :f_ENEMY_ARRAY)))
            (do
            (JR/invoke this :jm_setGroupInterface (JR/invoke (this :f_sourceLayerInterface) :jm_getGroupInterface))))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (if (and (JR/invoke this :jm_isExhausted) (not (JR/invoke this :jm_isDestroyed)))
            (do
            (if (JR/invoke this :jm_isReadyForExplosion)
                (do
                (var _indexedAnimationInterface (JR/invoke this :jm_getAnimationInterface))
                (var _currentFrame (JR/invoke _indexedAnimationInterface :jm_getFrame))
                (if (< _currentFrame (JR/i32 (- (JR/invoke _indexedAnimationInterface :jm_getAnimationSize) 1)))
                    (do
                    (JR/invoke _indexedAnimationInterface :jm_nextFrame))
                    (do
                    (JR/invoke this :jm_setDestroyed true))))
                (do
                (var _collidableWeaponBehavior (JR/invoke this :jm_getCollidableInferface))
                (if (JR/invoke _collidableWeaponBehavior :jm_isCollided)
                    (do
                    (JR/invoke this :jm_setAnimationInterface (this :f_destroyedAnimationInterface))
                    (JR/invoke (JR/invoke this :jm_getMovement) :jm_stop)
                    (JR/invoke this :jm_setReadyForExplosion true))
                    (do
                    (JR/invoke this :jm_setDestroyed true)))))))
        (JR/invoke (this :f_movement) :jm_process this)
        (set (this :f_totalDamage) (JR/i32 (+ (this :f_totalDamage) (JR/invoke (this :f_weaponProperties) :jm_getDissipation))))))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
        (this :f_destroyed)))
    
(set jm_damage (fn jm_damage [this _damage _damageType]
        (set (this :f_totalDamage) (JR/i32 (+ (this :f_totalDamage) (JR/i32 (* _damage _damage)))))))
    
(set jm_givePoints (fn jm_givePoints [this _total]
        (JR/invoke (this :f_scoreableInterface) :jm_addPoints (JR/i32 (* (JR/invoke (GameConfigurationUtil/jm_getInstance) :jm_getCompetitionValue) _total)))))
    
(set jm_isExhausted (fn jm_isExhausted [this]
        (if (or (> (this :f_totalDamage) (JR/invoke this :jm_getInitDamage)) (< (this :f_totalDamage) 0))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_getDamage (fn jm_getDamage [this _damageType]
        (if (not (JR/invoke this :jm_isExhausted))
            (do
            (var _total (JR/i32 (- (JR/invoke this :jm_getInitDamage) (this :f_totalDamage))))
            (JR/invoke this :jm_givePoints _total)
            (break _total)))
        (break 0)))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        (set (this :f_destroyed) _destroyed)
        (if (JR/invoke this :jm_isDestroyed)
            (do
            (set (this :f_scoreableInterface) (NoScoreable/jm_getInstance))
            (JR/invoke (DestroyedLayerProcessor/jm_getInstance) :jm_add this)))))
    
(set jm_getInitDamage (fn jm_getInitDamage [this]
        (this :f_initDamage)))
    
(set jm_setAnimationInterface (fn jm_setAnimationInterface [this _animationInterface]
        (set (this :f_animationInterface) _animationInterface)))
    
(set jm_getAnimationInterface (fn jm_getAnimationInterface [this]
        (this :f_animationInterface)))
    
(set jm_getInitAnimationInterfaceP (fn jm_getInitAnimationInterfaceP [this]
        (this :f_initAnimationInterface)))
    
(set jm_setInitAnimationInterfaceP (fn jm_setInitAnimationInterfaceP [this _initAnimationInterface]
        (set (this :f_initAnimationInterface) _initAnimationInterface)))
    
(set jm_getDestroyedAnimationInterface (fn jm_getDestroyedAnimationInterface [this]
        (this :f_destroyedAnimationInterface)))
    
(set jm_getOwnerLayerInterface (fn jm_getOwnerLayerInterface [this]
        (this :f_sourceLayerInterface)))
    
(set jm_setOwnerLayerInterface (fn jm_setOwnerLayerInterface [this _sourceLayerInterface]
        (set (this :f_sourceLayerInterface) _sourceLayerInterface)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (var _viewPosition (JR/invoke this :jm_getViewPosition))
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics (JR/i32 (- (JR/invoke _viewPosition :jm_getX) (JR/invoke this :jm_getHalfWidth))) (JR/i32 (- (JR/invoke _viewPosition :jm_getY) (JR/invoke this :jm_getHalfHeight))))))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
        (var _viewPosition (JR/invoke this :jm_getViewPosition))
        (JR/invoke (this :f_animationInterface) :jm_paintThreedXYZ _graphics (JR/i32 (- (JR/invoke _viewPosition :jm_getX) (JR/invoke this :jm_getHalfWidth))) (JR/i32 (- (JR/invoke _viewPosition :jm_getY) (JR/invoke this :jm_getHalfHeight))) (JR/i32 (- (JR/invoke _viewPosition :jm_getZ) (JR/invoke this :jm_getHalfDepth))))))
    
(set jm_getMovement (fn jm_getMovement [this]
        (this :f_movement)))
    
(set jm_setMovement (fn jm_setMovement [this _movement]
        (set (this :f_movement) _movement)))
    
(set jm_getType (fn jm_getType [this]
        (jm_getStaticType)))
    
(set jm_getStaticType (fn jm_getStaticType []
        0))
    
(set jm_getMultiPlayerType (fn jm_getMultiPlayerType [this]
        (this :f_multiPlayerType)))
    
(set jm_setWeaponPropertiesP (fn jm_setWeaponPropertiesP [this _weaponProperties]
        (set (this :f_weaponProperties) _weaponProperties)))
    
(set jm_getWeaponPropertiesP (fn jm_getWeaponPropertiesP [this]
        (this :f_weaponProperties)))
    
(set jm_implmentsTickableInterface (fn jm_implmentsTickableInterface [this]
        true))
    
(set jm_set (fn jm_set [this _gl]
        (JR/invoke (this :f_initAnimationInterface) :jm_set _gl)))

(set jproto (table/setproto @{:java-type "WeaponLayer" :java-interfaces ["TickableInterface" ] :jm_setCollidableInferface jm_setCollidableInferface :types_jm_setCollidableInferface_1 ["Any" "CollidableBaseBehavior" ]  :jm_setCollidableInferface_1 jm_setCollidableInferface :jm_initXYZ jm_initXYZ :jm_initXYZ_3 jm_initXYZ :jm_init jm_init :types_jm_init_5 ["Any" "AllBinaryLayer" "INT" "INT" "WeaponProperties" "ScoreableInterface" ]  :jm_init_5 jm_init :jm_setGroupInterfaces jm_setGroupInterfaces :jm_setGroupInterfaces_0 jm_setGroupInterfaces :jm_processTick jm_processTick :types_jm_processTick_1 ["Any" "AllBinaryLayerManager" ]  :jm_processTick_1 jm_processTick :jm_isDestroyed jm_isDestroyed :jm_isDestroyed_0 jm_isDestroyed :jm_damage jm_damage :jm_damage_2 jm_damage :jm_givePoints jm_givePoints :jm_givePoints_1 jm_givePoints :jm_isExhausted jm_isExhausted :jm_isExhausted_0 jm_isExhausted :jm_getDamage jm_getDamage :jm_getDamage_1 jm_getDamage :jm_setDestroyed jm_setDestroyed :jm_setDestroyed_1 jm_setDestroyed :jm_getInitDamage jm_getInitDamage :jm_getInitDamage_0 jm_getInitDamage :jm_setAnimationInterface jm_setAnimationInterface :types_jm_setAnimationInterface_1 ["Any" "Animation" ]  :jm_setAnimationInterface_1 jm_setAnimationInterface :jm_getAnimationInterface jm_getAnimationInterface :jm_getAnimationInterface_0 jm_getAnimationInterface :jm_getInitAnimationInterfaceP jm_getInitAnimationInterfaceP :jm_getInitAnimationInterfaceP_0 jm_getInitAnimationInterfaceP :jm_setInitAnimationInterfaceP jm_setInitAnimationInterfaceP :types_jm_setInitAnimationInterfaceP_1 ["Any" "Animation" ]  :jm_setInitAnimationInterfaceP_1 jm_setInitAnimationInterfaceP :jm_getDestroyedAnimationInterface jm_getDestroyedAnimationInterface :jm_getDestroyedAnimationInterface_0 jm_getDestroyedAnimationInterface :jm_getOwnerLayerInterface jm_getOwnerLayerInterface :jm_getOwnerLayerInterface_0 jm_getOwnerLayerInterface :jm_setOwnerLayerInterface jm_setOwnerLayerInterface :types_jm_setOwnerLayerInterface_1 ["Any" "AllBinaryLayer" ]  :jm_setOwnerLayerInterface_1 jm_setOwnerLayerInterface :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed :jm_getMovement jm_getMovement :jm_getMovement_0 jm_getMovement :jm_setMovement jm_setMovement :types_jm_setMovement_1 ["Any" "Movement" ]  :jm_setMovement_1 jm_setMovement :jm_getType jm_getType :jm_getType_0 jm_getType :jm_getMultiPlayerType jm_getMultiPlayerType :jm_getMultiPlayerType_0 jm_getMultiPlayerType :jm_setWeaponPropertiesP jm_setWeaponPropertiesP :types_jm_setWeaponPropertiesP_1 ["Any" "WeaponProperties" ]  :jm_setWeaponPropertiesP_1 jm_setWeaponPropertiesP :jm_getWeaponPropertiesP jm_getWeaponPropertiesP :jm_getWeaponPropertiesP_0 jm_getWeaponPropertiesP :jm_implmentsTickableInterface jm_implmentsTickableInterface :jm_implmentsTickableInterface_0 jm_implmentsTickableInterface :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set} MultiPlayerGameLayer/jproto))


