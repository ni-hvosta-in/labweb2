package nihvostain.labweb2.utility;

public class FormatHelper {
    public static String formatDouble(double d) {
        if (d == (int)d ){
            return String.valueOf((int)d);
        }
        return String.valueOf(d);
    }
}
