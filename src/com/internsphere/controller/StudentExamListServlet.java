package com.internsphere.controller;

import com.internsphere.dao.*;
import com.internsphere.model.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class StudentExamListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            User user = (User) request.getSession().getAttribute("user");
            ExamAssignmentDAO assignDAO = new ExamAssignmentDAO();

            // SECURITY: Only show exams that admin has explicitly assigned to this student
            // DO NOT use examDAO.findAll() — that exposes unassigned exams
            List<ExamAssignment> assignments = assignDAO.findByUser(user.getUserId());
            request.setAttribute("assignments", assignments);

            request.getRequestDispatcher("/jsp/student/examlist.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/student/dashboard");
        }
    }
}

