deps:
	pip install -r requirements.txt
	pip install -r test_requirements.txt

lint:
	flake8 hello_world test

.PHONY: test
test:
	PYTHONPATH=. py.test --verbose -s

run:
	PYTHONPATH=. FLASK_APP=hello_world flask run --host=0.0.0.0 --port=8080
docker_build:
	docker build -t hello-world-printer .

TAG=$(USERNAME)/hello-world-printer-k7-2026
docker_push: docker_build
	@docker login --username $(USERNAME) --password $${DOCKER_PASSWORD}; \
	docker tag hello-world-printer-k7-2026 $(TAG); \
	docker push $(TAG); \
	docker logout;
