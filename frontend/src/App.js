import { useState, useEffect } from "react";
import axios from "axios";

import SearchBox from "./components/SearchBox";
import ResultTable from "./components/ResultTable";
import GraphView from "./components/GraphView";

function App()
{

    const [query,setQuery] = useState("");

    const [data,setData] = useState([]);

    const [relation,setRelation] = useState("FULL_GRAPH");

    useEffect(() => {
        // Fetch complete graph on component mount
        const fetchCompleteGraph = async () => {
            try {
                const response = await axios.post(
                    "http://localhost:5000/query",
                    {
                        question: "Show complete graph"
                    }
                );
                setData(response.data.data);
                setRelation(response.data.relation);
            } catch (error) {
                console.log("Initial complete graph load - waiting for first query");
            }
        };
        
        fetchCompleteGraph();
    }, []);

    const search = async() => {

        const response = await axios.post(
            "http://localhost:5000/query",
            {
                question: query
            }
        );

        setData(response.data.data);

        setRelation(response.data.relation);
    };

    return (

        <div
            style={{
                padding:"20px"
            }}
        >

            <h1>
                Employee Knowledge Graph
            </h1>

            <SearchBox
                query={query}
                setQuery={setQuery}
                onSearch={search}
            />

            <GraphView
                data={data}
                relation={relation}
            />

            <ResultTable
                data={data}
                relation={relation}
            />

        </div>
    );
}

export default App;