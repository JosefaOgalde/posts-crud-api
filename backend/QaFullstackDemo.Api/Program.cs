var builder = WebApplication.CreateBuilder(args);

// ✅ Habilita Controllers (esto es lo que hace que Swagger detecte PostsController)
builder.Services.AddControllers();

// Swagger/OpenAPI
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

// Swagger en Development
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

// ✅ Mapea los Controllers
app.MapControllers();

app.Run();
