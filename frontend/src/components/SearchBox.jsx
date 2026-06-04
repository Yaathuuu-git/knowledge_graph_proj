function SearchBox({query,setQuery,onSearch})
{
    return (

        <div>

            <input
                type="text"
                value={query}
                onChange={(e)=>setQuery(e.target.value)}
                placeholder="Ask in English"
            />

            <button onClick={onSearch}>
                Search
            </button>

        </div>
    );
}

export default SearchBox;