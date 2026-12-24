# CV Review System

Paste a CV and get a score, fixes and a job match.

![Preview](preview.webp)

## Features

- A score out of 100 with the reasons
- A list of what to fix first
- Skills in a job advert, marked found or missing
- The CV marked up, and saved versions to compare

## Run it

You need [Node.js](https://nodejs.org) 22.13 or newer. There are no packages to install.

```
git clone https://github.com/atikurNSU/cv-review-system.git
cd cv-review-system
npm start
```

Then open http://localhost:3010. The app starts with sample data. **Reset demo** at the bottom of the page brings it back.

If you open `index.html` without the server, the app still works but saves in the browser instead of the database.

## Database

The data is saved in a SQLite file, `data/app.db`, which is made the first time you start the app. It is not part of this repository.

- `draft`: the CV and job advert you are working on
- `versions`: saved versions with their scores

The page sends its data to `/api/state` after each change, and the server saves it to these tables in one transaction. `meta` holds a version number, so an old tab cannot overwrite newer data. The app has one shared set of data and no user accounts, and the server only answers on your own computer.

## Files

- `index.html`, `cv.js`: the page, its screens and logic
- `kit.js`, `kit.css`: helpers and base styles
- `server.js`: the web server and API
- `schema.sql`, `db.js`: the tables, and the code that reads and writes them
- `test/`: tests, run with `npm test`

## About

Owner: [atikurNSU](https://github.com/atikurNSU)

The review follows fixed rules in `cv.js`. The CV is stored as plain text in the database file on your computer, and is not sent anywhere else.

## License

[MIT](LICENSE)
