import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
//
@Module({
  imports: [
    TypeOrmModule.forRoot({
      type: 'mariadb',
      host: process.env.MARIADB_HOST,            // "db" из .env
      port: parseInt(process.env.MARIADB_PORT || '3306', 10),
      username: process.env.MARIADB_USER,
      password: process.env.MARIADB_PASSWORD,
      database: process.env.MARIADB_DATABASE,
      autoLoadEntities: true,
      synchronize: true, // В проде лучше false + миграции
    }),
    // ... твои модули
  ],
})
export class AppModule {}
