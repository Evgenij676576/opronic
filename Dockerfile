# Используем официальный образ .NET SDK для сборки
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

# Копируем csproj и восстанавливаем зависимости
COPY Опросник/*.csproj ./Опросник/
RUN cd Опросник && dotnet restore

# Копируем все файлы и собираем приложение
COPY Опросник/ ./Опросник/
WORKDIR /app/Опросник
RUN dotnet publish -c Release -o out

# Используем runtime образ для запуска
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/Опросник/out .

# Указываем порт
ENV ASPNETCORE_URLS=http://+:$PORT

# Запускаем приложение
ENTRYPOINT ["dotnet", "Опросник.dll"]
