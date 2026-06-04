import ReactFlow, {
  Background,
  Controls
} from "reactflow";

import "reactflow/dist/style.css";

function GraphView({ data, relation }) {

  if (!data || data.length === 0) return null;

  const nodes = [];
  const edges = [];
  const addedNodes = new Set();

  const addNode = (id, x, y) => {

    if (!addedNodes.has(id)) {

      nodes.push({
        id,
        data: { label: id },
        position: { x, y }
      });

      addedNodes.add(id);
    }
  };

  // FULL GRAPH
  if (relation === "FULL_GRAPH") {

    data.forEach((row, index) => {

      const employee = row.EmployeeName;
      const department = row.DepartmentName;
      const project = row.ProjectName;
      const manager = row.ManagerName;

      addNode(employee, 400, 100 + index * 180);
      addNode(department, 100, 100 + index * 180);
      addNode(project, 700, 100 + index * 180);
      addNode(manager, 1000, 100 + index * 180);

      edges.push({
        id: `${employee}-dept`,
        source: employee,
        target: department,
        label: "WORKS_IN"
      });

      edges.push({
        id: `${employee}-proj`,
        source: employee,
        target: project,
        label: "ASSIGNED_TO"
      });

      edges.push({
        id: `${employee}-mgr`,
        source: employee,
        target: manager,
        label: "REPORTS_TO"
      });

    });

  }

  // DEPARTMENT / PROJECT / MANAGER QUERIES
  else {

    data.forEach((row, index) => {

      const source = row.Source;
      const target = row.Target;

      addNode(source, 200, 100 + index * 150);
      addNode(target, 700, 100 + index * 150);

      edges.push({
        id: `${source}-${target}`,
        source,
        target,
        label: relation
      });

    });

  }

  return (

    <div
      style={{
        width: "100%",
        height: "700px",
        border: "1px solid gray",
        marginTop: "20px"
      }}
    >

      <ReactFlow
        nodes={nodes}
        edges={edges}
        fitView
      >
        <Background />
        <Controls />
      </ReactFlow>

    </div>

  );
}

export default GraphView;