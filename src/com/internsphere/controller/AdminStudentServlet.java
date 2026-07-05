package com.internsphere.controller;

import com.internsphere.dao.*;
import com.internsphere.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Admin student management: List all students, restrict/activate accounts, hard delete.
 * Why restrict (soft delete) vs hard delete:
 * - Restrict preserves audit trails and data integrity for compliance
 * - Hard delete is irreversible — used only for GDPR/data removal requests
 * - In production, restrict is the primary action; delete is the nuclear option
 */
public class AdminStudentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            UserDAO userDAO = new UserDAO();
            List<User> students = userDAO.findAllStudents();
            request.setAttribute("students", students);
            request.getRequestDispatcher("/jsp/admin/students.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        int userId = Integer.parseInt(request.getParameter("userId"));

        try {
            User admin = (User) request.getSession().getAttribute("user");
            UserDAO userDAO = new UserDAO();
            AuditLogDAO auditDAO = new AuditLogDAO();

            // Prevent admin from deleting/restricting themselves
            if (userId == admin.getUserId()) {
                request.getSession().setAttribute("error", "You cannot modify your own account from this panel.");
                response.sendRedirect(request.getContextPath() + "/admin/students");
                return;
            }

            switch (action) {
                case "restrict":
                    userDAO.updateStatus(userId, "RESTRICTED");
                    auditDAO.log(admin.getUserId(), "ADMIN_RESTRICTED_USER_" + userId,
                        request.getRemoteAddr(), request.getHeader("User-Agent"));
                    // Force logout restricted user by clearing their session tracking
                    new SessionTrackingDAO().delete(userId);
                    userDAO.updateLoginStatus(userId, false);
                    request.getSession().setAttribute("success", "Student account restricted successfully.");
                    break;

                case "activate":
                    userDAO.updateStatus(userId, "ACTIVE");
                    auditDAO.log(admin.getUserId(), "ADMIN_ACTIVATED_USER_" + userId,
                        request.getRemoteAddr(), request.getHeader("User-Agent"));
                    request.getSession().setAttribute("success", "Student account activated successfully.");
                    break;

                case "delete":
                    // Check for ongoing exams before deletion
                    if (userDAO.hasOngoingExam(userId)) {
                        request.getSession().setAttribute("error", "Cannot delete student with an ongoing exam. Restrict the account instead.");
                        response.sendRedirect(request.getContextPath() + "/admin/students");
                        return;
                    }
                    User targetUser = userDAO.findById(userId);
                    String targetEmail = targetUser != null ? targetUser.getEmail() : "unknown";
                    // Audit BEFORE deletion
                    auditDAO.log(admin.getUserId(), "ADMIN_DELETED_USER_" + userId + "_" + targetEmail,
                        request.getRemoteAddr(), request.getHeader("User-Agent"));
                    new SessionTrackingDAO().delete(userId);
                    userDAO.delete(userId);
                    request.getSession().setAttribute("success", "Student account permanently deleted.");
                    break;

                default:
                    request.getSession().setAttribute("error", "Unknown action.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Operation failed: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin/students");
    }
}
