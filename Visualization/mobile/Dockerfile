FROM ghcr.io/cirruslabs/flutter:3.24.0 AS build

WORKDIR /app

COPY pubspec.yaml .
RUN flutter pub get

COPY . .
RUN flutter build web --release

FROM nginx:1.27-alpine

COPY --from=build /app/build/web /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]


