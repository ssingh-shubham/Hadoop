/*
 * Slip 8 - Hive UDF Example
 * Custom UDF to convert movie titles to uppercase
 * 
 * Compile: javac -cp $HIVE_HOME/lib/hive-exec-*.jar UpperCaseUDF.java
 * Create JAR: jar cf uppercase-udf.jar UpperCaseUDF.class
 * In Hive: ADD JAR /path/to/uppercase-udf.jar;
 *          CREATE TEMPORARY FUNCTION uppercase AS 'UpperCaseUDF';
 */

import org.apache.hadoop.hive.ql.exec.UDF;
import org.apache.hadoop.io.Text;

public class UpperCaseUDF extends UDF {
    public Text evaluate(Text input) {
        if (input == null) return null;
        return new Text(input.toString().toUpperCase());
    }
}

