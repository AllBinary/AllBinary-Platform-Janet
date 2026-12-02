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
# package org.allbinary.game.ag.layer.pickup.points

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../org/allbinary/layer/AllBinaryLayerCircularPool :as AllBinaryLayerCircularPool)

# Java class PointsLayerCircularStaticPool
(var jproto nil)
(var jnew_2 nil)
(var jm_visit nil)

    
(set jnew_2 (fn jnew_2 [_allbinaryLayerFactoryInterface _total]
    (var this (JR/constructorTable @{:jclass "PointsLayerCircularStaticPool" :jname "org.allbinary.game.ag.layer.pickup.points.PointsLayerCircularStaticPool"} jproto))
    (JR/initReceiver this AllBinaryLayerCircularPool/jproto AllBinaryLayerCircularPool/jnew_0)
        (JR/invokeFrom AllBinaryLayerCircularPool/jproto this :jm_initAllBinaryLayerCircularPool _allbinaryLayerFactoryInterface _total)
    this))
    
(set jm_visit (fn jm_visit [this _sourceLayerInterface]
        (var _pointsLayer (JR/invoke this :jm_getNextInstance))
        (var _scoreableInterface _sourceLayerInterface)
        (JR/invoke _pointsLayer :jm_visit _scoreableInterface)))

(set jproto (table/setproto @{:java-type "PointsLayerCircularStaticPool" :java-interfaces [] :jm_visit jm_visit :types_jm_visit_1 ["Any" "AllBinaryLayer" ]  :jm_visit_1 jm_visit} AllBinaryLayerCircularPool/jproto))


