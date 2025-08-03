import ballerina/http;

table<Post>key(id) postTable = table[
    {
        id:1,
        userId:1,
        description:"exploaring balarina",
        tags:"balarina",
        category:"technology"
    },
    {
        id:2,
        userId:2,
        description:"introduction to microservices",
        tags:"microservices",
        category:"sortware Enginearing"
    }
];

service /api on new http:Listener(9090){

     resource function get posts(string? category)returns Post[] {
        return postTable.toArray();
     }
    
    resource function get posts/[int id]() returns Post|http:NotFound {
        return postTable.hasKey(id)?postTable.get(id):http:NOT_FOUND;  
    }

    resource function post posts(NewPost newPost)returns PostCreated {
        int id=postTable.nextKey();
        Post post={
            id,
            ...newPost
        };
        postTable.add(post);
        return {
            body:post 
            
        };
    }
}