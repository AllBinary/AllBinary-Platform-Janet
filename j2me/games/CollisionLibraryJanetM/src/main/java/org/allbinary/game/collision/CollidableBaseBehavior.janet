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
# package org.allbinary.game.collision

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LayerCollisionUtil/jm_getInstance [& args] (JR/call jfile "./LayerCollisionUtil" "jm_getInstance" args))
(defn- CollisionTypeFactory/jm_getInstance [& args] (JR/call jfile "./CollisionTypeFactory" "jm_getInstance" args))

# Java class CollidableBaseBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_update nil)
(var jm_getName nil)
(var jm_setCollidable nil)
(var jm_isCollidable nil)
(var jm_collide nil)
(var jm_isCollision nil)
(var jm_isCollisionInterface nil)
(var jm_collideInterface nil)
(var jm_paint nil)
(var jm_getCollisionTypeWith nil)

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (JR/constructorTable @{:jclass "CollidableBaseBehavior" :jname "org.allbinary.game.collision.CollidableBaseBehavior" :f_logUtil nil :f_commonStrings nil :f_layerCollisionUtil nil :f_collidable false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_layerCollisionUtil (LayerCollisionUtil/jm_getInstance))
    (put this :f_collidable true)
        (set (this :f_collidable) _collidable)
    this))
    
(set jm_update (fn jm_update [this]
    nil))
    
(set jm_getName (fn jm_getName [this]
        (JR/invoke (JR/classOf this) :jm_getName)))
    
(set jm_setCollidable (fn jm_setCollidable [this _collidable]
        (set (this :f_collidable) _collidable)))
    
(set jm_isCollidable (fn jm_isCollidable [this _ownerLayer]
        (this :f_collidable)))
    
(set jm_collide (fn jm_collide [this _ownerLayer _allbinaryCollidableLayer]
        (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_NOT_IMPLEMENTED)) :jm_append ((CommonLabels/jm_getInstance) :f_COLON_SEP)) :jm_append (JR/invoke (JR/classOf this) :jm_getName)) :jm_toString)))))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collisionLayer]
        (JR/invoke (this :f_layerCollisionUtil) :jm_isCollision _ownerLayer _collisionLayer)))
    
(set jm_isCollisionInterface (fn jm_isCollisionInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (JR/invoke (this :f_layerCollisionUtil) :jm_isCollision _ownerLayer _collidableInterfaceCompositeInterface)))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_paint (fn jm_paint [this _ownerLayer _graphics]
    nil))
    
(set jm_getCollisionTypeWith (fn jm_getCollisionTypeWith [this _layerInterface]
        ((CollisionTypeFactory/jm_getInstance) :f_NONE)))

(set jproto @{:java-type "CollidableBaseBehavior" :java-interfaces ["CollidableInterface" ] :jm_update jm_update :jm_update_0 jm_update :jm_getName jm_getName :jm_getName_0 jm_getName :jm_setCollidable jm_setCollidable :jm_setCollidable_1 jm_setCollidable :jm_isCollidable jm_isCollidable :types_jm_isCollidable_1 ["Any" "CollidableCompositeLayer" ]  :jm_isCollidable_1 jm_isCollidable :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision_2 jm_isCollision :jm_isCollisionInterface jm_isCollisionInterface :types_jm_isCollisionInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_isCollisionInterface_2 jm_isCollisionInterface :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface :jm_paint jm_paint :types_jm_paint_2 ["Any" "CollidableCompositeLayer" "Graphics" ]  :jm_paint_2 jm_paint :jm_getCollisionTypeWith jm_getCollisionTypeWith :types_jm_getCollisionTypeWith_1 ["Any" "AllBinaryLayer" ]  :jm_getCollisionTypeWith_1 jm_getCollisionTypeWith})


