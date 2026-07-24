# Deskmate Calculator

A simple, single-page calculator web app, built for the **INS205** assignment. There is no backend — the entire application (HTML structure, CSS styling, and JavaScript logic) lives inside one file: `index.html`.

## Live demo (locally)

Open `index.html` in any modern browser, or run it via Docker (see below).

## Features

- Standard arithmetic: addition, subtraction, multiplication, division
- Percent (`%`), backspace (`⌫`), and all-clear (`AC`)
- Full keyboard support (number keys, `+ - * /`, `Enter`, `Backspace`, `Escape`)
- Responsive layout that works on desktop and mobile screens

## Tech stack

- **HTML** — page structure
- **CSS** (inline in `index.html`) — all styling, no external stylesheets
- **JavaScript** (inline in `index.html`) — all calculator logic, no external scripts or frameworks
- **Docker** — containerizes the app and serves it with **nginx**

## Project structure

```
.
├── Dockerfile      # Builds an nginx-based image that serves index.html
├── index.html      # The entire web app (HTML + CSS + JS in one file)
└── README.md       # This file
```

## Running with Docker

### 1. Build the image

```bash
docker build -t deskmate-calculator .
```

### 2. Run the container

```bash
docker run -d -p 8080:80 --name deskmate-calculator deskmate-calculator
```

### 3. Open it in your browser

```
http://localhost:8080
```

## Pulling the published image from Docker Hub

The image is published publicly on Docker Hub:

```bash
docker pull marcellinus2800/deskmate-calculator:v1
docker run -d -p 8080:80 marcellinus2800/deskmate-calculator:v1
```

Then visit `http://localhost:8080`.

## How it works

The app keeps track of the current number being typed, the previous number, and the chosen operator in plain JavaScript variables. Every button click (or matching key press) updates these values and re-renders the display. When `=` is pressed, the two numbers are combined using the selected operator and the result is shown on the screen.

## Author

Built by Ahmad Maryam Muhammad for the INS205 assignment.
