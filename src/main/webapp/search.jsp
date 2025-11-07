<%@ page import="java.io.*, java.net.*, org.json.*, java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Results</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <h1>Search Results</h1>
    <div id="loading">Fetching jobs... please wait</div>
    <%
        String keyword = request.getParameter("keyword");
        if (keyword == null || keyword.trim().equals("")) {
            out.println("<p>Please enter a job title or keyword.</p>");
        } else {
            try {
                keyword = URLEncoder.encode(keyword, "UTF-8");
                String apiUrl = "https://jobs.indianapi.in/jobs?title=" + keyword + "&limit=10";

                URL url = new URL(apiUrl);
                HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("GET");
                conn.setRequestProperty("X-Api-Key", "sk-live-sGHfrMcBbN6wPODPGhKrLhITMufRcTpnDQYhhc86"); 

                int responseCode = conn.getResponseCode();
                if (responseCode != 200) {
                    out.println("<p>Error fetching results (HTTP " + responseCode + "). Please try again.</p>");
                } else {
                    BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                    String inputLine;
                    StringBuilder apiResponse = new StringBuilder();

                    while ((inputLine = in.readLine()) != null) {
                        apiResponse.append(inputLine);
                    }
                    in.close();

                    JSONArray jobs = new JSONArray(apiResponse.toString());

                    if (jobs.length() == 0) {
                        out.println("<p>No jobs or internships found for '<b>" + request.getParameter("keyword") + "</b>'.</p>");
                    } else {
                        out.println("<div class='results'>");
                        for (int i = 0; i < jobs.length(); i++) {
                            JSONObject job = jobs.getJSONObject(i);
                            String title = job.optString("title", "N/A");
                            String company = job.optString("company", "N/A");
                            String location = job.optString("location", "India");
                            String type = job.optString("job_type", "N/A");
                            String link = job.optString("apply_link", "#");

                            out.println("<div class='job-card'>");
                            out.println("<h3>" + title + "</h3>");
                            out.println("<p><strong>Company:</strong> " + company + "</p>");
                            out.println("<p><strong>Type:</strong> " + type + "</p>");
                            out.println("<p><strong>Location:</strong> " + location + "</p>");
                            out.println("<a href='" + link + "' target='_blank'>Apply Now</a>");
                            out.println("</div>");
                        }
                        out.println("</div>");
                    }
                }
            } catch (Exception e) {
                out.println("<p>Error fetching results. Please try again later.</p>");
                e.printStackTrace();
            }
        }
    %>

    <div style="margin-top:20px;">
        <a href="index.jsp" class="back-btn">← Back to Search</a>
    </div>
</div>

<script>
document.getElementById("loading").style.display = "none";
</script>
</body>
</html>
