# Generated Code Do Not Modify
# package java.lang.annotation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/lang/Class :as Class)

# Java class Annotation
(var jproto nil)
(var jnew_0 nil)
(var jm_annotationType nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Annotation" :jname "java.lang.annotation.Annotation"} jproto))
    this))

    
(set jm_annotationType (fn jm_annotationType [this]
    (error (JR/newException "AbstractMethodError" "annotationType"))))

(set jproto @{:java-type "Annotation" :java-interfaces [] :jm_annotationType jm_annotationType :jm_annotationType_0 jm_annotationType})


