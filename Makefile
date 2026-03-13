VENV = venv
PYTHON = $(VENV)/bin/python3
PIP = $(VENV)/bin/pip3

.PHONY: install run test docker-build docker-run clean

$(VENV)/bin/activate: requirements.txt
	python3 -m venv $(VENV)
	$(PIP) install -r requirements.txt
	touch $(VENV)/bin/activate

install: $(VENV)/bin/activate

run: install
	$(PYTHON) app.py

test: install
	$(PYTHON) app.py & \
	APP_PID=$$!; \
	sleep 2; \
	$(VENV)/bin/pytest; \
	kill $$APP_PID

docker-build:
	docker build -t flask-app .

docker-run:
	docker run -d -p 5001:5001 --name flask-app flask-app

clean:
	docker stop flask-app || true
	docker rm flask-app || true
