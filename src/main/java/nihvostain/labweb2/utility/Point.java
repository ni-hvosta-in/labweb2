package nihvostain.labweb2.utility;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

public class Point {

    private final float x;
    private final float y;
    private final float r;
    private final boolean isHit;
    private final long elapsedTime;
    private final String now = ZonedDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
    public Point(float x, float y, float r, boolean isHit, long elapsedTime) {
        this.x = x;
        this.y = y;
        this.r = r;
        this.isHit = isHit;
        this.elapsedTime = elapsedTime;
    }

    @Override
    public String toString() {
        ObjectMapper objectMapper = new ObjectMapper();
        try {
            return objectMapper.writeValueAsString(this);
        } catch (JsonProcessingException e) {
            return "{}";
        }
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
    public boolean isHit() {
        return isHit;
    }
    public long getElapsedTime() {
        return elapsedTime;
    }
    public String getNow() {
        return now;
    }

}
