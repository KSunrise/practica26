using Arenda.API.Helpers;
using Arenda.API.Services;
using Microsoft.OpenApi;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Http.Features;
using Microsoft.IdentityModel.Tokens;
using Microsoft.AspNetCore.Mvc;
using System.Text;

var builder = WebApplication.CreateBuilder(args);

// ========== ЗАЩИТА ОТ CSRF ==========
// Добавляем защиту от CSRF для всех контроллеров
builder.Services.AddAntiforgery(options =>
{
    options.HeaderName = "X-CSRF-TOKEN";
    options.Cookie.Name = "X-CSRF-TOKEN";
    options.Cookie.HttpOnly = true;
    options.Cookie.SecurePolicy = CookieSecurePolicy.Always;
});

// Добавляем фильтр CSRF для всех контроллеров
builder.Services.AddControllers(options =>
{
    options.Filters.Add(new AutoValidateAntiforgeryTokenAttribute());
});


builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(options =>
{
    options.SwaggerDoc("v1", new OpenApiInfo
    {
        Title = "Arenda API",
        Version = "v1"
    });

    // 1. ОПРЕДЕЛЯЕМ СХЕМУ БЕЗОПАСНОСТИ (ДОБАВЛЯЕТ КНОПКУ AUTHORIZE)
    options.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Type = SecuritySchemeType.Http,
        Scheme = "bearer",
        BearerFormat = "JWT",
        Description = "Введите ваш JWT-токен"
    });

    // 2. ПРИМЕНЯЕМ ТРЕБОВАНИЕ БЕЗОПАСНОСТИ (НОВЫЙ СИНТАКСИС ДЛЯ V10)
    options.AddSecurityRequirement((document) => new OpenApiSecurityRequirement
    {
        [new OpenApiSecuritySchemeReference("Bearer", document)] = []
    });
});

builder.Services.Configure<FormOptions>(options =>
{
    options.ValueLengthLimit = int.MaxValue;
    options.MultipartBodyLengthLimit = 10 * 1024 * 1024;
    options.MemoryBufferThreshold = int.MaxValue;
});

// Регистрация сервисов и хелперов
builder.Services.AddSingleton<DatabaseService>();
builder.Services.AddScoped<JwtHelper>();
builder.Services.AddScoped<UserService>();

// Настройка CORS (разрешаем запросы с фронтенда)
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowFrontend",
        policy =>
        {
            policy.WithOrigins("http://127.0.0.1:8000")
                  .AllowAnyMethod()
                  .AllowAnyHeader()
                  .AllowCredentials(); // Добавлено для поддержки CSRF-токенов
        });
});

// Настройка JWT-аутентификации
builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = builder.Configuration["JwtSettings:Issuer"],
            ValidAudience = builder.Configuration["JwtSettings:Audience"],
            IssuerSigningKey = new SymmetricSecurityKey(
                Encoding.UTF8.GetBytes(builder.Configuration["JwtSettings:SecretKey"]))
        };
    });

builder.Services.AddAuthorization();

var app = builder.Build();

// ЗАЩИТА ОТ XSS (HTTP-ЗАГОЛОВКИ)
app.Use(async (context, next) =>
{
    // Защита от XSS (межсайтовый скриптинг)
    context.Response.Headers.Add("X-XSS-Protection", "1; mode=block");

    // Защита от MIME-типов (предотвращает выполнение скриптов под видом других файлов)
    context.Response.Headers.Add("X-Content-Type-Options", "nosniff");

    // Защита от кликджекинга (запрет встраивания в iframe)
    context.Response.Headers.Add("X-Frame-Options", "DENY");

    // Content Security Policy (ограничивает источники загрузки ресурсов)
    context.Response.Headers.Add("Content-Security-Policy",
        "default-src 'self'; " +
        "script-src 'self' 'unsafe-inline' https:; " +
        "style-src 'self' 'unsafe-inline'; " +
        "img-src 'self' data: https:; " +
        "font-src 'self'; " +
        "connect-src 'self' https://localhost:7151;");

    // Referrer Policy (ограничивает передачу referer)
    context.Response.Headers.Add("Referrer-Policy", "strict-origin-when-cross-origin");

    // Permissions Policy (ограничивает доступ к функциям браузера)
    context.Response.Headers.Add("Permissions-Policy",
        "geolocation=(), microphone=(), camera=(), payment=()");

    await next();
});


if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseStaticFiles();  // ← ЭТО САМОЕ ГЛАВНОЕ
app.UseCors("AllowFrontend");
app.UseHttpsRedirection();
app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

app.Run();