# Contributing to TeraboxBulkDownloader

Thank you for your interest in contributing to **TeraboxBulkDownloader**! We welcome contributions from everyone. Whether you are fixing bugs, improving documentation, or proposing new features, your help makes this project better.

Please note that this project is built using **Node.js** and **Express.js**.

---

## Getting Started: Development Setup

Follow these steps to set up the development environment locally:

1. **Clone the repository**:
   ```bash
   git clone https://github.com/nxdun/TeraboxBulkDownloader.git
   cd TeraboxBulkDownloader
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Configure environment variables**:
   Copy the example environment file:
   - On Windows (PowerShell / Command Prompt):
     ```powershell
     copy .env.example .env
     ```
   - On Linux / macOS:
     ```bash
     cp .env.example .env
     ```

4. **Fill in values in `.env`**:
   Open `.env` and provide your API hosts and desired port:
   ```env
   API1=your-terabox-api-host.com
   API2=your-backup-api-host.com
   PORT=3000
   ```

5. **Start the development server**:
   ```bash
   npm run dev
   ```
   *(Alternatively, you can run `npm start`)*

---

## Reporting Issues

If you encounter a bug or have a suggestion, please open an issue on GitHub.

### Bug Reports
To help us identify and resolve bugs quickly, please make sure your bug report includes:
- **Steps to reproduce**: A clear, numbered list of steps explaining how to trigger the issue.
- **Expected vs. Actual behavior**: What did you expect to happen, and what actually happened?
- **Node.js version**: The output of `node -v` (e.g., v18.x, v20.x).
- **Operating system**: Windows, macOS, or Linux distribution.
- **Logs / Error messages**: Any console logs, stack traces, or relevant screenshots.

### Feature Requests
Feature suggestions are always appreciated! Please describe the problem you want solved or the enhancement you'd like to see, and include any ideas for how it might be implemented.

---

## Submitting Pull Requests (PRs)

We welcome pull requests for bug fixes, performance improvements, and new features. Here is the standard workflow:

1. **Fork the repository** on GitHub.
2. **Create a new branch** from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/issue-description
   ```
3. **Make your changes** following the code style guidelines below.
4. **Commit your changes** with descriptive commit messages:
   ```bash
   git commit -m "Fix: handle missing url parameter in /multi endpoint"
   ```
5. **Push your branch** to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```
6. **Open a Pull Request** against the `main` branch of this repository. Include a description of your changes and reference any related issue numbers (e.g., `Closes #12`).

---

## Code Style & Guidelines

To maintain code quality and readability:
- **Consistency**: Keep your code consistent with the existing codebase style.
- **Modern JavaScript**: Use clean, standard ES6+ JavaScript syntax.
- **Error Handling**: Ensure asynchronous operations and route handlers include proper error handling and input validation.
- **Dependencies**: Minimize adding external dependencies unless strictly necessary.
- **Documentation**: If your change modifies or introduces new behavior/endpoints, update documentation (`README.md`, `CHANGELOG.md`) accordingly.

---

## Questions?

If you have any questions or need guidance, feel free to open a discussion or ask within an issue. Thank you for contributing!
