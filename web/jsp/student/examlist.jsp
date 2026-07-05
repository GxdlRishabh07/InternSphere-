<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.internsphere.model.*, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Examinations — InternSphere</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bloodmoon.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/exam.css">
    <style>
        .exam-type-badge { display:inline-block; padding:3px 10px; border-radius:16px; font-size:10px; font-weight:600; letter-spacing:0.5px; margin-left:8px; }
        .exam-type-badge.internship { background:rgba(59,130,246,0.12); color:#3b82f6; border:1px solid rgba(59,130,246,0.25); }
        .exam-type-badge.company { background:rgba(251,191,36,0.12); color:#fbbf24; border:1px solid rgba(251,191,36,0.25); }
        .result-tag { display:inline-block; padding:4px 12px; border-radius:16px; font-size:11px; font-weight:600; }
        .result-tag.passed { background:rgba(34,197,94,0.12); color:#22c55e; border:1px solid rgba(34,197,94,0.25); }
        .result-tag.failed { background:rgba(239,68,68,0.1); color:#ef4444; border:1px solid rgba(239,68,68,0.2); }
        .empty-state { text-align:center; padding:60px 20px; color:var(--on-surface-muted); }
        .empty-state .emoji { font-size:48px; margin-bottom:16px; }
        .empty-state h3 { font-size:18px; color:#e0e0e0; margin-bottom:8px; }
        .empty-state p { font-size:13px; max-width:400px; margin:0 auto; line-height:1.6; }
    </style>
</head>
<body>
<div class="app-layout">
    <jsp:include page="/jsp/common/sidebar.jsp"/>
    <div class="main-content">
        <jsp:include page="/jsp/common/header.jsp"/>
        <div class="page-content">
            <div class="page-header"><h1>Examinations</h1><p>Exams assigned to you by the administrator for internship qualification</p></div>

            <% String error = (String) session.getAttribute("error");
               if (error != null) { session.removeAttribute("error"); %>
                <div class="alert alert-error" style="margin-bottom:16px;padding:12px 20px;background:rgba(239,68,68,0.08);border:1px solid rgba(239,68,68,0.25);border-radius:10px;color:#ef4444;font-size:13px">&#9888; <%= error %></div>
            <% } %>

            <% List<ExamAssignment> assignments = (List<ExamAssignment>) request.getAttribute("assignments"); %>

            <% if (assignments != null && !assignments.isEmpty()) { %>
                <% for (ExamAssignment ea : assignments) { %>
                <div class="exam-card">
                    <div class="exam-card-header">
                        <div class="exam-icon">&#128196;</div>
                        <div>
                            <div class="exam-title">
                                <%= ea.getExamName() %>
                                <span class="exam-type-badge <%= "COMPANY".equals(ea.getExamType()) ? "company" : "internship" %>">
                                    <%= "COMPANY".equals(ea.getExamType()) ? "&#128640; PPO CODING" : "&#128218; INTERNSHIP" %>
                                </span>
                            </div>
                            <div class="exam-meta"><%= ea.getCompanyName() %> &bull; <%= ea.getInternshipRole() %></div>
                        </div>
                    </div>
                    <div class="exam-stats">
                        <span>Assigned: <%= ea.getAssignedDate() != null ? ea.getAssignedDate().toString().substring(0,10) : "-" %></span>
                    </div>
                    <% if ("PENDING".equals(ea.getResult())) { %>
                        <a href="${pageContext.request.contextPath}/student/exam?examId=<%= ea.getExamId() %>" class="btn btn-primary btn-sm">START EXAM &rarr;</a>
                    <% } else if ("PASSED".equals(ea.getResult())) { %>
                        <div style="display:flex;align-items:center;gap:12px">
                            <span class="result-tag passed">&#10003; PASSED — <%= String.format("%.0f", ea.getScore()) %>/<%= String.format("%.0f", ea.getExamTotalMarks()) %></span>
                            <a href="${pageContext.request.contextPath}/student/results?examId=<%= ea.getExamId() %>" class="btn btn-ghost btn-sm">View Results</a>
                        </div>
                    <% } else if ("FAILED".equals(ea.getResult())) { %>
                        <div style="display:flex;align-items:center;gap:12px">
                            <span class="result-tag failed">&#10007; FAILED — <%= String.format("%.0f", ea.getScore()) %>/<%= String.format("%.0f", ea.getExamTotalMarks()) %></span>
                            <a href="${pageContext.request.contextPath}/student/results?examId=<%= ea.getExamId() %>" class="btn btn-ghost btn-sm">View Results</a>
                        </div>
                    <% } else if ("DISQUALIFIED".equals(ea.getResult())) { %>
                        <span class="result-tag failed">&#9940; DISQUALIFIED</span>
                    <% } %>
                </div>
                <% } %>
            <% } else { %>
                <!-- Empty State: No exams assigned yet -->
                <div class="empty-state">
                    <div class="emoji">&#128218;</div>
                    <h3>No Exams Assigned Yet</h3>
                    <p>Exams will appear here once an administrator assigns them to you based on your internship applications. Apply for internships to get started.</p>
                    <a href="${pageContext.request.contextPath}/student/internships" class="btn btn-primary btn-sm" style="margin-top:20px">BROWSE INTERNSHIPS &rarr;</a>
                </div>
            <% } %>
        </div>
        <jsp:include page="/jsp/common/footer.jsp"/>
    </div>
</div>
</body>
</html>
