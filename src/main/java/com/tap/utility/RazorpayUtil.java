package com.tap.utility;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Base64;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class RazorpayUtil {

    private static final String KEY_ID = "rzp_test_SOEWU7IYf2xktM";
    private static final String KEY_SECRET = "b9TDpNQjRVXaNOLrndbsTaGx";

    public static String getPaymentMethod(String paymentId) {
        try {
            URL url = new URL("https://api.razorpay.com/v1/payments/" + paymentId);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            String auth = KEY_ID + ":" + KEY_SECRET;
            String encodedAuth = Base64.getEncoder().encodeToString(auth.getBytes());
            conn.setRequestProperty("Authorization", "Basic " + encodedAuth);

            if (conn.getResponseCode() == 200) {
                BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                StringBuilder json = new StringBuilder();
                String line;
                while ((line = in.readLine()) != null) {
                    json.append(line);
                }
                in.close();

                // Extract "method":"upi" / "card" / "netbanking" / "wallet"
                Matcher m = Pattern.compile("\"method\"\\s*:\\s*\"([^\"]+)\"").matcher(json.toString());
                if (m.find()) {
                    return m.group(1).toLowerCase();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "razorpay"; // fallback
    }
}