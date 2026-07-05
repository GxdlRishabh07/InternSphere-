<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.internsphere.model.*, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management — InternSphere</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bloodmoon.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <style>
        .status-active { background:rgba(34,197,94,0.12); color:#22c55e; border:1px solid rgba(34,197,94,0.25); padding:3px 10px; border-radius:16px; font-size:10px; font-weight:600; }
        .status-restricted { background:rgba(239,68,68,0.12); color:#ef4444; border:1px solid rgba(239,68,68,0.25); padding:3px 10px; border-radius:16px; font-size:10px; font-weight:600; }
        .btn-restrict { background:rgba(251,191,36,0.12); color:#fbbf24; border:1px solid rgba(251,191,36,0.25); font-size:11px; padding:5px 12px; border-radius:8px; cursor:pointer; font-weight:600; }
        .btn-restrict:hover { background:rgba(251,191,36,0.25); }
        .btn-activate { background:rgba(34,197,94,0.12); color:#22c55e; border:1px solid rgba(34,197,94,0.25); font-size:11px; padding:5px 12px; border-radius:8px; cursor:pointer; font-weight:600; }
        .btn-activate:hover { background:rgba(34,197,94,0.25); }
        .btn-delete-sm { background:rgba(239,68,68,0.08); color:#ef4444; border:1px solid rgba(239,68,68,0.2); font-size:11px; padding:5px 12px; border-radius:8px; cursor:pointer; font-weight:600; }
        .btn-delete-sm:hover { background:rgba(239,68,68,0.2); }
        .actions-cell { display:flex; gap:6px; align-items:center; }
    </style>
</head>
<body>
<div class="app-layout">
    <jsp:include page="/jsp/common/sidebar.jsp"/>
    <div class="main-content">
        <jsp:include page="/jsp/common/header.jsp"/>
        <div class="page-content">
            <div class="page-header">
                <h1>Student Management</h1>
                <p>View, restrict, or remove student accounts from the system</p>
            </div>

            <% String error = (String) session.getAttribute("error");
               String success = (String) session.getAttribute("success");
               if (error != null) { session.removeAttribute("error"); %>
                <div style="margin-bottom:16px;padding:12px 20px;background:rgba(239,68,68,0.08);border:1px solid rgba(239,68,68,0.25);border-radius:10px;color:#ef4444;font-size:13px">&#9888; <%= error %></div>
            <% } if (success != null) { session.removeAttribute("success"); %>
                <div style="margin-bottom:16px;padding:12px 20px;background:rgba(34,197,94,0.06);border:1px solid rgba(34,197,94,0.25);border-radius:10px;color:#22c55e;font-size:13px">&#10003; <%= success %></div>
            <% } %>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Course</th>
                            <th>CGPA</th>
                            <th>Status</th>
                            <th>Joined</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    <% List<User> students = (List<User>) request.getAttribute("students");
                       if (students != null && !students.isEmpty()) {
                           for (User s : students) { %>
                        <tr>
                            <td>
                                <strong><%= s.getName() %></strong><br>
                                <span class="text-xs text-muted"><%= s.getEmail() %></span>
                            </td>
                            <td class="text-sm">—</td>
                            <td class="text-sm">—</td>
                            <td>
                                <% if ("RESTRICTED".equals(s.getStatus())) { %>
                                    <span class="status-restricted">&#128683; RESTRICTED</span>
                                <% } else { %>
                                    <span class="status-active">&#10003; ACTIVE</span>
                                <% } %>
                            </td>
                            <td class="text-sm"><%= s.getCreatedAt() != null ? s.getCreatedAt().toString().substring(0,10) : "—" %></td>
                            <td>
                                <div class="actions-cell">
                                    <% if ("RESTRICTED".equals(s.getStatus())) { %>
                                        <form action="${pageContext.request.contextPath}/admin/students" method="POST" style="display:inline">
                                            <input type="hidden" name="action" value="activate">
                                            <input type="hidden" name="userId" value="<%= s.getUserId() %>">
                                            <button type="submit" class="btn-activate">&#10003; Activate</button>
                                        </form>
                                    <% } else { %>
                                        <form action="${pageContext.request.contextPath}/admin/students" method="POST" style="display:inline">
                                            <input type="hidden" name="action" value="restrict">
                                            <input type="hidden" name="userId" value="<%= s.getUserId() %>">
                                            <button type="submit" class="btn-restrict" onclick="return confirm('Restrict this student? They will be unable to login.')">&#128683; Restrict</button>
                                        </form>
                                    <% } %>
                                    <button class="btn-delete-sm" onclick="showDeleteModal(<%= s.getUserId() %>, '<%= s.getName().replace("'", "\\'") %>')">&#128465; Delete</button>
                                </div>
                            </td>
                        </tr>
                    <%     }
                       } else { %>
                        <tr><td colspan="6" style="text-align:center;padding:40px;color:var(--on-surface-muted)">No students registered yet.</td></tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        <jsp:include page="/jsp/common/footer.jsp"/>
    </div>
</div>

<!-- Delete Student Confirmation Modal -->
<div id="deleteStudentModal" style="display:none;position:fixed;inset:0;z-index:9999;background:rgba(0,0,0,0.7);backdrop-filter:blur(4px);align-items:center;justify-content:center">
    <div style="background:#1a1a2e;border:1px solid rgba(239,68,68,0.3);border-radius:16px;padding:32px;max-width:440px;width:90%;text-align:center">
        <div style="font-size:48px;margin-bottom:16px">&#128465;&#65039;</div>
        <h3 style="color:#ef4444;font-size:18px;margin-bottom:8px">Delete Student Account?</h3>
        <p style="font-size:13px;color:#999;line-height:1.6;margin-bottom:8px">You are about to permanently delete <strong style="color:#e0e0e0" id="deleteStudentName"></strong>'s account.</p>
        <p style="font-size:12px;color:#ef4444;margin-bottom:24px">This will remove ALL their data: applications, exam records, and profile. This cannot be undone.</p>
        <div style="display:flex;gap:12px;justify-content:center">
            <button onclick="document.getElementById('deleteStudentModal').style.display='none'" class="btn btn-ghost" style="padding:10px 24px;font-size:13px">Cancel</button>
            <form id="deleteStudentForm" action="${pageContext.request.contextPath}/admin/students" method="POST" style="display:inline">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="userId" id="deleteUserId" value="">
                <button type="submit" class="btn" style="background:#ef4444;color:white;padding:10px 24px;font-size:13px;border:none;border-radius:8px;cursor:pointer;font-weight:600">YES, DELETE PERMANENTLY</button>
            </form>
        </div>
    </div>
</div>

<script>
function showDeleteModal(userId, name) {
    document.getElementById('deleteUserId').value = userId;
    document.getElementById('deleteStudentName').textContent = name;
    document.getElementById('deleteStudentModal').style.display = 'flex';
}
</script>
</body>
</html>
