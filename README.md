# Python баримт бичиг

## Бүтэц
    database/
      schema.sql   хүснэгтүүд (chapters, topics, blocks)
      seed.sql     эхний агуулга
      export.sql   өгөгдлийг JSON болгох query
    frontend/src/
      api/         өгөгдөл авах цорын ганц газар
      components/  дахин ашиглах хэсгүүд
      pages/       хуудсууд
      styles/      CSS
      data/        өгөгдлийн сангаас гаргасан JSON

## Вэбсайт ажиллуулах (Node 22+)
    cd frontend
    npm install
    npm run dev

## Өгөгдлийн сан (PostgreSQL)
Төслийн үндсэн хавтаснаас:

    createdb -E UTF8 python_docs
    psql -d python_docs -v ON_ERROR_STOP=1 -f database/schema.sql
    psql -d python_docs -v ON_ERROR_STOP=1 -f database/seed.sql

## Агуулга өөрчилсний дараа JSON шинэчлэх
    psql -d python_docs -qtA -f database/export.sql -o frontend/src/data/docs.json

Windows дээр кирилл эвдэрвэл эхлээд: set PGCLIENTENCODING=UTF8

Анхаар: schema.sql хуучин хүснэгтүүдийг устгаад шинээр үүсгэнэ.
Frontend одоогоор сантай шууд холбогдоогүй, JSON файлаас уншина.
