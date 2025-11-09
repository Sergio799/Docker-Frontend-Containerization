# Frontend Containerization with React

A demonstration project showcasing **frontend containerization** using React and Docker. This project illustrates how to containerize a modern React application built with Vite for consistent deployment across different environments.

## Project Purpose

This project demonstrates:
- 🐳 **Frontend Containerization** - Complete Docker setup for React applications
- 📦 **Portable Deployment** - Run anywhere Docker is supported
- 🔧 **Development & Production** - Container-ready development workflow
- ⚡ **Modern Stack** - React 19 + Vite in containerized environment

## Key Features

- **Docker-First Approach** - Designed for containerized deployment
- **Multi-Stage Ready** - Optimized Dockerfile with layered caching
- **Network Configuration** - Properly configured for container networking
- **Development Workflow** - Hot reload working inside containers
- **Production Ready** - Scalable container architecture

## Tech Stack

- **Frontend**: React 19.1.1, React DOM 19.1.1
- **Build Tool**: Vite 7.1.7
- **Language**: JavaScript (ES Modules)
- **Linting**: ESLint 9.36.0 with React plugins
- **Containerization**: Docker with Node.js 22 Alpine

## Getting Started

### Prerequisites

- Node.js (version 18 or higher recommended)
- npm or yarn package manager

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd vite-project
```

2. Install dependencies:
```bash
npm install
```

### Development

Start the development server:
```bash
npm run dev
```

The application will be available at `http://localhost:5173`

### Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run lint` - Run ESLint
- `npm run preview` - Preview production build locally

## Containerization Guide

### Docker Architecture

This project uses a **single-stage Docker build** optimized for development and demonstration purposes:

- **Base Image**: `node:22-alpine` - Minimal, secure, and fast
- **Layer Optimization**: Dependencies installed before source code copy for better caching
- **Network Configuration**: Host `0.0.0.0` to allow external container access
- **Port Exposure**: Port 5173 exposed for web access

### Building the Container

```bash
# Build the Docker image
docker build -t frontend-react-container .
```

### Running the Containerized Application

```bash
# Run the container with port mapping
docker run -p 5173:5173 frontend-react-container
```

### Container Features

- **Hot Reload**: Development server with live reloading inside container
- **Volume Mounting**: For development, mount source code:
  ```bash
  docker run -p 5173:5173 -v $(pwd):/app -v /app/node_modules frontend-react-container
  ```
- **Environment Variables**: Container supports standard Node.js environment configuration
- **Health Checks**: Ready for health check implementation in orchestration

### Production Containerization

For production deployment, consider:
- Multi-stage builds (build → serve with nginx)
- Static file serving
- Environment-specific configurations
- Container orchestration (Kubernetes, Docker Compose)

## Project Structure

```
vite-project/
├── public/          # Static assets
├── src/             # Source code
│   ├── assets/      # Project assets
│   ├── App.jsx      # Main App component
│   ├── App.css      # App styles
│   ├── main.jsx     # Application entry point
│   └── index.css    # Global styles
├── index.html       # HTML template
├── vite.config.js   # Vite configuration
├── package.json     # Dependencies and scripts
├── Dockerfile       # Docker configuration
└── eslint.config.js # ESLint configuration
```

## Container Configuration

### Vite Configuration for Containers

Key configurations for containerization:

```javascript
// vite.config.js
export default defineConfig({
  server: {
    host: "0.0.0.0",  // Essential for container networking
    port: 5173        // Exposed port in Dockerfile
  }
})
```

### Dockerfile Breakdown

```dockerfile
# Lightweight base image
FROM node:22-alpine 

# Set working directory
WORKDIR /app   

# Copy dependency files first (layer caching optimization)
COPY package*.json ./   

# Install dependencies in separate layer
RUN npm install

# Copy source code
COPY . .

# Expose application port
EXPOSE 5173 

# Start development server
CMD ["npm", "run", "dev"]
```

### Container Networking

- **Host Binding**: `0.0.0.0` allows external access to containerized app
- **Port Mapping**: Container port 5173 mapped to host port 5173
- **Development Mode**: Hot reload works across container boundary

## Learning Outcomes

This project demonstrates:

1. **Container Networking** - How to configure frontend apps for container access
2. **Docker Layer Optimization** - Efficient Dockerfile structure for faster builds
3. **Development Workflow** - Running React development servers in containers
4. **Port Management** - Proper port exposure and mapping strategies
5. **Volume Mounting** - Development-time code synchronization with containers

## Next Steps

To extend this containerization example:

- Implement multi-stage builds for production
- Add Docker Compose for full-stack applications
- Configure reverse proxy (nginx) for production serving
- Add container health checks and monitoring
- Implement CI/CD pipeline with containerized builds

## License

This project is for educational purposes demonstrating frontend containerization techniques.
