
package com.profilemanagement.controller;

import com.profilemanagement.model.ProfileBean;
import com.profilemanagement.model.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    // SAVE NEW PROFILE OR DELETE PROFILE
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        // DELETE PROFILE
        if ("delete".equals(action)) {

            String studentID = request.getParameter("studentID");

            String sql = "DELETE FROM Profile WHERE studentID = ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, studentID);
                ps.executeUpdate();

                response.sendRedirect("ProfileServlet?deleted=true");

            } catch (Exception e) {
                throw new ServletException(
                        "Unable to delete profile: " + e.getMessage(), e);
            }

            return;
        }

        // SAVE NEW PROFILE
        String studentID = request.getParameter("studentID");
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        ProfileBean profile = new ProfileBean(
                studentID, name, programme,
                email, hobbies, introduction
        );

        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            ps.executeUpdate();

            request.setAttribute("profile", profile);

            request.getRequestDispatcher("profile.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to save profile: " + e.getMessage(), e);
        }
    }

    // DISPLAY ALL PROFILES OR SEARCH BY STUDENT ID
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<ProfileBean> profiles = new ArrayList<>();

        String searchID = request.getParameter("searchStudentID");

        String sql;

        if (searchID != null && !searchID.trim().isEmpty()) {
            sql = "SELECT * FROM Profile WHERE studentID = ?";
        } else {
            sql = "SELECT * FROM Profile";
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (searchID != null && !searchID.trim().isEmpty()) {
                ps.setString(1, searchID.trim());
            }

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    ProfileBean profile = new ProfileBean();

                    profile.setStudentID(rs.getString("studentID"));
                    profile.setName(rs.getString("name"));
                    profile.setProgramme(rs.getString("programme"));
                    profile.setEmail(rs.getString("email"));
                    profile.setHobbies(rs.getString("hobbies"));
                    profile.setIntroduction(rs.getString("introduction"));

                    profiles.add(profile);
                }
            }

            request.setAttribute("profiles", profiles);
            request.setAttribute("searchStudentID", searchID);
            request.setAttribute("deleted",
                    request.getParameter("deleted"));

            request.getRequestDispatcher("viewProfiles.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to retrieve profiles: " + e.getMessage(), e);
        }
    }
}
