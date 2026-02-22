FROM python:3.10

WORKDIR /app

# `requirements.txt` 파일을 컨테이너의 작업 디렉토리로 복사
COPY requirements.txt .

# `requirements.txt`에 명시된 패키지들을 설치. `--no-cache-dir` 옵션은 설치 후 캐시를 제거하여 이미지 크기를 줄임
RUN pip install --no-cache-dir -r requirements.txt 

# `app` 디렉토리를 컨테이너의 작업 디렉토리로 복사. 이 디렉토리에는 FastAPI 애플리케이션 코드가 포함되어 있음
COPY app ./app 

# 컨테이너가 시작될 때 실행할 명령어를 지정. `uvicorn`을 사용하여 FastAPI 애플리케이션을 실행. 
# `app.main:app`은 `app` 디렉토리의 `main.py` 파일에서 `app` 객체를 참조하는 것을 의미. 
# `--host`와 `--port` 옵션은 애플리케이션이 모든 네트워크 인터페이스에서 8000번 포트로 실행되도록 설정
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"] 
