# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary

(import ../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../java/lang/System :as System)

# Java class DisposalUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_disposeImage nil)
(var jm_disposeResource nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DisposalUtil" :jname "org.allbinary.DisposalUtil" :f_commonStrings nil} jproto))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_disposeImage (fn jm_disposeImage [this _image]
        (if (nil? _image)
            (do
            (break)))
        (if (JR/invoke _image :jm_isMutable)
            (do
            (var _mutableImage _image)
            (JR/invoke this :jm_disposeResource (JR/invoke _mutableImage :jm_getImage)))
            (do
            nil))))
    
(set jm_disposeResource (fn jm_disposeResource [this _resource]
        (if (not (JR/invoke _resource :jm_isDisposed))
            (do
            (print ((this :f_commonStrings) :f_CLOSE))
            (JR/invoke _resource :jm_dispose)))))

(set jproto @{:java-type "DisposalUtil" :java-interfaces [] :jm_disposeImage jm_disposeImage :types_jm_disposeImage_1 ["Any" "Image" ]  :jm_disposeImage_1 jm_disposeImage :jm_disposeResource jm_disposeResource :types_jm_disposeResource_1 ["Any" "Resource" ]  :jm_disposeResource_1 jm_disposeResource})


