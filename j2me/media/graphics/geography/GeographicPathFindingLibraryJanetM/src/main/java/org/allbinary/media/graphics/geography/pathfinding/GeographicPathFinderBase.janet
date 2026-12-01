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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class GeographicPathFinderBase
(var jproto nil)
(var jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE :jnone)
(var jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE nil)
(var jsetstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE nil)
(var jnew_0 nil)
(var jm_searchTotalPath nil)
(var jm_searchTotalPathN nil)

(set jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE (fn jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE []
  (when (= jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE :jnone) (set jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE (jnew_0)))
  jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE))
(set jsetstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE (fn jsetstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE [value] (set jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicPathFinderBase" :f_commonStrings nil} jproto))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    this))

    
(set jm_searchTotalPath (fn jm_searchTotalPath [this _startPathFindingNodeList _endPathFindingNodeList _totalPaths]
        (error (JR/newException "RuntimeException"))))
    
(set jm_searchTotalPathN (fn jm_searchTotalPathN [this _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_searchTotalPath jm_searchTotalPath :jm_searchTotalPathN jm_searchTotalPathN})


