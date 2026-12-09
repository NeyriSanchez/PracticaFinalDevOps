using HolaMundo.Web.Services;

namespace HolaMundo.Tests;

public class GreetingServiceTests
{
    [Fact]
    public void GetGreeting_ReturnsExpectedMessage()
    {
        // Arrange
        var service = new GreetingService();

        // Act
        var result = service.GetGreeting();

        // Assert
        Assert.Equal("¡Hola Mundo desde DevOps!", result);
    }
}