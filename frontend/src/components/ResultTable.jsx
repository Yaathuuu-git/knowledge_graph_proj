import "./ResultTable.css";

function ResultTable({ data, relation }) {
    if (!data.length) return null;

    const mapHeader = (key) => {
        if (key === "Source") {
            // Source is always EmployeeName in our queries
            return "EmployeeName";
        }

        if (key === "Target") {
            switch (relation) {
                case "WORKS_IN":
                    return "DepartmentName";
                case "ASSIGNED_TO":
                    return "ProjectName";
                case "REPORTS_TO":
                    return "ManagerName";
                default:
                    return "Target";
            }
        }

        return key;
    };

    return (
        <div className="result-table-container">
            <h2 className="table-title">📊 Query Results</h2>
            <div className="table-wrapper">
                <table className="result-table">
                    <thead>
                        <tr>
                            {Object.keys(data[0]).map(key => (
                                <th key={key} className="table-header">
                                    {key}
                                </th>
                            ))}
                        </tr>
                    </thead>
                    <tbody>
                        {data.map((row, index) => (
                            <tr key={index} className={index % 2 === 0 ? "row-even" : "row-odd"}>
                                {Object.values(row).map((value, i) => (
                                    <td key={i} className="table-cell">
                                        {value}
                                    </td>
                                ))}
                            </tr>
                        ))}
                    </tbody>
                </table>
            </div>
            <p className="result-count">Showing {data.length} result{data.length !== 1 ? "s" : ""}</p>
        </div>
    );
}

export default ResultTable;