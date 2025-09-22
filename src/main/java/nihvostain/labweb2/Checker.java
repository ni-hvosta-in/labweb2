package nihvostain.labweb2;

import java.util.HashMap;

public class Checker {

    private HashMap<String, String> data;
    private float x;
    private float y;
    private float r;
    public Checker(HashMap<String,String> data) {
        this.data = data;
    }
    public boolean isValid() {
        try {
            x = Float.parseFloat(data.get("x"));
            y = Float.parseFloat(data.get("y"));
            r = Float.parseFloat(data.get("r"));
            return (-2 <= x && x <= 2) && (-5 <= y && y <= 5) && (1 <= r && r <= 5);
        } catch (NumberFormatException e) {
            return false;
        }
    }

    public boolean inZone() {
        return (x >= -r/2f && y <= r && x <= 0 && y >= 0) ||
                (x <= r && y >= x/2f - r/2f && x >= 0 && y <= 0) ||
                (x * x + y * y <= r*r && x <= 0 && y <= 0);
    }

    public static HashMap<String, String> parse(String rowData) throws ArrayIndexOutOfBoundsException {
        HashMap<String, String> data = new HashMap<>();
        String [] params = rowData.split("&");
        for (String param : params) {
            String[] pair = param.split("=");
            if (pair.length == 2) {
                data.put(pair[0], pair[1]);
            } else {
                data.put(pair[0], "");
            }
        }
        return data;
    }

    public float getX() {
        return x;
    }
    public float getY() {
        return y;
    }
    public float getR() {
        return r;
    }
}
