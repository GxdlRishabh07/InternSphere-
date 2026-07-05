package com.internsphere.controller;

import com.internsphere.dao.*;
import com.internsphere.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

/**
 * Handles student account self-deletion.
 * Flow: Confirm → Check no ongoing exam → Audit log → Delete (CASCADE) → Invalidate session → Redirect
 */
public class DeleteAccountServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/landing");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Only students can self-delete
        if (!"STUDENT".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            return;
        }

        try {
            UserDAO userDAO = new UserDAO();

            // Edge case: Block deletion if exam is in progress
            if (userDAO.hasOngoingExam(user.getUserId())) {
                session.setAttribute("error", "Cannot delete account while an exam is in progress. Please complete or submit your exam first.");
                response.sendRedirect(request.getContextPath() + "/student/dashboard");
                return;
            }

            // Audit log BEFORE deletion (user_id becomes NULL via ON DELETE SET NULL)
            AuditLogDAO auditDAO = new AuditLogDAO();
            auditDAO.log(user.getUserId(), "ACCOUNT_SELF_DELETED_" + user.getEmail(),
                request.getRemoteAddr(), request.getHeader("User-Agent"));

            // Clean up session tracking
            SessionTrackingDAO stDAO = new SessionTrackingDAO();
            stDAO.delete(user.getUserId());

            // Delete user — CASCADE handles: students → applications → application_logs,
            // exam_attempts → answers, exam_assignments, session_tracking
            userDAO.delete(user.getUserId());

            // Invalidate session
            session.invalidate();

            // Redirect to login with message
            HttpSession newSession = request.getSession(true);
            newSession.setAttribute("accountDeleted", "Your account has been permanently deleted. All data has been removed.");
            response.sendRedirect(request.getContextPath() + "/landing");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Failed to delete account. Please try again or contact support.");
            response.sendRedirect(request.getContextPath() + "/student/dashboard");
        }
    }
}
