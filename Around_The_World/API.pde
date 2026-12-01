String requestCity(String name, String country) throws Exception {
  String address = "https://api.api-ninjas.com/v1/country?name=" +
    URLEncoder.encode(name, "UTF-8");
  HttpURLConnection connection =
    (HttpURLConnection) new URL(address).openConnection();
  try {
    connection.setRequestMethod("GET");
    connection.setRequestProperty("X-Api-Key", API_KEY);
    connection.setConnectTimeout(5000);
    connection.setReadTimeout(5000);
    int status = connection.getResponseCode();
    if (status != 200) {
      throw new Exception("HTTP " + status);
    }
    StringBuilder response = new StringBuilder();
    try (BufferedReader reader = new BufferedReader(
      new InputStreamReader(connection.getInputStream(), "UTF-8"))) {
      String line;
      while ((line = reader.readLine()) != null) {
        response.append(line);
      }
    }
    return response.toString();
  }
  finally {
    connection.disconnect();
  }
}
