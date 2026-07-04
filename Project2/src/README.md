# Automobile Company System (ODBC CLI Application)

## 1. Project Files

* `main.cpp`: User interface, Main loop 처리 및 데이터베이스 query function 구현 코드
* `database.h`: 데이터베이스 query 및 날짜 validity 검사 함수 헤더
* `schema.sql`: 데이터베이스 생성 및 테이블 관계(DDL) 스크립트
* `sample_data.sql`: 통계 및 분석용 샘플 데이터 주입(DML) 스크립트

---

## 2. Prerequisite

* **DBMS**: MySQL
* **ODBC Driver**: MySQL ODBC 9.7 Unicode Driver
* **System DSN 이름**: `project2_mysql`
* **접근 계정**: ID: `root` / Password: `kwanwoo2002`
* **대상 데이터베이스**: `Automobile_Company`

---

## 3. Database Setup (데이터베이스 초기화)

프로그램 실행 전, 제공된 .sql 파일들을 사용하여 MySQL DBMS에 데이터베이스를 구축하고 sample data를 설정.
MySQL Workbench 에서 아래 순서대로 스크립트를 실행.

### 1단계: DB 생성
MySQL Workbench에서 `schema.sql` 파일을 열고 실행하여 `Automobile_Company` 데이터베이스와 table 구조 생성.

### 2단계: Sample data 설정
생성된 데이터베이스에 데이터를 정상적으로 주입하기 위해, Workbench 좌측 Navigator 탭의
`Automobile_Company` schema를 **더블클릭**하여 Bold체 확인 및 활성화 (보이지 않을 시 refresh 버튼 클릭).
이후 `sample_data.sql` 파일을 실행하여 `Automobile_Company` 데이터베이스에 sample data 설정.

---

## 4. Compilation & Execution

컴파일러(`cl`) 인식을 위해 환경 변수 스크립트(`vcvars64.bat`)를 먼저 실행.
*주의: 반드시 환경 변수를 로드한 '동일 터미널 창'에서 다음 컴파일 단계를 진행할 것.*

```bash
where /r C:\ vcvars64.bat
call "vcvars64.bat_파일의_전체_경로"
cl /EHsc main.cpp odbc32.lib
main.exe