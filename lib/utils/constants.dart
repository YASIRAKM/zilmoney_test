const String baseUrl = "https://jsonplaceholder.typicode.com";
const String usersEndpoint = "/users";
String userEndpoint(int id) => "/users/$id";
String userPostEndpoint(int id) => "/users/$id/posts";
String userCommentEndpoint(int id) => "/users/$id/comments";
String userTodoEndpoint(int id) => "/users/$id/todos";