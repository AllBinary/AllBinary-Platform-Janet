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
# package org.allbinary.game.media.graphics.geography.map.racetrack

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorFactoryBase :as PathFinderGraphVisitorFactoryBase)
(defn- BasePathFinderGraphVisitor/jnew_4 [& args] (JR/call jfile "./BasePathFinderGraphVisitor" "jnew_4" args))

# Java class SimplePathFinderGraphVisitorFactory
(var jproto nil)
(var jnew_3 nil)
(var jm_getInstance nil)

    
(set jnew_3 (fn jnew_3 [_edgeMinimum _minPathWeight _maxPathWeight]
    (var this (table/setproto @{:jclass "SimplePathFinderGraphVisitorFactory" :f_edgeMinimum 0 :f_minPathWeight 0 :f_maxPathWeight 0} jproto))
    
    
    
    (JR/superInit this (PathFinderGraphVisitorFactoryBase/jnew_0))
        (set (this :f_edgeMinimum) _edgeMinimum)
        (set (this :f_minPathWeight) _minPathWeight)
        (set (this :f_maxPathWeight) _maxPathWeight)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _geographicMapInterface]
    (label jreturn
        (return jreturn (BasePathFinderGraphVisitor/jnew_4 _geographicMapInterface (this :f_edgeMinimum) (this :f_minPathWeight) (this :f_maxPathWeight))))))

(set jproto (table/setproto @{:jm_getInstance jm_getInstance} PathFinderGraphVisitorFactoryBase/jproto))


