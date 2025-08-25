## See https://aka.ms/customizecontainer to learn how to customize your debug container and how Visual Studio uses this Dockerfile to build your images for faster debugging.
#
## This stage is used when running from VS in fast mode (Default for Debug configuration)
#FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
#USER $APP_UID
#WORKDIR /app
#EXPOSE 8081
#
#
## This stage is used to build the service project
#FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
#ARG BUILD_CONFIGURATION=Release
#WORKDIR /src
#COPY ["FantasyWebAppJenkinsPipeline.csproj", "."]
#RUN dotnet restore "FantasyWebAppJenkinsPipeline.csproj"
#COPY . .
#WORKDIR /src
#RUN dotnet build "FantasyWebAppJenkinsPipeline.csproj" -c $BUILD_CONFIGURATION -o /app/build
#
## This stage is used to publish the service project to be copied to the final stage
#FROM build AS publish
#ARG BUILD_CONFIGURATION=Release
#RUN dotnet publish "FantasyWebAppJenkinsPipeline.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false
#
## This stage is used in production or when running from VS in regular mode (Default when not using the Debug configuration)
#FROM base AS final
#WORKDIR /app
#COPY --from=publish /app/publish .
#ENTRYPOINT ["dotnet", "FantasyWebAppJenkinsPipeline.dll"]

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY ["FantasyWebAppJenkinsPipeline.csproj", "./"]

RUN dotnet restore "FantasyWebAppJenkinsPipeline.csproj"

COPY . .

RUN dotnet publish "FantasyWebAppJenkinsPipeline.csproj" -c Release -o /app/publish
 
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final

WORKDIR /app

COPY --from=build /app/publish .
 
# ✅ This is a Dockerfile instruction, not a terminal command

ENV ASPNETCORE_ENVIRONMENT=Development

ENV ASPNETCORE_URLS=http://+:88
 
EXPOSE 88

ENTRYPOINT ["dotnet", "FantasyWebAppJenkinsPipeline.dll"]
 
 