FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

COPY . .
RUN dotnet restore DoelGewicht.Api/DoelGewicht.Api.csproj
RUN dotnet publish DoelGewicht.Api/DoelGewicht.Api.csproj -c Release -o out

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/out .

ENTRYPOINT ["dotnet", "DoelGewicht.Api.dll"]
