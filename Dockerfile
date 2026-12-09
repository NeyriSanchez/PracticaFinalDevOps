# Etapa 1: Construccion
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

COPY HolaMundo.Web/HolaMundo.Web.csproj HolaMundo.Web/

RUN dotnet restore HolaMundo.Web/HolaMundo.Web.csproj

COPY HolaMundo.Web/ HolaMundo.Web/

WORKDIR /src/HolaMundo.Web

RUN dotnet publish -c Release -o /app/publish

# Etapa 2: Ejecucion
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080

EXPOSE 8080

ENTRYPOINT ["dotnet", "HolaMundo.Web.dll"]