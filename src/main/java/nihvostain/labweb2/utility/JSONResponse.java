package nihvostain.labweb2.utility;

public enum JSONResponse {
    GOOD ("""
               {
                "answer": %b,
                "currentTime": "%s",
                "workTimeMicros": %d
               }
               """),
    BAD ( """
               {
                "rawData": "%s"
               }
               """);

    private final String response;

    JSONResponse(String response) {
        this.response = response;
    }

    public String getResponse() {
        return response;
    }


}
