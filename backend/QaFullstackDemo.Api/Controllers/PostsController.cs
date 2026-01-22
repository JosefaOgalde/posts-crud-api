using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using System.Data;
using QaFullstackDemo.Api.Dtos;

namespace QaFullstackDemo.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PostsController : ControllerBase
    {
        private readonly IConfiguration _configuration;

        public PostsController(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        // ============================
        // GET: api/Posts
        // ============================
        [HttpGet]
        public IActionResult GetAll()
        {
            var posts = new List<object>();
            var connectionString = _configuration.GetConnectionString("DefaultConnection");

            using (var connection = new SqlConnection(connectionString))
            using (var command = new SqlCommand("sp_GetAllPosts", connection))
            {
                command.CommandType = CommandType.StoredProcedure;

                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        posts.Add(new
                        {
                            Id = reader["Id"],
                            Title = reader["Title"],
                            Content = reader["Content"],
                            Author = reader["Author"],
                            CreatedAt = reader["CreatedAt"],
                            UpdatedAt = reader["UpdatedAt"]
                        });
                    }
                }
            }

            return Ok(posts);
        }

        // ============================
        // GET: api/Posts/{id}
        // ============================
        [HttpGet("{id:int}")]
        public IActionResult GetById(int id)
        {
            object? post = null;
            var connectionString = _configuration.GetConnectionString("DefaultConnection");

            using (var connection = new SqlConnection(connectionString))
            using (var command = new SqlCommand("sp_GetPostById", connection))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@Id", id);

                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        post = new
                        {
                            Id = reader["Id"],
                            Title = reader["Title"],
                            Content = reader["Content"],
                            Author = reader["Author"],
                            CreatedAt = reader["CreatedAt"],
                            UpdatedAt = reader["UpdatedAt"]
                        };
                    }
                }
            }

            if (post == null)
                return NotFound(new { message = $"Post con id={id} no existe" });

            return Ok(post);
        }

        // ============================
        // POST: api/Posts
        // ============================
        [HttpPost]
        public IActionResult Create([FromBody] PostCreateDto dto)
        {
            if (dto == null) return BadRequest("Body vacío.");
            if (string.IsNullOrWhiteSpace(dto.Title)) return BadRequest("Title es requerido.");
            if (string.IsNullOrWhiteSpace(dto.Content)) return BadRequest("Content es requerido.");
            if (string.IsNullOrWhiteSpace(dto.Author)) return BadRequest("Author es requerido.");

            object? createdPost = null;
            var connectionString = _configuration.GetConnectionString("DefaultConnection");

            using (var connection = new SqlConnection(connectionString))
            using (var command = new SqlCommand("sp_CreatePost", connection))
            {
                command.CommandType = CommandType.StoredProcedure;

                command.Parameters.AddWithValue("@Title", dto.Title);
                command.Parameters.AddWithValue("@Content", dto.Content);
                command.Parameters.AddWithValue("@Author", dto.Author);

                connection.Open();

                // sp_CreatePost debe devolver el post recién creado (SELECT al final del SP)
                using (var reader = command.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        createdPost = new
                        {
                            Id = reader["Id"],
                            Title = reader["Title"],
                            Content = reader["Content"],
                            Author = reader["Author"],
                            CreatedAt = reader["CreatedAt"],
                            UpdatedAt = reader["UpdatedAt"]
                        };
                    }
                }
            }

            if (createdPost == null)
                return StatusCode(500, "No se pudo crear el post.");

            return Ok(createdPost);
        }

        // ============================
        // DELETE: api/Posts/{id}
        // ============================
        [HttpDelete("{id:int}")]
        public IActionResult Delete(int id)
        {
            var connectionString = _configuration.GetConnectionString("DefaultConnection");
            int rowsDeleted = 0;

            using (var connection = new SqlConnection(connectionString))
            using (var command = new SqlCommand("sp_DeletePost", connection))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@Id", id);

                connection.Open();
                rowsDeleted = command.ExecuteNonQuery();
            }

            if (rowsDeleted == 0)
                return NotFound(new { message = $"Post con id={id} no existe" });

            return Ok(new { message = $"Post id={id} eliminado", rowsDeleted });
        }
    }
}
