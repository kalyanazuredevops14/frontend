.PHONY: build run docker-build clean

build:
	npm install && npm run build

run:
	npm run dev

docker-build:
	docker build -t kaldevops14.azurecr.io/roboshop-frontend:${GITHUB_SHA} .

docker-push:
	docker push kaldevops14.azurecr.io/roboshop-frontend:${GITHUB_SHA}

clean:
	rm -rf node_modules .next
