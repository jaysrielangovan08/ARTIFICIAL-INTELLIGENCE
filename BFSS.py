
from collections import deque

def bfs(graph, start):
    """
    Perform BFS on the graph starting from the 'start' node.
    
    Parameters:
    graph : dict
        Dictionary representing adjacency list of the graph
    start : any
        Starting node for BFS traversal
    """
    visited = set()      
    queue = deque([start]) 

    while queue:
        node = queue.popleft()  
        if node not in visited:
            print(node, end=" ")  
            visited.add(node)

            
            for neighbor in graph[node]:
                if neighbor not in visited:
                    queue.append(neighbor)


graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D', 'E'],
    'C': ['A', 'F'],
    'D': ['B'],
    'E': ['B', 'F'],
    'F': ['C', 'E']
}

print("BFS traversal starting from node A:")
bfs(graph, 'A')
