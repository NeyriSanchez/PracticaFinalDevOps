using HolaMundo.Web.Services;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddSingleton<GreetingService>();

var app = builder.Build();

app.MapGet("/", (GreetingService greetingService) =>
{
    return greetingService.GetGreeting();
});

app.Run();

public partial class Program { }