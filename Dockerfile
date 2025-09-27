# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:7.0 AS build
WORKDIR /app

# Copy the solution and project files first
COPY "Cobble-main/Cobble.sln" Cobble-main/
COPY "Cobble-main/Cobble.csproj" Cobble-main/

# Restore dependencies
RUN dotnet restore Cobble-main/Cobble.sln

# Copy the rest of the backend files
COPY "Cobble-main/" Cobble-main/

# Build and publish
RUN dotnet publish Cobble-main/Cobble.sln -c Release -o out

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:7.0
WORKDIR /app
COPY --from=build /app/out .

EXPOSE 5000
ENTRYPOINT ["dotnet", "Cobble.dll"]
