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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/graphics/paint/InitUpdatePaintable :as InitUpdatePaintable)
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class OverlayPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_update nil)
(var jm_paint nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OverlayPaintable" :jname "org.allbinary.game.displayable.canvas.OverlayPaintable" :f_logUtil nil} jproto))
    (JR/initReceiver this InitUpdatePaintable/jproto InitUpdatePaintable/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_update (fn jm_update [this]
        (try
            (do
            nil)
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_UPDATE) _e))))))
    
(set jm_paint (fn jm_paint [this _graphics]
    nil))

(set jproto (table/setproto @{:java-type "OverlayPaintable" :java-interfaces [] :jm_update jm_update :jm_update_0 jm_update :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} InitUpdatePaintable/jproto))


