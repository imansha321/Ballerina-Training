import ballerina/http;
import ballerina/sql;
import ballerinax/mysql;
import ballerinax/mysql.driver as _;

listener http:Listener httpDefaultListener = http:getDefaultListener();

type databaseConfig record {|
    string host;
    int port;
    string user;
    string password;
    string database;
|};

configurable databaseConfig dbConfig = ?;


mysql:Client socialMediaClient = check new (host = dbConfig.host, port = dbConfig.port, user = dbConfig.user, password = dbConfig.password, database = dbConfig.database);

type user record {|
    readonly int id;
    string name;
    string birth_date;
    string mobile_number;

|};

type newUser record {|
    string name;
    string birth_date;
    string mobile_number;

|};

table<user> key(id) users = table [
    {id:1 , name: "Alice", birth_date: "1993-04-15", mobile_number: "1234567890"},
    {id:2 , name: "Bob", birth_date: "1998-07-22", mobile_number: "2345678901"},
    {id:3 , name: "Charlie", birth_date: "1988-11-30", mobile_number: "3456789012"}
];

type errorDetail record {|
        int statusCode;
        string reasonPhrase;
        string message;
|};

type userNotFound record {|
    *http:NotFound;
    errorDetail body;
|};

service /social\-media on httpDefaultListener {
    resource function get users() returns error|user[] {
        // use a ParameterizedQuery (sql``) and sql:Error for the stream error type
        stream<user, sql:Error?> userStream = socialMediaClient->query(`SELECT * FROM users`);
        // collect stream results into an array 
        return from user u in userStream
            select u;
    }

    resource function get users/[int id]() returns http:NotFound|json|error {
        // queryRow with a ParameterizedQuery; returns user|sql:Error
        user|sql:Error fetched = socialMediaClient->queryRow(`SELECT id, name, birth_date, mobile_number FROM users WHERE id = ${id}`);
        if (fetched is sql:Error) {
            http:NotFound notFound = { body: { message: "User with ID " + id.toString() + " not found." } };
            return notFound;
        }
        return fetched;
    }

    resource function post users(newUser newUserData) returns error|json {
        // use ParameterizedQuery for execute
        var insertResult = socialMediaClient->execute(`INSERT INTO users (name, birth_date, mobile_number) VALUES (${newUserData.name}, ${newUserData.birth_date}, ${newUserData.mobile_number})`);
        if (insertResult is sql:Error) {
            return insertResult;
        }
        // Simple successful response (optionally: query for the created row if you need the full row back)
        return { message: "User created" };
    }


}