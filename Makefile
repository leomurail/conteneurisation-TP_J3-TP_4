.PHONY: install run test docker-build docker-run clean

install:
	pip3 install -r requirements.txt

run:
	python app.py

test:
	python app.py & \
	APP_PID=$$!; \
	sleep 2; \
	pytest; \
	kill $$APP_PID

docker-build:
	docker build -t flask-app .

docker-run:
	docker run -d -p 5001:5001 --name flask-app flask-app

clean:
	docker stop flask-app || true
	docker rm flask-app || true
