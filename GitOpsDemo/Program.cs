 
var builder = WebApplication.CreateBuilder(args);

var app = builder.Build();

app.MapGet("/", () =>
{
    return Results.Ok(new
    {
        message = "Welcome to GitOps Demo Ahmed Zaaza devops",
        application = "GitOpsDemo",
        version = "1.0"
    });
});

app.MapGet("/health", () =>
{
    return Results.Ok(new
    {
        status = "Healthy"
    });
});

app.MapGet("/api/info", () =>
{
    return Results.Ok(new
    {
        application = "GitOpsDemo",
        version = "1.0",
        environment = app.Environment.EnvironmentName
    });
});

app.Run();
