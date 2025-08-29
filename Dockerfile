FROM python:3.10-slim
WORKDIR /app

# requirements.txt đang ở THƯ MỤC GỐC → copy đúng tên này
COPY ["requirements.txt", "./requirements.txt"]
RUN pip install --no-cache-dir -r requirements.txt

# Code nằm trong thư mục con DemoQLDA → copy cả thư mục vào /app
COPY ["DemoQLDA/", "./"]

EXPOSE 5000
CMD ["python", "MuonTraSach/MuonTraSach/index.py"]
