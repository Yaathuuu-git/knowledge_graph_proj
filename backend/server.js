const express = require("express");
const cors = require("cors");
const sql = require("mssql");

const app = express();

app.use(cors());
app.use(express.json());

const config = {
  server: "YaathavGokul",
  database: "EmployeeKG",
  options: {
    instanceName: "SQLEXPRESS",
    trustServerCertificate: true,
    encrypt: false
  },
  authentication: {
    type: "default",
    options: {
      userName: "appuser",
      password: "StrongPassword@123"
    }
  }
};

// Database Connection
sql.connect(config)
  .then(() => {
    console.log("✅ Database Connected");
  })
  .catch(err => {
    console.error("❌ Database Error:", err);
  });

// Health Check Route
app.get("/", (req, res) => {
  res.send("Employee Knowledge Graph Backend Running");
});

// Query Route
app.post("/query", async (req, res) => {

  try {

    const question = (req.body.question || "").toLowerCase().trim();

    if (!question) {
      return res.status(400).json({
        error: "Please enter a query"
      });
    }

    let query = "";
    let relation = "";

    if (
  question.includes("employees in") ||
  question.includes("works in")
) {

  const departments = ["it", "hr", "finance"];

  const dept = departments.find(d =>
    question.includes(d)
  );

  if (dept) {

    relation = "WORKS_IN";

    query = `
      SELECT
        e.EmployeeName AS Source,
        d.DepartmentName AS Target
      FROM Employee e,
           WorksIn w,
           Department d
      WHERE LOWER(d.DepartmentName)='${dept}'
      AND MATCH(e-(w)->d)
    `;
  }
}

else if (
  question.includes("assigned") ||
  question.includes("works on")
) {

  const projects = [
    "erp",
    "nature",
    "payroll"
  ];

  const project = projects.find(p =>
    question.includes(p)
  );

  if (project) {

    relation = "ASSIGNED_TO";

    query = `
      SELECT
        e.EmployeeName AS Source,
        p.ProjectName AS Target
      FROM Employee e,
           AssignedTo a,
           Project p
      WHERE LOWER(p.ProjectName)='${project}'
      AND MATCH(e-(a)->p)
    `;
  }
}

else if (
  question.includes("under") ||
  question.includes("reports to")
) {

  const managers = [
    "kumar",
    "swetha"
  ];

  const manager = managers.find(m =>
    question.includes(m)
  );

  if (manager) {

    relation = "REPORTS_TO";

    query = `
      SELECT
        e.EmployeeName AS Source,
        m.ManagerName AS Target
      FROM Employee e,
           ReportsTo r,
           Manager m
      WHERE LOWER(m.ManagerName)='${manager}'
      AND MATCH(e-(r)->m)
    `;
  }
}

else if (
  question.startsWith("employee ")
) {

  const employeeName =
    question.replace("employee ", "");

  relation = "FULL_GRAPH";

  query = `
    SELECT
      e.EmployeeName,
      d.DepartmentName,
      p.ProjectName,
      m.ManagerName
    FROM Employee e,
         WorksIn w,
         Department d,
         AssignedTo a,
         Project p,
         ReportsTo r,
         Manager m
    WHERE LOWER(e.EmployeeName)='${employeeName}'
    AND MATCH(
      e-(w)->d
      AND e-(a)->p
      AND e-(r)->m
    )
  `;
}

else if (
  question.includes("department")
) {

  relation = "WORKS_IN";

  query = `
    SELECT
      e.EmployeeName AS Source,
      d.DepartmentName AS Target
    FROM Employee e,
         WorksIn w,
         Department d
    WHERE MATCH(e-(w)->d)
  `;
}

else if (
  question.includes("project")
) {

  relation = "ASSIGNED_TO";

  query = `
    SELECT
      e.EmployeeName AS Source,
      p.ProjectName AS Target
    FROM Employee e,
         AssignedTo a,
         Project p
    WHERE MATCH(e-(a)->p)
  `;
}

else if (
  question.includes("manager")
) {

  relation = "REPORTS_TO";

  query = `
    SELECT
      e.EmployeeName AS Source,
      m.ManagerName AS Target
    FROM Employee e,
         ReportsTo r,
         Manager m
    WHERE MATCH(e-(r)->m)
  `;
}

else if (
  question.includes("complete graph") ||
  question.includes("knowledge graph") ||
  question.includes("employee network") ||
  question.includes("organization graph") ||
  question.includes("relationships")
) {

  relation = "FULL_GRAPH";

  query = `
    SELECT
      e.EmployeeName,
      d.DepartmentName,
      p.ProjectName,
      m.ManagerName
    FROM Employee e,
         WorksIn w,
         Department d,
         AssignedTo a,
         Project p,
         ReportsTo r,
         Manager m
    WHERE MATCH(
      e-(w)->d
      AND e-(a)->p
      AND e-(r)->m
    )
  `;
}

else {

  relation = "FULL_GRAPH";

  query = `
    SELECT
      e.EmployeeName,
      d.DepartmentName,
      p.ProjectName,
      m.ManagerName
    FROM Employee e,
         WorksIn w,
         Department d,
         AssignedTo a,
         Project p,
         ReportsTo r,
         Manager m
    WHERE MATCH(
      e-(w)->d
      AND e-(a)->p
      AND e-(r)->m
    )
  `;
}

    console.log("\n==============================");
    console.log("Question:", question);
    console.log("Relation:", relation);
    console.log("SQL Query:");
    console.log(query);
    console.log("==============================\n");

    const result = await sql.query(query);

    res.json({
      success: true,
      relation,
      count: result.recordset.length,
      data: result.recordset
    });

  } catch (error) {

    console.error("❌ Query Error:", error);

    res.status(500).json({
      success: false,
      error: error.message
    });
  }

});

app.listen(5000, () => {
  console.log(" Server running on http://localhost:5000");
});