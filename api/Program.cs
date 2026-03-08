var builder = WebApplication.CreateBuilder(args);

builder.Services.AddOpenApi();

var app = builder.Build();

app.MapOpenApi();
app.UseSwaggerUI(o => o.SwaggerEndpoint("/openapi/v1.json", "API v1"));

app.MapGet("/", () => Results.Redirect("/swagger"))
   .ExcludeFromDescription();

app.MapGet("/health", () => Results.Ok(new { status = "healthy", timestamp = DateTime.UtcNow }))
   .WithName("Health")
   .WithTags("System");

app.MapGet("/hello", () => Results.Ok(new { message = "Hello from .NET 10 Minimal API!" }))
   .WithName("Hello")
   .WithTags("Demo");

app.MapGet("/hello/{name}", (string name) => Results.Ok(new { message = $"Hello, {name}!" }))
   .WithName("HelloNamed")
   .WithTags("Demo");

app.Run();
