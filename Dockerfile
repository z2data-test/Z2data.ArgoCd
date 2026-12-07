
# ==========================================
# Stage 1: Build
# ==========================================
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# Copy project file and restore dependencies
COPY ["./GitOpsDemo/GitOpsDemo.csproj", "./"]
RUN dotnet restore "GitOpsDemo.csproj"

# Copy source code
COPY . .

# Publish application
RUN dotnet publish "GitOpsDemo.csproj" \
    -c Release \
    -o /app/publish \
    /p:UseAppHost=false

# ==========================================
# Stage 2: Runtime
# ==========================================
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final

WORKDIR /app

# Configure application port
ENV ASPNETCORE_HTTP_PORTS=8081

# Copy published application
COPY --from=build /app/publish .

# Run as non-root user
USER app

EXPOSE 8080

ENTRYPOINT ["dotnet", "GitOpsDemo.dll"]
