using Arenda.API.Models;
using Arenda.API.Services;
using Microsoft.AspNetCore.Mvc;
using System.Text.RegularExpressions;

namespace Arenda.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly UserService _userService;
        private readonly DatabaseService _dbService;

        public AuthController(UserService userService, DatabaseService dbService)
        {
            _userService = userService;
            _dbService = dbService;
        }

        // POST: api/auth/register
        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] RegisterRequest request)
        {
            try
            {
                //Добавлена новая валидация 

                // 1. Проверка email
                if (string.IsNullOrWhiteSpace(request.Email))
                {
                    return BadRequest(new { message = "Email обязателен для заполнения" });
                }

                if (!IsValidEmail(request.Email))
                {
                    return BadRequest(new { message = "Введите корректный email (например: user@example.com)" });
                }

                // 2. Проверка пароля
                if (string.IsNullOrWhiteSpace(request.Password))
                {
                    return BadRequest(new { message = "Пароль обязателен для заполнения" });
                }

                if (request.Password.Length < 6)
                {
                    return BadRequest(new { message = "Пароль должен содержать не менее 6 символов" });
                }

                // 3. Проверка имени
                if (string.IsNullOrWhiteSpace(request.FirstName))
                {
                    return BadRequest(new { message = "Имя обязательно для заполнения" });
                }

                if (request.FirstName.Length < 2)
                {
                    return BadRequest(new { message = "Имя должно содержать не менее 2 символов" });
                }

                // 4. Проверка фамилии
                if (string.IsNullOrWhiteSpace(request.LastName))
                {
                    return BadRequest(new { message = "Фамилия обязательна для заполнения" });
                }

                if (request.LastName.Length < 2)
                {
                    return BadRequest(new { message = "Фамилия должна содержать не менее 2 символов" });
                }

                // 5. Проверка телефона (если указан)
                if (!string.IsNullOrWhiteSpace(request.Phone))
                {
                    if (!IsValidPhone(request.Phone))
                    {
                        return BadRequest(new { message = "Введите корректный номер телефона (10 цифр)" });
                    }
                }


                if (!ModelState.IsValid)
                    return BadRequest(new { message = "Не все поля заполнены", errors = ModelState });

                var result = await _userService.RegisterAsync(request);
                return Ok(result);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        // POST: api/auth/login
        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginRequest request)
        {
            try
            {
                //Новая валидация

                // ИСПРАВЛЕНО: используем поле Login 
                if (request == null)
                {
                    return BadRequest(new { message = "Неверный формат запроса" });
                }

                // 1. Проверка login
                if (string.IsNullOrWhiteSpace(request.Login))
                {
                    return BadRequest(new { message = "Введите логин или email" });
                }

                // 2. Проверка пароля
                if (string.IsNullOrWhiteSpace(request.Password))
                {
                    return BadRequest(new { message = "Введите пароль" });
                }

                //конец новой валидации

                if (!ModelState.IsValid)
                    return BadRequest(new { message = "Введите логин и пароль" });

                var result = await _userService.LoginAsync(request);

                //Добавлено приветствие нового пользователя
                string userName = "";
                int? userId = null;
                bool? isLandlord = false;
                string token = "";

                try
                {
                    // Извлекаем данные из результата
                    if (result != null)
                    {
                        var resultType = result.GetType();

                        // Получаем token
                        var tokenProperty = resultType.GetProperty("token");
                        if (tokenProperty != null)
                        {
                            token = tokenProperty.GetValue(result)?.ToString() ?? "";
                        }

                        // Получаем userId
                        var userIdProperty = resultType.GetProperty("userId");
                        if (userIdProperty != null)
                        {
                            userId = userIdProperty.GetValue(result) as int?;
                        }

                        // Получаем isLandlord
                        var isLandlordProperty = resultType.GetProperty("isLandlord");
                        if (isLandlordProperty != null)
                        {
                            isLandlord = isLandlordProperty.GetValue(result) as bool?;
                        }

                        // Получаем имя пользователя из результата или из базы
                        var userNameProperty = resultType.GetProperty("userName");
                        if (userNameProperty != null)
                        {
                            userName = userNameProperty.GetValue(result)?.ToString() ?? "";
                        }

                        // Если userName не нашли в результате, получаем из базы по userId
                        if (string.IsNullOrWhiteSpace(userName) && userId.HasValue && userId.Value > 0)
                        {
                            try
                            {
                                var user = await _userService.GetUserByIdAsync(userId.Value);
                                if (user != null)
                                {
                                    userName = $"{user.FirstName} {user.LastName}".Trim();
                                }
                            }
                            catch { /* Игнорируем ошибки получения пользователя */ }
                        }
                    }
                }
                catch { /* Игнорируем ошибки извлечения данных */ }

                // Если имя не получено, используем "Пользователь"
                if (string.IsNullOrWhiteSpace(userName))
                {
                    userName = "Пользователь";
                }

                // Возвращаем результат с приветствием
                return Ok(new
                {
                    token = token,
                    userId = userId,
                    userName = userName,
                    isLandlord = isLandlord,
                    welcomeMessage = $"👋 Добро пожаловать, {userName}!",
                    message = $"Добро пожаловать, {userName}!"
                });
                // конец добавленного кода
            }
            catch (Exception ex)
            {
                return Unauthorized(new { message = ex.Message });
            }
        }

        // POST: api/auth/forgot-password
        [HttpPost("forgot-password")]
        public async Task<IActionResult> ForgotPassword([FromBody] ForgotPasswordRequest request)
        {
            try
            {
                // новая валидация

                if (request == null)
                {
                    return BadRequest(new { message = "Неверный формат запроса" });
                }

                if (string.IsNullOrWhiteSpace(request.Login))
                {
                    return BadRequest(new { message = "Введите логин" });
                }

                if (string.IsNullOrWhiteSpace(request.Email))
                {
                    return BadRequest(new { message = "Введите email" });
                }

                if (!IsValidEmail(request.Email))
                {
                    return BadRequest(new { message = "Введите корректный email" });
                }

                // конец новой валидации

                Console.WriteLine("=== Шуточное восстановление пароля ===");
                Console.WriteLine($"Login: {request.Login}, Email: {request.Email}");

                // Используем _dbService.DataAccess напрямую
                using var reader = await _dbService.DataAccess.GetUserByLoginAsync(request.Login, request.Email);

                if (!await reader.ReadAsync())
                    return NotFound(new { message = "Пользователь не найден" });

                await reader.CloseAsync();

                // Шуточный ответ (без реального пароля)
                return Ok(new
                {
                    oldPassword = "🤡 ШУТКА 🤡",
                    message = "Ваш пароль надёжно зашифрован и не может быть восстановлен. В реальном проекте вы получили бы ссылку для сброса пароля на email."
                });
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Ошибка: {ex.Message}");
                return BadRequest(new { message = ex.Message });
            }
        }

        // ВСПОМОГАТЕЛЬНЫЕ МЕТОДЫ ДЛЯ ВАЛИДАЦИИ

        // Проверка корректности email
        private bool IsValidEmail(string email)
        {
            if (string.IsNullOrWhiteSpace(email))
                return false;

            try
            {
                // Простая проверка формата email
                string pattern = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";
                return Regex.IsMatch(email, pattern);
            }
            catch
            {
                return false;
            }
        }

        /// Проверка корректности телефона (11 цифр с учетом кода страны)
        private bool IsValidPhone(string phone)
        {
            if (string.IsNullOrWhiteSpace(phone))
                return false;

            // Удаляем все нецифровые символы
            string digitsOnly = Regex.Replace(phone, @"[^\d]", "");

            // Проверяем, что осталось 11 цифр (для российских номеров)
            return digitsOnly.Length == 11;
        }
    }
}