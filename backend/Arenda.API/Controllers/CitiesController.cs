using Microsoft.AspNetCore.Mvc;
using Arenda.API.Services;
using Npgsql;

namespace Arenda.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CitiesController : ControllerBase
    {
        private readonly DatabaseService _dbService;

        public CitiesController(DatabaseService dbService)
        {
            _dbService = dbService;
        }

        [HttpGet]
        public async Task<IActionResult> GetCities()
        {
            try
            {
                var cities = new List<object>();

                using var reader = await _dbService.DataAccess.GetAllCitiesAsync();

                while (await reader.ReadAsync())
                {
                    cities.Add(new
                    {
                        Id = reader.GetInt32(0),
                        Name = reader.GetString(1)
                    });
                }

                return Ok(cities);
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Ошибка в CitiesController: {ex.Message}");
                return Ok(new List<object>()); // Возвращаем пустой список, чтобы не ломать Swagger
            }
        }
    }
}