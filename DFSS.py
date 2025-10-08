def dfs_recursive(graph, node, visited=None):
    """
    Perform DFS recursively starting from 'node'.
    
    Parameters:
    graph : dict
        Dictionary representing adjacency list of the graph
    node : any
        Starting node for DFS traversal
    visited : set
        Set of visited nodes
    """
    if visited is None:
        visited = set()

    visited.add(node)
    print(node, end=" ")  # Process the node (here we just print it)

    for neighbor in graph[node]:
        if neighbor not in visited:
            dfs_recursive(graph, neighbor, visited)

# Example usage:
graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D', 'E'],
    'C': ['A', 'F'],
    'D': ['B'],
    'E': ['B', 'F'],
    'F': ['C', 'E']
}

print("DFS traversal starting from node A (recursive):")
dfs_recursive(graph, 'A')
