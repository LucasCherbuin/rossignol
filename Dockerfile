# Étape 1 : Build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

# Copier le fichier projet exact
COPY rossignol.csproj ./

# Restaurer les dépendances
RUN dotnet restore

# Copier tout le reste du code
COPY . ./

# Publier
RUN dotnet publish -c Release -o out

# Étape 2 : Runtime
FROM mcr.microsoft.com/dotnet/runtime:8.0
WORKDIR /app

# Copier les fichiers publiés
COPY --from=build /app/out .

# Lancer l'application
ENTRYPOINT ["dotnet", "rossignol.dll"]
